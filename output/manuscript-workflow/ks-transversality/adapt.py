from paper import *
s=(A/'audit.py').read_text()
s=s.replace('len(src)==59','len(src)==60').replace('len(assets)==26','len(assets)==27')
s=s.replace('return-pair.tex','ks-plate.tex').replace('linear-return-models.zip','ks-figures.zip')
s=s.replace("figure}')==20","figure}')==21").replace("tikzpicture}')==24","tikzpicture}')==25")
s=s.replace('len(new)==128','len(new)==129').replace(r"r'\ref{'+key+'}'])",r"r'\ref{'+key+'}',r'\ref{prop:analytic}'])")
s=s.replace("v['number'])>=9","v['number'])>=12").replace("values()))==126","values()))==127").replace("'9',page=18,dest='figure.9'","'12',page=23,dest='figure.12'")
a=s.index("assert key in fig")
b=s.index("assert proofs(s)")
s=s[:a]+r'''assert key in fig and t.index(r'\label{def:kupka-smale}')<t.index(r'\end{definition}')<start<end<t.index('The first condition leaves')
guide=r"""Figure~\ref{fig:ks-transversality} illustrates the second
condition on a transverse disk, both for distinct periodic
orbits and for a single periodic orbit."""
assert t[t.index(r'\end{definition}')+len(r'\end{definition}'):start].strip()==guide
caption=(N/'supplied/figure.tex').read_text().split(r'\caption{')[1].split(r'}'+'\n'+r'\label')[0]
assert caption in fig and r'Proposition~\ref{prop:analytic}' in fig
assert t.count(r'\begin{samepage}')==t.count(r'\end{samepage}')==1
def unwrap(v):return v.replace(r'\begin{samepage}','').replace(r'\end{samepage}','')
assert unwrap(t.replace(guide+'\n\n'+fig+'\n\n',''))==t0
def proofs(t):return [unwrap(v) for v in re.findall(r'\\begin\{proof\}.*?\\end\{proof\}',t,re.S)]
''' + s[b:]
s=s.replace("==1+s0.count(r'D_p", "==s0.count(r'D_p").replace('for i in range(1,18)','for i in range(2,23)')
s=s.replace("len(refrows)==220","len(refrows)==222").replace("len(nd)==214","len(nd)==215").replace("len(links)==350","len(links)==352").replace("base_pages=42","base_pages=43")
s=s.replace('assert firsts==figs',"""assert firsts==figs and firsts[11]=='fig:ks-transversality'
assert new['prop:analytic']==dict(number='4.4',page=20,dest='theorem.4.4')
assert new['def:kupka-smale']==dict(number='4.5',page=23,dest='theorem.4.5')
assert sum(z['page']==23 and z['destination']=='figure.12' and z['target_page']==23 for z in links)==1
assert sum(z['page']==23 and z['destination']=='theorem.4.4' and z['target_page']==20 for z in links)==1""")
s=s.replace("dump(F/'audit.json',summary)", """summary.update(status={'checked':1,'unchanged-checked':24},assets={'checked':1,'unchanged-checked':24,'candidate':2})
assert summary['changed_numbers']==9
if (F/'source.zip').exists():
 assert inz(F/'source.zip')==src
 summary['source_sha256']=h(F/'source.zip')
dump(F/'audit.json',summary)""")
(N/'audit.py').write_text(s)
s=(A/'symbols.py').read_text().replace("W/'notation/final/notation.csv'","A/'final/notation.csv'")
s=s[:s.index('assert features(after)==')]+"""assert features(after)==features(mid)
"""+s[s.index('assert len([q for q in before'):]
(N/'symbols.py').write_text(s)
s=(A/'compare.py').read_text().replace('==59 and not git','==60 and not git').replace('for f in source0)==57','for f in source0)==58').replace('(214,350)','(215,352)').replace('baseline_preserved_files=57','baseline_preserved_files=58')
(N/'compare.py').write_text(s)
for x in ['STYLE.md','MATH.md','SOURCES.md','CANDIDATES.md','ISSUES.md','formulas.py','report-build.sh','snippets.py','final/figure-9.pdf','final/figure-9.png','final/models.json','checks/calibration-notes.md','checks/U019-pilot.diff','checks/U022-pilot.diff','checks/reader/before1.png','checks/reader/before2.png','checks/reader/contact.png']:
 p=N/x
 p.parent.mkdir(exist_ok=True,parents=True)
 shutil.copy2(A/x,p)
for x in ['stage0','candidates','checks/previews','before']:
 shutil.copytree(A/x,N/x,dirs_exist_ok=True)
for x in ['checks/specification/figure.png','checks/sector/figure.png']:
 p=N/x
 p.parent.mkdir(exist_ok=True,parents=True)
 shutil.copy2(A/x,p)
cf=N/'CANDIDATES.md'
cf.write_text(cf.read_text().replace('图 15 的','图 16 的').replace('在第 41 页叙述末端误差','在第 41–42 页叙述末端误差'))
cf=N/'ISSUES.md'
cf.write_text(cf.read_text().replace('定稿第 40 页的并列出处','定稿第 41 页的并列出处'))
shutil.copy2(N/'checks/geometry.json',F/'geometry.json')
print('Comparison bases',len(inz(N/'before/source.zip')),len(source0),len(tex(F/'source')))
