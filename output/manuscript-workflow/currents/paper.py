from pathlib import Path
from collections import Counter,defaultdict
from datetime import datetime,timezone
import csv, hashlib, re, subprocess, shutil, zipfile, os, json, sys
N=Path(__file__).resolve().parent
W=N.parent
B=N/'base'
F=N/'final'
L=Path(os.environ.get('L',str(N/'final'/'source')))
O=W.parents[1]/'overleaf'
C=N/'checks/build'
S=B/'source'
def sha(b):return hashlib.sha256(b).hexdigest()
def h(p):return sha(p.read_bytes())
def table(p):
 with p.open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def save(p,rows,fields=None):
 with p.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=fields or list(rows[0]))
  w.writeheader()
  w.writerows(rows)
def dump(p,a):p.write_text(json.dumps(a,ensure_ascii=False,indent=2)+'\n')
def log(msg):
 with (N/'PROGRESS.md').open('a',encoding='utf-8') as f:f.write('\n- '+datetime.now(timezone.utc).strftime('%m-%d %H:%M UTC')+' '+msg+'\n')
def tex(root):return {p.relative_to(root).as_posix():h(p) for p in sorted(root.rglob('*.tex'))}
def inz(p):
 with zipfile.ZipFile(p) as z:return {n:sha(z.read(n)) for n in z.namelist() if not n.endswith('/')}
def expand(root):
 order=[]
 def sub(n):
  assert n not in order and '..' not in n and not n.startswith('/'),n
  order.append(n)
  return re.sub(r'\\input\{([^}]+)\}%?\n?',lambda m:sub(m[1]+'.tex'),(root/n).read_text())
 s=sub('main.tex')
 assert set(order)==set(tex(root))
 return s,order
def files(root):
 return [dict(file=f,sha256=h(root/f)) for f in expand(root)[1]]
def labels(d):
 out={}
 for r in (d/'main.aux').read_text().splitlines():
  if not r.startswith(r'\newlabel{'):continue
  if r.startswith(r"\newlabel{tocindent"):continue
  m=re.fullmatch(r'\\newlabel\{([^}]+)\}\{\{(.+?)\}\{(\d+)\}\{.*\}\{([^}]+)\}\{\}\}',r)
  assert m,r
  assert m[1] not in out
  out[m[1]]=dict(number=m[2],page=int(m[3]),dest=m[4])
 return out
def warnings(d):
 return re.findall(r'^.*(?:Warning|[OU][^\n]*full \\[hv]box|Missing character|^!|Error:).*$',(d/'main.log').read_text(),re.M)
source0=tex(S)
us={r['id']:r for r in table(B/'units.csv')}
assets={r['id']:r for r in table(B/'assets.csv')}
A=W/'section-4'
model=assets['A017']['source']
def diff(a,b):return {k for k in set(a)|set(b) if a.get(k)!=b.get(k)}
def inventory(p):return {x.relative_to(p).as_posix():h(x) for x in p.rglob('*') if x.is_file()}
keys=[f'U{i:03}' for i in (17,18,19,16,20,21,22,25,3)]
paths={k:us[k]['source'] for k in us}
changed_files={paths[k] for k in keys}|{model,'macros.tex','references.tex'}
work=N/'work'
def un(n):return paths[f'U{int(n):03}']
def w(n):return work/un(n)
def orig(n):return (S/un(n)).read_text()
def part(s,a,b):
 i=s.index(a);j=s.index(b,i+len(a));return s[i:j]
def swap(s,a,b,z):
 t=part(s,a,b);return s.replace(t,z,1)
def once(s,a,b):
 assert s.count(a)==1,a
 return s.replace(a,b)
def normalized(s):return ' '.join(s.split())

R=F/'source'
uid=lambda n:'U%03d'%int(n)
