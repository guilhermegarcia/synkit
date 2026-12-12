#import "/lib.typ": *

// With sub-examples, `judgments` must be an array
#assert-panic(() => eg(judgments: "*")[
  - a
  - b
])

// Valid shapes compile
#eg(judgments: ("*", "?"))[
  - a
  - b
]
#eg(judgments: "*")[a]
#eg(judgments: ("*",))[a]
#eg(judgments: none)[a]

// Negative spacing is rejected
#assert-panic(() => eg(indent: -1em)[a])
#assert-panic(() => eg(num-width: -2pt)[a])
#assert-panic(() => eg(num-gap: -0.5em)[a])
#assert-panic(() => eg(label-width: -1em)[
  - a
  - b
])
#assert-panic(() => eg(row-gap: -0.2em)[
  - a
  - b
])
#assert-panic(() => eg(indent: -5%)[a])

#assert-panic(() => eg(judgment-width: -1em)[a])

// Zero, positive, mixed-positive and ratio values compile
#eg(indent: 0pt, num-gap: 0em, row-gap: 0em)[
  - a
  - b
]
#eg(indent: 1em - 2pt, num-width: 3em + 1pt)[a]
#eg(indent: 5%)[a]
#eg(indent: 5% + 1em)[a]

// number-dy never did anything and was removed in 0.3.1
#assert-panic(() => eg(number-dy: 1em)[a])
