#import "/lib.typ": *

// With sub-glosses, `judgments` must be an array
#assert-panic(() => gloss(per: 3, judgments: "*")[
  - a b
  - A B
  - 'ab'
  - c d
  - C D
  - 'cd'
])

// Negative spacing is rejected
#assert-panic(() => gloss(indent: -1em)[
  - a b
  - A B
  - 'ab'
])
#assert-panic(() => gloss(num-width: -2pt)[
  - a b
  - A B
  - 'ab'
])
#assert-panic(() => gloss(num-gap: -0.5em)[
  - a b
  - A B
  - 'ab'
])
#assert-panic(() => gloss(word-gap: -0.2em)[
  - a b
  - A B
  - 'ab'
])
#assert-panic(() => gloss(spacing: -0.2em)[
  - a b
  - A B
  - 'ab'
])
#assert-panic(() => gloss(per: 3, label-width: -1em)[
  - a b
  - A B
  - 'ab'
  - c d
  - C D
  - 'cd'
])
#assert-panic(() => gloss(per: 3, row-gap: -1em)[
  - a b
  - A B
  - 'ab'
  - c d
  - C D
  - 'cd'
])

#assert-panic(() => gloss(judgment-width: -1em)[
  - a b
  - A B
  - 'ab'
])

// Valid shapes compile
#gloss(judgments: "*")[
  - a b
  - A B
  - 'ab'
]
#gloss(judgments: ("*",))[
  - a b
  - A B
  - 'ab'
]
#gloss(per: 3, judgments: ("*",), word-gap: 0em, row-gap: auto)[
  - a b
  - A B
  - 'ab'
  - c d
  - C D
  - 'cd'
]
