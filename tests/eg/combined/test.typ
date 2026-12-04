#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// Every option at once, with a tree in one sub-example
#set text(size: 10pt)
#eg(
  indent: 1em,
  num-width: 2.5em,
  label-width: 1.5em,
  row-gap: 0.6em,
  judgments: ("", "*"),
  labels: (<ca>, <cb>),
)[
  - #move(
      "[CP Who do you think [(CP)[TP<who>saw Mary]]]",
      arrows: ((from: "who2", to: "who1", dash: "solid", color: black),),
      protect: true,
    )
  - Who do you think that saw Mary?
] <comb>

See @comb, @ca and @cb.
