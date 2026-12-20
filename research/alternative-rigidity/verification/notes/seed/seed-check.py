from pathlib import Path
from hashlib import sha256
import json
import re
import sys

root = Path(__file__).resolve().parent
basic = Path(sys.argv[1]) if len(sys.argv)>1 else root.parent / 'zero/NoWidth/Basic.lean'
names = 'SmoothBranch SeedRecurrence SeedRecenter SeedPatch Seed TorusRank TorusDensity BandDensity SeedAudit'.split()
sig = lambda path: sha256(path.read_bytes()).hexdigest()
results = {'shared_interface_sha256': sig(basic), 'order': names, 'modules':{}}
for i, name in enumerate(names):
    source = root / (name + '.lean')
    log = root / (name + '.log')
    text = source.read_text()
    imports = re.findall(r'^(?:public )?import (?:all )?([\w.]+)', text, flags=re.M)
    dependencies = [item for item in imports if item in names]
    assert all(names.index(item)<i for item in dependencies), (name, dependencies)
    tokens = re.findall(r'\b(?:sorry|sorryAx|admit|axiom|unsafe|implemented_by)\b|^set_option\b.*$', text, flags=re.M)
    assert not tokens, (name, tokens)
    assert not re.search(r'error|warning|sorryAx', log.read_text()), name
    results['modules'][name] = dict(sha256=sig(source), imports=imports, local_dependencies=dependencies,
        forbidden_tokens=tokens, log_sha256=sig(log), source_lines=len(text.splitlines()))
found = dict(re.findall(r"'([^']+)' depends on axioms: \[([^\]]+)\]", (root / 'SeedAudit.log').read_text()))
assert len(found)==10
for k,v in found.items():
    found[k] = [a.strip() for a in v.split(',')]
    assert set(found[k]) == {'propext', 'Classical.choice','Quot.sound'}, (k,v)
results['audited_declarations'] = found
results['scope'] = 'Local import order, direct forbidden-token scan, diagnostics and Lean #print axioms. Full project graph is audited separately.'
(root / 'seed-check.json').write_text(json.dumps(results,ensure_ascii=False,indent=2)+'\n')
print('Acyclic local imports, no forbidden tokens or diagnostics in', len(names), 'files')
print('Lean axiom sets verified for',len(found),'declarations')
