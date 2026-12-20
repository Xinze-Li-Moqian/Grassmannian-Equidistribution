from paper import *
q=N/'compare.py'
m=q.read_text()
m=once(m,"v=L.parent/'verified'","v=L.parent/'proofread'\nprior=N/'history/3b3f1f5/final'")
m=once(m,"pub,tree,parent=(F/'source-commit.txt').read_text().splitlines()","pub,tree,previous=(F/'source-commit.txt').read_text().splitlines()\nprior_id,prior_tree,parent=(prior/'source-commit.txt').read_text().splitlines()\nassert prior_id==previous")
m=once(m,"assert baseline==parent+","assert baseline==previous+")
m=once(m,"assert git(v,'rev-parse','HEAD^')==parent==","assert git(v,'rev-parse','HEAD^')==previous\nassert git(v,'rev-parse','HEAD^^')==parent==")
m=once(m,"dump(F/'published.json',pubdata)",r"""assert diff(tex(v),tex(prior/'source'))=={unit}
assert git(v,'rev-parse','HEAD^'+'^{tree}')==prior_tree
assert (prior/'source'/unit).read_text().replace(r'W^u_{\mathrm{loc}}(z).'+'\n'+r'\]'+'\nwith both points',r'W^u_{\mathrm{loc}}(z),'+'\n'+r'\]'+'\nwith both points')==(v/unit).read_text()
pubdata.update(previous=previous,first_push=json.loads((prior/'published.json').read_text()),previous_tree=prior_tree,proofreading=dict(file=unit,line=136,page=30,old='.',new=',',consecutive_releases=True))
dump(F/'published.json',pubdata)""")
q.write_text(m)
q=N/'register.py'
m=q.read_text()
m=once(m,"pub,tree,parent=(F/'source-commit.txt').read_text().splitlines()","pub,tree,previous=(F/'source-commit.txt').read_text().splitlines()\nparent=(B/'revision.txt').read_text().splitlines()[0]")
m=once(m,"str(g[k]) or '—'","str(g[k]).replace('|','&#124;') or '—'")
m=once(m,'两个固定横截面、负号与有限时间。','两个固定横截面、负号与有限时间。核对命中时刻公式的句中逗号。')
q.write_text(m)
q=N/'verify.py'
m=q.read_text()
m=once(m,"pub,tree,parent=text(F/'source-commit.txt').splitlines()","pub,tree,previous=text(F/'source-commit.txt').splitlines()\nparent=published['baseline']")
m=once(m,"assert parent==published['baseline']==published['pre_push_main']==text(B/'revision.txt').splitlines()[0]",r"""assert parent==published['first_push']['baseline']==published['first_push']['pre_push_main']==text(B/'revision.txt').splitlines()[0]
assert previous==published['previous']==published['pre_push_main']==published['first_push']['fresh_clone_commit']==published['first_push']['post_push_main']
assert published['first_push']['fresh_clone_tree']==published['previous_tree']
assert pub!=previous!=parent
assert published['proofreading']['file']==units['U015']['source']
interim=root/'records'/'first-release.zip'
assert h(interim)==published['first_push']['published_source_zip_sha256']
interim_tree=archive(interim)
assert changed(interim_tree,new)==[units['U015']['source']]
assert changed(old,interim_tree)==changed(old,new)
with zipfile.ZipFile(interim) as bundle:
 f=units['U015']['source']
 t=bundle.read(f).decode('utf-8')
 assert t!=text(R/f) and t.replace(r'W^u_{\mathrm{loc}}(z).'+'\n'+r'\]'+'\nwith both points',r'W^u_{\mathrm{loc}}(z),'+'\n'+r'\]'+'\nwith both points')==text(R/f)
assert len(rows(root/'records'/'proofread-pages.csv'))==46
assert [r['page'] for r in rows(root/'records'/'proofread-pages.csv') if r['before']!=r['after']]==['30']""")
q.write_text(m)
q=N/'pack.py'
m=q.read_text()
m=once(m,"'records/*.txt','records/*.csv'","'records/*.txt','records/*.zip','records/*.diff','records/*.csv'")
q.write_text(m)
p=N/'history/3b3f1f5/final'
shutil.copy2(p/'source.zip',N/'records/first-release.zip')
shutil.copy2(p/'overleaf.txt',N/'records/first-push.txt')

