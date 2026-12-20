"""Record effective axioms and registered dependencies for each compiled new declaration.

The graph includes generated helpers. Traverse reversed type, value and structural
edges from every axiom and every direct use of sorryAx. No inference from paths
or naming conventions is used to classify a theorem.
"""
import sys,gzip,json,collections
from graphlib import TopologicalSorter
from pathlib import Path
v=Path(__file__).resolve().parent
out=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else v/'final'
root=Path.cwd()
sys.dont_write_bytecode=True
sys.path.insert(0,str(root/'tools'))
import verify
new=json.loads((out/'new-files.json').read_text())
def mod(p):return str(p).removesuffix('.lean').replace('/','.')
mods={mod(f):f for f in new}
dag={}
for f in [root/'Grassmannian.lean',*sorted((root/'Grassmannian').rglob('*.lean'))]:
    code=verify.source_code(f.read_text())
    dag[mod(f.relative_to(root))]=sorted(n for _,n in verify.IMPORT.findall(code))
order=list(TopologicalSorter(dag).static_order())
assert set(order)==set(dag)
assert set(mods)<=set(dag)
assert all(not set(deps).intersection(mods) for m,deps in dag.items() if m not in mods and m!='Grassmannian')
(out/'imports.json').write_text(json.dumps(dag,indent=2,ensure_ascii=False)+'\n')
(out/'topological-order.txt').write_text('\n'.join(order)+'\n')
rows=[]
incoming=collections.defaultdict(list)
own={}
names={}
axioms={}
with gzip.open(out/'deps.tsv.gz','rt') as f:
    next(f)
    for line in f:
        i,n,m,k,inst,cl,t,b,ty,vv,struct=line.rstrip('\n').split('\t')
        i=int(i)
        assert i==len(rows)
        names[n]=i
        ds=set(int(a) for col in (ty,vv,struct) if col for a in col.split(','))
        rows.append((n,m,k,ds))
        if k=='axiom':axioms[n]=i
        if m in mods:own[i]=(n,m,k)
        for d in ds:incoming[d].append(i)
def walk(i,reverse):
    seen={i}
    todo=[i]
    while todo:
        w=todo.pop()
        for j in (incoming.get(w,[]) if reverse else rows[w][3]):
            if j not in seen:
                seen.add(j)
                todo.append(j)
    return seen
sources={n:walk(i,True).intersection(own) for n,i in axioms.items()}
assert set(sources)<=set(verify.STANDARD)|{'sorryAx'}
direct={rows[i][0]:walk(i,True).intersection(own) for i in incoming[names['sorryAx']]}
assert set(direct)==set(json.loads((out/'scope.json').read_text())['projectInputs'])
assert sources['sorryAx']==set().union(*direct.values())
legacy=['Grassmannian.'+s for s in ['theorem11','corollary12','theorem13','theorem14']]
for n in legacy:assert not walk(names[n],True).intersection(own)
roots=['theorem13_alternative','theorem13_via_liStaffa','theorem13_of_liStaffa','NoWidth.genericLocalIntegralRigidity','theorem13_via_distributions','NoWidth.genericProjectionEmbedding','Surfaces.Alternative.lowModeSingularSupport']
used={r:walk(names['Grassmannian.'+r],False).intersection(own) for r in roots}
status=collections.Counter()
lines=['file\tkind\tdeclaration\tstatus_for_written_type\taxioms\tregistered\t'+'\t'.join(roots)]
b=[]
for i,(n,m,k) in sorted(own.items(),key=lambda x:(x[1][1],x[1][0])):
    a=sorted(s for s in sources if i in sources[s])
    ext=sorted(s for s in direct if i in direct[s])
    flag='B' if ext else 'A'
    if n.endswith('._unsafe_rec'):
        assert k=='def' and n=='Grassmannian.DiscreteDrift.drift._unsafe_rec'
        assert not any(i in used[r] for r in roots) and set(incoming.get(i,()))<={i}
        flag='compiler'
    status[k+'_'+flag]+=1
    if k=='thm' and flag=='B':b.append(n)
    lines.append('\t'.join([mods[m],k,n,flag,','.join(a),','.join(ext)]+[str(int(i in used[r])) for r in roots]))
(out/'new-declarations.tsv').write_text('\n'.join(lines)+'\n')
stats=dict(files=len(mods),sourceDAG=len(order),historicalRootsReached=[],counts=status,registeredTheorems=b,
           usedNew={r:len(s) for r,s in used.items()})
print(json.dumps(stats,indent=2,ensure_ascii=False))
(out/'register.json').write_text(json.dumps(stats,indent=2,ensure_ascii=False)+'\n')

