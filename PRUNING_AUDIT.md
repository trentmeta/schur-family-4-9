# Independent audit — reduction + exact pruning, S(3;4,9,u)=26u−1 swing

Prepared with AI assistance. Nothing published, nobody contacted.
Priority UNCERTAIN; no priority claim is made or audited here.

Scope: `../PHASE0.md`, `../core-pruning.md`, `../encoder_pruned.c`,
`../../the (4,8)/(5,6) package of 2026-12-22/REDUCTION.md`,
`../../the (4,8)/(5,6) package of 2026-12-22/phase1/REDUCTION_AUDIT.md`
(the last re-derived where it bears on this swing, not trusted).
The 706 MB swing CNF was not loaded; only its header line was read.
No solver run on the swing instance was started by this audit.

## Verdict: SOUND (with documentation fixes; family claim still conditional)

1. **Reduction sound at the swing parameters.** If F(4,9,45,2) is UNSAT
   (with a checked proof, on the audited CNF), then there is no avoiding
   3-colouring of [1,26U−1] for any U ≥ 46, i.e. S(3;4,9,U) ≤ 26U−1 for
   U ≥ 46. Together with the lower bound (verified below) that gives
   equality S(3;4,9,U) = 26U−1 for all U ≥ 46. Equality for all u ≥ 9
   additionally needs the 37 finite cases u = 9..45, which are not part
   of the symbolic instance and were not audited here.
2. **Pruning is exact.** Pruned SAT ⇔ full SAT, by the extension argument
   (strengthened in §2 below) and by brute comparison on 279 small
   instances (§3). A pruned UNSAT therefore has exactly the force of a
   full UNSAT, and a pruned SAT is exactly as inconclusive as a full SAT.
3. **`encoder_pruned.c` matches the spec clause-by-clause** at the swing
   parameters and on every small case tested, including variable
   numbering and the header counts (§4). Independent recount of the
   swing instance agrees exactly: 34,039,450 pruned clauses.

Documentation fixes needed (none affects soundness):

- `core-pruning.md` states the unpruned total as 125,881,206 (TL;DR and
  §5 table). The correct total is **125,876,206** (PHASE0.md has it
  right); core-pruning is +5,000. All pruned counts are correct.
- `core-pruning.md` §5/§7 quotes 87,253 vars, which assumes compact
  renumbering of reachable P-vars. `encoder_pruned.c` deliberately keeps
  the full numbering: the swing CNF header is `p cnf 217580 34039450`,
  with 130,327 isolated unreachable P-vars. No clause/soundness effect,
  and PHASE0's RSS projection rests on a measured pruned run, but the
  certificate text must describe the numbering actually used.
- The tasking shorthand "F UNSAT ⇒ S = Mu−1 for u ≥ B+1" is
  instance-specific, not the general theorem: in general
  u0 = max(B+1, J+1, s, t, 4), and equality needs the lower bound
  (symbolic UNSAT alone is an upper bound). At (4,9,45,2), B+1 = 46
  dominates, so the shorthand happens to be correct here given §1's
  lower bound.
- Minor, in the predecessor file: `code/encoder.c`'s header comment
  misstates the E exclusion (`b>=-1` for non-control; the code correctly
  excludes `b>=0`, control `b>=-1`). `encoder_pruned.c`'s code is
  correct; do not copy that header line into a certificate.

## 1. Reduction at s=4, t=9, B=45, J=2

Arithmetic: M = st−t−1 = 36−9−1 = 26. Margin J(B−M) = 2·19 = 38;
viability threshold M−2 = 24; excess 14. u0 = max(46, 3, 4, 9, 4) = 46.
|E| = M(2B+1)−1 = 26·91−1 = 2,365. c ranges over 1..min(B,M) = 1..26.
All confirmed by independent recount (§4).

Semantic-assignment proof re-derived for these parameters. Fix U ≥ 46
and an avoiding colouring χ of [1,26U−1] (colour 1: no L(4), colour 2:
no L(9), colour 3: no L(U); L(k) = x1+…+x_{k−1} = xk, positive
integers, repetition allowed).

- Range: every e = (a,b) ∈ E has 1 ≤ e(U) ≤ 26U−1. Tight corners at
  U = 46: (1,−45) ↦ 1; (25,45) ↦ 1,195 = (26,−1) ↦ 26·46−1. The bound
  (M−1)U+B ≤ MU−1 is exactly U ≥ B+1 = 46, so u0 cannot be lowered for
  this B. Colliding expressions (e(U) = f(U), e ≠ f) get the same
  colour in the semantic assignment; exactly-one clauses hold. Collisions
  only weaken the relaxation, never unsound it.
