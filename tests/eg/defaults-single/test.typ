#import "/lib.typ": *
#set page(width: 12cm, height: auto, margin: 1em)
#show: eg-rules

#eg[Who do you think ate the chocolate?] <single>

#eg[#move(
  "[CP Who do you think [(CP)[TP<who>ate the chocolate?]]]",
  arrows: ((from: "who2", to: "who1"),),
)]

See @single.
