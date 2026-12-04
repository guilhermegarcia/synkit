#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Default inset (1.2em): space around the tree, so the letter sits above the root
#eg[
  - #tree("[S [NP Mary] [VP [V saw] [NP John]]]")
  - Mary saw John.
]

// inset: 0pt inside #eg(): the letter lines up with the root label
#eg(judgments: ("", "*"))[
  - #tree("[S [NP Mary] [VP [V saw] [NP John]]]", inset: 0pt)
  - Saw Mary John.
]

// garden() takes the same argument
#garden(
  (input: "[NP [D the] [N cat]]"),
  (input: "[NP [D le] [N chat]]"),
  inset: 0pt,
)
