#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Tighter and looser word columns
#gloss(word-gap: 0.3em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
]

#gloss(word-gap: 1.5em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
]

// Escaped lines still span all word columns
#gloss(word-gap: 1.5em, escape: (0,))[
  - Eu gosto de maçã (original orthography)
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
]
