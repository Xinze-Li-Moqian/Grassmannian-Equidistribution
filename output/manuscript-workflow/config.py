from pathlib import Path
import csv,re,hashlib,subprocess,sys,os,shutil,json,zipfile,difflib
W=Path(__file__).resolve().parent
O=W.parents[1]/'overleaf'
_live=W/'live.path'
# A missing workspace never selects the delivery as a writable working copy.
L=Path(os.environ.get('LIVE') or (_live.read_text().strip() if _live.is_file() else str(W/'NO_LIVE_WORKTREE')))
B=W/'stage0'/'source'
S=W/'stage1'/'source'
def digest(b):return hashlib.sha256(b).hexdigest()
def read(name,root=W):
 with (root/(name+'.csv')).open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def write(name,rows,root=W):
 with (root/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=rows[0].keys());w.writeheader();w.writerows(rows)
def tex(root):
 return {str(f.relative_to(root)):digest(f.read_bytes()) for f in sorted(root.rglob('*.tex'))}
def flat(root,f='main.tex',seen=None,fig=True):
 if seen is not None:seen.append(f)
 def expand(m):
  name=m[1]+'.tex'
  if not fig and name.startswith('figures/'):return ''
  return flat(root,name,seen,fig)
 return re.sub(r'\\input\{([^}]+)\}%?\n?',expand,(root/f).read_text())
def labels(d):
 return {k:(n,p) for k,n,p in re.findall(r'^\\newlabel\{([^{}]+)\}\{\{(.*?)\}\{(\d+)\}',(d/'main.aux').read_text(),re.M)}
def snapshot(root,dest):
 with zipfile.ZipFile(dest,'w',compression=zipfile.ZIP_DEFLATED) as z:
  for f in tex(root):z.write(root/f,f)
def log(s):
 with (W/'PROGRESS.md').open('a') as f:f.write(s+'\n\n')
