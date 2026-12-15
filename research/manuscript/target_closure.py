"""Follow each entry's type edges, then all dependencies of those definitions."""
from pathlib import Path
import gzip, json, sys

def targets(folder):
    src=json.loads((folder/'sources.json').read_text())
    names,modules,graph,types=[],[],[],{}
    roots={'Grassmannian.'+suffix for suffix in ['theorem11','corollary12','theorem13','theorem14']}
    with gzip.open(folder/'deps.tsv.gz','rt') as f:
        next(f)
        for line in f:
            i,n,m,_,_,_,_,_,t,v,s=line.rstrip('\n').split('\t')
            if len(names)!=int(i):
                raise ValueError('invalid id')
            names.append(n)
            modules.append(m)
            def numbers(x):
                return list(map(int,x.split(','))) if x else []
            if n in roots:
                types[n]=numbers(t)
            graph.append(numbers(t)+numbers(v)+numbers(s))
    if types.keys()!=roots:
        raise ValueError('missing public theorem')
    result={}
    for root,edges in types.items():
        reached=set()
        todo=edges.copy()
        while todo:
            i=todo.pop()
            if i in reached:
                continue
            reached.add(i)
            todo.extend(graph[i])
        if any(names[i]=='sorryAx' for i in reached):
            raise ValueError('admitted mathematical statement')
        project={i for i in reached if modules[i].split('.')[0]=='Grassmannian'}
        sources={modules[i].replace('.','/')+'.lean' for i in project}
        result[root]=dict(names=sorted(names[i] for i in project),
                          files={f:src[f] for f in sorted(sources)})
    return result

if __name__=='__main__':
    out=Path(sys.argv[1])
    first,second,third=[targets(Path(p)) for p in sys.argv[2:]]
    if not first==second==third:
        raise ValueError('target definitions changed, inspect before accepting')
    for root,entry in first.items():
        print(root,len(entry['names']),len(entry['files']))
    out.write_text(json.dumps(first,indent=2)+'\n')
