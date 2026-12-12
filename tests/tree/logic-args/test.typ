#import "/lib.typ": *

// ── Brackets ─────────────────────────────────────────────────────────────────
// Missing "]" used to fail with "array index out of bounds"
#assert-panic(() => tree("[S [NP a] [VP b]"))
#assert-panic(() => tree("[S [NP [N a]] [VP b]"))
// Extra "]" and text after the root used to pass silently
#assert-panic(() => tree("[S [NP a] [VP b]]]"))
#assert-panic(() => tree("[S [NP a]] [VP b]"))
#assert-panic(() => tree(""))
#assert-panic(() => garden((input: "[S [A] [B]"),))

// Spaces still don't matter
#tree("[NP[Det][N]]")
#tree("[NP [Det ] [N] ]")
#tree("[]")

// ── References ───────────────────────────────────────────────────────────────
// A name that is not in the tree used to draw nothing, with no error
#let t = "[S [NP a] [VP [V b] [DP c]]]"
#assert-panic(() => tree(t, arrows: ((from: "XP1", to: "VP1"),)))
#assert-panic(() => tree(t, arrows: ("np1", "VP1"))) // case-sensitive
#assert-panic(() => tree(t, color: (("NP9", red),)))
#assert-panic(() => tree(t, color: (("P1down", blue),))) // "-down", not "down"
#assert-panic(() => tree(t, color: (("S1", "XP1", blue),)))
#assert-panic(() => tree(t, highlight: "NP2"))
#assert-panic(() => tree(t, highlight: ("NP1", "VP2")))
#assert-panic(() => tree(t, dash-branches: (("S1", "N1"),)))
#assert-panic(() => tree(t, delinks: ("XP1",)))
#assert-panic(() => tree(t, index: (("CP1": "i"),)))
#assert-panic(() => tree(t, annotation: (("SP1", [x]),)))
#assert-panic(() => tree(t, append: (("NP2", "x"),)))
#assert-panic(() => tree(t, numbers: (("NP2", 1),)))
#assert-panic(() => tree(t, triangle: ("XP1",)))
#assert-panic(() => tree(t, drop-local: ("XP1", 1.2)))
#assert-panic(() => tree(t, spread-local: ((1, 1.2), ("XP1", 0.8))))
#assert-panic(() => tree(t, dominance: ((from: "DP1", to: "NP9"),)))
#assert-panic(() => garden(
  (input: "[S [A] [B]]"),
  (input: "[S [C] [D]]"),
  equivalence: (("A1-1", "C1-3"),),
))

// Every accepted reference form compiles: plain, -down, -top, up, degrees,
// traces, and garden's tree-index suffix
#tree(
  t,
  arrows: ((from: "DP1-top", to: "NP1-45"), (from: "V1", to: "NP1-down")),
  color: (("NP1-down", red), ("S1", "VP1", blue), ("V1", green)),
  highlight: ("NP1", "VP1-down"),
  index: (("NP1up": "i"), ("DP1": "j")),
  annotation: (("S1", [x]),),
  dash-branches: (("S1", "NP1"),),
  delinks: ("DP1-top",),
  drop-local: ((1, 1.2), ("VP1", 0.8)),
  spread-local: ("NP1", 1.2),
  triangle: ("DP1",),
  numbers: (("NP1", 1),),
  append: (("NP1", "x"),),
  dominance: ((from: "VP1", to: "NP1"),),
)
#tree("[CP [DP who] [C' [C did] [TP [DP you] [VP [V see] [DP *t*]]]]]", arrows: ((from: "t1", to: "DP1"),))
#garden(
  (input: "[S [A x] [B]]"),
  (input: "[S [C] [D y]]", direction: "up"),
  equivalence: (("A1-1", "C1-2"), ("A1-1-top", "D1-down-2"), (from: "S1-1", to: "S1-2")),
)

// ── index on a node label ────────────────────────────────────────────────────
// "NP1up" used to crash with "expected string, dictionary, or array, found
// none" when `font` was left at its default
#tree("[S [NP a] [VP b]]", index: (("NP1up": "i"),))
#tree("[S [NP a] [VP b]]", index: (("NP1up": "i"),), font: "New Computer Modern")
