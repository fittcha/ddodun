// 붙여넣는 앱(카톡·슬랙 등)이 ~a~ 를 취소선으로 바꾸므로, 복사할 때만 ~ 를 ∼(U+223C)로 바꾼다.
export const toPasteSafe = (s: string) => s.replace(/~/g, '∼')
