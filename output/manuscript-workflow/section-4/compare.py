"""Compare actual PDF destinations and page images from clean builds, independent of creation time."""
from paper import *
from pypdf import PdfReader
def pdf(path):
 r=PdfReader(path/'main.pdf')
 dest={k:(r.get_destination_page_number(o)+1,str(o.get('/Left')),str(o.get('/Top'))) for k,o in r.named_destinations.items()}
 links=[]
 for i,p in enumerate(r.pages,1):
  for ref in p.get('/Annots',[]):
   q=ref.get_object();a=q['/A']
   links.append((i,a['/S'],a.get('/D') or a.get('/URI'),tuple(map(float,q['/Rect']))))
 return dest,links
v=L.parent/'proofread'
prior=N/'history/3b3f1f5/final'
git=lambda p,*args:subprocess.check_output(['git',*args],cwd=p).decode().strip()
pub,tree,previous=(F/'source-commit.txt').read_text().splitlines()
prior_id,prior_tree,parent=(prior/'source-commit.txt').read_text().splitlines()
assert prior_id==previous
baseline,push,post=(F/'overleaf.txt').read_text().splitlines()
assert baseline==previous+'\trefs/heads/main' and post==pub+'\trefs/heads/main'
assert git(v,'rev-parse','HEAD')==git(L,'rev-parse','HEAD')==pub
assert git(v,'rev-parse','HEAD^{tree}')==git(L,'rev-parse','HEAD^{tree}')==tree
assert git(v,'rev-parse','HEAD^')==previous
assert git(v,'rev-parse','HEAD^^')==parent==(B/'revision.txt').read_text().splitlines()[0]
assert len(git(v,'ls-files').splitlines())==60 and not git(v,'status','--porcelain')
assert tex(v)==tex(L)==tex(O)==tex(F/'source')==inz(F/'source.zip')
assert sum(source0[f]==tex(v)[f] for f in source0)==53
save(F/'remote-files.csv',[dict(path=f,baseline=source0.get(f,''),prepared=tex(L)[f],published=tex(v)[f],installed=tex(O)[f],archived=inz(F/'source.zip')[f]) for f in sorted(tex(v))])
dest,links=pdf(F)
assert (len(dest),len(links))==(224,383)
times={}
for k in ['remote','stock']:
 d=N/'checks'/k
 assert not warnings(d) and labels(d)==labels(F) and tex(d/'source')==tex(v)
 assert len(list((d/'pages').glob('*.png')))==46
 assert (dest,links)==pdf(d)
 times[k]=h(d/'main.pdf')
 for ext in ['out','toc','aux']:
  assert h(F/('main.'+ext))==h(d/('main.'+ext))==h(d/('stable.'+ext))
 for file in ('text.txt','fonts.txt'):
  assert h(F/file)==h(d/file)
 assert (F/'bbox.html').read_text().split('<body>')[-1]==(d/'bbox.html').read_text().split('<body>')[-1]
 rows=[dict(page=i,delivered=h(F/'pages'/f'page-{i:02d}.png'),independent=h(d/'pages'/f'page-{i:02d}.png')) for i in range(1,47)]
 assert all(r['delivered']==r['independent'] for r in rows)
 save(F/(k+'-compare.csv'),rows)
 print(k,'text, fonts, bbox, rendered pages, destination coordinates and links match',len(rows),len(dest),len(links))
sha_main=git(O.parent,'rev-parse','HEAD')
assert sha_main==json.loads((W/'final/published.json').read_text())['root_github_commit_unchanged']
assert not git(O.parent,'diff','--cached','--name-only')
pubdata=dict(project='https://www.overleaf.com/project/6b1db90be7923ed7e3c571b0',branch='main',baseline=parent,pre_push_main=baseline.split()[0],method='git push origin main',pushed=pub,post_push_main=post.split()[0],fresh_clone_commit=git(v,'rev-parse','HEAD'),fresh_clone_tree=git(v,'rev-parse','HEAD^{tree}'),prepared_tree=tree,root_github_commit_unchanged=sha_main,tracked_tex_files=len(tex(v)),other_tracked_files=0,baseline_preserved_files=53,clean_rebuild=True,stable={k:h(F/('main.'+k)) for k in ('aux','out','toc')},matched_rendered_pages=len(rows),matched_named_destinations=len(dest),matched_link_regions=len(links),same_text=True,rebuild_pdf_sha256=times,published_source_zip_sha256=h(F/'source.zip'),delivery_pdf_sha256=h(F/'main.pdf'))
assert diff(tex(v),tex(prior/'source'))=={unit}
assert git(v,'rev-parse','HEAD^'+'^{tree}')==prior_tree
assert (prior/'source'/unit).read_text().replace(r'W^u_{\mathrm{loc}}(z).'+'\n'+r'\]'+'\nwith both points',r'W^u_{\mathrm{loc}}(z),'+'\n'+r'\]'+'\nwith both points')==(v/unit).read_text()
pubdata.update(previous=previous,first_push=json.loads((prior/'published.json').read_text()),previous_tree=prior_tree,proofreading=dict(file=unit,line=136,page=30,old='.',new=',',consecutive_releases=True))
dump(F/'published.json',pubdata)
print('Verified publish and local installation.',pub)

