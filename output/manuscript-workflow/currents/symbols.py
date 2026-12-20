from paper import *
def clean(t):return re.sub(r'(?<!\\)%[^\n]*','',t)
a,ordered=expand(S)
b,order=expand(R)
assert ordered==order
# The fall-through rules report any leftover conventional symbols.
for pat in [r'(?<![A-Za-z])C_ *\{?[gh]\b',r'(?<![A-Za-z])C_ *\{?[gh](?:_|\}|\\)',r'\\widehat\s*c_?n?\s*\+\\tau',r'(?<![A-Za-z])J\s*c(?:\b|_)',r'(?:\b|\d)i\(\s*c(?:,|\)|_|\^)',r'(?:\b|\d)i\([^()]+?,\s*c(?:,|\)|_|\^)',r'w_n\s*c_n',r'w_\{n\(m\)\}\s*c_\{n\(m\)\}',r'w_n\s*\\widehat\s*c_n',r'\(w_n/2\)\s*c_n',r'also denoted by \$c\$',r'weighted\s+classes',r'\\(?:mathrm|mathcal)\{?[AL]\}?_\{?[gh](?:\}|\b)',r'\\eta_\{?c(?:\}|\b|_)',r'(?<![A-Za-z])(?:A|L)_\{?[gh]\b']:
 m=re.search(pat,b)
 assert not m,(pat,m.group(),b[m.start()-40:m.end()+45])
mac=(R/'macros.tex').read_text()
for m in (r'\newcommand{\LiouvilleCurrent}[1]{\mathcal{L}_{#1}}',r'\newcommand{\CountingCurrent}[1]{\eta_{#1}}'):
 assert mac.count(m)==1
for m in (S/'macros.tex').read_text().splitlines():
 if m.strip() and not m.startswith('%'):assert m in mac,m
assert a.count('C_g')==19 and a.count('C_h')==1
assert b.count('C_g')+b.count('C_h')==0
old,new=clean(a),clean(b)
for token in (r'\eta_+',r'\eta_-',r'\eta_\pm',r'\LiouvilleProb{',r'\orbmeas{',r'\tau_*',r'\delta_{h_n}',r'\delta_{\gamma(t)}',r'\pi_\#\nu='):
 print(token,old.count(token),new.count(token))
 if token!=r'\tau_*':assert old.count(token)==new.count(token),token
# Compare all original \eta symbols outside the definition of the new macro.
def typed(s):
 return re.findall(r'\\eta_(?:\\pm|[-+])',s)
assert typed(a)==typed(b) and len(typed(b))>5
assert old.count(r'\Liouville{')==new.count(r'\Liouville{')
assert re.findall(r'\\mathcal\s*\{?G\}?(?!_)',old)==[]
assert old.count(r'\mathcal G_0')==new.count(r'\mathcal G_0')==2
assert all((R/x).read_bytes()==(S/x).read_bytes() for x in order if x.startswith('figures/') and x!=model)
assert (S/model).read_text().replace('+60}/c/R,{','+60}/a\'/R,{').replace('-60}/d/R','-60}/b\'/R')==(R/model).read_text()
start,end='Fix finitely many continuous','Lift each periodic orbit'
timing=part((R/un(25)).read_text(),start,end)
assert timing.count(r'\varepsilon')==16 and timing.replace(r'\varepsilon',r'\delta')==part(orig(25),start,end)
assert (R/un(25)).read_text().count(r'\delta')==3
assert all(r'\LiouvilleCurrent' not in (R/un(i)).read_text() and r'\CountingCurrent' not in (R/un(i)).read_text() for i in [23,24,25])
# Count all semantic macro invocations, capture the argument without losing nested indices.
def arg(t,j):
 assert t[j]=='{';level=1;end=j+1
 while level:
  level+=(t[end]=='{')-(t[end]=='}')
  end+=1
 return t[j+1:end-1],end
