#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Number, letter and judgment sit on the FIRST line of a wrapped item
#eg[A single example long enough to wrap onto a second line, so the number must stay on the first.]

#eg(judgments: ("*", ""))[
  - A first sub-example long enough to wrap onto a second line, with a judgment and the number.
  - Short.
]

#eg(title: [Titled])[
  - Short.
  - A sub-example under a title, long enough to wrap onto a second line here.
]

// A full tree: number and letters align with its top
#eg[
  - #tree("[S [NP Mary] [VP [V saw] [NP John]]]")
  - Mary saw John.
]