- Colours 1,2: R_i[j][e] ⟺ e(U) is a sum of j colour-i values in range
  (j = 1..3 for colour 1, j = 1..8 for colour 2). Base, transition
  (coefficient-wise e+f, value e(U)+f(U)), and forbidding clauses hold;
  forbidding at j = k−1 exhibits a genuine L(k) solution. Transitions
  whose coefficient sum leaves E have no clause — a weakening only.
- Colour 3: P_c[j][x] ⟺ χ(c) = 3 AND x(U) = (U−1−j)c + (sum of j
  colour-3 values in range), j = 0..2. The χ(c)=3 conjunct is present
  and essential (the padding copies of c must be colour-3 summands).
  Base: col[(0,c)][3] means χ(c)=3, and (c,−c) evaluates to (U−1)c;
  (0,c) and (c,−c) are in E exactly because 1 ≤ c ≤ 26 ≤ B. Transition
  arithmetic x(U)−c+y(U) = (U−1−j)c + sum_j rechecked. Forbidding:
  P_c[j][x] with col[x][3] exhibits U−1 colour-3 summands — U−1−j ≥ 43
  copies of c plus j values — summing to the colour-3 target x(U): a
  genuine L(U) solution, repetition of c allowed by the definition.
  If χ(c) ≠ 3 all P_c are semantically false and the P clauses hold
  vacuously. The j=0 forbidding case is included and valid.
- Auxiliaries are one-directional; soundness needs only that an avoiding
  colouring induces one satisfying assignment. No converse is claimed:
  SAT of F (pruned or full) would give no colouring and refute nothing.

Margin/viability: the condition "B ≤ M−1 or J(B−M) ≤ M−2 ⇒ F SAT" is
unrefereed and is used only to choose (B,J). Here B = 45 > 25 and
38 > 24, so the instance is not ruled out by that condition; excess 14
is a heuristic analogue of the M=23 runs (excess 3 SAT, 13 UNSAT), not
evidence of UNSAT. Soundness does not depend on it in either direction.

Lower bound re-verified independently: chi2 =
`1122221222221122221222211` on [1,25] has no colour-1 L(4) and no
colour-2 L(9) (DP sumset check; colour-1 positions
1,2,7,13,14,19,24,25). The band construction (bottom chi2, middle
[M,(u−1)M−1] colour 3, top shifted chi2) was brute-checked avoiding for
u = 9..200 (colours 1/2 by DP; colour 3 by min/max: u−1 summands each
≥ 26 sum to ≥ 26(u−1), above the middle block top 26(u−1)−1), and the
general proof re-derives cleanly for M = 26, k ∈ {4,9} ≤ u, u ≥ 9:
≥2 top summands overshoot Mu−2 by (u−2)M+2 > 0; 0 top summands land in
the bottom block (target colour excludes the middle) giving a chi2
solution; exactly 1 top summand reduces to z = y + Σv_j, an L(k)
solution in chi2. Hence S(3;4,9,u) ≥ 26u−1 for all u ≥ 9.

What symbolic UNSAT would and would not prove: UNSAT + checked proof +
audited-CNF binding ⇒ equality for u ≥ 46. The full family (u ≥ 9)
still needs finite u = 9..45 (37 cases, N = 26u−1 ≤ 1,169), each with
its own audited encoding and checked proof — the predecessor audit's
warning applies: state which finite encoding (reachability vs seed)
each artefact uses, and bind (s,t,u,N) and CNF hashes per case. SAT at
(45,2) would mean only that this relaxation is too weak here; the
escalation instances in PHASE0 (e.g. F(4,9,42,3), independently
recounted at 44,842,928 pruned clauses) would be fresh decisions.

## 2. Exact reachability pruning: equivalence

Definition (per c): Reach_c[0] = {(c,−c)};
Reach_c[j] = {x−(0,c)+y ∈ E : x ∈ Reach_c[j−1], y ∈ E}. Emit
Ptrans(c,j,x,y) only if x ∈ Reach_c[j−1]; emit Pforbid(c,j,x) only if
x ∈ Reach_c[j]; all other families unchanged.

Claim: pruned SAT ⇔ full SAT. Proof, strengthened relative to
core-pruning §4 (whose "no kept clause forces an unreachable variable"
is correct but skips the occurrence check):

