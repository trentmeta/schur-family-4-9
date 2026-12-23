# Finite cases + lower bound — S(3;4,9,u)=26u−1 (2026-12-23)

Prepared with AI assistance. Nothing published, nobody contacted.
Priority UNCERTAIN; no novelty/priority claim is made here. This file
covers only the finite side (u=9..45) and the lower bound. It does
**not** by itself prove the family: assembly still needs the symbolic
side for u≥46 (B=45, u0=46). If the symbolic side instead closes at
B=42,J=3 (u0=43), the needed finite range u=9..42 is a subset of what
is certified here.

Definitions: L(k) is x₁+…+x_{k−1}=x_k, positive integers, repetition
allowed; S(3;4,9,u) is the least N forcing a colour-1 L(4), colour-2
L(9), or colour-3 L(u) solution (colours labelled). M = 4·9−9−1 = 26.

## Result

- **Finite upper bound: S(3;4,9,u) ≤ 26u−1 for every u=9..45.**
  All 37 cases at N=26u−1 are UNSAT, clause-audited, re-solved UNSAT
  by external CaDiCaL with DRAT output, and drat-trim VERIFIED.
  Zero CEGAR iterations in every case (the seed encoding alone is
  already UNSAT).
- **Lower bound: S(3;4,9,u) ≥ 26u−1 for all u≥9** by the band
  construction below (general proof: REDUCTION.md §1 of
  the (4,8)/(5,6) package of 2026-12-22, which is general in M), spot-verified
  computationally for u=9..200.
- Hence **S(3;4,9,u) = 26u−1 exactly for u=9..45**, unconditionally
  of the symbolic side. For u≥46 equality follows iff the symbolic
  formula at B=45 (u0=46) is UNSAT.

## Finite encoding (reconciliation with encoder.c `direct`)

Machinery reused unchanged from 2026-12-22 (`checker/finite.py`,
`checker/audit_cnf.py`, `checker/verify.py` copied byte-identical
into `checker/`; runner adapted from `checker/run_all_finite.py` /
`phase1/run_finite_ext.py` as `checker/run_finite_49.py`). This is the
encoding yesterday's REPORT.md calls the finite "direct CNF per
case": exactly-one-colour clauses (var(n,c)=(n−1)·3+c) plus **all
valid solution clauses with |D|≤3** — a clause ⋁_{n∈D} ¬v(n,c) where
D is the distinct-value set of an L(k) solution for colour c's k —
plus CEGAR witness clauses if a seed model were SAT-but-invalid
(none were needed). No symmetry-breaking clauses.

It is deliberately **not** `code/encoder.c`'s reachability `direct`
mode: that instance has 35,511,882 clauses at u=45 (count-only check)
versus 630,038 seed clauses, and `audit_cnf.py` audits the seed
shape. Soundness needs only that every clause is valid — a valid
colouring satisfies every exactly-one clause and every valid solution
clause — so UNSAT of this subset of valid clauses excludes a valid
colouring; completeness is never needed. `audit_cnf.py` checks every
clause is exactly-one shape or an all-negative single-colour clause
whose value set D contains an L(k) solution (exact bitset DP).

## Finite run

Sequential, `nice -n 10` (symbolic solver on another core), in-process
seed solve via PySAT CaDiCaL195 (r5c4 venv python, as yesterday),
external CaDiCaL 3.1.1
(`cadical -q cnf cnf.drat`,
exit 20 / `s UNSATISFIABLE` required) and drat-trim
(`drat-trim`, `s VERIFIED`
required). Total run 648.7 s wall including hashing/gzip (shared-box
contention with the symbolic run; per-case wall below excludes gzip).
Sums over cases: seed solve 123.5 s, clause audit 293.3 s, CaDiCaL
37.0 s, drat-trim 33.0 s. Clauses per case 31,302 (u=9) to 630,038
(u=45), 10,020,129 total. Certificates: `checker/certs/` 74 gz files
(CNF.gz 39,902,040 B total, DRAT.gz 2,083,369 B total; uncompressed
175,590,894 B / 3,968,245 B). Per-case sha256 of the uncompressed
CNF and DRAT (recorded before gzipping, so the audited CNF is
byte-identical to the proved CNF) are in `checker/results.json`;
per-case logs (seed counts, audit line, solver + drat-trim output)
in `checker/logs/`; run log `checker/run_finite_49.log`;
`checker/SHA256SUMS.txt` binds scripts, results, logs and certificates.

Spot re-verification from the gzipped certificates after the run
(u=9, 27, 45): decompressed CNF/DRAT sha256 match `results.json`,
clause audit PASS again, drat-trim `s VERIFIED` again (cores
4,522/31,302, 7,253/238,360, 10,554/630,038 clauses; 0 RAT lemmas).

