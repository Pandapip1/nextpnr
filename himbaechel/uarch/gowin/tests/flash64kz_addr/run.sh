#!/usr/bin/env bash
# FLASH64KZ address pins have true polarity: place and route a flash read whose XADR/YADR come from IBUFs and check
# that no inverting LUT sits between the IOBs and the address pins.
# Needs yosys, Apicula with the GW1NZ-1 chipdb, and NEXTPNR = a nextpnr-himbaechel with the GW1NZ-1 chipdb.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
out=$(mktemp -d)
trap 'rm -r "$out"' EXIT
yosys -q -p "read_verilog $here/top.v; synth_gowin -json $out/syn.json"
"$NEXTPNR" -q --json "$out/syn.json" --write "$out/pnr.json" --device GW1NZ-LV1QN48C6/I5 --vopt family=GW1NZ-1 \
    --vopt cst="$here/top.cst"
python3 "$here/check.py" "$out/pnr.json"
