#import "/lib.typ": *
#import "/eg.typ": eg-num-label, subex-label
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

#eg()[
  #table(
    columns: 3,
    stroke: none,
    align: (left + bottom, left + bottom, left + top),
    [#eg-num-label()], [#subex-label()<la>], [sentence a],
    [],                    [#subex-label()<lb>], [sentence b],
  )
]

See @la and @lb.
