from config import *
import posixpath
from collections import Counter
F=W/'final'
names=set()
def grab(pattern,require=True):
 files=[x for x in W.glob(pattern) if x.is_file()]
 if require:assert files,pattern
 for p in files:
  rel=p.relative_to(W).as_posix()
  assert not p.is_symlink()
  assert not any(z.startswith('.') for z in Path(rel).parts),rel
  assert p.resolve()==p and W in p.parents
  names.add(rel)
for pat in ['*.md','units.csv','assets.csv','verify_delivery.py','formula.py','display-audit.py','samples.py','paragraphs.py','reading.py','config.py','original/*.csv','candidates/*.tex',
            'stage0/source/**/*.tex','stage1/source/**/*.tex','final/source/**/*.tex',
            'final/*.csv','final/*.json','final/*.diff','final/review.html','final/report.pdf',
            'final/pages/page-*.png','final/fonts.txt','final/info.txt','final/commits.txt','final/source-commit.txt','final/stable.aux','final/stable.out','final/stable.toc',
            'checks/calibration-notes.md','checks/STYLE-before-calibration.md','checks/U0*-pilot.*','checks/decisions.txt','checks/figure-decisions.txt',
            'checks/previews/*.tex','checks/previews/*.pdf','checks/previews/*.png','checks/section-*.tex','checks/sector/figure.png','checks/specification/figure.png',
            'checks/reader/reader-qa.json','checks/reader/report.txt','checks/reader/report-*.png',
            'checks/extraction/style.sha256','checks/front/style.sha256','checks/front/review.md','checks/front/revision.diff']:
 grab(pat)
for folder in ['units/U???','checks/history/U???/1']:
 for fn in ['*.csv','build-result.txt','context.json','review.md','style.sha256','revision.diff']:
  grab(folder+'/'+fn)
for folder in ['stage0','stage1','anchors','final','units/U???','checks/history/U???/1','checks/front','checks/stock','checks/remote','checks/first-visual','checks/referee-first','checks/before-mapping','checks/extraction']:
 for ext in ['log','pdf','aux','out','toc']:grab(folder+'/main.'+ext)
 if folder not in ['checks/stock','checks/remote']:grab(folder+'/source.zip')
 if folder in ('stage0','stage1','anchors'):grab(folder+'/*.csv')
for f in ['checks/first-visual','checks/before-mapping']:
 grab(f+'/page-metrics.csv')
grab('checks/referee-first/inputs.csv')
assert not [n for n in names if 'preexisting' in n or 'live.path' in n or 'AGENTS' in n or 'local-retained' in n or 'review-package' in n]
assert len([n for n in names if n.startswith('units/') and n.endswith('/main.pdf')])==25
def payload(n):
 source=(W/n).read_bytes()
 if n.endswith('.log'):
  source=source.replace(str(W).encode(),b'<WORK>').replace(str(Path.home()).encode(),b'<HOME>').replace(str(L.parent).encode(),b'<TMP>')
 if n.endswith(('.md','.html','.tex','.csv','.log','.aux','.out','.toc','.txt','.diff','.py','.json')):
  for pattern in (b'/Users/',b'/private/tmp/',b'ghp_',b'github_pat_',b'Authorization: Basic',b'git@git.overleaf.com/'):
   assert pattern not in source,(n,pattern)
 return source
# Check every relative Markdown link against the precise membership of the zip.
links=[]
for n in sorted(names):
 if not n.endswith('.md'):continue
 s=(W/n).read_text()
 for dest in re.findall(r'\[[^\]\n]*\]\(([^)\n]+)\)',s):
  if dest.lower().startswith(('https://','http://')):continue
  p,_,frag=dest.partition('#')
  path=posixpath.normpath(posixpath.join(posixpath.dirname(n),p)) if p else n
  assert path in names,(n,dest,path)
  if frag:
   assert frag.lower() in {q.strip().lower().replace(' ','-') for q in re.findall('^#+ (.+)$',(W/path).read_text(),re.M)},(n,dest)
  links.append((n,dest))
print('links OK',len(links))
sums=[]
tmp=F/'review-package.test'
with zipfile.ZipFile(tmp,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=6) as z:
 for n in sorted(names):
  b=payload(n)
  if n.endswith('.zip'):
   with zipfile.ZipFile(W/n) as zz:
    assert all(x.endswith(('.tex','/')) and not x.startswith('/') and '..' not in x for x in zz.namelist())
  z.writestr(n,b)
  sums.append(digest(b)+'  '+n)
 z.writestr('CHECKSUMS.sha256','\n'.join(sums)+'\n')
with zipfile.ZipFile(tmp) as z:
 assert z.testzip() is None
 assert len(z.namelist())==len(sums)+1
 assert {k:digest(z.read(k)) for k in names}=={row.split('  ',1)[1]:row.split('  ',1)[0] for row in sums}
tmp.replace(F/'review-package.zip')
print('archive',len(names)+1,(F/'review-package.zip').stat().st_size,'bytes')
out=['final/source.zip','final/main.pdf','final/report.pdf','final/review.html','REPORT.md','STYLE.md','units.csv','assets.csv','final/review-package.zip']
(W/'DELIVERY.sha256').write_text('\n'.join(digest((W/n).read_bytes())+'  '+n for n in out)+'\n')
print('delivery', (W/'DELIVERY.sha256').read_text())
