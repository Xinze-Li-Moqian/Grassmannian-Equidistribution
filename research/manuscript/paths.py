"""Shortest project dependency paths for the three local proof changes."""
import gzip, json, sys
from collections import deque
from pathlib import Path
nodes={}
with gzip.open(Path(sys.argv[1])/'deps.tsv.gz','rt') as f:
    next(f)
    for line in f:
        i,n,m,kind,_,_,_,_,*links=line.rstrip('\n').split('\t')
        if m.split('.')[0]=='Grassmannian':
            nodes[int(i)]=(n,[int(j) for link in links for j in link.split(',') if j])
ids={n:i for i,(n,_) in nodes.items()}
def path(src,dst):
    q=deque([(ids[src],[src])])
    seen=set()
    while q:
        i,chain=q.popleft()
        if i in seen:continue
        seen.add(i)
        if i==ids[dst]:return chain
        for j in nodes[i][1]:
            if j in nodes:q.append((j,chain+[nodes[j][0]]))
    raise ValueError((src,dst))
s='Grassmannian.Surfaces.'
checks={'Grassmannian.theorem13':[s+n for n in ['supportInclusion','conjugateMember','clear','disk_arc_unique','propagate']],
        s+'supportInclusion':[s+'weakGap',s+'scalar_of_negative','Grassmannian.Fundamental.three_times'],
        s+'clear':[s+'scalar_of_negative','Grassmannian.Fundamental.positive_dependence'],
        s+'analyticRigidity':[s+'externalStableGraph']}
print(json.dumps([path(a,b) for a,ends in checks.items() for b in ends],indent=2))
