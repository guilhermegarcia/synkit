#import "/lib.typ": *
#set page(width: auto, height: auto, margin: 1em)
#show: eg-rules

// On an auto-width page there is no "rest of the line": the last word column
// must stay auto, or the last words are cut off (as in the gallery's tree_6).
#gloss(spacing: 1.2em)[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
]

#gloss(per: 3, judgments: ("", "*"), title: [Inside an auto-width page])[
  - eu gosto de maçã
  - I like-{1sg.prs} of apple
  - 'I like apples.'
  - eu gosta de maçã
  - I like-{3sg.prs} of apple
  - 'I likes apples.'
]
