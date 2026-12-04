#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Every option at once
#set text(size: 10pt)
#gloss(
  per: 3,
  indent: 1em,
  num-width: 2.5em,
  label-width: 1.5em,
  word-gap: 0.5em,
  spacing: 0.5em,
  row-gap: 1em,
  judgments: ("", "*"),
  title: [Portuguese and French],
)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - elle aime le pommes
  - she like.{3sg.prs} the.{sg} apple.{pl}
  - 'She likes apples.'
]