| u | N=26u−1 | clauses | wall s |
|---|---|---|---|
| 9 | 233 | 31,302 | 3.5 |
| 10 | 259 | 37,886 | 2.5 |
| 11 | 285 | 45,077 | 3.0 |
| 12 | 311 | 52,824 | 4.1 |
| 13 | 337 | 61,186 | 3.8 |
| 14 | 363 | 70,088 | 5.2 |
| 15 | 389 | 79,592 | 5.4 |
| 16 | 415 | 89,682 | 6.8 |
| 17 | 441 | 100,343 | 7.5 |
| 18 | 467 | 111,545 | 8.6 |
| 19 | 493 | 123,360 | 9.1 |
| 20 | 519 | 135,723 | 10.9 |
| 21 | 545 | 148,709 | 11.5 |
| 22 | 571 | 162,180 | 13.1 |
| 23 | 597 | 176,298 | 13.3 |
| 24 | 623 | 190,941 | 17.0 |
| 25 | 649 | 206,232 | 16.5 |
| 26 | 675 | 221,990 | 17.7 |
| 27 | 701 | 238,360 | 15.4 |
| 28 | 727 | 255,274 | 14.6 |
| 29 | 753 | 272,821 | 16.1 |
| 30 | 779 | 290,873 | 18.2 |
| 31 | 805 | 309,565 | 17.6 |
| 32 | 831 | 328,727 | 19.3 |
| 33 | 857 | 348,556 | 20.3 |
| 34 | 883 | 368,852 | 21.8 |
| 35 | 909 | 389,791 | 20.1 |
| 36 | 935 | 411,251 | 16.8 |
| 37 | 961 | 433,337 | 17.0 |
| 38 | 987 | 455,876 | 18.5 |
| 39 | 1013 | 479,094 | 20.1 |
| 40 | 1039 | 502,773 | 20.4 |
| 41 | 1065 | 527,183 | 20.2 |
| 42 | 1091 | 551,960 | 23.0 |
| 43 | 1117 | 577,446 | 19.8 |
| 44 | 1143 | 603,394 | 18.1 |
| 45 | 1169 | 630,038 | 17.4 |

Every row: result UNSAT, CEGAR iterations 0, audit PASS, CaDiCaL
UNSATISFIABLE, drat-trim VERIFIED (full per-case detail in
`checker/results.json`).

## Lower bound

chi2 on [1,25] (`colourings/chi2_4_9.txt`): `1122221222221122221222211`
(colour 1 ×8, colour 2 ×17). Band colouring of [1,26u−2] for u≥9
(REDUCTION.md §1 with M=26): bottom [1,25] = chi2, middle
[26,(u−1)·26−1] = colour 3, top [(u−1)·26,26u−2] = chi2 shifted by
(u−1)·26−1. Note yesterday's `checker/lower_bound.py` analytic chi2
formula (for (4,8)/(5,6)) does not reproduce this chi2 and was not
used; `checker/lower_bound_49.py` builds the band from the chi2 file.

Verification (`checker/lower_bound_49.py`, log
`checker/lower_bound.log`, data `checker/lower_bound_results.json`):

- chi2 itself: no colour-1 L(4), no colour-2 L(9), checked by bitset
  DP, set-convolution DP, and brute force over all summand tuples.
- Band colouring VALID for **all u=9..200** (192 cases, N up to
  5,198; counts colour1=16, colour2=34, colour3=26u−52), by three
  exact methods agreeing: bitset DP and interval-union DP written in
  `lower_bound_49.py` (cross-validated against each other and
  set-DP on 500 random small cases), plus yesterday's
  `verify.py check_colouring` as a third implementation. 160.9 s
  under contention.
- All u≥9 (not just ≤200) is covered by the REDUCTION.md §1 proof,
  which needs only chi2's two properties above and t=9≤u.

So S(3;4,9,u) ≥ 26u−1 for all u≥9.

## Artefacts

- `checker/run_finite_49.py` — finite runner (resumable, incremental
  `results.json`); `checker/finite.py`, `checker/audit_cnf.py`,
  `checker/verify.py` — byte-identical copies of the 2026-12-22
  checker (sha256 in `checker/SHA256SUMS.txt`).
- `checker/results.json` — 37 cases: clauses, seed counts, timings,
  CNF/DRAT bytes + sha256, audit/CaDiCaL/drat-trim verdicts.
- `checker/certs/finite_49_{u}_{N}.cnf.gz` + `.cnf.drat.gz` (74 files),
  `checker/logs/finite_49_{u}_{N}.log` (37 files),
  `checker/run_finite_49.log`.
- `checker/lower_bound_49.py`, `checker/lower_bound.log`,
  `checker/lower_bound_results.json`.
- `checker/SHA256SUMS.txt` — hashes for all of the above.

Reproduce: `cd checker && nice -n 10 python3
run_finite_49.py` (skips already-certified cases; delete
`results.json` + `certs/` to redo from scratch) and
`python3 lower_bound_49.py`.
