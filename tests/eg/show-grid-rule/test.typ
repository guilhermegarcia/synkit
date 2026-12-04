#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// A document-level rule that pads every grid (as in the synkit manual).
// Judgments must stay on the number's line: no nested grids inside eg().
#show grid: it => {
  v(1em)
  it
  v(1em)
}

#eg(judgments: "*")[Him saw Mary.]

#eg(title: [Titled, judged], judgments: "??")[What did you wonder who bought?]

#eg(judgments: ("", "*"))[
  - Mary saw him.
  - Mary saw he.
]
