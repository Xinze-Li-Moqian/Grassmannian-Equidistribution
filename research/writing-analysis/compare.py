"""python3 compare.py /path/to/overleaf-git (requires its history)."""
import subprocess,sys,re,math,zlib,json
from collections import Counter
from pathlib import Path
def get(v,f):
 return subprocess.check_output(['git','-C',sys.argv[1],'show',v+':sections/'+f+'.tex'],text=True)
def proof(t,i=0):
 return re.findall(r'\\begin\{proof\}(.*?)\\end\{proof\}',t,re.S)[i]
def extract(v):
 b=get(v,'selection/base-test')
 labels=['Conformal variation and the Weyl law','Finite-dimensional critical representations','Removal of degeneracy']
 o=b.split(r'\begin{proof}',1)[1].split('Density in (ii).')[0].split(labels[0])[0]
 def part(i):
  x=b.split(labels[i])[1].split('}',1)[1]
  if i==2: return x.split('Density in (i).')[0].split(r'\end{proof}')[0]
  return x.split(labels[i+1])[0].split(r'\subsubsection')[0].split(r'\noindent\emph{Step')[0]
 return [proof(get(v,'preliminaries/returns').split(r'\label{lem:persistence}')[1]), o, part(0),part(1),proof(get(v,'selection/separation')),part(2)]
def stats(t):
 t=re.sub(r'\\begin\{figure\}.*?\\end\{figure\}|\\(?:label|ref|eqref|cite)(?:\[.*?\])?\{.*?\}',' ',t,flags=re.S)
 t=re.sub(r'\\\[.*?\\\]|\\begin\{equation\}.*?\\end\{equation\}',' DISPLAY ',t,flags=re.S)
 t=re.sub(r'\$[^$]*\$',' INLINE ',t)
 t=re.sub(r'\\(?:begin|end)\{.*?\}|\\[a-zA-Z]+',' ',t)
 words=re.findall(r'[A-Za-z]+',t)
 c=Counter(x if x in ('DISPLAY','INLINE') else 'word' for x in words)
 normalized=' '.join(w.lower() for w in words).encode()
 return [c['word'],c['INLINE'],c['DISPLAY'],round(sum(n*math.log2(len(words)/n) for n in c.values())/len(words),3),len(zlib.compress(normalized,9))]
old,new='4c9be11','227e2cb'
a,b=map(extract,[old,new])
data={}
for name,x,y in zip(['延拓证明','开性','Weyl 端点','有限维构造','凸分离','去退化'],a,b):
 data[name]=[stats(x),stats(y)]
for f,i in [('currents',0),('currents',2),('currents',4),('closing',0),('closing',3)]:
 t=proof(get(new,f),i)
 assert t in get(old,f)
 data[f+' #'+str(i+1)]=[stats(t)]*2
for v in ['9298dc2','6b8664c','b02ef1b']:
 data[v]=[stats(get(j,'selection/separation')) for j in [v+'^',v]]
for k,v in data.items(): print(k,*v)
Path(__file__).with_name('metrics.json').write_text(json.dumps(data,indent=2,ensure_ascii=False)+'\n')
