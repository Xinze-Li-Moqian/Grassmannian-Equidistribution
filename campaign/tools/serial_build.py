#!/usr/bin/env python3
"""Build tracked proof modules in the shared Lake project in dependency order.

Waits while the 15-minute load is above 12. Log: formalization/.lake/logs/serial-build.log
Usage: serial_build.py [--roots GrassmannianEquidistribution GrassmannianYangyang]
"""
import argparse, os, re, subprocess, sys, time
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
FY = os.path.join(ROOT, 'formalization')
IMP = re.compile(r'^\s*(?:public\s+|private\s+)*(?:meta\s+)?import\s+(.+)$')
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--roots', nargs='+', default=['GrassmannianEquidistribution', 'GrassmannianYangyang'])
parser.add_argument('--list', action='store_true', help='print the build order and exit')
args = parser.parse_args()
files = subprocess.check_output(['git', '-C', ROOT, 'ls-files', 'formalization/*.lean'], text=True).splitlines()
mods = {}
for f in files:
    rel = os.path.relpath(os.path.join(ROOT, f), FY)[:-5]
    m = rel.replace('/', '.')
    if m.split('.')[0] in args.roots and '.Drafts.' not in m:
        mods[m] = os.path.join(ROOT, f)
if not mods:
    sys.exit('No tracked modules matched the selected roots')
G = {m: [x for l in open(p, encoding='utf8') for mm in [IMP.match(l)] if mm for x in mm.group(1).split() if x in mods] for m, p in mods.items()}
order, seen = [], set()
def visit(m):
    if m in seen: return
    seen.add(m)
    for d in G[m]: visit(d)
    order.append(m)
for m in sorted(mods): visit(m)
if args.list:
    print(*order, sep='\n')
    sys.exit(0)
os.makedirs(os.path.join(FY, '.lake', 'logs'), exist_ok=True)
log = open(os.path.join(FY, '.lake', 'logs', 'serial-build.log'), 'a')
def load15():
    return float(os.getloadavg()[2])
fails = []
for i, m in enumerate(order, 1):
    while load15() > 12:
        log.write(f'wait load15={load15():.2f}\n'); log.flush(); time.sleep(120)
    r = subprocess.run(['lake', 'build', m], cwd=FY, capture_output=True, text=True)
    ok = r.returncode == 0
    log.write(f'{i}/{len(order)} {"OK" if ok else "FAIL"} {m}\n')
    if not ok:
        fails.append(m); log.write(r.stdout[-3000:] + r.stderr[-2000:] + '\n')
    log.flush()
log.write(f'DONE {len(order)} modules, {len(fails)} failures: {fails}\n'); log.close()
sys.exit(bool(fails))
