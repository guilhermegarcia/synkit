#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// num-width / num-gap / label-width, in list, single and title modes
#eg(num-width: 3em, label-width: 1.5em)[
  - Wide number column, narrow letter column.
  - Second line.
]

#eg(num-width: 1.5em, num-gap: 0.5em, label-width: 3em)[
  - Narrow number column plus a gap, wide letter column.
  - Second line.
]

#eg(num-gap: 2em)[Single item with a 2em gap after the number.]

#eg(num-width: 3em, num-gap: 0em)[Single item in a 3em number column.]

#eg(title: [Title with wider number column], num-width: 3em, label-width: 1.5em)[
  - First.
  - Second.
]
