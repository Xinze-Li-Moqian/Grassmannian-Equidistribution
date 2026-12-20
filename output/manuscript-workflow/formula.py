from config import *
from collections import Counter
U=read('units')
F=W/'final';R=F/'source'
display=re.compile(r'\\\[(.*?)\\\]|\\begin\{align\*\}(.*?)\\end\{align\*\}',re.S)
inline=re.compile(r'(?<!\\)\$(.*?)(?<!\\)\$',re.S)
def both(u):
 if u is None:
  for r in (B,R):
   t=(r/'main.tex').read_text()
   j=re.search(r'\\begin\{abstract\}(.*?)\\end\{abstract\}',t,re.S)
   yield 'main.tex',1+t[:j.start(1)].count('\n'),j[1]
 else:
  a,b=map(int,u['baseline_span'].split('-'))
  f=u['baseline_source']
  yield f,a,'\n'.join((B/f).read_text().splitlines()[a-1:b])
  yield u['source'],1,(R/u['source']).read_text()
def chunks2(part,reg):
 filename,start,raw=part
 raw=re.sub(r'(?<!\\)%[^\n]*','',raw)
 out=[]
 for i,m in enumerate(reg.finditer(raw),1):
  eq=m[0]
  # Keep control words intact and remove insignificant newlines.
  body=next(g for g in m.groups() if g is not None)
  canon=re.sub(r'\\input\{figures/[^}]+\}',r'\\input{FIGURE}',body)
  canon=' '.join(canon.split())
  out.append(dict(file=filename,first=start+raw[:m.start()].count('\n'),last=start+raw[:m.end()].count('\n'),number=i,full=eq,norm=canon))
 return out
def mm(u,reg):
 a,b=[chunks2(v,reg) for v in both(u)]
 return a,b,difflib.SequenceMatcher(a=[x['norm'] for x in a],b=[x['norm'] for x in b],autojunk=False).get_opcodes()
if __name__=='__main__':
 total=Counter()
 for u in [None]+U:
  uid=u['id'] if u else 'abs'
  a,b,ops=mm(u,display)
  total['old']+=len(a)
  total['new']+=len(b)
  for op,i,j,k,l in ops:
   if op=='equal':total['equal']+=j-i;continue
   print(uid,op,i+1,j,k+1,l)
   for sign,blocks in [('-',a[i:j]),('+',b[k:l])]:
    for v in blocks:print(sign,v['number'],v['first'],v['last'],v['norm'])
 print(total)

