from preflight import *
from pypdf import PdfReader
from collections import Counter
V=L.parent/'verified';D=V.parent/'remote-build'
def get(d,*a):
 return subprocess.check_output(['git',*a],cwd=d,text=True).strip()
assert tex(V)==tex(O)==tex(L)==tex(F/'source')==t1
assert tex(W/'stage0/local-retained')==tex(B)==t0
assert get(O,'rev-parse','HEAD')=='40da05f988ccd1039558c91a0aecd14435335520'
assert not get(O,'diff','--cached','--name-only')
assert get(L,'remote','get-url','origin')==get(V,'remote','get-url','origin')
assert not get(V,'status','--porcelain')
assert get(V,'rev-parse','HEAD')==target and get(V,'rev-parse','HEAD^{tree}')==tree
assert get(L,'rev-parse','HEAD')==get(L,'rev-parse','origin/main')==target
assert not get(L,'status','--porcelain')
assert len(get(V,'ls-files').splitlines())==len(t1)
assert get(V,'merge-base',ref,target)==ref
assert not get(V,'diff','--check',ref,target)
stable={}
for ext in ['out','aux','toc']:
 h=(D/f'main.{ext}').read_bytes()
 assert h==(D/f'stable.{ext}').read_bytes()==(F/f'main.{ext}').read_bytes()==(F/f'stable.{ext}').read_bytes()
 stable[ext]=digest(h)
logtext=(D/'main.log').read_text()
assert not re.search(r'^.*(?:Warning|[OU][^\n]*full \\[hv]box|Missing character|^!|^.*Error:).*$',logtext,re.M)
texts=[(e/'text.txt').read_text().split('\f') for e in [D,F]]
assert texts[0]==texts[1] and len(texts[0])==42
docs=[PdfReader(e/'main.pdf') for e in (D,F)]
def annotations(r,i):
 items=[]
 for a in r.pages[i].get('/Annots',[]):
  l=a.get_object();z=l['/A']
  items.append([l['/Subtype'],tuple(l['/Rect']),z['/S'],z.get('/D'),z.get('/URI')])
 return items
def assoc(r):
 return sorted((k,r.get_destination_page_number(v),str(v.get('/Top')),str(v.get('/Left'))) for k,v in r.named_destinations.items())
assert assoc(docs[0])==assoc(docs[1])
assert docs[0].metadata.title==docs[1].metadata.title and docs[0].metadata.author==docs[1].metadata.author
rows=[]
for i in range(41):
 def png(x):return digest((x/f'pages/page-{i+1:02}.png').read_bytes())
 assert png(F)==png(D)
 aa,bb=[annotations(r,i) for r in docs];assert aa==bb
 rows.append(dict(page=i+1,delivered_png_sha256=png(F),overleaf_clone_png_sha256=png(D),pixels_identical=True,text_sha256=digest(texts[0][i].encode()),text_identical=True,link_rectangles=len(aa),links_identical=True))
assert sum(i['link_rectangles'] for i in rows)==348
write('remote-compare',rows,F)
write('remote-files',[dict(file=name,clone_sha256=digest((V/name).read_bytes()),editor_sha256=digest((L/name).read_bytes()),local_sha256=digest((O/name).read_bytes()),delivery_sha256=t1[name]) for name in t1],F)
out=W/'checks/remote';out.mkdir(exist_ok=True)
for f in ['main.aux','main.toc','main.out','main.log','main.pdf','info.txt']:shutil.copyfile(D/f,out/f)
info=dict(project='https://www.overleaf.com/project/6b1db90be7923ed7e3c571b0',branch='main',baseline=ref,pre_push_main=ref,method='git push origin main',pushed=target,post_push_main=target,fresh_clone_commit=get(V,'rev-parse','HEAD'),fresh_clone_tree=get(V,'rev-parse','HEAD^{tree}'),prepared_tree=tree,root_github_commit_unchanged=get(O,'rev-parse','HEAD'),tracked_tex_files=len(t1),other_tracked_files=0,baseline_preserved_files=len(t0),clean_rebuild=True,stable=stable,matched_rendered_pages=len(rows),matched_named_destinations=len(assoc(docs[0])),matched_link_regions=sum(i['link_rectangles'] for i in rows),same_text=True,clone_pdf_sha256=digest((D/'main.pdf').read_bytes()),published_source_zip_sha256=digest((F/'source.zip').read_bytes()),delivery_pdf_sha256=digest((F/'main.pdf').read_bytes()))
(F/'published.json').write_text(json.dumps(info,indent=2)+'\n')
(F/'manuscript.diff').write_text(get(V,'diff','19ffbac',target,'--','*.tex')+'\n')
(F/'structural.diff').write_text(get(V,'diff','--find-renames',ref,'19ffbac','--','*.tex')+'\n')
(F/'commits.txt').write_text(get(V,'log','--reverse','--format=%H %T %s',ref+'..'+target)+'\n')
print(json.dumps(info,indent=2))