- Full SAT ⇒ pruned SAT: pruned clauses are a subset of full clauses.
- Pruned SAT ⇒ full SAT: take a pruned model; set every unreachable
  P_c[j][x] false, keep all other values. Every dropped clause has an
  unreachable P-variable as its negative antecedent literal
  (−P_c[j−1][x] in dropped Ptrans, −P_c[j][x] in dropped Pforbid), so
  every dropped clause is satisfied. Kept clauses are unaffected
  because an unreachable P-variable occurs in **no kept clause at all**:
  P0's consequent is the seed (reachable at j=0); a kept Ptrans has
  reachable antecedent by the emission condition and its consequent
  z = x−(0,c)+y ∈ E with x ∈ Reach_c[j−1] is in Reach_c[j] by
  definition; a kept Pforbid's antecedent is reachable by condition;
  no other family mentions P-variables. ∎

Counterexample hunt, conceptually: the only way pruning could break is
if some kept clause could force an unreachable variable true, or some
dropped clause lacked the unreachable antecedent. The occurrence
enumeration above closes both; Reach is the full closure under the
transition relation regardless of colour values, i.e. a superset of
anything the seed could force under any colour assignment, so no
colour-dependent reachability is being assumed. Note equivalence is
stronger than needed for UNSAT soundness (any clause subset is sound
for UNSAT); its value is that SAT stays exactly as inconclusive as
full SAT, so the escalation logic is unchanged. Heuristic caps
(core-pruning §6) are not used in this encoder — verified in §4: the
only filters are the two reachability conditions.

## 3. Small-case brute comparison (pruned vs full)

Method (all in /tmp): `encoder_pruned.c` compiled fresh
(`gcc -O2 -Wall -Wextra`, no warnings). An independent Python
re-implementation of the spec (REDUCTION §2 families + §2-above
reachability) generated the full and expected-pruned clause sets under
the frozen variable numbering. Per case, checked: C-encoder output
clause set **equals** the independent pruned set exactly; header
(vars, clauses) matches; no duplicate clauses in C output or full set;
pruned ⊆ full; every unreachable P-var occurs in no pruned clause;
every dropped clause has an unreachable negative P antecedent; Kissat
4.0.5 (`--eliminate=false --sweep=false --preprocessweep=false`)
verdicts on full vs C-pruned CNF agree; for every SAT pruned case, the
model extended with unreachable P := false was verified clause-by-clause
against the full formula.

