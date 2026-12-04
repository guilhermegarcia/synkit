#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// A str or content judgment on single-item and titled examples
#eg(judgments: "*")[Him saw Mary.] <s>

#eg(judgments: [#super[?]])[Who did you wonder whether saw Mary?]

#eg(judgments: "*")[#move(
  "[CP Who do you think [(CP) that [TP<who>ate the chocolate?]]]",
  arrows: ((from: "who2", to: "who1"),),
  protect: true,
)]

#eg(title: [Titled, judged], judgments: "??")[What did you wonder who bought?]

#eg(title: [Titled, sub-examples], judgments: ("", "*"))[
  - Who left?
  - Who did leave?
]

See @s.
