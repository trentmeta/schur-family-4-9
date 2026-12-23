# Verification — S(3;4,9,u) = 26u−1

Prepared with AI assistance. 2026-12-23. No prior claim found as of
2026-12-23; priority uncertain.

| Instance | Variables / clauses | Result | Solver |
|---|---|---|---|
| F(4,9,45,2) pruned | 217,580 / 34,039,450 | UNSAT, 305 s, 2,547 MB | Kissat 4.0.5 |
| 37 finite cases u=9..45 | 31,302–630,038 each | all UNSAT | CaDiCaL |

- Symbolic: clause audit PASS; DRAT drat-trim `s VERIFIED` (core
  114,365 clauses, 0 RAT); LRAT lrat-check `c VERIFIED`.
- Finite: every case clause-audited, CaDiCaL UNSAT, drat-trim
  VERIFIED, 0 CEGAR iterations (FINITE_LOWER.md).
- Lower bound: band colouring valid u=9..200 by three exact methods.
- Independent reduction+pruning audit: SOUND (PRUNING_AUDIT.md;
  279 small cases pruned-vs-full, 0 failures).
- Hashes: SHA256SUMS.txt (repo files), LARGE_ARTEFACTS.sha256.
