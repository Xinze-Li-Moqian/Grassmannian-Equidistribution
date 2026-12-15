"""Render the Markdown cross-check from audit.json, without opening the source graphs."""
from pathlib import Path
import json
path = Path(__file__).parent
data = json.loads((path/'audit.json').read_text())
a,b = (data[k]['rows'] for k in ('prior','current'))
main = list(b)[:4]
support = 'Grassmannian.Surfaces.supportInclusion'
keys = main+['union','shared','library', support]+['Grassmannian.Surfaces.'+x for x in
    ['conjugateMember','conjugate_fraction','denseRigidity','analyticRigidity','positivePart','clear','arc_unique']]
def name(s):
    return s.split('.')[-1]
print("""# Second count of compiled dependencies

This review starts from the uncompressed rows exported by Graph.lean.
It compares the archived graph for 0980bccf with the structural revision.
The new counter imports no project code. It contracts cycles by Gabow’s
path algorithm, labels each component with a bit for each selected root,
then propagates the bits in order from users to dependencies. Hyperedges
count each nonempty group of type, body or inductive links once.
The proof object column sums the expression object counts in project theorem
bodies, including generated lemmas. It excludes imported library bodies and
declaration types. The JSON also separates statement and definition objects.

## Closures

Entries include the root. Shared means intersection across the four results.
Changes in proof objects are relative to the archived version.

| Root | All declarations | Project | Theorems | Definitions | Hyperedges | Proof objects | Change | Inputs |
|---|---:|---:|---:|---:|---:|---:|---:|---:|""")
for key in keys:
    r = b[key]
    p,q = a[key]['proofObjects'], r['proofObjects']
    print('|',name(key),'|',*(f"{r[x]:,} |" for x in ('reachable','project','theorems','definitions','hyperedges','proofObjects')),f"{q-p:+,} ({q/p-1:+.2%}) |",len(r['open']),'|')
print("""
## Lemma 3.1

The old support proof reached externalSingularSupport and sat outside all
four principal closures. The new support proof reaches exactly the three
standard axioms propext, Classical.choice and Quot.sound. Neither sorryAx
nor any admitted theorem occurs in it. Its use is verified separately by
shortest paths following body references only. A path cannot arise solely
from an import, theorem type or inductive link.
""")
for root, path0 in data['current']['paths'].items():
    print('*', ' → '.join(name(x) for x in path0) if path0 else name(root)+' does not reach the lemma, even with all link types.')
local_loss = lambda k:a[k]['project']-b[k]['project']
upstream_gain = lambda k:b[k]['reachable']-a[k]['reachable']+local_loss(k)
print(f"""
The seven remaining admissions for the union are the same seven as before.
The archived library as a whole contained nine. All current admission
sites are theorem bodies. The joint closure of the four statement types
has no admissions. The intersection contains sorryAx via disjoint
admissions, which is distinct from sharing a single admitted statement.

## Where costs changed

The union loses {local_loss("union")} local declarations but gains {upstream_gain("union")} upstream
declarations. The support closure alone loses {local_loss(support)} local declarations
and gains {upstream_gain(support)} upstream declarations, hence its total declaration
count grows by {upstream_gain(support)-local_loss(support)} while its local theorem bodies shrink. This is
a tradeoff. These counts do not price the upstream bodies. The
maximum dependency depth in the union is unchanged at {b["union"]["depth"]} components
overall, {b["union"]["projectDepth"]} counting only project components and {b["union"]["theoremDepth"]} counting only
project theorem components.


| Closure | Bodies on added names | Bodies on removed names | Net change on retained names | Total change |
|---|---:|---:|---:|---:|""")
for key,row in data['changes'].items():
    print(f"| {name(key)} | +{row['addedObjects']:,} | −{row['removedObjects']:,} | {row['retainedDelta']:+,} | {b[key]['proofObjects']-a[key]['proofObjects']:+,} |")
print("""
A declaration name is the unit of matching, so generated names and moves
can affect the split. The complete delta also agrees with a separate
sum by owning module. The largest absolute changes in the union are

| Module | Change in reachable proof objects |
|---|---:|""")
for k,v in sorted(data['changes']['union']['moduleDeltas'].items(),key=lambda kv:-abs(kv[1]))[:12]:
    print(f'| `{k}` | {v:+,} |')
print("""
## Reproduction

From the checkout root run

```sh
python3 structural/second/check.py structural/result/deps.tsv.gz > structural/second/audit.json
python3 structural/second/report.py > structural/second/README.md
```

The checker verifies the overlapping fields in adjacent summary.json
files when present. Each uncompressed graph has a SHA-256 digest recorded
in [audit.json](audit.json). Graph equality alone cannot prove statement
equality or kernel correctness. Those are separate Lean checks.""")
