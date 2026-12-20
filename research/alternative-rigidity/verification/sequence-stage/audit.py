"""Audit the exact project/Lean dependency graph exported by tools/Graph.lean.
Run from formalization, passing the verify.py output directory as argv[1].
This augments, and does not modify, the repository checks.
"""
import collections, gzip, hashlib, json, re, sys
from pathlib import Path

D = Path.cwd()
V = Path(__file__).resolve().parent
dest = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else V / 'final'
sys.dont_write_bytecode = True
sys.path.insert(0, str(D/'tools'))
import verify

def ensure(ok, why):
    if not ok: raise RuntimeError(why)

def dump(name, v):
    (dest / name).write_text(json.dumps(v, indent=2, ensure_ascii=False)+'\n')

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def asmod(p):
    return '.'.join(p.relative_to(D).with_suffix('').parts)

baseline=json.loads((V/'baseline/lean.json').read_text())
baseline={k.removeprefix('formalization/'):v for k,v in baseline.items()}
changed=[p for p,h in baseline.items() if not (D/p).is_file() or digest(D/p)!=h]
ensure(changed==['Grassmannian.lean'], f'Unexpected changes to baseline: {changed}')
root=(D/'Grassmannian.lean').read_text()
oldroot=''.join(l for l in root.splitlines(keepends=True)
            if not l.startswith('public import Grassmannian.Paper.Theorem_1_3.Alternative.'))
ensure(hashlib.sha256(oldroot.encode()).hexdigest()==baseline['Grassmannian.lean'], 'Old imports changed')
allfiles=sorted((D/'Grassmannian').rglob('*.lean'))+[D/'Grassmannian.lean']
added=[p for p in allfiles if str(p.relative_to(D)) not in baseline]
newmods=set(map(asmod,added))
dump('new-files.json',{str(p.relative_to(D)):digest(p) for p in added})
files,lines=verify.sources()
imports={}
for p in allfiles:
    m=asmod(p)
    code=verify.source_code(p.read_text())
    imports[m]={n for _,n in verify.IMPORT.findall(code)}
    if m in newmods:
        bad=re.findall(r'\b(?:sorry(?:Ax)?|admit|axiom|unsafe|partial|native_decide|implemented_by|extern|run_tac|run_cmd|ofReduceBool|trustCompiler|bv_decide)\b', code)
        ensure(not bad, f'Unexpected keyword in {m}: {bad}')
def source_deps(root):
    q=collections.deque([[root]])
    paths={}
    while q:
        p=q.popleft()
        m=p[-1]
        if m in paths: continue
        paths[m]=p
        q.extend(p+[d] for d in sorted(imports[m]) if d not in paths)
    return paths

P='Grassmannian.'
A=P+'Surfaces.Alternative.'
Ext=P+'Surfaces.external'
target=P+'Target13'
legacy=list(verify.THEOREMS.values())
old=P+'theorem13'
alt=P+'theorem13_alternative'
ls=P+'theorem13_of_liStaffa'
width=P+'theorem13_of_surface_widths'
jets=P+'theorem13_via_genericJets'
table={old:verify.RIGIDITY,alt:{'LiStaffa'},ls:set(),jets:{'LiStaffa','GenericJets'},width:set()}
for s in ['projected_sequence','dense_tests','dense_projected','scalar_path','single_test',
          'continuous_spectrum','ray_minmax']:
    table[P+'theorem13_of_'+s]=set()
for s in ['target_of_generic_input','target_of_smooth_positive_sums','target_of_projected_mixtures',
          'target_of_base_and_approximation','genericPeriodicApproximation','genericMarkedApproximation',
          'isGδ_markedApproximation','dense_markedApproximation','supportInclusion','fixedMetric',
          'fixedMetric_on_patch','fixedMetric_of_base','periodicDensity','smooth_positive','propagate',
          'nondegenerateReturn_iff_invertible','nondegenerateReturn_iff_exists_smooth_return',
          'SingleTestUpper.exists_admissible','generic_singleTestUpper','TestAbove.mem_closure_interior',
          'dense_testAbove_of_critical','perturb_period','lift_nondegenerate_dense','constant_on_patch',
          'zero_of_constant_germ','invariant_on_conjugate','square_countable_exceptions']:
    table[A+s]=set()
