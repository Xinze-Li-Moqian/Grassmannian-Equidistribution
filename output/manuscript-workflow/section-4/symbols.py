"""Typed notation ledger for the two actual input trees. No source substitutions."""
from paper import *
R=F/'source'
units_={q['source']:k for k,q in us.items()}
figs_={q['source']:k for k,q in assets.items()}
def who(f):
 return units_.get(f) or figs_.get(f) or f
def decide(key,t,l):
 if t=='_*':
  if l.endswith('g'):return '参考度量下标'
  if l.endswith(r'\theta'):return '角参数下标'
  if l.endswith(r'\tau'):return '覆盖对合在 currents 上的作用'
 if t in ('_*',r'_\#'):
  if l.endswith(r'\Pi'):kind='单位切丛覆盖'
  elif l.endswith(r'\widehat\pi'):kind='覆盖上的底投影'
  elif l.endswith(r'\pi'):kind='底投影'
  elif l.endswith('R'):kind='反演'
  elif l.endswith(r'\gamma'):kind='轨道弧长'
  elif l.endswith(r'\chi'):kind='商映射'
  elif l.endswith(r'(\psi_t)'):kind='商流'
  elif l.endswith(r'(\geoflow{g}{t})'):kind='测地流'
  elif l.endswith('F'):kind='端点对映射' if key=='U017' else '一般 Borel 映射'
  elif l.endswith(r'\theta+\pi)'):kind='纤维角平移'
  elif l.endswith(r'^{-1})'):kind='逆径向映射'
  elif l.endswith(r'(\zeta,w)\bigr)'):kind='缩放与平行移动'
  else:raise ValueError((key,t,l))
  return '测度前推 · '+kind
 if t=='^*':
  if l.endswith(('p','F_j')):return '度量拉回'
  if l.endswith(r'\mathcal J') or l.endswith(r'(\R^2)'):return '线性对偶空间'
  if re.search(r'T(?:_\{?[^ ]+\}?)?$',l) and not l.endswith(')'):return '余切空间'
  if l.endswith(r'\geoflow{g}{t})'):return '接触形式拉回' if key=='U012' else '向量场拉回'
  if l.endswith(r'\Phi') or re.search(r'\(\\Phi\^[qj]\)$',l):return '截面上微分形式的拉回'
  if l.endswith('F'):return '形式或协变张量拉回'
  if l.endswith(r')') and key=='U007':return '逆微分的对偶'
  if l.endswith((r'\pi_z)',r'F_x)',r'x_z)',r'D_zx)')):return '点微分的对偶'
  raise ValueError((key,t,l))
 if t.startswith('D'):
  if 'geoflow' in t:return '测地流线性化'
  if key in ('U011','U015','U023','A022','U014') and not re.search(r'\\(Phi|Psi)',t):return '一般点微分'
  return '返回映射或其迭代的线性化'
 if t.startswith(r'\dd'):
  if t in (r'\dd\tau',r'\dd\iota_j',r'\dd\iota_k',r'\dd\alpha'):return '外微分或一形式'
  return '一般点微分'
 if t.startswith(r'\flat'):return '度量对偶'
 if t=='TF_j':return '切丛映射'
 raise ValueError((key,t,l))
pat=r'_\*|_\\#|\^\*|\\flat(?:_g)?|TF_j|\\dd(?:\\(?:tau(?:_[zq])?|iota(?:_[xjk])?|pi_z|Pi_\{\\widehat z\}|delta_x|alpha)| (?:F_[jx]|x_z|p_\{\\widehat x\}|E_(?:z|\{w/\\sqrt q\})))|(?<![a-zA-Z])D(?:_(?:[a-z0]|\{\\widehat z\}|\{z_0\}|\{\\Phi_q\^j\(\\theta,s\)\}))?(?:\\geoflow\{g(?:_0)?\}\{[tT]\}|\\Phi|\\Psi|\\Pi|F_j|x|E)'
rows=[]
for v,path in [('基线',S),('定稿',R)]:
 doc,seen=expand(path)
 assert not re.search(r'_(?:\{\*\}|\\(?:ast|star)\b)|\\sharp\b',doc)
 for f in seen:
  k=who(f)
  for i,line in enumerate((path/f).read_text().splitlines(),1):
   code=re.split('(?<!\\\\)%',line)[0]
   for m in re.finditer(pat,code):
    t=m[0];l=code[:m.start()]
    typ=decide(k,t,l)
    if v=='定稿' and (t=='_*' and typ.startswith('测度前推') or t.startswith('D') and typ=='一般点微分'):raise ValueError((f,i,code))
    rows.append(dict(version=v,owner=k,source=f,line=i,column=m.start()+1,tex=t,meaning=typ,context=line))
 m=Counter(q['tex'] for q in rows if q['version']==v)
 for tok in ('_*','^*',r'_\#'):assert m[tok]==doc.count(tok)
 print(v,'_*',m['_*'],'^*',m['^*'],'#',m[r'_\#'],Counter(q['meaning'] for q in rows if q['version']==v))
starold=[q for q in rows if q['version']=='基线' and q['tex']=='_*']
starnew=[q for q in rows if q['version']=='定稿' and q['tex']=='_*']
oldmeas=[q for q in starold if q['meaning'].startswith('测度前推')]
newmeas=[q for q in rows if q['version']=='定稿' and q['tex']==r'_\#']
assert [len(a) for a in (starold,starnew,oldmeas,newmeas)]==[19,22,0,sum(1 for r in rows if r['version']=='定稿' and r['meaning'].startswith('测度前推'))]
assert Counter((q['source'],q['meaning']) for q in oldmeas)<=Counter((q['source'],q['meaning']) for q in newmeas)
oldrows=table(A/'final/notation.csv')
assert all(x['version'] in ('基线','定稿') for x in oldrows)
features=lambda items:Counter((r['source'],r['tex'],r['meaning']) for r in items)
mid=[q for q in rows if q['version']=='基线']
before=[q for q in oldrows if q['version']=='基线']
after=[q for q in rows if q['version']=='定稿']
assert features(mid)==features([q for q in oldrows if q['version']=='定稿'])
def count_v(source):
 return Counter((r['source'],r['meaning']) for r in source if r['tex']=='_*')
assert count_v(after)==count_v(mid)+Counter({(un(14),'角参数下标'):1,(un(15),'参考度量下标'):2})
delta=[dict(file=f,tex=t,meaning=m,old=features(mid)[f,t,m],new=features(after)[f,t,m]) for f,t,m in sorted(set(features(mid))|set(features(after))) if features(mid)[f,t,m]!=features(after)[f,t,m]]
assert all(row['file'] in changed_files for row in delta)
print(delta)
save(F/'notation-moves.csv',delta)
assert len([q for q in before if q['tex']=='_*' and q['meaning'].startswith('测度前推')])==24
assert not [q for q in after if q['tex']=='_*' and q['meaning'].startswith('测度前推')]
print('typed original, prior and current',len(before),len(mid),len(after))
save(F/'notation-delta.csv',rows)
rows=before+after
save(F/'notation.csv',rows)
save(F/'subscripts.csv',[q for q in rows if q['tex'] in ('_*',r'_\#')])

