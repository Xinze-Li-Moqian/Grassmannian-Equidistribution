"""Bundle only the portable, local review evidence. No repository, credentials or installed-user files."""
from paper import *
import posixpath, tempfile
if not __debug__: raise SystemExit('Use a regular Python interpreter.')
names=set()
def add(pattern):
 pp=[q for q in N.glob(pattern) if q.is_file()]
 assert pp,pattern
 for p in pp:
  assert p.resolve()==p and N in p.parents
  name=p.relative_to(N).as_posix()
  assert not any(x.startswith('.') for x in Path(name).parts)
  names.add(name)
for m in (
 'REPORT.md RESUME.md MATH.md NOTATION.md PROGRESS.md STYLE.md ISSUES.md SOURCES.md CANDIDATES.md units.csv assets.csv verify.py '
 'checks/report.log checks/reader/content.json checks/reader/reader-qa.json checks/reader/fig16.png checks/reader/start.png checks/reader/symbols.png checks/reader/norm.png checks/reader/definition.png checks/reader/mult390.png '
 'checks/calibration-notes.md checks/U0*-pilot.diff checks/previews/*.tex checks/previews/*.pdf checks/previews/*.png candidates/*.tex '
 'stage0/source/sections/*.tex records/status.csv records/first-checks.csv units/U???/review.md units/U???/paragraphs.csv units/U???/source.diff '
 'base/source/**/*.tex base/source.zip base/revision.txt base/inputs.csv base/units.csv base/assets.csv '
 'final/source/**/*.tex final/source.zip final/*.json final/*.csv final/overleaf.txt final/source-commit.txt final/report.pdf final/review.html final/manuscript.diff '
 'reports/*.tex reports/fonts.txt report-build.sh reports/page-*.png '
 'checks/first-clean/pages/page-33.png checks/first-clean/pages/page-34.png checks/anchor-split/pages/page-33.png checks/anchor-split/pages/page-34.png').split():
 add(m)
for d in ['base','final','checks/stock','checks/remote']:
 for suffix in ['main.pdf','main.log','main.aux','main.toc','main.out','stable.aux','stable.toc','stable.out','info.txt','fonts.txt']:
  add(d+'/'+suffix)
for r in table(N/'records/first-checks.csv'):
 assert r['run'].startswith('units/')
 for sub in ('result.json','change.diff','source/**/*.tex','main.pdf','main.log'):
  add(r['run']+'/'+sub)
assert len([n for n in names if n.endswith('/review.md')])==25
assert not any(any(v in n for v in ['.git','AGENTS.md','live.path','local.json','review-package','preexisting','status.txt','__pycache__']) for n in names)
links=[]
for n in sorted(names):
 p=N/n
 if n.endswith('.zip'):
  with zipfile.ZipFile(p) as z:
   assert all(q.filename.endswith('.tex') and not q.filename.startswith('/') and '..' not in q.filename for q in z.infolist() if not q.is_dir())
 if not n.endswith(('.png','.pdf','.zip')):
  raw=p.read_bytes().replace(b'\n',b'')
  for k in [b'/Users/',b'/private/tmp/',Path.home().name.encode(),L.parent.name.encode(),b'ghp_',b'github_pat_',b'Authorization: Basic',b'git@git.overleaf.com/']:
   assert k not in raw,(n,k)
 if not n.endswith('.md'):continue
 for dest in re.findall(r'\[[^\]\n]*\]\(([^)\n]+)\)',p.read_text()):
  if dest.startswith(('http://','https://')):continue
  path,_,frag=dest.partition('#')
  target=posixpath.normpath(posixpath.join(posixpath.dirname(n),path)) if path else n
  assert target in names|{'DELIVERY.sha256'},(n,dest,target)
  if frag:
   assert target.endswith('.pdf') and re.fullmatch('page=[0-9]+',frag)
   assert 0<int(frag.split('=')[1])<=({'base/main.pdf':46,'final/main.pdf':47,'final/report.pdf':5}.get(target,1))
  links.append((n,target,frag))
print('relative links',len(links),'verified')
names=sorted(names)
inventory={n:h(N/n) for n in names}
def sums(inv):
 return ''.join(v+'  '+k+'\n' for k,v in inv.items())
(N/'DELIVERY.sha256').write_text(sums(inventory))
stage=F/'review-package.working'
with zipfile.ZipFile(stage,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=6) as z:
 for n in names+['DELIVERY.sha256']:
  entry=zipfile.ZipInfo('currents/'+n,(2026,12,19,4,10,0))
  entry.external_attr=0o100644<<16
  z.writestr(entry,(N/n).read_bytes(),compress_type=zipfile.ZIP_DEFLATED,compresslevel=6)
with zipfile.ZipFile(stage) as z:
 assert z.testzip() is None
 assert all(sha(z.read('currents/'+k))==v for k,v in inventory.items())
stage.replace(F/'review-package.zip')
outer=['DELIVERY.sha256','final/main.pdf','final/source.zip','final/report.pdf','final/review.html','final/review-package.zip','final/notation.csv','final/changes.csv','REPORT.md','verify.py']
(N/'SHA256SUMS').write_text(sums({k:h(N/k) for k in outer}))
print(len(inventory),'files,', (F/'review-package.zip').stat().st_size,'bytes in archive')

