"""Generate the complete root set from the added sources and replay it in Lean.
Run from formalization after audit.py and register.py. Also accepts a fresh --out.
"""
import argparse,hashlib,json,os,subprocess
from pathlib import Path
V=Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('--out',type=Path,default=V/'final')
out=ap.parse_args().out.resolve()
files=json.loads((out/'new-files.json').read_text())
stats=json.loads((out/'register.json').read_text())
for f,hash_ in files.items():
    assert hashlib.sha256(Path(f).read_bytes()).hexdigest()==hash_
mods=sorted(p.removesuffix('.lean').replace('/','.') for p in files)
assert set(stats['registeredTheorems'])=={'Grassmannian.theorem13_via_liStaffa',
        'Grassmannian.theorem13_via_genericJets','Grassmannian.Surfaces.Alternative.genericNondegeneratePeriods'}
assert stats['counts']['def_compiler']==1
n=sum(stats['counts'].values())-len(stats['registeredTheorems'])-1
tic=chr(96)
def names(xs): return '#[\n    '+',\n    '.join(tic+x for x in xs)+']'
template=(V/'Replay.lean').read_text()
s=template.split('/-!')[0]+r"""-- All added declarations, including generated helpers, outside the three
-- explicit literature specializations and one unused Lean compiler helper.
-- Reject even that compiler helper if it occurs in a proof. Fail if any hidden
-- admission or unlisted axiom is needed by any of these declarations.
open Lean Elab Command
set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let modules : Array Name := """+names(mods)+"""
  let skip : Array Name := """+names(stats['registeredTheorems'])+r"""
  let mut seen : Std.HashSet Name := {}
  let mut roots : Array Name := #[]
  let mut found : Array Name := #[]
  for m in env.header.moduleNames, data in env.header.moduleData do
    unless modules.contains m do continue
    for n in data.constNames do
      if seen.contains n then continue
      seen := seen.insert n
      let some j := env.getModuleIdxFor? n | throwError "missing owner {n}"
      unless modules.contains env.header.moduleNames[j.toNat]! do continue
      if n == `Grassmannian.DiscreteDrift.drift._unsafe_rec then
        let some ci := env.find? n | throwError "missing generated helper"
        unless ci.isUnsafe || ci.isPartial do throwError "wrong exclusion {n}"
        IO.println s!"Unused Lean compiler implementation {n} is not a proof root. isUnsafe={ci.isUnsafe} isPartial={ci.isPartial}"
        continue
      if skip.contains n then
        found := found.push n
      else
        roots := roots.push n
  unless found.size == skip.size do throwError "wrong exclusion set {found}"
  unless roots.size == """+str(n)+r""" do throwError "wrong count {roots.size}"
  IO.println s!"{roots.size} new declarations from {modules.size} modules. Excluding {found}"
  let accepted := """+template.split('  let accepted := ')[1]
p=out/'AllNewReplay.lean'
p.write_text(s)
env=dict(os.environ,LEAN_NUM_THREADS='2')
log=out/'AllNewReplay.log'
with log.open('w') as h:
    proc=subprocess.run(['lake','env','lean','-j2',str(p)],stdout=h,stderr=subprocess.STDOUT,env=env)
text=log.read_text()
print(text[:460],text[-200:])
assert proc.returncode==0 and 'PASS.' in text and 'warning:' not in text
accepted={l.removeprefix('kernel accepted ') for l in text.splitlines() if l.startswith('kernel accepted ')}
rows=[r.split('\t') for r in (out/'new-declarations.tsv').read_text().splitlines()[1:]]
assert accepted=={r[2] for r in rows if r[3]=='A'}
print('PASS. Every accepted name matches the independent dependency register.')

