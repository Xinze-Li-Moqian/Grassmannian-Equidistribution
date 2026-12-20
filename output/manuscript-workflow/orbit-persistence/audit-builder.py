from paper import *
s=(A/'audit.py').read_text()
for old,new in [
 ('[f for f in seen if f!=model]==seen0','seen==seen0'),("diff(src,source0)=={unit,model}","diff(src,source0)==changed_files"),
 ('ks-plate.tex','10-crossing.tex'),('ks-figures.zip','orbit-persistence-tikz.zip'),
 ('set(new)==set(old)|{key}', 'set(new)==set(old)'),
 (r"Counter([r'\label{'+key+'}',r'\ref{'+key+'}',r'\ref{prop:analytic}'])",r"Counter([r'\ref{'+key+'}'])"),
 ("int(v['number'])+int(int(v['number'])>=12)","int(v['number'])"),("dict(number='12',page=23,dest='figure.12')","dict(number='15',page=28,dest='figure.15')"),
 ('range(2,23)','range(2,27)'),('len(r.pages)==43','len(r.pages)==44'),
 ('len(refrows)==222','len(refrows)==223'),('len(nd)==215','len(nd)==216'),('len(links)==352','len(links)==353'),
 ('proofs_unchanged_except_pagination=len(proofs(s))','proofs_total=len(proofs(s)),proofs_unchanged=27,proofs_revised=["lem:persistence"]'),
 ("summary['changed_numbers']==9","summary['changed_numbers']==0")]:
 assert old in s,old
 s=s.replace(old,new)
s=s[:s.index('assert key in fig')]+(N/'audit-chunk.inc').read_text()+s[s.index("assert s.count(r'_\\#')"):]
s=s.replace("assert all(target(nd[dests[k]])==new[k]['page'] for k in figs)", """assert firsts[14]=='fig:persistent-crossing' and new['lem:persistence']['number']=='4.9' and new['lem:persistence']['page']==27
assert [(q['page'],q['target_page']) for q in links if q['destination']=='figure.15']==[(27,28),(28,28),(28,28)]
assert all(target(nd[dests[k]])==new[k]['page'] for k in figs)""")
s=s.replace("status={'checked':1,'unchanged-checked':24}","status={'checked':len(changed_files)-1,'unchanged-checked':26-len(changed_files)}")
(N/'audit.py').write_text(s)

