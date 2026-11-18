'use client'

import { useState, useEffect, useCallback, useRef, memo, useMemo } from 'react'
import { PenLine } from 'lucide-react'
import MemoSketch, { type Stroke } from './MemoSketch'
import type { WorkoutTemplate } from '@/lib/api/workout-templates'
import { toPasteSafe } from '@/lib/copy-text'
import type { WorkoutLog } from '@/lib/api/workout-logs'
import { upsertLog } from '@/lib/api/workout-logs'
import WeightSetsInput, { type WeightSetsData } from './WeightSetsInput'
import ResultInput, { type ResultData, type ResultType } from './ResultInput'
import EmomBuilder, { type EmomData } from './EmomBuilder'
import ExerciseSearchModal from './ExerciseSearchModal'

type InputMode = 'weight' | ResultType  // 'weight' | 'rounds' | 'reps' | 'time'

interface WorkoutSectionProps {
  section: string
  templates: WorkoutTemplate[]
  logs: WorkoutLog[]
  date: string
  onLogUpdate: (log: WorkoutLog) => void
  displayName?: string
  onDelete?: () => void
  onDuplicateToDate?: (templates: WorkoutTemplate[]) => Promise<void> | void
}

const SAVE_DEBOUNCE = 800
const MAX_SAVE_WAIT = 2500 // 입력이 끊기지 않아도 이만큼 지나면 저장한다

function parseDetail(raw: unknown): Record<string, unknown> {
  if (raw && typeof raw === 'object') return raw as Record<string, unknown>
  if (typeof raw === 'string') {
    try { return JSON.parse(raw) } catch { return {} }
  }
  return {}
}

function isEmomType(template: WorkoutTemplate): boolean {
  return template.title?.toLowerCase().includes('emom') || template.workout_type === 'emom'
}

type LineType = 'exercise' | 'note' | 'subheader'

function parseDescription(desc: string | null): {
  setInfo: string | null
  exercises: string[]
  notes: string[]
  orderedLines: { text: string; type: LineType }[]
} {
  if (!desc) return { setInfo: null, exercises: [], notes: [], orderedLines: [] }
  const lines = desc.split('\n').map(l => l.trim()).filter(Boolean)
  const nxPattern = /^\d+\s*x\s/i
  const nxCount = lines.filter(l => nxPattern.test(l)).length
  const dashRepPattern = /^\d+(-\d+)+$/
  const dashRepCount = lines.filter(l => dashRepPattern.test(l)).length
  let setInfo: string | null = null
  const exercises: string[] = []
  const notes: string[] = []
  const orderedLines: { text: string; type: LineType }[] = []

  for (const line of lines) {
    if (!setInfo && /^\d+\s+sets?/i.test(line)) {
      setInfo = line
    } else if (!setInfo && nxCount === 1 && nxPattern.test(line)) {
      setInfo = line
    } else if (!setInfo && /^every\s+/i.test(line)) {
      setInfo = line
    } else if (!setInfo && /^\d+\s+rounds?/i.test(line)) {
      setInfo = line
    } else if (!setInfo && /^EMOM\s+\d+/i.test(line)) {
      setInfo = line
    } else if (!setInfo && /^e\d+mom\b/i.test(line)) {
      // E2MOM x 6 / E3MOM x 3 등. isSectionTitle 은 이미 이 형태를 섹션 제목으로
      // 인정하는데 setInfo 판정에는 빠져 있어서, description 줄로 오면 운동 줄이
      // 되어 lb 버튼이 붙고 그룹 헤더가 비었다.
      setInfo = line
    } else if (!setInfo && /^amrap\s+\d/i.test(line)) {
      setInfo = line
    } else if (!setInfo && /^accumulate\s+/i.test(line)) {
      setInfo = line
    } else if (!setInfo && /^build\s+(up|to)\b/i.test(line)) {
      // 'Build up @ ~ 90%' / 'Build to a tough 5 @ RPE 8' 같은 로드 지시.
      // 동작이 아니라 그 섹션을 어떻게 수행할지에 대한 지시라 헤더로 올린다.
      // '* Build to ...' 처럼 * 가 붙은 줄은 여기 오기 전에 노트로 잡힌다.
      setInfo = line
    } else if (!setInfo && /^for\s+time/i.test(line)) {
      setInfo = line
    } else if (!setInfo && dashRepCount === 1 && dashRepPattern.test(line)) {
      setInfo = line
    } else if (!setInfo && /^\d+(-\d+)+\s+minutes?\s/i.test(line)) {
      setInfo = line
    } else if (!setInfo && /\(\d+:\d+\)$/.test(line)) {
      setInfo = line
    } else if (setInfo && exercises.length === 0 && line.startsWith('(')) {
      setInfo = `${setInfo} · ${line}`
    } else if (/^\d+\s+rounds?\s+for/i.test(line)) {
      orderedLines.push({ text: line, type: 'subheader' })
    } else if (
      line.startsWith('*') || line.startsWith('@') || line.startsWith('- Rest')
      || /^Rest\s+/i.test(line) || line === '+'
      || /^\d+\s*x\s/i.test(line)
      || (dashRepCount > 1 && dashRepPattern.test(line))
      || /^[-—]\s*\w*\s*into\s*[-—]/i.test(line)
      || /^[-—]?\s*followed\s+by\s*[-—]?$/i.test(line)
      || /^remaining\s+time\b/i.test(line)
    ) {
      notes.push(line)
      orderedLines.push({ text: line, type: 'note' })
    } else {
      exercises.push(line)
      orderedLines.push({ text: line, type: 'exercise' })
    }
  }
  return { setInfo, exercises, notes, orderedLines }
}

/**
 * 그룹 구분자로 쓰이는 선행 노트. 첫 줄이 이 중 하나면 그 행은 앞 그룹에 붙지 않고
 * 자체 결과/메모 패널을 가진 새 그룹이 된다.
 *
 * 패턴을 추가할 때는 parseDescription 의 note 판정에도 같은 패턴을 넣어야 한다.
 * note 로 분류되지 않으면 여기 도달하지 못하고 그냥 운동 줄이 된다.
 */
const SEPARATOR_NOTE_PATTERNS = [
  /^Rest\s+/i,
  /^[-—]\s*\w*\s*into\s*[-—]/i,
  /and\s+then/i,
  /followed\s+by/i,
  /^remaining\s+time\b/i,
]

function isSeparatorNote(parsed: { orderedLines: { text: string; type: LineType }[] }): boolean {
  const first = parsed.orderedLines[0]
  return !!first && first.type === 'note' && SEPARATOR_NOTE_PATTERNS.some(re => re.test(first.text))
}

// Titles that are section-level labels, not exercise names
function isSectionTitle(title: string | null): boolean {
  if (!title) return false
  return /^(amrap|emom|e\d+mom|for\s+time)/i.test(title)
}

