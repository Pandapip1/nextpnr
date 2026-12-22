#!/usr/bin/env bash
# The rPLL CLKIN source on GW1NZ-1 is selected by INSEL, which Apicula's chipdb gives as the fuses of the PLL_CLKIN pips:
# place and route a PLL fed from its dedicated pad, pack it, and check the INSEL bits match the pip nextpnr routed.
# Needs yosys, Apicula (with the PLL_CLKIN pips) on PYTHONPATH and NEXTPNR = a nextpnr-himbaechel with the GW1NZ-1 chipdb.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
out=$(mktemp -d)
trap 'rm -r "$out"' EXIT
yosys -q -p "read_verilog $here/top.v; synth_gowin -json $out/syn.json"
"$NEXTPNR" -q --json "$out/syn.json" --write "$out/pnr.json" --device GW1NZ-LV1QN48C6/I5 --vopt family=GW1NZ-1 \
    --vopt cst="$here/top.cst"
python3 -m apycula.gowin_pack -d GW1NZ-1 -o "$out/top.fs" "$out/pnr.json"
python3 "$here/check.py" "$out/pnr.json" "$out/top.fs"
