#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Judgment column: right-aligned, sentences stay aligned
#eg(judgments: ("", "*", "??", "#", none, "%"), labels: (<a>, <b>, <c>, <d>, <e>, <f>))[
  - Who do you think saw Mary?
  - Who do you think that saw Mary?
  - What did you wonder who bought?
  - Colourless green ideas sleep furiously.
  - No judgment (none).
  - A sub-example with a percentage sign.
] <j>

// Fewer judgments than items: the rest get no mark
#eg(judgments: ("*",))[
  - Him saw Mary.
  - He saw Mary.
]

// All empty: no judgment column at all (same as default)
#eg(judgments: ("", ""))[
  - He saw Mary.
  - She saw John.
]

See @j, @b and @f.
