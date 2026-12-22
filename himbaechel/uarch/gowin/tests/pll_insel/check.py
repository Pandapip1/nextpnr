"""python3 check.py PNR_JSON FS: the INSEL bits of the GW1NZ-1 rPLL tile select exactly the source that nextpnr routed
into its CLKIN (the PLL_CLKIN pip), as Apicula's chipdb gives them."""
import json
import re
import sys

from apycula import bslib, chipdb
import importlib.resources

with importlib.resources.as_file(importlib.resources.files('apycula') / 'GW1NZ-1.msgpack.xz') as path:
    db = chipdb.load_chipdb(path)
pips = db.hclk_pips[(0, 17)]['PLL_CLKIN']
insel_bits = set().union(*pips.values())
nets = json.load(open(sys.argv[1]))['modules']['top']['netnames']
routed = {m[1] for net in nets.values() for m in re.finditer(r'X17Y0/PLL_CLKIN/(\w+)', net['attributes'].get('ROUTING', ''))}
if len(routed) != 1:
    sys.exit(f'FAIL: the rPLL CLKIN is reached through {sorted(routed) or "no PLL_CLKIN pip"}')
src = routed.pop()
bm, _, _, _ = bslib.read_bitstream(sys.argv[2])
tile = chipdb.tile_bitmap(db, bm, empty=True)[(0, 17)]
got = {(r, c) for r, c in insel_bits if tile[r][c]}
if got != pips[src]:
    sys.exit(f'FAIL: CLKIN routed from {src}, INSEL bits {sorted(got)}, want {sorted(pips[src])}')
print(f'ok: CLKIN from {src}, INSEL bits {sorted(got)}')
