"""Analyze one compiled proof hypergraph. Uses names for cross-build references."""
from collections import Counter, defaultdict
from pathlib import Path
import sys, gzip, json

roots=['Grassmannian.'+x for x in ['theorem11','corollary12','theorem13','theorem14']]
sys.setrecursionlimit(30000)

def analyze(folder):
    names=[]; owner=[]; kinds=[]; tn=[]; bn=[]; deps=[]; groups=[]; roles={}
    with gzip.open(folder/'deps.tsv.gz','rt') as f:
        next(f)
        for row in f:
            i,name,m,k,_,_,t,b,*parts=row.rstrip('\n').split('\t')
            assert int(i)==len(names)
            names.append(name); owner.append(m); kinds.append(k)
            tn.append(int(t)); bn.append(int(b))
            links=[{int(j) for j in p.split(',') if j} for p in parts]
            deps.append(set.union(*links)); groups.append(sum(map(bool,links)))
            if m.partition('.')[0]=='Grassmannian': roles[int(i)]=links
    ids={n:i for i,n in enumerate(names)}
    local=set(roles)
    depths={}
    with (folder/'depth.tsv').open() as f:
        next(f)
        for row in f:
            n,td,bd,p,*_=row.rstrip().split('\t')
            depths[ids[n]]=int(td),int(bd),p=='true'
    assert local <= depths.keys()
    def closure(seed):
        seen=set(); stack=list(seed)
        while stack:
            i=stack.pop()
            if i not in seen:
                seen.add(i); stack.extend(deps[i]-seen)
        return seen
    sets={r:closure([ids[r]]) for r in roots}
    sets['shared']=set.intersection(*sets.values())
    sets['union']=set.union(*(sets[r] for r in roots))
    sets['library']=closure(local)
    # Contract cycles. Record one critical chain for each of three path weights.
    index={}; low={}; stack=[]; active=set(); comp={}; components=[]; lengths=[]; successor=[]
    def visit(i):
        index[i]=low[i]=len(index); active.add(i); stack.append(i)
        for j in sorted(deps[i]):
            if j not in index: visit(j); low[i]=min(low[i],low[j])
            elif j in active: low[i]=min(low[i],index[j])
        if low[i]!=index[i]: return
        members=[]
        while True:
            j=stack.pop(); active.remove(j); members.append(j); comp[j]=len(components)
            if i==j: break
        children={comp[k] for j in members for k in deps[j]}-{len(components)}
        components.append(members)
        weights=(1,int(any(j in local for j in members)),int(any(j in local and kinds[j]=='thm' for j in members)))
        best=[max(children,key=lambda c:(lengths[c][q],-c),default=None) for q in range(3)]
        successor.append(best)
        lengths.append([w+(lengths[c][q] if c is not None else 0) for q,(w,c) in enumerate(zip(weights,best))])
    for i in sorted(local):
        if i not in index: visit(i)
    def chain(nodes,q):
        c=max((comp[i] for i in nodes),key=lambda c:(lengths[c][q],-c))
        path=[]
        while c is not None and lengths[c][q]:
            path.append([names[j] for j in components[c]])
            c=successor[c][q]
        return path
    def stats(nodes):
        own=nodes & local
        th={i for i in own if kinds[i]=='thm'}
        df={i for i in own if kinds[i]=='def'}
        return dict(total=len(nodes),local=len(own),theorems=len(th),definitions=len(df),
          predicates=sum(depths[i][2] for i in df),hyperedges=sum(groups[i] for i in own),
          allEdges=sum(groups[i] for i in nodes),proofObjects=sum(bn[i] for i in th),
          statementObjects=sum(tn[i] for i in th),definitionObjects=sum(bn[i] for i in df),
          maxProofDepth=max((depths[i][1] for i in th),default=0),
          maxTypeDepth=max((depths[i][0] for i in own),default=0),
          depth=max(lengths[comp[i]][0] for i in nodes),
          projectDepth=max(lengths[comp[i]][1] for i in nodes),
          theoremDepth=max(lengths[comp[i]][2] for i in nodes),
          inputs=sum(ids['sorryAx'] in deps[i] for i in nodes),
          upstream=dict(Counter(owner[i].split('.')[0] for i in nodes-local).most_common()),
          upstreamProofObjects=sum(bn[i] for i in nodes-local if kinds[i]=='thm'))
    data={r:stats(nodes) for r,nodes in sets.items()}
    official=json.loads((folder/'summary.json').read_text())
    for r in [*roots,'union','library']:
        for a,b in [('total','reachable'),('local','project'),('depth','depth'),('proofObjects','proofObjects'),
                    ('hyperedges','hyperedges')]:
            assert data[r][a]==official[r][b],(r,a)
    u=sets['union'] & local
    pred=defaultdict(set)
    for i in u:
        for j in deps[i]&u: pred[j].add(i)
    # Treat all four as entrances. In particular, going through 1.1 cannot
    # dominate a node already reachable independently via the root 1.3.
    rootids={ids[r] for r in roots}
    dom={i:({i} if i in rootids else None) for i in u}
    changed=True
    while changed:
        changed=False
        for i in sorted(u-rootids,reverse=True):
            ps=[dom[j] for j in pred[i] if dom[j] is not None]
            if not ps: continue
            d=set.intersection(*ps)|{i}
            if d!=dom[i]: dom[i]=d; changed=True
    cost=Counter(); count=Counter()
    for i in u:
        for d in dom[i]:
            cost[d]+=bn[i] if kinds[i]=='thm' else 0; count[d]+=1
    def top(items,key,k=25):
        return [[names[i],key(i)] for i in sorted(items,key=lambda i:(-key(i),names[i]))[:k]]
    sig=defaultdict(list)
    for i in u:
        if kinds[i]=='thm' and len(roles[i][1]&u)>=3:
            sig[tuple(sorted(roles[i][1]&u))].append(names[i])
    data['analysis']=dict(
        criticalPaths={r:[chain(sets[r],q) for q in range(3)] for r in roots},
        cuts=[[names[i],count[i],cost[i]] for i in sorted(u-rootids,key=lambda i:(-cost[i],i))[:75]],
        central={k:top([i for i in u if kinds[i]==k],lambda i:len(pred[i])) for k in ('thm','def')},
        usedConsumers={names[i]:sorted(names[j] for j in u if i in deps[j]) for i in local if ids['sorryAx'] in deps[i]},
        singleUseCount=sum(len(pred[i])==1 and kinds[i]=='thm' for i in u),
        directUsers={names[i]:sorted(names[j] for j in local if i in deps[j]) for i in local if ids['sorryAx'] in deps[i]},
        singleUse=top([i for i in u if len(pred[i])==1 and kinds[i]=='thm'],lambda i:bn[i]),
        expensive=top([i for i in u if kinds[i]=='thm'],lambda i:bn[i]),
        repeatedPremises=[dict(premises=[names[i] for i in t],consumers=ns) for t,ns in sig.items() if len(ns)>1])
    focus=['arc_unique','propagate_rotation_tests','propagate','recoverPositivePart','homoclinic_zero_germ',
           'positivePart','uniform_of_multiplicative_bounds','analyticRigidity','zeroGerm','zeroGerm_of_crossings','selectPrimeMark','selectSupportedMark',
           'conjugateMember','conjugate_fraction','extendTests','Measures.kleinArea_kleinProj',
           'analyticSupportInclusion','uniformLengthConvergence','simultaneousMoments','penaltyMaximizers',
           'fixedCurveCurrentSequence','orientationCoverIntersection','continuation','denseRigidity',
           'supportInclusion','nearby_support_hit','nearbyOrbitApproximation']
    data['focus']={}
    for n in focus:
        name='Grassmannian.Surfaces.'+n
        if name not in ids: continue
        i=ids[name]
        c=closure([i]); lc=c & local
        data['focus'][n]=dict(reachable=len(lc),proof=sum(bn[j] for j in lc if kinds[j]=='thm'),
          directBody=bn[i],directDepth=depths[i][1],owner=owner[i],inUnion=i in u,
          inputs=sorted(names[j] for j in lc if ids['sorryAx'] in deps[j]))
    data['modules']={}
    for i in local:
        m=data['modules'].setdefault(owner[i],[0,0,0,0])
        m[0]+=1; m[1]+=bn[i] if kinds[i]=='thm' else 0
        if i in u: m[2]+=1; m[3]+=bn[i] if kinds[i]=='thm' else 0
    (folder/'metrics.json').write_text(json.dumps(data,indent=2,sort_keys=True)+'\n')
    print(folder,data['union'],flush=True)

if __name__=='__main__':
    for f in sys.argv[1:]: analyze(Path(f))
