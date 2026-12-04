#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// indent shifts the whole gloss; references still work
#gloss(indent: 2em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
] <a>

#gloss(indent: 2em, per: 3, labels: (<ia>, <ib>))[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - elle aime les pommes
  - she like.{3sg.prs} the.{pl} apple.{pl}
  - 'She likes apples.'
] <b>

See @a, @b, @ia and @ib.
