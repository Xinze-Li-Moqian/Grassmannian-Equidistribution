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
unit=us['U014']['source']
model='figures/04-rigidity/40-finding-orbit/05-ks-transversality.tex'
key='fig:ks-transversality'
assets['A027']=dict(id='A027',unit='U014',location='4.4.1',kind='figure',label=key,source=model,status='new',subject='Kupka–Smale 条件与同宿、异宿交点',host='def:kupka-smale',title=us['U014']['title'])
A=W/'return-models'
def diff(a,b):return {k for k in set(a)|set(b) if a.get(k)!=b.get(k)}
def inventory(p):return {x.relative_to(p).as_posix():h(x) for x in p.rglob('*') if x.is_file()}
