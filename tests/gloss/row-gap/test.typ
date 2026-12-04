#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Space between sub-glosses, independent of spacing (line gap)
#gloss(per: 3, row-gap: 0.4em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - elle aime les pommes
  - she like.{3sg.prs} the.{pl} apple.{pl}
  - 'She likes apples.'
]

#gloss(per: 3, spacing: 0.4em, row-gap: 2em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - elle aime les pommes
  - she like.{3sg.prs} the.{pl} apple.{pl}
  - 'She likes apples.'
]
