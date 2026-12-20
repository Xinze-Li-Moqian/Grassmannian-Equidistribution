"""Assemble the portable review package. Emit only reviewed files, without local paths."""
from paper import *
import posixpath,tempfile
if not __debug__:raise RuntimeError('Run without -O')
names=set()
def add(pattern,exclusion=None):
 a=[p for p in N.glob(pattern) if p.is_file() and p.name!=exclusion]
 assert a,pattern
 for p in a:
  assert p==p.resolve() and N in p.parents
  n=p.relative_to(N).as_posix()
  assert not any(part.startswith('.') for part in Path(n).parts)
  names.add(n)
for name in ('REPORT.md','PROGRESS.md','STYLE.md','RESUME.md','ISSUES.md','MATH.md','SOURCES.md','CANDIDATES.md','units.csv','assets.csv','verify.py',
 'stage0/statements.csv','stage0/source/sections/*.tex','checks/calibration-notes.md','checks/U0*-pilot.diff',
 'checks/sector/figure.png','checks/specification/figure.png','checks/previews/*.pdf','checks/previews/*.tex','checks/previews/*.png',
 'candidates/*.tex','checks/reader/reader-qa.json','checks/reader/*.png','checks/verify-test.json',
 'final/main.pdf','final/source.zip','final/source/**/*.tex','final/pages/page-*.png','final/report.pdf','final/review.html',
 'final/*.csv','final/*.json','final/manuscript.diff','final/source-commit.txt','final/overleaf.txt','final/fonts.txt','final/info.txt',
 'reports/page-*.png','reports/fonts.txt','reports/report.log','base/source.zip','base/source/**/*.tex','base/inputs.csv',
 'units/U???/paragraphs.csv','units/U???/review.md','checks/figure/source/**/*.tex',
 'before/source.zip','before/source/**/*.tex','before/head.txt','before/main.pdf','before/inputs.csv',
 'base/revision.txt','final/figure-9.pdf','final/figure-9.png','supplied/ks-plate.tex','final/figure-12.pdf','final/figure-12.png','before/notation-*','supplied/figure.tex'):
 add(name)
add('reports/*.tex',exclusion='umath.tex')
for p in ('base','final','checks/remote','checks/stock'):
 for ext in ['pdf','log','aux','out','toc']:add(p+'/main.'+ext)
 for ext in ['aux','out','toc']:add(p+'/stable.'+ext)
assert len([n for n in names if n.startswith('units/') and n.endswith('/review.md')])==25
assert not [n for n in names if any(x in n for x in ['.git','live.path','local-files','AGENTS.md','review-package','preflight','status.txt','install/'])]
def payload(n):
 b=(N/n).read_bytes()
 if n.endswith('.log'):
  for path,key in [(N,'<REVIEW>'),(W,'<WORK>'),(Path.home(),'<HOME>'),(L.parent,'<TMP>')]:
   # pdfTeX may wrap at column 79, including inside a path.
   pattern=b'\\n?'.join(re.escape(bytes([k])) for k in str(path).encode())
   b=re.sub(pattern,key.encode(),b)
 if n.endswith('.zip'):
  with zipfile.ZipFile(N/n) as zz:
   assert all(q.filename.endswith('.tex') and not q.filename.startswith('/') and '..' not in q.filename for q in zz.infolist() if not q.is_dir())
 if n.endswith(('.log','.md','.csv','.txt','.json','.tex','.aux','.out','.toc','.diff','.html','.py')):
  flat=b.replace(b'\n',b'')
  for token in [b'/Users/',b'/private/tmp/',Path.home().name.encode(),L.parent.name.encode(),b'ghp_',b'github_pat_',b'Authorization: Basic',b'git@git.overleaf.com/']:
   assert token not in flat,(n,token)
 return b
links=[]
for f in sorted(names):
 if not f.endswith('.md'):continue
 for dest in re.findall(r'\[[^\]\n]*\]\(([^)\n]+)\)',(N/f).read_text()):
  if dest.lower().startswith(('https://','http://')):continue
  p,_,frag=dest.partition('#')
  t=posixpath.normpath(posixpath.join(posixpath.dirname(f),p)) if p else f
  assert t in names,(f,dest,t)
  if t.endswith('.pdf') and frag:
   assert re.fullmatch(r'page=\d+',frag),(t,frag)
  elif frag:assert frag.lower() in {q.lower().replace(' ','-') for q in re.findall('^#+ (.+)$',(N/t).read_text(),re.M)}
  links.append((f,dest))
print('Relative links',len(links))
tmp=F/'review-package.working'
sums={}
with zipfile.ZipFile(tmp,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=6) as z:
 def emit(n,b):
  entry=zipfile.ZipInfo(n,(2026,12,19,1,30,0))
  entry.external_attr=0o100644<<16
  entry.compress_type=zipfile.ZIP_DEFLATED
  z.writestr(entry,b)
 for n in sorted(names):
  b=payload(n);emit(n,b);sums[n]=sha(b)
 emit('CHECKSUMS.sha256',('\n'.join(h+'  '+name for name,h in sums.items())+'\n').encode('utf-8'))
with zipfile.ZipFile(tmp) as z:
 assert z.testzip() is None and len(z.namelist())==len(sums)+1 and {n:sha(z.read(n)) for n in sums}==sums
 dest=Path(tempfile.mkdtemp(prefix='release.',dir=L.parent))
 z.extractall(dest)
 print('Check extracted contents',dest,flush=True)
subprocess.run([sys.executable,'verify.py','--compare',str(O)],cwd=dest,check=True)
tmp.replace(F/'review-package.zip')
print('Verified archive',len(sums)+1,(F/'review-package.zip').stat().st_size,'bytes')
deliver=['final/figure-12.pdf','final/figure-12.png','final/geometry.json','final/changed-paragraphs-delta.csv','final/figure-9.pdf','final/figure-9.png','final/source.zip','final/main.pdf','final/report.pdf','final/review.html','REPORT.md','STYLE.md','units.csv','assets.csv','final/notation.csv','final/changed-paragraphs.csv','final/review-package.zip']
(N/'DELIVERY.sha256').write_text('\n'.join(h(N/n)+'  '+n for n in deliver)+'\n')

