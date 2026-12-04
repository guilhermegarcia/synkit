#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

// indent shifts the whole example; references still work
#eg(indent: 2em)[A single example, indented.] <s>

#eg(indent: 2em, labels: (<a>, <b>))[
  - First sub-example.
  - Second sub-example.
] <l>

#eg(indent: 2em, title: [A titled example])[Body of the titled example.]

See @s, @l, @a and @b.