table[A+'genericNondegeneratePeriods']={'GenericJets'}
for s in ['PeriodicRigidity.critical','PeriodicRigidity.periodic_dense','PeriodicRigidity.local_constancy',
          'PeriodicRigidity.constant_from_base','CriticalSelection.exists_segment_models',
          'CriticalSelection.secant_le_of_critical_selection','TwoSheeted.invariant_branch']:
    table[P+s]=set()

class Graph:
    def __init__(self,file):
        self.names=[];self.modules=[];self.kinds=[];self.sizes=[]
        self.edges=[];self.tgt={}
        with gzip.open(file,'rt') as f:
            hdr=next(f).rstrip('\n')
            ensure(hdr.endswith('type\tvalue\tstructural'), hdr)
            for line in f:
                i,n,m,k,_,_,t,b,ty,va,st=line.rstrip('\n').split('\t')
                ensure(int(i)==len(self.names), 'bad row')
                self.names.append(n); self.modules.append(m); self.kinds.append(k);self.sizes.append((int(t),int(b)))
                es=tuple(tuple(map(int,a.split(','))) if a else () for a in (ty,va,st))
                self.edges.append(tuple(set().union(*es)))
                if n in table or n in legacy: self.tgt[n]=set(es[0])
        self.ids={n:i for i,n in enumerate(self.names)}
        self.own={i for i,m in enumerate(self.modules) if m==P[:-1] or m.startswith(P)}
        self.ax={i for i,k in enumerate(self.kinds) if k=='axiom'}
        self.direct={i for i,d in enumerate(self.edges) if self.ids['sorryAx'] in d}
        ensure(not (self.ax & self.own),'project axiom')
    def paths(self,n):
        start=self.ids[n]
        pred={start:None}
        q=collections.deque([start])
        while q:
            cur=q.popleft()
            for j in self.edges[cur]:
                if j not in pred:
                    pred[j]=cur
                    q.append(j)
        return pred
    def ns(self,indices): return sorted(self.names[i] for i in indices)
    def fingerprints(self,roots):
        result={}
        for n in roots:
            ids=set(self.paths(n))
            h=hashlib.sha256()
            for i in sorted(ids & self.own,key=self.names.__getitem__):
                row=[self.names[i], self.modules[i], self.kinds[i], self.sizes[i], self.ns(self.edges[i])]
                h.update((json.dumps(row)+'\n').encode())
            result[n]={'reachable':len(ids),'project':len(ids & self.own),'project_dependency_digest':h.hexdigest()}
        return result

def route(g,p,i):
    r=[]
    while i is not None:
        r.append(g.names[i]);i=p[i]
    return list(reversed(r))

