#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Default (protect: true): the sentence stays on the line, arrows get their own space
Before #move("[CP Who [TP<who>left]]", arrows: ((from: "who2", to: "who1"),)) after. \
This line clears the arrow.

// protect: false: arrows take no space and overlap what follows
Before #move("[CP Who [TP<who>left]]", arrows: ((from: "who2", to: "who1"),), protect: false) after. \
This line overlaps the arrow.

// Two arrows reserve more depth than one
#move(
  "[CP What did you think [(CP)[TP<who>said <what>]]]",
  arrows: ((from: "what2", to: "what1"), (from: "who1", to: "what1")),
) \
This line clears both arrows.

// Inside #eg(): number and letter stay on the sentence's line
#eg[
  - #move("[CP Who do you think [(CP)[TP<who>saw Mary]]]", arrows: ((from: "who2", to: "who1"),))
  - Second.
]
#eg[Next example.]
