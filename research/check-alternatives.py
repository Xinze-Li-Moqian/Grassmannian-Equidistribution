"""Read compiled signatures for the local alternative proofs indexed by compare.py."""
import json, sys
from pathlib import Path
sys.dont_write_bytecode=True
import independent
root=Path(__file__).resolve().parent
index=json.loads((root/'alternatives.json').read_text())
names=sorted(index['changedBodies'])
independent.ROOTS=names
independent.TARGETS=[]
independent.INPUTS=[]
res={}
assert len(sys.argv)==4
for d,p in zip(index['portfolios'],sys.argv[1:]):
    sig=independent.signatures(Path(p))
    res[d]=sig
    print(d,len(sig),flush=True)
(root/'local-signatures.json').write_text(json.dumps(res,indent=2)+'\n')
differences=[n for n in names if len({row[n] for row in res.values()})!=1]
assert not differences, differences
print('Matching signatures for', len(names), 'local alternatives.')