def sites(root):
 t=[]
 for f in order:
  if f=='macros.tex':continue
  s=clean((root/f).read_text())
  for m in re.finditer(r'\\(LiouvilleCurrent|CountingCurrent|Len|Ar|Liouville|LiouvilleProb|orbmeas)\{',s):
   i=m.start();j=m.end()-1
   raw,z=arg(s,j)
   line=s.count('\n',0,i)+1
   name=m[1]
   kind={'LiouvilleCurrent':'端点流','CountingCurrent':'计数流','Liouville':'切丛测度','LiouvilleProb':'切丛概率','orbmeas':'对称轨道测度'}.get(name)
   if name=='Ar':
    left=s[max(0,i-10):i].rstrip()
    kind='面积元' if left.endswith(r'\dd') else '区域面积' if s[z:].lstrip().startswith('(') else '总面积'
   if name=='Len':
    y=s[z:].lstrip()
    if y.startswith(r'(\gamma') or y.startswith(r'(\widetilde'):kind='实际曲线长度'
    elif y.startswith('(c'):kind='类的标记长度'
    elif y.startswith((r'(\alpha',r'(\LiouvilleCurrent',r'(\CountingCurrent',r'(C_',r'(w_')):kind='流的长度'
    else:kind='局部长度表达式'
   if name=='CountingCurrent': assert raw in ('c','c^m','c_n',r'\widehat c',r'\widehat c_n','c_{n(m)}'),raw
   if name=='LiouvilleCurrent':assert raw in ['g','h']
   t.append(dict(source=f,unit=next((k for k,v in paths.items() if f==v),next((z for z,u in assets.items() if f==u['source']),'-')),line=line,macro=name,argument=raw,object=kind,context=s.splitlines()[line-1].strip()))
 return t
t0,t=sites(S),sites(R)
print('objects',Counter(x['object']for x in t))
print('macro calls',Counter(x['macro'] for x in t))
rc=[x for x in t if x['macro'] in ('LiouvilleCurrent','CountingCurrent')]
save(F/'objects.csv',t)
save(F/'currents.csv',rc)
save(F/'objects-baseline.csv',t0)
print('unknown',[(x['source'],x['context']) for x in t if '局部' in x['object']][:8])
# List old and current pairings without matching words such as \sin or \pi.
def pairings(root):
 out=[]
 for f in order:
  t=clean((root/f).read_text())
  for m in re.finditer(r'(?<![A-Za-z\\])i(?:_\{[^}]+\}|_M)?\(',t):
   start=m.start()
   lev,j=1,m.end()
   while lev:
    lev+=(t[j]=='(')-(t[j]==')');j+=1
   expr=normalized(t[start:j])
   out.append(dict(file=f,line=t.count('\n',0,start)+1,expression=expr))
 return out
def actual(d):
 pairs,others=[],[]
 for z in pairings(d):
  if z['expression'] in (r'i(k+j)',r'i(k\pm1)',r'i(k\theta-\langle\xi,x_t(y,\theta)\rangle)',r'i(\beta+b|z|^2/2)'):
   assert z['file'] in [un(8),un(11),un(14)]
   others.append(z)
  else:
   assert z['file'] in [un(17),un(18),un(19)]
   pairs.append(z)
 assert len(others)==4
 if d==R:save(F/'imaginary-unit.csv',others)
 return pairs
oo,nn=actual(S),actual(R)
assert (len(oo),len(nn))==(11,16)
print('pairings',len(oo),len(nn))
print('all new',list(dict.fromkeys(r['expression'] for r in nn)))
save(F/'pairings.csv',nn)
save(F/'pairings-baseline.csv',oo)
def rawhits(root):
 events=[]
 for f in order:
  s=(root/f).read_text()
  for line,t in enumerate(s.splitlines(),1):
   for m in re.finditer(r'\bC_[gh]|(?<![A-Za-z])Jc\b|\(w_n/2\)c_n|w_n(?:\\widehat )?c_n|w_\{n\(m\)\}c_\{n\(m\)\}|(?<![A-Za-z])i\(c[,_]|also denoted by \$c\$',t):
    events.append(dict(file=f,line=line,old=m[0],context=t.strip()))
 return events
save(F/'retired-baseline.csv',rawhits(S))
assert not rawhits(R),rawhits(R)
dump(F/'symbol-counts.json',dict(previous=Counter(x['macro']for x in t0),final=Counter(x['macro'] for x in t),legacy_C_g=19,legacy_C_h=1,retired_hits=rawhits(R),operators=len(typed(b)),old_pairings=len(oo),pairings=len(nn),tikz_files=25,deck_tolerance=16,macros_unchanged=True))