print('Checking original and augmented proof graphs',flush=True)
before=Graph(V/'baseline/deps.tsv.gz').fingerprints(legacy)
g=Graph(dest/'deps.tsv.gz')
after=g.fingerprints(legacy)
dump('regression.json',{'baseline':before,'current':after})
ensure(before==after,'Regression in legacy graphs. See regression.json')
ensure(g.tgt[old]==g.tgt[alt] and g.ids[target] in g.tgt[alt],'Target13 missing')
out={};sp={};uses={};parts={}
for n,inputs in table.items():
    ensure(n in g.ids, 'missing '+n)
    root=g.ids[n]
    ensure(g.kinds[root]=='thm','wrong declaration kind '+n)
    if n.startswith(P+'theorem13') or n.startswith(A+'target_of_'):
        ensure(g.ids[target] in g.tgt[n], 'wrong target '+n)
    paths=g.paths(n);ids=set(paths);own=ids & g.own
    axioms=g.ns(ids & g.ax);opened=g.ns(ids & g.direct)
    ensure(set(axioms)<=verify.STANDARD|({'sorryAx'} if inputs else set()), 'nonstandard axiom '+n)
    ensure(set(opened)=={Ext+t for t in inputs},f'{n}: {opened}')
    ensure(not (set(legacy)-{n} & set(g.ns(own))), 'legacy proof reached by '+n)
    mods=collections.Counter(g.modules[i] for i in own)
    if n!=old:
        ensure(not any(m.endswith('.Theorem_1_3.Proof') or '.Theorem_1_4.' in m or
                       '.Theorem_1_1.' in m or '.Theorem_1_2.' in m for m in mods), 'wrong branch '+n)
    si=source_deps(g.modules[root])
    sr={m:v for m,v in sorted(si.items()) if m.startswith(verify.EXTERNAL)}
    out[n]=dict(reachable=len(ids),project=len(own),projectModules=len(mods),
        projectTheorems=sum(g.kinds[i]=='thm' for i in own),
        proofObjects=sum(g.sizes[i][1] for i in own if g.kinds[i]=='thm'),
        axioms=axioms,open=opened,sourceModules=len(si),sourceExternal=sorted(sr))
    if n in (old,alt,jets,ls,width,A+'target_of_smooth_positive_sums'):
        parts[n]=own
        uses[n]=mods
        sp[n]=dict(source=sr,proof={g.names[i]:route(g,paths,i)+['sorryAx'] for i in sorted(ids & g.direct)})
        print(n, len(own), 'project declarations,',len(opened),'registered inputs',flush=True)
for name in [alt,ls,width]:
    ensure(not any('.Lemma_4_1.' in m or '.Lemma_4_3.' in m or '.Proposition_4_2.' in m
                   for m in uses[name]), 'unexpected analytic, twist or homoclinic criterion in '+name)
ensure(not any(g.modules[i] in newmods for i in parts[old]),'legacy depends on new branch')
ensure(all(g.modules[i] not in newmods for i in g.direct),'new admitted declaration')
for n in (old,alt,ls,width):
    if n!=old:
        print(n,'common with historical:',len(parts[n]&parts[old]),'unique to new:',len(parts[n]-parts[old]))
dump('closures.json',out)
dump('paths.json',sp)
keys=list(parts)
with (dest/'modules.tsv').open('w') as f:
    f.write('module\t'+'\t'.join(keys)+'\n')
    for m in sorted(set().union(*(set(c) for c in uses.values()))):
        f.write(m+'\t'+'\t'.join(str(uses[n][m]) for n in keys)+'\n')
with gzip.open(dest/'declarations.tsv.gz','wt') as f:
    f.write('module\tname\tkind\t'+'\t'.join(keys)+'\n')
    for i in sorted(set().union(*parts.values()),key=lambda i:(g.modules[i],g.names[i])):
        f.write('\t'.join([g.modules[i],g.names[i],g.kinds[i]]+[str(int(i in parts[n])) for n in keys])+'\n')
with (dest/'reuse.tsv').open('w') as f:
    f.write('project module\tdeclaration\n')
    for i in sorted(parts[alt],key=lambda i:(g.modules[i],g.names[i])):
        if any(t in g.modules[i] for t in ('Stable','Proposition_4_4','Lemma_3_1','PoincareMap')):
            f.write(g.modules[i]+'\t'+g.names[i]+'\n')
dump('scope.json',dict(old=len(parts[old]),alternative=len(parts[alt]),shared=len(parts[old]&parts[alt]),
    oldOnly=len(parts[old]-parts[alt]),newOnly=len(parts[alt]-parts[old]),newModules=len(added),
    newSourceLines=sum(len(p.read_text().splitlines()) for p in added),files=files,lines=lines,
    originalTheorems=list(before),projectInputs=g.ns(g.own & g.direct),addedImports=
    sum(1 for r in (D/'Grassmannian.lean').read_text().splitlines() if 'Theorem_1_3.Alternative.' in r)))
print(f'PASS. {len(added)} new modules, {len(table)} proof closures and 4 unchanged legacy fingerprints.')
