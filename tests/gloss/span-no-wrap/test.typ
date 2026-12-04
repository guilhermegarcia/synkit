#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Spanning cells (title, escaped line, free translation) get the full width
// after the words: the last word column is 1fr, so they wrap only at the
// edge of the page, never because the words above them are narrower.
// (In the long scenario document, the escaped line used to wrap after
// "(original" when the word columns were all `auto`.)
#block(inset: (left: 1em))[
  #gloss(title: [Judged, with title], judgments: "??", escape: (0,))[
    - Eu gosto de maçã (original orthography)
    - eu gosto de maçã
    - I like-{1sg.prs} of apple
    - 'I like apples, and this free translation is longer than the words.'
  ]
]