Cases: 279 total. Grid (s,t) ∈ {(3,3),(3,4),(4,3),(3,5),(5,3),(4,4),
(4,5),(5,4),(4,6),(6,4)}, B ∈ {1,2,3,4,5,6,8,10}, J ∈ {0,1,2,3},
|E| ≤ 200 (274 cases; includes B < M so CMAX = B, J = 0, s > t), plus
targeted (3,3,12,2), (3,3,14,2), (3,4,14,2), (4,4,17,2), (4,4,18,2).
Result: **277 SAT, 2 UNSAT, 0 failures.** UNSAT cases (4,4,18,2)
(full 1,620,109 → pruned 435,282) and (4,4,20,2) (1,996,991 →
538,404, matching PHASE0's pruned count) — pruning preserves UNSAT
where the full formula has it, and manufactures none elsewhere. Every
case had unreachable P-vars, so the extension path was exercised 277
times. Largest case: 2,548,746 full / 675,722 pruned clauses.

## 4. `encoder_pruned.c` clause-by-clause vs spec

Expression set: lex order a asc, b asc; keep iff ¬(a=0 ∧ b≤0) ∧
¬(a=M ∧ b≥0) — exactly E. `idxof` is the inverse map with bounds
checks. At swing parameters: 27·91 = 2,457 grid points − 92 excluded
= 2,365.

Variable numbering (injective, contiguous partition of 1..217,580):
col[e][i] = 1+3e+(i−1) ∈ [1, 7,095]; R blocks (colour 1 j=1..3,
colour 2 j=1..8, offset s−1 = 3) ∈ [7,096, 33,110]; P blocks
(c=1..26, j=0..2) ∈ [33,111, 217,580]. This is the frozen numbering of
the predecessor encoder, not compact numbering (see Verdict). One
naming trap, verified harmless: `colid(int i,int c)` computes
1+3i+(c−1) and every call site passes (expression, colour).

Families, emit loops vs spec (swing counts from an independent
boolean-grid recount, a separate implementation from both encoders):

| family | spec shape | swing count |
|---|---|---:|
| exactly | per e: (c1∨c2∨c3), 3 pairwise ¬ | 9,460 = 4·2,365 |
| R1 | ¬col[e][i] ∨ R_i[1][e], i=1,2 | 4,730 = 2·2,365 |
| Rtrans | ¬R_i[j−1][e] ∨ ¬col[f][i] ∨ R_i[j][e+f], e+f∈E; 2+7=9 layers, pair2=2,095,770 | 18,861,930 |
| Rforbid | ¬R_i[k−1][e] ∨ ¬col[e][i] | 4,730 |
| P0 | ¬col[(0,c)][3] ∨ P_c[0][(c,−c)], c=1..26 | 26 |
| Ptrans (pruned) | ¬P_c[j−1][x] ∨ ¬col[y][3] ∨ P_c[j][x−(0,c)+y], x∈Reach_c[j−1] | 15,104,431 (j1 24,377 + j2 15,080,054) |
| Pforbid (pruned) | ¬P_c[j][x] ∨ ¬col[x][3], x∈Reach_c[j] | 54,143 (j0 26 + j1 24,377 + j2 29,740) |
| **total pruned** | | **34,039,450** |

Cross-checks: reachable P-vars 54,143 of 184,470 (= Pforbid pruned
count, as it must be); Ptrans j1 count = |Reach[1]| total = 24,377
(y ↦ seed−(0,c)+y is injective); full-formula total by the same recount
125,876,206 (Ptrans full 106,810,860, Pforbid full 184,470), confirming
the +5,000 typo noted above. The same recount reproduces
F(4,8,40,2) pruned 18,712,714, F(4,4,20,2) pruned 538,404, and
F(4,9,42,3) pruned 44,842,928 from PHASE0/core-pruning. Swing CNF header
read directly: `p cnf 217580 34039450` — matches.

Reach computation in code: seed R(c,0,idxof(c,−c))=1, then closure
z = (ea[x]+ea[y], eb[x]+eb[y]−c) over x ∈ Reach[j−1], y ∈ E — exactly
the §2 definition, coefficient-wise. Seed indices are valid because
c ≤ min(B,M): (0,c) ∈ E needs c ≤ B, (c,−c) ∈ E needs c ≤ M and
−c ≥ −B. No other filter (no c-cap, no a_y/a_f cap) exists in the code.

Counts formula in code: header clauses =
4|E| + 2|E| + ((s−2)+(t−2))·pair2 + 2|E| + CMAX + (counted pruned
Ptrans) + (counted pruned Pforbid), where the two P counts are computed
by loops with conditions identical to the emit loops, and the program
returns nonzero if emitted ≠ header. So the header is correct by
construction even hypothetically if reachability were misdefined; the
independent recount and 279 exact clause-set comparisons are what pin
the definition itself. Vars formula 3|E| + ((s−1)+(t−1))|E| +
CMAX(J+1)|E| matches the numbering partition above.

No duplicate or tautological clauses: within each family the antecedent
literals determine all parameters; across families the auxiliary
namespaces/arities differ; binary clauses pair variables from disjoint
namespaces (or distinct colours of one expression); ternary clauses
have distinct-layer auxiliaries plus a col literal. Duplicates were
also checked empirically in all 279 small cases. No symmetry breaking
anywhere — essential since colours are labelled (s≠t; at u=t colours
2,3 would share k but remain distinct).

Robustness notes (procedural, not soundness): no argument validation
(`atoi` on argv; domain s,t ≥ 3, B ≥ 1, J ≥ 0 assumed — the swing
invocation `4 9 45 2` is inside it); no overflow at swing parameters
(max var 217,580, counts in `long long`, reach index in `size_t`);
`fopen` failure is checked. The exact argv, encoder source hash, CNF
hash, and proof-checker invocation are part of the trust boundary and
should be recorded with the result. This audit did not recompute the
swing CNF's SHA-256 (706 MB; a solver run was in progress on the shared
box) — artefact binding (audited encoder ⇒ solved CNF ⇒ checked proof,
byte-identical) remains to be closed by whoever packages the result.

## Confidence

High on the mathematics and the encoder: the reduction was re-derived
at the exact parameters including tight corners, the pruning
equivalence has a complete occurrence-level proof plus 279 exact
small-case comparisons (both verdicts represented), and the swing
clause counts were reproduced by an independent implementation and
match the CNF header. Residual risk is procedural: finite cases
u = 9..45 not yet done/audited, proof checking, and hash binding of
encoder/CNF/proof. The two documentation discrepancies (unpruned total
+5,000; compact-vs-full var numbering) should be fixed in any
certificate text so a stranger-checker is not misled.
