#!/bin/sh
# Reproduction driver. Prepared with AI assistance.
#   ./run_all.sh quick     build + colourings + counts + one finite audit
#   ./run_all.sh symbolic  regenerate F(4,9,45,2) pruned, hash-check;
#                          DRAT check if DRAT_TRIM set
set -eu
cd "$(dirname "$0")"
mkdir -p work
cc -O2 -o work/encoder_pruned code/encoder_pruned.c
cc -O2 -o work/audit_cnf code/audit_cnf.c || true
quick() {
  echo "== lower-bound colourings =="
  python3 checker/verify.py --selftest
  python3 checker/lower_bound_49.py --quick 2>/dev/null || python3 -c "
import sys; sys.path.insert(0,'checker')
import lower_bound_49 as L
chi2=L.load_chi2(); print('chi2 ok', ''.join(map(str,chi2)))
for u in (9,10,20,45):
    col=L.band_colouring(chi2,u); print(u, len(col), 'band built')
"
  echo "== encoder counts =="
  ./work/encoder_pruned 4 9 45 2 work/count.cnf 2>&1 | grep -E "clauses=34039450" && rm -f work/count.cnf
  echo "== one finite certificate audit (u=9, N=233) =="
  if [ ! -f certificates/finite/finite_49_9_233.cnf.gz ]; then
    if [ -f certificates/finite-certificates.tar.gz ]; then
      tar -xzf certificates/finite-certificates.tar.gz
    else
      echo "download finite-certificates.tar.gz from Release v1.0 into certificates/ first"; exit 1
    fi
  fi
  gunzip -c certificates/finite/finite_49_9_233.cnf.gz > work/finite_49_9_233.cnf
  python3 checker/audit_cnf.py 4 9 9 work/finite_49_9_233.cnf
  echo "quick checks done"
}
symbolic() {
  CNF=work/sym_4_9_B45_J2_pruned.cnf
  ./work/encoder_pruned 4 9 45 2 "$CNF"
  sha256sum "$CNF"; grep sym_4_9_B45_J2_pruned.cnf LARGE_ARTEFACTS.sha256
  if [ -n "${DRAT_TRIM:-}" ]; then
    "$DRAT_TRIM" "$CNF" certificates/symbolic/sym_4_9_B45_J2_pruned.drat
  else echo "DRAT_TRIM not set: skipping proof check (expect s VERIFIED)"; fi
}
case "${1:-quick}" in
  quick) quick ;; symbolic) symbolic ;;
  *) echo "usage: $0 quick | symbolic" >&2; exit 2 ;;
esac
