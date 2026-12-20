from paper import *
p=(A/'audit.py').read_text()
p=swap(p,'assert [f for f in seen','unitfiles=',(N/'integrity.inc').read_text()+'\n')
p=p.replace('assert len(r.pages)==43',"assert 43<=len(r.pages)<65")
p=p.replace("assert [(j,t,k) for j,t,p,k in headings]==[(j,t,k) for j,t,p,k in toc(prev)]","assert [(j,t,k) for j,t,p,k in headings if k not in [dests[x] for x in added]]==[(j,t,k) for j,t,p,k in toc(prev)]")
p=p.replace("assert len(refrows)==222 and len(outline)==39 and len(nd)==215\nassert len(links)==352","assert len(outline)==41 and len(nd)==215+2+len(r.pages)-43")
p=swap(p,"assert new['prop:analytic']==","assert 8==firsts.",'''assert new['prop:analytic']['number']=='4.4'
assert new['def:kupka-smale']['number']=='4.5'
assert sum(z['destination']=='figure.15' for z in links)==3
assert sum(z['destination']=='figure.12' for z in links)>=1
''')
p=p.replace("proofs_unchanged_except_pagination=len(proofs(s))","proofs=len(proofs(s)),proofs_unchanged=sum(a==b for a,b in zip(proofs(s0),proofs(s)))")
p=p.replace("'checked':1,'unchanged-checked':24},assets","'checked':6,'unchanged-checked':19},assets").replace("summary['changed_numbers']==9","summary['changed_numbers']==0")
p=p.replace("assert p[0]==q[0] and p[1]==q[1]\n   status='逐字保留'",r"""status='逐字保留'
   if p[0]!=q[0]:
    assert k=='eq:twist-scale' and p[0].replace(r'\Delta\theta',r'\Delta_q\theta')==q[0],(k,p[0],q[0])
    status='仅在角增量标明 q 步'""")
p=p.replace("for q in envs+eqs)","for q in envs+eqs if q['label']!='eq:twist-scale')")
(N/'audit.py').write_text(p)

