#!/usr/bin/env python3
"""Phase B of the migration: point our own modules at GrassmannianPorted.

Rewrites import lines `... import GrassmannianEquidistribution.X` to
`... import GrassmannianPorted.X` (also renaming an interim GrassmannianYangyang.Ported.X) in the given files (default: every tracked
.lean file under formalization_Yangyang/GrassmannianYangyang outside Ported and Drafts),
and drops a bare `import GrassmannianEquidistribution` from the root aggregator.
Leads run it on their own uncommitted drafts: migration_switch.py FILE...
"""
import os, re, subprocess, sys
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
IMP = re.compile(r'^(\s*(?:public\s+|private\s+)*(?:meta\s+)?import\s+)(.+)$')

def files():
    out = subprocess.run(['git', '-C', ROOT, 'ls-files', 'formalization_Yangyang/*.lean'],
                         capture_output=True, text=True).stdout.split()
    return [os.path.join(ROOT, f) for f in out
            if '/GrassmannianPorted/' not in f and '/Drafts/' not in f]

def fix(p):
    lines = open(p, encoding='utf8').read().splitlines(keepends=True)
    out, changed = [], False
    for l in lines:
        m = IMP.match(l.rstrip('\n'))
        if m:
            mods = m.group(2).split()
            if mods == ['GrassmannianEquidistribution']:
                changed = True
                continue
            new = [('GrassmannianPorted.' + x[len('GrassmannianEquidistribution.'):])
                   if x.startswith('GrassmannianEquidistribution.') else
                   ('GrassmannianPorted.' + x[len('GrassmannianYangyang.Ported.'):])
                   if x.startswith('GrassmannianYangyang.Ported.') else x for x in mods]
            if new != mods:
                changed = True
                l = m.group(1) + ' '.join(new) + ('\n' if l.endswith('\n') else '')
        out.append(l)
    if changed:
        open(p, 'w', encoding='utf8').write(''.join(out))
    return changed

if __name__ == '__main__':
    targets = [os.path.abspath(f) for f in sys.argv[1:]] or files()
    ch = [os.path.relpath(p, ROOT) for p in targets if fix(p)]
    print(len(ch), 'files changed')
    for c in ch:
        print(c)
