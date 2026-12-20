assert seen0==seen and seen.count(model)==1
assert diff(src,source0)==changed_files
assert len(us)==25 and len(assets)==27
assert h(W/'STYLE.md')==h(B/'STYLE.md')==h(N/'STYLE.md')
assert len([q for q in seen if q.endswith('/index.tex')])==7
assert h(R/model)==h(N/'supplied/10-crossing.tex')==inz(N/'supplied/orbit-persistence-tikz.zip')['10-crossing.tex']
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
assert s.count(r'\begin{figure}')==21 and s.count(r'\begin{tikzpicture}')==25
aux=(F/'main.aux').read_text()
old,new=labels(B),labels(F)
added={'sec:choosing-orbit','sec:rigid-genericity'}
assert set(new)==set(old)|added and len(new)==131
assert sorted(re.findall(r'\\label\{([^}]+)\}',s))==sorted(new)
dests={k:v['dest'] for k,v in new.items()}
for k,v in old.items():
 assert (new[k]['number'],new[k]['dest'])==(v['number'],v['dest'])
assert len(set(dests.values()))==129 and new['sec:reduction-main']==new['sec:reduction-closing'] and new['def:admissible']==new['eq:conditions']
assert all(dests[k].startswith('equation.') for k in re.findall(r'\\eqref\{([^}]+)\}',s))
assert new[key]['number']=='15'
assert new['sec:choosing-orbit']['number']=='4.4.4' and new['sec:rigid-genericity']['number']=='4.5.5'
def proofs(t):return re.findall(r'\\begin\{proof\}.*?\\end\{proof\}',t,re.S)
assert len(proofs(s))==len(proofs(s0))==28
for tk in (r'_\#',r'_*'):
 print('tokens',tk,s0.count(tk),s.count(tk))
assert all(h(F/'pages'/f'page-{i:02d}.png')==h(B/'pages'/f'page-{i:02d}.png') for i in range(2,16))
assert all((R/z).read_bytes()==(S/z).read_bytes() for z in src if z not in changed_files)
assert all((R/z).read_bytes()==(work/z).read_bytes() for z in src)

