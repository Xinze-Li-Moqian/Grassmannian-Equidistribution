"""Check the source delta, printed math, cross-references and PDF annotations."""
from paper import *
from pypdf import PdfReader
import xml.etree.ElementTree as ET
if not __debug__:raise RuntimeError('Run without -O.')
R=F/'source'
prev=B
src=tex(R)
doc,seen=expand(R)
orig,seen0=expand(S)
arows=assets
assert source0==inz(B/'source.zip')
assert len(src)==59 and src==tex(L)
assert [f for f in seen if f!=model]==seen0 and seen.count(model)==1
assert diff(src,source0)=={unit,model}
assert len(us)==25 and len(assets)==26
assert h(W/'STYLE.md')==h(B/'STYLE.md')
assert len([q for q in seen if q.endswith('/index.tex')])==7
assert h(R/model)==h(N/'supplied/return-pair.tex')==inz(N/'supplied/linear-return-models.zip')['return-pair.tex']
assert not warnings(F)
for ext in ['toc','out','aux']:assert h(F/('main.'+ext))==h(F/('stable.'+ext))
save(F/'inputs.csv',files(R))
def clean(t):return re.sub(r'(?<!\\)%[^\n]*','',t)
s,s0=clean(doc),clean(orig)
assert s.count(r'\reviewed')==2 and s.count(r'\reviewmarksfalse')==1
assert re.findall(r'\\label\{([^}]+)\}\s*\\reviewed\b',s)==['cor:negative']
assert s.count('(Fully AI-generated)')==2 and r'\definecolor{IntroGreen}{HTML}{005A36}' in s
assert not re.search(r'\b[UA]\d{3}\b',s)
assert not re.search(r'\\(?:stepcounter|addtocounter|setcounter)\{(?:section|theorem|equation|figure)',s)
assert s.count(r'\begin{figure}')==20 and s.count(r'\begin{tikzpicture}')==24
aux=(F/'main.aux').read_text()
old,new=labels(B),labels(F)
assert set(new)==set(old)|{key} and len(new)==128
assert sorted(re.findall(r'\\label\{([^}]+)\}',s))==sorted(new)
cmdre=r'\\(?:label|(?:eq|page)?ref)\{[^}]+\}'
assert Counter(re.findall(cmdre,s))==Counter(re.findall(cmdre,s0))+Counter([r'\label{'+key+'}',r'\ref{'+key+'}'])
for pat in (r'\\cite(?:\s*\[[^]]*\])?\s*\{[^}]+\}', r'\\(?:begin|end)\{(?:theorem|lemma|corollary|definition|proposition|remark|notation|proof|equation)\}',r'\\(?:sub)*section\{.*?\}'):
 assert re.findall(pat,s0)==re.findall(pat,s)
dests={k:v['dest'] for k,v in new.items()}
for k,v in old.items():
 if k.startswith('fig:'):
  expect=int(v['number'])+int(int(v['number'])>=9)
  assert new[k]['number']==str(expect) and new[k]['dest']=='figure.'+str(expect)
 else:assert (new[k]['number'],new[k]['dest'])==(v['number'],v['dest'])
assert len(set(dests.values()))==126 and new['sec:reduction-main']==new['sec:reduction-closing'] and new['def:admissible']==new['eq:conditions']
assert all(dests[k].startswith('equation.') for k in re.findall(r'\\eqref\{([^}]+)\}',s))
assert new[key]==dict(number='9',page=18,dest='figure.9')
assert all(new[k]['page']==p for k,p in [('fig:return',19),('fig:homoclinic',21),('fig:twist',24)])
t0,t=[(d/unit).read_text() for d in [S,R]]
start=t.index(r'\begin{figure}')
end=t.index(r'\end{figure}')+len(r'\end{figure}')
fig=t[start:end]
assert key in fig and t.index('irrational')<start<end<t.index(r'\label{sec:weak-manifolds}')
rest=t[:start]+t[end:]
for pat in [r'\$\$.*?\$\$|\$[^$]*?\$',r'\\\[.*?\\\]',r'\\begin\{figure\}.*?\\end\{figure\}']:
 assert re.findall(pat,t0,re.S)==re.findall(pat,rest.replace(r'On $\Sigma$ we study convergence to $p$ under iteration of $\Phi$','On the section we study convergence to $p$ under iteration.'),re.S)
def proofs(t):
 return [v.replace('\\begin{samepage}\n','').replace(r'\par\end{samepage}'+'\n','') for v in re.findall(r'\\begin\{proof\}.*?\\end\{proof\}',t,re.S)]
assert proofs(s)==proofs(s0)
assert s.count(r'_\#')==s0.count(r'_\#') and s.count('_*')==s0.count('_*')
assert s.count(r'D_p\Phi')==1+s0.count(r'D_p\Phi')
assert all(h(F/'pages'/f'page-{i:02d}.png')==h(B/'pages'/f'page-{i:02d}.png') for i in range(1,18))
