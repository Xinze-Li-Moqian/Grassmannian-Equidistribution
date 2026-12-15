"""Import closure by source, distinct from proof-term reachability."""
from pathlib import Path
import re, sys, json, hashlib

def inventory(root):
    files = sorted(root.glob('Grassmannian/**/*.lean')) + [root/'Grassmannian.lean']
    modules = {'.'.join(p.relative_to(root).with_suffix('').parts):p for p in files}
    deps = {m:set(re.findall(r'^(?:public |private )?import (?:all )?(Grassmannian[.\w]+)',p.read_text(),re.M))
            for m,p in modules.items()}
    core = set()
    todo = ['Grassmannian.Paper.Main']
    while todo:
        m = todo.pop()
        if m not in core:
            core.add(m)
            todo.extend(deps[m])
    return {str(p.relative_to(root)):dict(core=m in core,lines=len(p.read_bytes().splitlines()),
            sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for m,p in modules.items()}

if __name__=='__main__':
    data=inventory(Path(sys.argv[1]))
    print(len(data),sum(x['lines'] for x in data.values()),
          sum(x['core'] for x in data.values()),sum(x['lines'] for x in data.values() if x['core']))
    Path(sys.argv[2]).write_text(json.dumps(data,indent=2)+'\n')
