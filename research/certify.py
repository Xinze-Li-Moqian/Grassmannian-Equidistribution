"""Cross-check the recorded kernel replays and emit per-row reachability masks."""
from pathlib import Path
from hashlib import sha256
import gzip, json, re, subprocess

root=Path(__file__).resolve().parent
roots=['Grassmannian.'+k for k in ['theorem11','corollary12','theorem13','theorem14']]
revisions=dict(baseline='3499e9c5',eight='51b3f235',optimized='8ceee42a')

def certify(scope,rev):
    p=root/scope
    replay=(p/'replay.log').read_text()
    assert replay.strip().endswith('Kernel replay passed.'),p
    skipped=set(re.findall('^Skipped executable (.*)$',replay,re.M))
    size=int(re.search('Replaying (\\d+) constants',replay)[1])
    stats=json.loads((p/'independent.json').read_text())
    assert stats['library']['project']==size+len(skipped)
    graph=gzip.open(p/'deps.tsv.gz').read()
    names=[]; edges=[]; local=set()
    for row in graph.decode().split('\n')[1:]:
        if not row: continue
        i,n,m,_,_,_,_,_,*links=row.split('\t')
        assert len(names)==int(i)
        names.append(n)
        if m.split('.')[0]=='Grassmannian': local.add(int(i))
        edges.append([int(j) for col in links for j in col.split(',') if j])
    mask=[0]*len(names)
    for i,r in enumerate(roots):
        bit=1<<i
        queue=[names.index(r)]
        while queue:
            j=queue.pop()
            if mask[j]&bit: continue
            mask[j]|=bit
            queue.extend(edges[j])
        assert sum(bool(x&bit) for x in mask)==stats[r]['reachable']
    covered={i for i,b in enumerate(mask) if b}
    assert len(covered)==stats['union']['reachable']
    assert len(local & covered)==stats['union']['project']
    assert sum(x==15 for x in mask)==stats['shared']['reachable']
    assert not skipped.intersection(names[i] for i in covered)
    assert skipped <= {names[i] for i in local}
    contents='id\trootMask\n'+''.join(f'{i}\t{b}\n' for i,b in enumerate(mask) if b)
    (p/'membership.tsv.gz').write_bytes(gzip.compress(contents.encode(),mtime=0))
    inv=json.loads((p/'sources.json').read_text())
    # Read the Git revision as a stream, independently of checkout paths.
    import tarfile, io
    def git(*args): return subprocess.check_output(['git',*args],cwd=root.parent)
    archive=git('archive',rev,'formalization')
    with tarfile.open(fileobj=io.BytesIO(archive)) as tar:
        fresh={f.name[len('formalization/'):]:sha256(tar.extractfile(f).read()).hexdigest()
            for f in tar if f.isfile() and f.name.startswith('formalization/Grassmannian')
            and f.name.endswith('.lean')}
    assert inv==fresh
    result=dict(revision=git('rev-parse',rev).strip().decode(),graphSHA256=sha256(graph).hexdigest(),
                projectFiles=len(inv),kernelReplayed=size,skippedOutsideFour=len(skipped),
                masks={str(n):mask.count(n) for n in range(1,16)})
    (p/'certificate.json').write_text(json.dumps(result,indent=2)+'\n')
    print(scope,result)
for scope,rev in revisions.items(): certify(scope,rev)
