"""python3 check.py PNR_JSON: the FLASH64KZ address pins XADR0..4 and YADR0..5 are driven straight from their IBUFs.

IDE 1.9.11.03 bitstream for this netlist on GW1NZ-LV1QN48C6/I5: each of the 11 address pins takes the IBUF output
through routing with no LUT; only SE and DOUT pass through an inverting LUT (the flash's control and data pins are
active low, its address pins are not)."""
import json
import sys

cells = json.load(open(sys.argv[1]))['modules']['top']['cells']
drivers = {bit: cell['type'] for cell in cells.values()
           for port, bits in cell['connections'].items() if cell['port_directions'][port] == 'output' for bit in bits}
flash = next(cell for cell in cells.values() if cell['type'] == 'FLASH64KZ')
wrong = {}
for port in [f'XADR{i}' for i in range(5)] + [f'YADR{i}' for i in range(6)]:
    kind = drivers[flash['connections'][port][0]]
    if kind != 'IBUF':
        wrong[port] = kind
if wrong:
    sys.exit(f'FAIL: FLASH64KZ address pins not driven by their IBUF: {wrong}')
print('ok: the 11 FLASH64KZ address pins are driven by their IBUFs')
