from paper import *
s=(A/'audit.py').read_text()
s=once(s,'assert len(src)==60 and src==tex(L)','assert len(src)==60 and src==tex(work)')
s=once(s,"assert h(W/'STYLE.md')==h(B/'STYLE.md')==h(N/'STYLE.md')","assert (N/'STYLE.md').read_text().startswith((B/'STYLE.md').read_text().rstrip())")
s=swap(s,'assert h(R/model)','assert not warnings(F)',r'''assert h(R/model)==h(work/model)
assert all(tex(R)[x]==source0[x] for x in src if x.startswith('figures/') and x!=model)
''')
s=swap(s,"added={'sec:",'assert all(dests[k]',r'''added={'def:counting-current','def:liouville-current'}
assert set(new)==set(old)|added and len(new)==133
assert sorted(re.findall(r'\\label\{([^}]+)\}',s))==sorted(new)
dests={k:v['dest'] for k,v in new.items()}
moves={'lem:length-bound':'5.5','prop:angular':'5.6'}
for k,v in old.items():
 assert new[k]['number']==moves.get(k,v['number']),k
 if k not in moves:assert new[k]['dest']==v['dest'],(k,new[k]['dest'],v['dest'])
assert new['def:counting-current']['number']=='5.3' and new['def:liouville-current']['number']=='5.4'
assert len(set(dests.values()))==131 and new['sec:reduction-main']==new['sec:reduction-closing'] and new['def:admissible']==new['eq:conditions']
''')
s=once(s,"assert new[key]['number']=='15'",r"""assert new['fig:endpoints']['number']=='16'""")
s=swap(s,"assert all(h(F/'pages'","assert all((R/z).read",r"""assert all(h(R/z)==h(S/z) for z in src if z.startswith(('sections/02-','sections/03-','sections/04-')))
""")
s=once(s,'assert len(biblist)==40','assert len(biblist)==41')
s=swap(s,'assert bibaux==dict','save(F/\'references.csv\'',r'''oldbib=dict(re.findall(r'^\\bibcite\{([^}]+)\}\{(\d+)\}',(prev/'main.aux').read_text(),re.M))
assert list(oldbib)==[k for k in biblist if k!='BonahonCurrents']
assert biblist.index('BonahonCurrents')==biblist.index('Bonahon')+1
assert {k:str(i+1) for i,k in enumerate(biblist)}==bibaux
assert re.sub(r'\\bibitem\{BonahonCurrents\}.*?(?=\\bibitem)', '', (R/'references.tex').read_text(),flags=re.S)==(S/'references.tex').read_text()
save(F/'bibliography.csv',[dict(key=k,old=oldbib.get(k,''),number=bibaux[k],uses=len(citing[k])) for k in biblist])
''')
s=swap(s,'envs=[]','def write(stem',(N/'env-check.in').read_text())
s=swap(s,'new_expected=','assert all(79<row',r"""new_expected={'theorem.5.5','theorem.5.6','cite.BonahonCurrents'}|{'page.'+str(p) for p in range(47,len(r.pages)+1)}
assert len(old_nd)==224 and len(outline)==41 and set(nd)==set(old_nd)|new_expected,(set(nd)-set(old_nd),set(old_nd)-set(nd))
""")
s=once(s,"base_pages=43","base_pages=46")
s=once(s,"style_sha256=h(B/'STYLE.md')","style_sha256=h(N/'STYLE.md')")
s=once(s,"status={'checked':6,'unchanged-checked':19}","status={'checked':len(keys),'unchanged-checked':25-len(keys)}")
s=once(s,"assert summary['changed_numbers']==0","assert summary['changed_numbers']==2")
s=once(s,"new_labels=list(set(new)-set(old))","new_labels=sorted(set(new)-set(old))")
(N/'audit.py').write_text(s)