// Extract label for section header: section-level title or set info from description
function extractSectionLabel(templates: WorkoutTemplate[]): string | null {
  // First check for section-level titles (AMRAP 9, EMOM 40, etc.)
  for (const t of templates) {
    if (isSectionTitle(t.title)) return t.title!
  }
  // Then check description for set info (only first template's)
  if (templates.length > 0) {
    const parsed = parseDescription(templates[0].description)
    if (parsed.setInfo) return parsed.setInfo
  }
  return null
}

// Reusable weight button (collapsed/expanded)
function WeightButton({ isOpen, onOpen, onClose, weight, unit, onAdjust, onSet, onToggleUnit }: {
  weightKey: string
  isOpen: boolean
  onOpen: () => void
  onClose: () => void
  weight: number | null
  unit: string
  onAdjust: (delta: number) => void
  onSet: (v: number | null) => void
  onToggleUnit: () => void
}) {
  if (isOpen) {
    return (
      <div className="flex items-center gap-0.5 flex-shrink-0">
        <button onClick={() => onAdjust(-5)} className="w-6 h-6 rounded border border-border bg-background flex items-center justify-center text-text-secondary/50 text-xs active:bg-accent/10">−</button>
        <input
          type="number"
          inputMode="decimal"
          value={weight ?? ''}
          onChange={e => onSet(e.target.value ? parseFloat(e.target.value) : null)}
          placeholder="—"
          className="w-12 text-center text-xs rounded border border-border bg-background py-1 text-foreground placeholder:text-text-secondary/20 focus:outline-none focus:border-accent"
        />
        <button onClick={() => onAdjust(5)} className="w-6 h-6 rounded border border-border bg-background flex items-center justify-center text-text-secondary/50 text-xs active:bg-accent/10">+</button>
        <button onClick={onToggleUnit} className="text-[10px] font-bold text-accent w-5 text-center">{unit}</button>
        <button onClick={onClose} className="text-text-secondary/30 text-[10px] ml-0.5">✕</button>
      </div>
    )
  }
  return (
    <button onClick={onOpen} className="w-5 h-5 rounded-full border border-text-secondary/30 text-[8px] font-bold text-text-secondary flex-shrink-0 flex items-center justify-center">
      {unit}
    </button>
  )
}

interface TemplateGroup {
  templates: WorkoutTemplate[]
  anchorId: string
  hasEmom: boolean
  separatorData: {
    restNote: string | null
    leadingRest: string | null
    setInfo: string | null
  } | null
}

function computeGroups(templates: WorkoutTemplate[]): TemplateGroup[] {
  const groups: TemplateGroup[] = []
  let current: WorkoutTemplate[] = []

  for (let idx = 0; idx < templates.length; idx++) {
    const parsed = parseDescription(templates[idx].description)
    const hasLeadingRest = isSeparatorNote(parsed)
    const showSeparator = idx > 0 && (parsed.setInfo || hasLeadingRest)

    if (showSeparator && current.length > 0) {
      // Finalize previous group (preserve its separator data if any)
      const prevSep = (current as unknown as { _sep: TemplateGroup['separatorData'] })._sep || null
      groups.push({
        templates: current,
        anchorId: current[0].id,
        hasEmom: current.some(isEmomType),
        separatorData: prevSep,
      })

      // Compute separator data for this new group
      const prevTemplate = templates[idx - 1]
      const prevParsed = parseDescription(prevTemplate.description)
      const restNote = prevParsed.notes.find(n => /rest\s+as\s+needed/i.test(n)) || null
      const leadingRest = isSeparatorNote(parsed)
        ? parsed.orderedLines[0].text : null

      current = [templates[idx]]
      ;(current as unknown as { _sep: TemplateGroup['separatorData'] })._sep = { restNote, leadingRest, setInfo: parsed.setInfo }
    } else {
      current.push(templates[idx])
    }
  }

  if (current.length > 0) {
    const sep = (current as unknown as { _sep: TemplateGroup['separatorData'] })._sep || null
    groups.push({
      templates: current,
      anchorId: current[0].id,
      hasEmom: current.some(isEmomType),
      separatorData: sep,
    })
  }

  return groups
}

