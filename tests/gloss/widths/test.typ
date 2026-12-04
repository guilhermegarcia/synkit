#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// num-width / num-gap / label-width
#gloss(num-width: 3em, num-gap: 0em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
]

#gloss(per: 3, num-width: 1.5em, num-gap: 0.5em, label-width: 1.5em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - elle aime les pommes
  - she like.{3sg.prs} the.{pl} apple.{pl}
  - 'She likes apples.'
]

#gloss(per: 3, label-width: 3em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - elle aime les pommes
  - she like.{3sg.prs} the.{pl} apple.{pl}
  - 'She likes apples.'
]
