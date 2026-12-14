#!/usr/bin/env python3
"""Build tracked modules of formalization_Yangyang one at a time in dependency order.

Each `lake build M` runs after all of M's imports are built, so it compiles one module.
Waits while the 15-minute load is above 12. Log: formalization_Yangyang/.lake/logs/serial-build.log
Usage: serial_build.py [--roots GrassmannianPorted GrassmannianYangyang] [--from MODULE]
"""
import os, re, subprocess, sys, time
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
FY = os.path.join(ROOT, 'formalization_Yangyang')
IMP = re.compile(r'^\s*(?:public\s+|private\s+)*(?:meta\s+)?import\s+(.+)$')
roots = sys.argv[sys.argv.index('--roots') + 1:] if '--roots' in sys.argv else ['GrassmannianPorted', 'GrassmannianYangyang']
files = subprocess.run(['git', '-C', ROOT, 'ls-files', 'formalization_Yangyang/*.lean'], capture_output=True, text=True).stdout.split()
mods = {}
for f in files:
    rel = os.path.relpath(os.path.join(ROOT, f), FY)[:-5]
    m = rel.replace('/', '.')
    if m.split('.')[0] in roots and '.Drafts.' not in m and m not in roots:
        mods[m] = os.path.join(ROOT, f)
G = {m: [x for l in open(p, encoding='utf8') for mm in [IMP.match(l)] if mm for x in mm.group(1).split() if x in mods] for m, p in mods.items()}
order, seen = [], set()
def visit(m):
    if m in seen: return
    seen.add(m)
    for d in G[m]: visit(d)
    order.append(m)
for m in sorted(mods): visit(m)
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