function WorkoutSectionInner({ section, templates, logs, date, onLogUpdate, displayName, onDelete, onDuplicateToDate }: WorkoutSectionProps) {
  const [localLogs, setLocalLogs] = useState<Record<string, WorkoutLog>>({})
  // Per-group toggles (keyed by group anchor template id)
  const [resultOpen, setResultOpen] = useState<Record<string, boolean>>({})
  const [memoOpen, setMemoOpen] = useState<Record<string, boolean>>({})
  // 손글씨 캔버스는 '모드 전환'이 아니라 '펼치기'다 — 타이핑 메모를 가리지 않는다.
  // 기본값은 획이 있으면 펼침: 저장 없이도 다시 열면 그려둔 게 보인다.
  const [sketchOpen, setSketchOpen] = useState<Record<string, boolean>>({})
  const [resultMode, setResultMode] = useState<Record<string, InputMode>>({})
  const [sectionMemo, setSectionMemo] = useState<Record<string, string>>({})
  // Per-exercise weight
  const [weightOpen, setWeightOpen] = useState<Record<string, boolean>>({})
  const [units, setUnits] = useState<Record<string, 'lb' | 'kg'>>({})
  const debounceRef = useRef<Record<string, ReturnType<typeof setTimeout>>>({})
  const pendingSavesRef = useRef<Record<string, (keepalive?: boolean) => void>>({})
  // 템플릿별로 '처음 바뀐 시각'. 계속 입력하면 디바운스가 매번 리셋돼 아무것도 저장되지 않는다.
  const firstPendingRef = useRef<Record<string, number>>({})
  const localLogsRef = useRef<Record<string, WorkoutLog>>({})

  // Long-press exercise search
  const [searchExercise, setSearchExercise] = useState<string | null>(null)
  const longPressTimer = useRef<ReturnType<typeof setTimeout> | null>(null)

  const handleExerciseTouchStart = useCallback((name: string) => {
    longPressTimer.current = setTimeout(() => {
      setSearchExercise(name)
    }, 1000)
  }, [])

  const handleExerciseTouchEnd = useCallback(() => {
    if (longPressTimer.current) {
      clearTimeout(longPressTimer.current)
      longPressTimer.current = null
    }
  }, [])

  // Memoize expensive parsing — only recompute when templates change
  const parsedDescriptions = useMemo(() => {
    const map = new Map<string, ReturnType<typeof parseDescription>>()
    for (const t of templates) {
      map.set(t.id, parseDescription(t.description))
    }
    return map
  }, [templates])

  const templateGroups = useMemo(() => computeGroups(templates), [templates])

  const initializedRef = useRef(false)

  useEffect(() => {
    const map: Record<string, WorkoutLog> = {}
    const unitMap: Record<string, 'lb' | 'kg'> = {}
    const wOpen: Record<string, boolean> = {}
    const rOpen: Record<string, boolean> = {}
    const mOpen: Record<string, boolean> = {}
    const rMode: Record<string, InputMode> = {}
    const memos: Record<string, string> = {}

    for (const log of logs) {
      if (log.template_id) {
        map[log.template_id] = log
        const detail = parseDetail(log.sets_detail)
        if (detail.weight_unit) unitMap[log.template_id] = detail.weight_unit as 'lb' | 'kg'
        if (detail.weight != null) wOpen[log.template_id] = true

        // Restore exercise-level weight buttons and units (for section-title templates)
        if (detail.exercise_weights && typeof detail.exercise_weights === 'object') {
          const ew = detail.exercise_weights as Record<string, { weight?: number | null; unit?: 'lb' | 'kg' }>
          for (const [idx, v] of Object.entries(ew)) {
            const exKey = `${log.template_id}_${idx}`
            if (v.weight != null) wOpen[exKey] = true
            if (v.unit) unitMap[exKey] = v.unit
          }
        }

        // Restore result mode (but not open state — that's explicit)
        if (detail.result_type) {
          rMode[log.template_id] = detail.result_type as InputMode
        } else if (detail.sets) {
          rMode[log.template_id] = 'weight'
        }
        // Restore open/closed state from persisted flags
        if (detail._result_open === true) rOpen[log.template_id] = true
        if (detail._memo_open === true) {
          mOpen[log.template_id] = true
        }
        if (log.memo) {
          memos[log.template_id] = log.memo
        }
      }
    }

    if (!initializedRef.current) {
      // First load: set all states from persisted data
      setLocalLogs(map)
      setWeightOpen(wOpen)
      setUnits(unitMap)
      setResultOpen(rOpen)
      setMemoOpen(mOpen)
      setResultMode(rMode)
      setSectionMemo(memos)
      initializedRef.current = true
    } else {
      // Subsequent updates: merge without overwriting in-flight local changes
      setLocalLogs(prev => {
        const next = { ...prev }
        for (const [tid, log] of Object.entries(map)) {
          // Only update from server if no pending save for this template
          if (!pendingSavesRef.current[tid]) {
            next[tid] = log
          }
        }
        return next
      })
      setWeightOpen(prev => ({ ...prev, ...wOpen }))
      setUnits(prev => ({ ...prev, ...unitMap }))
      setResultOpen(prev => ({ ...prev, ...rOpen }))
      setMemoOpen(prev => ({ ...prev, ...mOpen }))
      setResultMode(prev => ({ ...prev, ...rMode }))
      setSectionMemo(prev => ({ ...prev, ...memos }))
    }
  }, [logs])

  // Keep ref in sync for use in saveLog (avoids stale closure)
  localLogsRef.current = localLogs

  function getLog(templateId: string): WorkoutLog | null {
    return localLogs[templateId] || logs.find(l => l.template_id === templateId) || null
  }

  const saveLog = useCallback(async (
    templateId: string,
    sec: string,
    updates: Partial<WorkoutLog>,
    keepalive = false,
  ) => {
    const existing = localLogsRef.current[templateId] || logs.find(l => l.template_id === templateId)
    try {
      const saved = await upsertLog({
        ...(existing?.id ? { id: existing.id } : {}),
        date,
        template_id: templateId,
        section: sec,
        is_custom: false,
        completed: updates.completed ?? existing?.completed ?? false,
        sets_detail: updates.sets_detail ?? existing?.sets_detail ?? null,
        memo: updates.memo ?? existing?.memo ?? null,
      }, keepalive)
      // 응답은 '보낼 당시의' 내용이다. 왕복하는 사이에 더 입력했으면 화면이 과거로 되돌아가고,
      // 다음 저장이 그 과거를 그대로 서버에 덮어써 입력한 게 통째로 날아간다.
      // 서버에서 꼭 받아야 하는 건 id 뿐이므로 내용은 로컬 것을 남긴다.
      setLocalLogs(prev => {
        const local = prev[templateId]
        return { ...prev, [templateId]: local ? { ...saved, ...local, id: saved.id } : saved }
      })
      onLogUpdate(saved)
    } catch (err) {
      console.error('Failed to save log:', err)
    }
  }, [logs, date, onLogUpdate])

  function debouncedSave(templateId: string, sec: string, updates: Partial<WorkoutLog>) {
    if (debounceRef.current[templateId]) clearTimeout(debounceRef.current[templateId])
    const doSave = (keepalive?: boolean) => {
      delete pendingSavesRef.current[templateId]
      delete firstPendingRef.current[templateId]
      saveLog(templateId, sec, updates, keepalive)
    }
    pendingSavesRef.current[templateId] = doSave
    // 쉬지 않고 입력하면 타이머가 매번 리셋돼 한 번도 저장되지 않는다.
    // 처음 바뀐 시점부터 MAX_SAVE_WAIT 가 지나면 더 기다리지 않는다.
    firstPendingRef.current[templateId] ??= Date.now()
    const left = firstPendingRef.current[templateId] + MAX_SAVE_WAIT - Date.now()
    debounceRef.current[templateId] = setTimeout(doSave, Math.max(0, Math.min(SAVE_DEBOUNCE, left)))
  }

  const flushSaves = useCallback((keepalive: boolean) => {
    for (const timer of Object.values(debounceRef.current)) clearTimeout(timer)
    const pending = Object.values(pendingSavesRef.current)
    pendingSavesRef.current = {}
    firstPendingRef.current = {}
    for (const save of pending) save(keepalive)
  }, [])

  // 대기 중인 저장을 비우는 시점들. 언마운트만으로는 부족하다 — 폰에서 앱을 내리거나
  // 탭을 닫으면 컴포넌트는 언마운트되지 않고 타이머만 얼어붙은 채 페이지가 버려진다.
  // 그래서 적어둔 게 통째로 사라진다. keepalive 로 보내 전환 중에도 요청이 끝까지 가게 한다.
  useEffect(() => {
    const onHide = () => { if (document.visibilityState === 'hidden') flushSaves(true) }
    const onPageHide = () => flushSaves(true)
    document.addEventListener('visibilitychange', onHide)
    window.addEventListener('pagehide', onPageHide)
    return () => {
      document.removeEventListener('visibilitychange', onHide)
      window.removeEventListener('pagehide', onPageHide)
      flushSaves(false)
    }
  }, [flushSaves])

  // === Per-exercise: completion toggle ===
  function handleToggle(templateId: string, sec: string) {
    const log = getLog(templateId)
    const next = !(log?.completed ?? false)
    setLocalLogs(prev => ({
      ...prev,
      [templateId]: { ...(prev[templateId] || log || {} as WorkoutLog), completed: next }
    }))
    saveLog(templateId, sec, { completed: next })
  }

  function handleGroupToggle() {
    const allCompleted = templates.every(t => getLog(t.id)?.completed)
    const next = !allCompleted
    for (const t of templates) {
      setLocalLogs(prev => ({
        ...prev,
        [t.id]: { ...(prev[t.id] || getLog(t.id) || {} as WorkoutLog), completed: next }
      }))
      saveLog(t.id, t.section, { completed: next })
    }
  }

  // === Per-exercise: inline weight ===
  function getWeight(templateId: string): number | null {
    const detail = parseDetail(getLog(templateId)?.sets_detail)
    return (detail.weight as number) ?? null
  }

  function getUnit(key: string): 'lb' | 'kg' {
    return units[key] || 'lb'
  }

  function setWeight(templateId: string, sec: string, weight: number | null) {
    const unit = getUnit(templateId)
    const existing = getLog(templateId)
    const detail = { ...parseDetail(existing?.sets_detail), weight, weight_unit: unit }
    setLocalLogs(prev => ({
      ...prev,
      [templateId]: { ...(prev[templateId] || {} as WorkoutLog), sets_detail: detail }
    }))
    debouncedSave(templateId, sec, { sets_detail: detail as unknown })
  }

  function adjustWeight(templateId: string, sec: string, delta: number) {
    const current = getWeight(templateId) ?? 0
    const next = Math.max(0, current + delta)
    setWeight(templateId, sec, next === 0 ? null : next)
  }

  // === Per-exercise weight (for section-title templates, indexed by exIdx) ===
  function getExWeight(templateId: string, exIdx: number): number | null {
    const detail = parseDetail(getLog(templateId)?.sets_detail)
    const ew = detail.exercise_weights as Record<string, { weight: number | null }> | undefined
    return ew?.[String(exIdx)]?.weight ?? null
  }

  function setExWeight(templateId: string, sec: string, exIdx: number, weight: number | null) {
    const exKey = `${templateId}_${exIdx}`
    const existing = getLog(templateId)
    const detail = parseDetail(existing?.sets_detail)
    const ew = (detail.exercise_weights as Record<string, unknown>) || {}
    ew[String(exIdx)] = { weight, unit: getUnit(exKey) }
    const next = { ...detail, exercise_weights: ew }
    setLocalLogs(prev => ({
      ...prev,
      [templateId]: { ...(prev[templateId] || {} as WorkoutLog), sets_detail: next }
    }))
    debouncedSave(templateId, sec, { sets_detail: next as unknown })
  }

  function adjustExWeight(templateId: string, sec: string, exIdx: number, delta: number) {
    const current = getExWeight(templateId, exIdx) ?? 0
    const next = Math.max(0, current + delta)
    setExWeight(templateId, sec, exIdx, next === 0 ? null : next)
  }

  function toggleUnit(templateId: string, sec: string, exIdx?: number) {
    const key = exIdx != null ? `${templateId}_${exIdx}` : templateId
    const next = getUnit(key) === 'lb' ? 'kg' : 'lb'
    setUnits(prev => ({ ...prev, [key]: next }))
    const existing = getLog(templateId)
    if (exIdx != null) {
      // Per-exercise unit: update inside exercise_weights
      const detail = parseDetail(existing?.sets_detail)
      const ew = (detail.exercise_weights as Record<string, Record<string, unknown>>) || {}
      const prev = ew[String(exIdx)] || {}
      ew[String(exIdx)] = { ...prev, unit: next }
      const nextDetail = { ...detail, exercise_weights: ew }
      debouncedSave(templateId, sec, { sets_detail: nextDetail as unknown })
    } else {
      const detail = { ...parseDetail(existing?.sets_detail), weight_unit: next }
      debouncedSave(templateId, sec, { sets_detail: detail as unknown })
    }
  }

  // === Per-group: weight sets (climbing) ===
  function getWeightSetsDataFor(anchorId: string): WeightSetsData {
    const detail = parseDetail(getLog(anchorId)?.sets_detail)
    return {
      weight_unit: (detail.weight_unit as 'lb' | 'kg') || 'lb',
      sets: Array.isArray(detail.sets) ? detail.sets : [{ weight: null }],
    }
  }

  function handleWeightSetsChangeFor(anchorId: string, data: WeightSetsData) {
    const existing = getLog(anchorId)
    const detail = { ...parseDetail(existing?.sets_detail), weight_unit: data.weight_unit, sets: data.sets, result_type: 'weight' }
    setLocalLogs(prev => ({
      ...prev,
      [anchorId]: { ...(prev[anchorId] || {} as WorkoutLog), sets_detail: detail }
    }))
    debouncedSave(anchorId, section, { sets_detail: detail as unknown })
  }

  // === Per-group: result ===
  function getResultDataFor(anchorId: string): ResultData {
    const detail = parseDetail(getLog(anchorId)?.sets_detail)
    const mode = resultMode[anchorId] || 'weight'
    const rt = mode === 'weight' ? 'rounds' : mode as ResultType
    return {
      result_type: rt,
      rounds: detail.rounds as number | null ?? null,
      extra_reps: detail.extra_reps as number | null ?? null,
      reps: detail.reps as number | null ?? null,
      cal: detail.cal as number | null ?? null,
      minutes: detail.minutes as number | null ?? null,
      seconds: detail.seconds as number | null ?? null,
      result_sets: Array.isArray(detail.result_sets) ? detail.result_sets : undefined,
    }
  }

  function handleResultChangeFor(anchorId: string, data: ResultData) {
    setResultMode(prev => ({ ...prev, [anchorId]: data.result_type }))
    const existing = getLog(anchorId)
    const detail = { ...parseDetail(existing?.sets_detail), ...data }
    setLocalLogs(prev => ({
      ...prev,
      [anchorId]: { ...(prev[anchorId] || {} as WorkoutLog), sets_detail: detail }
    }))
    debouncedSave(anchorId, section, { sets_detail: detail as unknown })
  }

  // === Per-group: EMOM ===
  function getEmomDataFor(anchorId: string): EmomData {
    const detail = parseDetail(getLog(anchorId)?.sets_detail)
    return {
      entries: Array.isArray(detail.emom) ? detail.emom : [{ name: '', value: null, measure: 'reps', weight: null, weight_unit: 'lb' }],
    }
  }

  function handleEmomChangeFor(anchorId: string, data: EmomData) {
    const existing = getLog(anchorId)
    const detail = { ...parseDetail(existing?.sets_detail), emom: data.entries }
    setLocalLogs(prev => ({
      ...prev,
      [anchorId]: { ...(prev[anchorId] || {} as WorkoutLog), sets_detail: detail }
    }))
    debouncedSave(anchorId, section, { sets_detail: detail as unknown })
  }

  // === Per-group: memo ===
  function handleMemoChangeFor(anchorId: string, value: string) {
    setSectionMemo(prev => ({ ...prev, [anchorId]: value }))
    setLocalLogs(prev => ({
      ...prev,
      [anchorId]: { ...(prev[anchorId] || {} as WorkoutLog), memo: value || null }
    }))
    debouncedSave(anchorId, section, { memo: value || null })
  }

  // 손글씨는 emom 과 같은 자리(sets_detail)에 둔다 — 컬럼 추가 없이 그룹별로 붙는다.
  function handleSketchChangeFor(anchorId: string, strokes: Stroke[]) {
    // 손을 댄 순간 열림을 못 박는다. 기본값이 '획이 있으면 열림'이라,
    // 지우개로 다 지우면 그리던 중에 캔버스가 저절로 닫혀버린다.
    setSketchOpen(prev => ({ ...prev, [anchorId]: true }))
    const existing = getLog(anchorId)
    const detail = { ...parseDetail(existing?.sets_detail), sketch: strokes.length ? strokes : undefined }
    setLocalLogs(prev => ({
      ...prev,
      [anchorId]: { ...(prev[anchorId] || {} as WorkoutLog), sets_detail: detail }
    }))
    debouncedSave(anchorId, section, { sets_detail: detail as unknown })
  }

  // === Toggle result/memo panels with persistence ===
  function toggleResultPanel(anchorId: string) {
    setResultOpen(prev => {
      const next = !prev[anchorId]
      // Persist open/closed flag
      const existing = getLog(anchorId)
      const detail = { ...parseDetail(existing?.sets_detail), _result_open: next }
      setLocalLogs(p => ({
        ...p,
        [anchorId]: { ...(p[anchorId] || {} as WorkoutLog), sets_detail: detail }
      }))
      debouncedSave(anchorId, section, { sets_detail: detail as unknown })
      return { ...prev, [anchorId]: next }
    })
  }

  function toggleMemoPanel(anchorId: string) {
    setMemoOpen(prev => {
      const next = !prev[anchorId]
      const existing = getLog(anchorId)
      const detail = { ...parseDetail(existing?.sets_detail), _memo_open: next }
      setLocalLogs(p => ({
        ...p,
        [anchorId]: { ...(p[anchorId] || {} as WorkoutLog), sets_detail: detail }
      }))
      debouncedSave(anchorId, section, { sets_detail: detail as unknown })
      return { ...prev, [anchorId]: next }
    })
  }

  const [copyMenuOpen, setCopyMenuOpen] = useState(false)
  const [toastMsg, setToastMsg] = useState<string | null>(null)
  const showToast = (msg: string) => {
    setToastMsg(msg)
    setTimeout(() => setToastMsg(null), 1000)
  }

  function buildCopyText(): string {
    return templates.map(t => {
      const parts: string[] = []
      if (t.title) parts.push(t.title)
      if (isEmomType(t)) {
        const log = getLog(t.id)
        const detail = parseDetail(log?.sets_detail)
        if (Array.isArray(detail.emom) && detail.emom.length > 0) {
          detail.emom.forEach((e: { name?: string; value?: number | null; measure?: string; weight?: number | null; weight_unit?: string }, i: number) => {
            const minNum = i + 1
            let line = `${minNum}MIN: `
            if (e.value != null) line += e.measure === 'cal' ? `${e.value}cal ` : `${e.value} `
            line += e.name || ''
            if (e.weight != null) line += ` @${e.weight}${e.weight_unit || 'lb'}`
            parts.push(line.trimEnd())
          })
        }
      } else {
        if (t.description) parts.push(t.description)
      }
      return parts.join('\n')
    }).join('\n\n')
  }

  const allCompleted = templates.length > 0 && templates.every(t => getLog(t.id)?.completed)
  const someCompleted = templates.some(t => getLog(t.id)?.completed)
  const sectionLabel = extractSectionLabel(templates)

  const firstGroupAnchor = templateGroups[0]?.anchorId
  const firstGResultOpen = !!resultOpen[firstGroupAnchor]
  const firstGMemoOpen = !!memoOpen[firstGroupAnchor]

  return (
    <div className="bg-surface border border-border rounded-xl overflow-hidden relative">
      {/* Section header — includes first group's result/memo buttons */}
      <div className="px-4 py-2 bg-background border-b border-border flex items-center gap-2">
        <button
          onClick={handleGroupToggle}
          className={`w-5 h-5 rounded border-2 flex items-center justify-center flex-shrink-0 transition-colors ${
            allCompleted ? 'bg-success border-success text-white'
              : someCompleted ? 'border-success/50 bg-success/10'
              : 'border-border'
          }`}
        >
          {allCompleted && (
            <svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="3">
              <polyline points="20 6 9 17 4 12" />
            </svg>
          )}
          {someCompleted && !allCompleted && (
            <div className="w-2 h-0.5 bg-success rounded" />
          )}
        </button>
        <span className="text-xs font-bold text-accent">{displayName ?? section}</span>
        {sectionLabel && (
          <span className="text-xs font-medium text-text-secondary">{sectionLabel}</span>
        )}

        {/* Copy raw text + First group's result/memo buttons */}
        {firstGroupAnchor && (
          <div className="ml-auto flex items-center gap-1">
            <button
              onClick={() => setCopyMenuOpen(true)}
              className="w-6 h-6 rounded flex items-center justify-center text-text-secondary/50 active:text-accent"
              title="운동 복사"
            >
              <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                <rect x="9" y="9" width="13" height="13" rx="2" />
                <path d="M5 15H4a2 2 0 01-2-2V4a2 2 0 012-2h9a2 2 0 012 2v1" />
              </svg>
            </button>
            <button
              onClick={() => toggleResultPanel(firstGroupAnchor)}
              className={`w-6 h-6 rounded border-2 flex items-center justify-center transition-colors ${
                firstGResultOpen ? 'bg-accent border-accent text-white' : 'border-text-secondary/30 bg-surface'
              }`}
            >
              <svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5">
                <line x1="12" y1="5" x2="12" y2="19" />
                <line x1="5" y1="12" x2="19" y2="12" />
              </svg>
            </button>
            <button
              onClick={() => toggleMemoPanel(firstGroupAnchor)}
              className={`w-6 h-6 rounded border-2 flex items-center justify-center transition-colors ${
                firstGMemoOpen ? 'bg-accent border-accent text-white' : 'border-text-secondary/30 bg-surface'
              }`}
            >
              <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round">
                <line x1="4" y1="7" x2="20" y2="7" />
                <line x1="4" y1="12" x2="20" y2="12" />
                <line x1="4" y1="17" x2="14" y2="17" />
              </svg>
            </button>
            {onDelete && (
              <button
                onClick={onDelete}
                className="w-6 h-6 rounded flex items-center justify-center text-text-secondary/50 active:text-danger"
                title="추가운동 삭제"
              >
                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round">
                  <line x1="18" y1="6" x2="6" y2="18" />
                  <line x1="6" y1="6" x2="18" y2="18" />
                </svg>
              </button>
            )}
          </div>
        )}
      </div>

      {/* Render by groups */}
      {templateGroups.map((group, groupIdx) => {
        const gAnchor = group.anchorId
        const gResultOpen = !!resultOpen[gAnchor]
        const gMemoOpen = !!memoOpen[gAnchor]
        const gHasEmom = group.hasEmom
        const gMode = resultMode[gAnchor] || 'weight'
        const gMemo = sectionMemo[gAnchor] || ''

        return (
          <div key={gAnchor}>
            {/* Separator between groups — with result/memo buttons on the right */}
            {groupIdx > 0 && group.separatorData && (
              <>
                {(group.separatorData.restNote || group.separatorData.leadingRest) ? (
                  <div className="px-4 py-1.5 bg-background border-t border-border">
                    <p className="text-[10px] text-text-secondary italic text-center">
                      {(group.separatorData.restNote || group.separatorData.leadingRest)!.replace(/^\*\s*/, '')}
                    </p>
                  </div>
                ) : (
                  <div className="h-2 bg-background border-t border-border" />
                )}
                {group.separatorData.setInfo && (
                  <div className="pl-6 pr-4 py-2 bg-background border-t border-border flex items-center gap-2">
                    <p className="text-xs font-medium text-text-secondary">{group.separatorData.setInfo}</p>
                    <div className="ml-auto flex items-center gap-1">
                      <button
                        onClick={() => toggleResultPanel(gAnchor)}
                        className={`w-6 h-6 rounded border-2 flex items-center justify-center transition-colors ${
                          gResultOpen ? 'bg-accent border-accent text-white' : 'border-text-secondary/30 bg-surface'
                        }`}
                      >
                        <svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5">
                          <line x1="12" y1="5" x2="12" y2="19" />
                          <line x1="5" y1="12" x2="19" y2="12" />
                        </svg>
                      </button>
                      <button
                        onClick={() => toggleMemoPanel(gAnchor)}
                        className={`w-6 h-6 rounded border-2 flex items-center justify-center transition-colors ${
                          gMemoOpen ? 'bg-accent border-accent text-white' : 'border-text-secondary/30 bg-surface'
                        }`}
                      >
                        <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round">
                          <line x1="4" y1="7" x2="20" y2="7" />
                          <line x1="4" y1="12" x2="20" y2="12" />
                          <line x1="4" y1="17" x2="14" y2="17" />
                        </svg>
                      </button>
                    </div>
                  </div>
                )}
                {!group.separatorData.setInfo && (
                  <div className="px-4 py-1.5 bg-background border-t border-border flex items-center justify-end gap-1">
                    <button
                      onClick={() => toggleResultPanel(gAnchor)}
                      className={`w-6 h-6 rounded border-2 flex items-center justify-center transition-colors ${
                        gResultOpen ? 'bg-accent border-accent text-white' : 'border-text-secondary/30 bg-surface'
                      }`}
                    >
                      <svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5">
                        <line x1="12" y1="5" x2="12" y2="19" />
                        <line x1="5" y1="12" x2="19" y2="12" />
                      </svg>
                    </button>
                    <button
                      onClick={() => toggleMemoPanel(gAnchor)}
                      className={`w-6 h-6 rounded border-2 flex items-center justify-center transition-colors ${
                        gMemoOpen ? 'bg-accent border-accent text-white' : 'border-text-secondary/30 bg-surface'
                      }`}
                    >
                      <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round">
                        <line x1="4" y1="7" x2="20" y2="7" />
                        <line x1="4" y1="12" x2="20" y2="12" />
                        <line x1="4" y1="17" x2="14" y2="17" />
                      </svg>
                    </button>
                  </div>
                )}
              </>
            )}
            {groupIdx > 0 && !group.separatorData && (
              <div className="px-4 py-1.5 bg-background border-t border-border flex items-center justify-end gap-1">
                <button
                  onClick={() => toggleResultPanel(gAnchor)}
                  className={`w-6 h-6 rounded border-2 flex items-center justify-center transition-colors ${
                    gResultOpen ? 'bg-accent border-accent text-white' : 'border-text-secondary/30 bg-surface'
                  }`}
                >
                  <svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5">
                    <line x1="12" y1="5" x2="12" y2="19" />
                    <line x1="5" y1="12" x2="19" y2="12" />
                  </svg>
                </button>
                <button
                  onClick={() => toggleMemoPanel(gAnchor)}
                  className={`w-6 h-6 rounded border-2 flex items-center justify-center transition-colors ${
                    gMemoOpen ? 'bg-accent border-accent text-white' : 'border-text-secondary/30 bg-surface'
                  }`}
                >
                  <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round">
                    <line x1="4" y1="7" x2="20" y2="7" />
                    <line x1="4" y1="12" x2="20" y2="12" />
                    <line x1="4" y1="17" x2="14" y2="17" />
                  </svg>
                </button>
              </div>
            )}

            {/* Templates in this group */}
            {group.templates.map((template, idx) => {
              const log = getLog(template.id)
              const completed = log?.completed ?? false
              const parsed = parsedDescriptions.get(template.id)!
              const weight = getWeight(template.id)
              const unit = getUnit(template.id)

              const titleIsSection = isSectionTitle(template.title)
              const leadingRest = isSeparatorNote(parsed)
                ? parsed.orderedLines[0].text : null

              return (
                <div key={template.id}>
                  {idx > 0 && <div className="border-t border-border" />}

                  {titleIsSection ? (
                    /* Section-level title (AMRAP, For Time, etc.) — render lines in order */
                    <div>
                      {(() => {
                        let lines = [...parsed.orderedLines]
                        if (leadingRest) lines = lines.filter(l => l.text !== leadingRest)
                        // Group: each exercise + following notes together
                        const groups: { exercise?: { text: string; idx: number }; notes: string[]; subheader?: string }[] = []
                        let exIdx = 0
                        for (const line of lines) {
                          if (line.type === 'exercise') {
                            groups.push({ exercise: { text: line.text, idx: exIdx++ }, notes: [] })
                          } else if (line.type === 'subheader') {
                            groups.push({ notes: [], subheader: line.text })
                          } else {
                            // Attach note to previous exercise group if exists
                            const last = groups[groups.length - 1]
                            if (last && last.exercise) {
                              last.notes.push(line.text)
                            } else {
                              groups.push({ notes: [line.text] })
                            }
                          }
                        }
                        return groups.map((g, i) => {
                          if (g.subheader) {
                            return (
                              <div key={i} className="pl-6 pr-4 py-2 bg-background border-t border-border">
                                <p className="text-xs font-medium text-text-secondary">{g.subheader}</p>
                              </div>
                            )
                          }
                          if (g.exercise) {
                            const curIdx = g.exercise.idx
                            const exKey = `${template.id}_${curIdx}`
                            const exWeight = getExWeight(template.id, curIdx)
                            const exUnit = getUnit(exKey)
                            const exOpen = !!weightOpen[exKey]
                            return (
                              <div key={i} className={`pl-6 pr-4 py-2 ${curIdx > 0 ? 'border-t border-border' : ''}`}>
                                <div className="flex items-center gap-2">
                                  <p
                                    className={`flex-1 min-w-0 text-sm select-none ${completed ? 'line-through opacity-50' : ''}`}
                                    onTouchStart={() => handleExerciseTouchStart(g.exercise!.text)}
                                    onTouchEnd={handleExerciseTouchEnd}
                                    onTouchMove={handleExerciseTouchEnd}
                                    onContextMenu={(e) => e.preventDefault()}
                                  >{g.exercise.text}</p>
                                  <WeightButton
                                    weightKey={exKey}
                                    isOpen={exOpen}
                                    onOpen={() => setWeightOpen(prev => ({ ...prev, [exKey]: true }))}
                                    onClose={() => {
                                      setWeightOpen(prev => ({ ...prev, [exKey]: false }))
                                      setExWeight(template.id, template.section, curIdx, null)
                                    }}
                                    weight={exWeight}
                                    unit={exUnit}
                                    onAdjust={(delta) => adjustExWeight(template.id, template.section, curIdx, delta)}
                                    onSet={(v) => setExWeight(template.id, template.section, curIdx, v)}
                                    onToggleUnit={() => toggleUnit(template.id, template.section, curIdx)}
                                  />
                                </div>
                                {g.notes.length > 0 && (
                                  <div className={`mt-0.5 ${completed ? 'opacity-50' : ''}`}>
                                    {g.notes.map((n, ni) => (
                                      <p key={ni} className="text-[10px] text-text-secondary italic leading-tight">{n}</p>
                                    ))}
                                  </div>
                                )}
                              </div>
                            )
                          }
                          // Orphan notes (no preceding exercise)
                          return (
                            <div key={i} className={`pl-6 pr-4 pb-1 ${completed ? 'opacity-50' : ''}`}>
                              {g.notes.map((n, ni) => (
                                <p key={ni} className="text-[10px] text-text-secondary italic leading-tight">{n}</p>
                              ))}
                            </div>
                          )
                        })
                      })()}
                    </div>
                  ) : template.title ? (
                    /* Template with title — title is exercise, description is detail text */
                    <div>
                      <div className="pl-6 pr-4 py-2 flex items-center gap-2">
                        <p
                          className={`flex-1 min-w-0 text-sm select-none ${completed ? 'line-through opacity-50' : ''}`}
                          onTouchStart={() => handleExerciseTouchStart(template.title!)}
                          onTouchEnd={handleExerciseTouchEnd}
                          onTouchMove={handleExerciseTouchEnd}
                          onContextMenu={(e) => e.preventDefault()}
                        >{template.title}</p>
                        <WeightButton
                          weightKey={template.id}
                          isOpen={!!weightOpen[template.id]}
                          onOpen={() => setWeightOpen(prev => ({ ...prev, [template.id]: true }))}
                          onClose={() => {
                            setWeightOpen(prev => ({ ...prev, [template.id]: false }))
                            setWeight(template.id, template.section, null)
                          }}
                          weight={weight}
                          unit={unit}
                          onAdjust={(delta) => adjustWeight(template.id, template.section, delta)}
                          onSet={(v) => setWeight(template.id, template.section, v)}
                          onToggleUnit={() => toggleUnit(template.id, template.section)}
                        />
                      </div>
                      {(() => {
                        const lines = [...parsed.orderedLines]
                        if (lines.length === 0) return null
                        return (
                          <div className={`pl-6 pr-4 pb-2 space-y-0.5 ${completed ? 'opacity-50' : ''}`}>
                            {lines.map((line, i) => (
                              line.type === 'exercise'
                                ? <p key={i} className="text-xs text-foreground/60">{line.text}</p>
                                : <p key={i} className="text-[10px] text-text-secondary italic">{line.text}</p>
                            ))}
                          </div>
                        )
                      })()}
                    </div>
                  ) : (
                    /* No title — render lines in order, exercises get weight buttons, notes stay inline */
                    <div>
                      {(() => {
                        let lines = [...parsed.orderedLines]
                        if (leadingRest) lines = lines.filter(l => l.text !== leadingRest)
                        if (lines.length === 0 && parsed.setInfo) {
                          return (
                            <div className="pl-6 pr-4 py-2">
                              <p className={`text-sm ${completed ? 'line-through opacity-50' : ''}`}>{parsed.setInfo}</p>
                            </div>
                          )
                        }
                        // Group: each exercise + following notes together
                        const groups: { exercise?: { text: string; idx: number }; notes: string[]; subheader?: string }[] = []
                        let exIdx = 0
                        for (const line of lines) {
                          if (line.type === 'exercise') {
                            groups.push({ exercise: { text: line.text, idx: exIdx++ }, notes: [] })
                          } else if (line.type === 'subheader') {
                            groups.push({ notes: [], subheader: line.text })
                          } else {
                            const last = groups[groups.length - 1]
                            if (last && last.exercise) {
                              last.notes.push(line.text)
                            } else {
                              groups.push({ notes: [line.text] })
                            }
                          }
                        }
                        return groups.map((g, i) => {
                          if (g.subheader) {
                            return (
                              <div key={i} className="pl-6 pr-4 py-2 bg-background border-t border-border">
                                <p className="text-xs font-medium text-text-secondary">{g.subheader}</p>
                              </div>
                            )
                          }
                          if (g.exercise) {
                            const curIdx = g.exercise.idx
                            const exKey = `${template.id}_${curIdx}`
                            const exWeight = getExWeight(template.id, curIdx)
                            const exUnit = getUnit(exKey)
                            const exOpen = !!weightOpen[exKey]
                            return (
                              <div key={i} className={`pl-6 pr-4 py-2 ${curIdx > 0 ? 'border-t border-border' : ''}`}>
                                <div className="flex items-center gap-2">
                                  <p
                                    className={`flex-1 min-w-0 text-sm select-none ${completed ? 'line-through opacity-50' : ''}`}
                                    onTouchStart={() => handleExerciseTouchStart(g.exercise!.text)}
                                    onTouchEnd={handleExerciseTouchEnd}
                                    onTouchMove={handleExerciseTouchEnd}
                                    onContextMenu={(e) => e.preventDefault()}
                                  >{g.exercise.text}</p>
                                  <WeightButton
                                    weightKey={exKey}
                                    isOpen={exOpen}
                                    onOpen={() => setWeightOpen(prev => ({ ...prev, [exKey]: true }))}
                                    onClose={() => {
                                      setWeightOpen(prev => ({ ...prev, [exKey]: false }))
                                      setExWeight(template.id, template.section, curIdx, null)
                                    }}
                                    weight={exWeight}
                                    unit={exUnit}
                                    onAdjust={(delta) => adjustExWeight(template.id, template.section, curIdx, delta)}
                                    onSet={(v) => setExWeight(template.id, template.section, curIdx, v)}
                                    onToggleUnit={() => toggleUnit(template.id, template.section, curIdx)}
                                  />
                                </div>
                                {g.notes.length > 0 && (
                                  <div className={`mt-0.5 ${completed ? 'opacity-50' : ''}`}>
                                    {g.notes.map((n, ni) => (
                                      <p key={ni} className="text-[10px] text-text-secondary italic leading-tight">{n}</p>
                                    ))}
                                  </div>
                                )}
                              </div>
                            )
                          }
                          return (
                            <div key={i} className={`pl-6 pr-4 pb-1 ${completed ? 'opacity-50' : ''}`}>
                              {g.notes.map((n, ni) => (
                                <p key={ni} className="text-[10px] text-text-secondary italic leading-tight">{n}</p>
                              ))}
                            </div>
                          )
                        })
                      })()}
                    </div>
                  )}
                </div>
              )
            })}

            {/* Per-group result panel */}
            {gResultOpen && (
              <div className="px-4 py-2 border-t border-border">
                {gHasEmom ? (
                  <EmomBuilder
                    data={getEmomDataFor(gAnchor)}
                    onChange={(data) => handleEmomChangeFor(gAnchor, data)}
                  />
                ) : (
                  <div className="space-y-2">
                      <div className="flex items-center gap-3 justify-end">
                        {([['weight', 'WT'], ['rounds', 'Rounds'], ['reps', 'Reps'], ['cal', 'Cal'], ['time', 'Time']] as const).map(([val, label]) => (
                          <button
                            key={val}
                            onClick={() => {
                              setResultMode(prev => ({ ...prev, [gAnchor]: val as InputMode }))
                              // Persist mode switch so it restores correctly
                              const existing = getLog(gAnchor)
                              const detail = { ...parseDetail(existing?.sets_detail), result_type: val }
                              setLocalLogs(prev => ({
                                ...prev,
                                [gAnchor]: { ...(prev[gAnchor] || {} as WorkoutLog), sets_detail: detail }
                              }))
                              debouncedSave(gAnchor, section, { sets_detail: detail as unknown })
                            }}
                            className={`text-[11px] font-semibold transition-colors ${
                              gMode === val ? 'text-accent' : 'text-text-secondary/30'
                            }`}
                          >
                            {label}
                          </button>
                        ))}
                      </div>
                      {gMode === 'weight' ? (
                        <WeightSetsInput
                          data={getWeightSetsDataFor(gAnchor)}
                          onChange={(data) => handleWeightSetsChangeFor(gAnchor, data)}
                        />
                      ) : (
                        <ResultInput
                          data={getResultDataFor(gAnchor)}
                          onChange={(data) => handleResultChangeFor(gAnchor, data)}
                        />
                      )}
                  </div>
                )}
              </div>
            )}

            {/* Per-group memo panel */}
            {gMemoOpen && (
              <div className="px-4 py-2 border-t border-border">
                {(() => {
                  const gSketch = (parseDetail(getLog(gAnchor)?.sets_detail).sketch as (Stroke | number[])[]) ?? []
                  const gSketchOpen = sketchOpen[gAnchor] ?? gSketch.length > 0
                  return (
                    <>
                      <div className="relative">
                        <input
                          type="text"
                          value={gMemo}
                          onChange={e => handleMemoChangeFor(gAnchor, e.target.value)}
                          placeholder="메모"
                          className="w-full pl-2 pr-8 py-1 text-xs rounded border border-border bg-background text-foreground placeholder:text-text-secondary/40 focus:outline-none focus:border-accent"
                        />
                        <button
                          onClick={() => setSketchOpen(prev => ({ ...prev, [gAnchor]: !gSketchOpen }))}
                          aria-label="손글씨"
                          aria-expanded={gSketchOpen}
                          className={`absolute right-0 top-0 h-full w-8 flex items-center justify-center ${
                            gSketchOpen ? 'text-accent' : 'text-text-secondary/50'
                          }`}
                        >
                          <PenLine size={14} />
                          {/* 접혀 있어도 그려둔 게 있다는 걸 알려준다 — 숨은 상태를 만들지 않는다. */}
                          {!gSketchOpen && gSketch.length > 0 && (
                            <span className="absolute top-1 right-1.5 w-1.5 h-1.5 rounded-full bg-accent" />
                          )}
                        </button>
                      </div>
                      {gSketchOpen && (
                        <div className="mt-2">
                          <MemoSketch
                            id={gAnchor}
                            value={gSketch}
                            onChange={strokes => handleSketchChangeFor(gAnchor, strokes)}
                          />
                        </div>
                      )}
                    </>
                  )
                })()}
              </div>
            )}
          </div>
        )
      })}
      {/* Copy menu popover */}
      {copyMenuOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center" onClick={() => setCopyMenuOpen(false)}>
          <div className="absolute inset-0 bg-black/40" />
          <div className="relative w-[280px] bg-surface rounded-2xl p-5 shadow-lg" onClick={e => e.stopPropagation()}>
            <h3 className="text-sm font-bold text-center mb-4">운동 복사</h3>
            <div className="space-y-2">
              <button
                onClick={() => {
                  navigator.clipboard.writeText(toPasteSafe(buildCopyText()))
                  setCopyMenuOpen(false)
                  showToast('복사됨')
                }}
                className="w-full py-2.5 rounded-lg border border-border bg-background text-foreground font-medium"
              >
                내용 복사
              </button>
              {onDuplicateToDate && (
                <button
                  onClick={async () => {
                    setCopyMenuOpen(false)
                    try {
                      await onDuplicateToDate(templates)
                      showToast('이 날짜에 추가됨')
                    } catch {
                      showToast('복제 실패')
                    }
                  }}
                  className="w-full py-2.5 rounded-lg bg-accent text-white font-medium"
                >
                  이 날짜에 복제
                </button>
              )}
            </div>
          </div>
        </div>
      )}
      {/* Toast */}
      {toastMsg && (
        <div className="absolute inset-0 flex items-center justify-center pointer-events-none">
          <span className="bg-foreground/80 text-white text-xs px-3 py-1.5 rounded-full">{toastMsg}</span>
        </div>
      )}
      {/* Exercise search modal */}
      <ExerciseSearchModal
        exerciseName={searchExercise}
        onClose={() => setSearchExercise(null)}
      />
    </div>
  )
}

function logsEqual(a: WorkoutLog[], b: WorkoutLog[]): boolean {
  if (a.length !== b.length) return false
  for (let i = 0; i < a.length; i++) {
    if (a[i].id !== b[i].id || a[i].completed !== b[i].completed) return false
  }
  return true
}

const WorkoutSection = memo(WorkoutSectionInner, (prev, next) => {
  return (
    prev.section === next.section &&
    prev.displayName === next.displayName &&
    prev.date === next.date &&
    !!prev.onDelete === !!next.onDelete &&
    !!prev.onDuplicateToDate === !!next.onDuplicateToDate &&
    prev.templates.length === next.templates.length &&
    prev.templates.every((t, i) => t.id === next.templates[i].id) &&
    logsEqual(prev.logs, next.logs)
  )
})

export default WorkoutSection
