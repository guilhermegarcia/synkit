#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// With a fixed judgment-width, words start at the same point in every gloss,
// judged or not (compare with gloss/judgments).
#let gl = gloss.with(judgment-width: 1em)

#gl[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
]

#gl(judgments: "*")[
  - eu gosta de maçã
  - I like-{3sg.prs} of apple
  - 'I likes apples.'
]

#gl(judgments: "??")[
  - eu gosto de a maçã
  - I like-{1sg.prs} of the apple
  - 'I like the apple.'
]

#gl(per: 3, judgments: ("", "*"))[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - eu gosta de maçã
  - I like-{3sg.prs} of apple
  - 'I likes apples.'
]

// A mark wider than judgment-width widens only its own gloss
#gl(judgments: "???*")[
  - eu gosta de maçã
  - I like-{3sg.prs} of apple
  - 'I likes apples.'
]
