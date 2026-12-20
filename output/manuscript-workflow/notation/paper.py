from pathlib import Path
from collections import Counter,defaultdict
from datetime import datetime,timezone
import csv, hashlib, re, subprocess, shutil, zipfile, os, json, sys
N=Path(__file__).resolve().parent
W=N.parent
B=N/'base'
F=N/'final'
L=Path((N/'live.path').read_text().strip())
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
contact='figures/04-rigidity/20-hyperbolic-orbits/20-contact.tex'
assets['A025']=dict(id='A025',unit='U012',location='4.2',kind='display',label='',source=contact,status='new',subject='度量对偶与投影微分的对偶',host='sec:return-maps',title=us['U012']['title'])
order=list(us)[3:]+list(us)[:3]
def allowed(u):
 return {us[u]['source']}|{a['source'] for a in assets.values() if a['unit']==u and a['status']!='candidate'}
def diff(a,b):return {k for k in set(a)|set(b) if a.get(k)!=b.get(k)}
def getroot(k):return us[k]['source'] if k in us else assets[k]['source']
if __name__=='__main__':
 assert L.exists() and L.name=='live'
 assert source0==tex(O)==tex(L)==tex(W/'final/source')==inz(B/'source.zip')
 assert len(source0)==57 and files(S)==table(W/'final/inputs.csv')
 assert len(us)==25 and len(assets)==25 and len(labels(B))==127
 for u,v in us.items():assert v['verified_hash']==source0[v['source']]
 for k,a in assets.items():
  if k=='A025': continue
  assert a['sha256']==h((W if a['status']=='candidate' else S)/a['source'])
 assert not warnings(B) and len(list((B/'pages').glob('*.png')))==41
 for p in (B/'pages').glob('*.png'):assert h(p)==h(W/'final/pages'/p.name)
 assert not (N/'units.csv').exists()
 save(B/'inputs.csv',files(S))
 save(B/'local-files.csv',[dict(file=p.relative_to(O).as_posix(),sha256=h(p)) for p in sorted(O.rglob('*')) if p.is_file()])
 save(N/'units.csv',[dict(id=k,location=v['location'],anchor=v['anchor'],source=v['source'],index=v['index'],status='pending',baseline_hash=source0[v['source']],verified_hash='',change_summary='',math='',figures='',evidence='',open_issues='') for k,v in us.items()])
 save(N/'assets.csv',[dict(id=k,unit=a['unit'],kind=a['kind'],label=a['label'],source=a['source'],subject=a['subject'],status='candidate' if a['status']=='candidate' else 'pending',baseline_hash=a.get('sha256',''),sha256=a.get('sha256','') if a['status']=='candidate' else '',host_file=us[a['unit']]['source'],input_at='',final_page='',decision=a.get('decision','') if a['status']=='candidate' else '') for k,a in assets.items()])
 print('Inputs, archived checklists and baseline match. Formal tree:',O)

