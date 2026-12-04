#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Judgment column: words below the first line stay aligned
#gloss(judgments: "*")[
  - eu gosta de maçã
  - I like-{3sg.prs} of apple
  - 'I likes apples.'
] <s>

#gloss(judgments: [#super[?]])[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
]

// Sub-glosses: one entry per sub-gloss; the unjudged one stays aligned
#gloss(per: 3, judgments: ("", "*"), labels: (<ja>, <jb>))[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - elle aime le pommes
  - she like.{3sg.prs} the.{sg} apple.{pl}
  - 'She likes apples.'
] <m>

// With a title and an escaped line
#gloss(title: [Judged, with title], judgments: "??", escape: (0,))[
  - Eu gosto de maçã (original orthography)
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
]

See @s, @m, @ja and @jb.
