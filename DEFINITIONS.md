# Definitions — Ahmed–Schaal family (4,9)

Prepared with AI assistance. Date: 2026-12-23. No prior claim found
as of 2026-12-23; priority uncertain, no novelty or "first" claim.

- L(k): x1 + … + x_{k−1} = x_k, positive integers, repetition allowed.
- S(3;s,t,u): least N such that every 3-colouring of [1,N] contains a
  colour-1 L(s), colour-2 L(t), or colour-3 L(u) solution, colours
  labelled. Here (s,t) = (4,9), u ≥ 9, M = st−t−1 = 26.
- Claim: S(3;4,9,u) = 26u−1 for all u ≥ 9. Cells with u < 9 are a
  different labelled problem and are not claimed.
- Encoding design source: jerryj6/book-ramsey-schur symbolic design,
  read directly; no code copied. Pruning is exact reachability
  pruning, proved in PRUNING_AUDIT.md.
