#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// With a fixed judgment-width, text starts at the same point in every
// example, judged or not (compare with eg/judgments-list, where it moves).
#let ex = eg.with(judgment-width: 1em)

#ex[
  - Who do you think saw Mary?
  - Mary saw him.
]

#ex(judgments: ("", "*"))[
  - Who do you think saw Mary?
  - Mary saw he.
]

#ex(judgments: ("", "??"))[
  - Who do you think saw Mary?
  - What did you wonder who bought?
]

#ex[A single example without a judgment.]

#ex(judgments: "*")[Him saw Mary.]

#ex(title: [Titled], judgments: "?")[Who did you wonder whether left?]

// A mark wider than judgment-width widens only its own example
#ex(judgments: ("", "???*"))[
  - Wider than 1em.
  - Still no overlap.
]
