#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Tight and loose spacing between sub-examples, independent of par leading
#set par(leading: 1.2em)
#eg(row-gap: 0.4em)[
  - Who do you think saw Mary?
  - Mary was seen by someone.
]

#eg(row-gap: 2em)[
  - Who do you think saw Mary?
  - Mary was seen by someone.
]

// row-gap also sets the space between a title and the body
#eg(title: [Tight title gap], row-gap: 0.3em)[Who did you see?]

#eg(title: [Loose title gap], row-gap: 1.5em)[
  - Who did you see?
  - What did you buy?
]
