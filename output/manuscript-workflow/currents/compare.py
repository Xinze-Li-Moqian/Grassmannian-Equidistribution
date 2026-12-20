"""Read the actual destinations, link coordinates and rendered pages of three clean builds."""
from guards import *
def pdf(path):
 r=PdfReader(path/'main.pdf')
 dest={k:(r.get_destination_page_number(o)+1,str(o.get('/Left')),str(o.get('/Top'))) for k,o in r.named_destinations.items()}
 links=[]
 for i,p in enumerate(r.pages,1):
  for ref in p.get('/Annots',[]):
   q=ref.get_object();a=q['/A']
   links.append((i,a['/S'],a.get('/D') or a.get('/URI'),tuple(map(float,q['/Rect']))))
 return dest,links
pub,tree,previous=(F/'source-commit.txt').read_text().splitlines()
base,base_tree,parent=(B/'revision.txt').read_text().splitlines()[:3]
assert previous==base
guard_release()
guard_origin()
assert git(L,'rev-parse','HEAD')==pub and git(L,'rev-parse','HEAD^{tree}')==tree
assert git(L,'rev-parse','HEAD^')==base and git(L,'rev-parse','HEAD^^{tree}')==base_tree
assert git(L,'status','--porcelain')==''
assert not git(L,'diff','--check',base,pub)
assert tex(L)==tex(R)==inz(F/'source.zip')
dest,links=pdf(F)
assert (len(dest),len(links))==(228,396)
times={}
def check(k):
 d=N/'checks'/k
 assert not warnings(d) and labels(d)==labels(F) and inventory(d/'source')==tex(R)
 assert len(list((d/'pages').glob('*.png')))==47
 assert (dest,links)==pdf(d)
 times[k]=h(d/'main.pdf')
 for ext in ['out','toc','aux']:
  assert h(F/('main.'+ext))==h(d/('main.'+ext))==h(d/('stable.'+ext))
 for file in ('text.txt','fonts.txt'):
  assert h(F/file)==h(d/file)
 assert (F/'bbox.html').read_text().split('<body>')[-1]==(d/'bbox.html').read_text().split('<body>')[-1]
 rows=[dict(page=i,delivered=h(F/'pages'/f'page-{i:02d}.png'),independent=h(d/'pages'/f'page-{i:02d}.png')) for i in range(1,48)]
 assert all(r['delivered']==r['independent'] for r in rows)
 save(F/(k+'-compare.csv'),rows)
 print(k,'identical text, fonts, bounding boxes, pages, destinations, links',len(rows),len(dest),len(links))
check('stock')
if sys.argv[1]=='stock':
 guard_original()
 print('Ready to publish the checked Overleaf commit.',pub)
 sys.exit(0)
check('remote')
v=L.parent/'verified'
baseline,push,post=(F/'overleaf.txt').read_text().splitlines()
assert baseline==previous+'\trefs/heads/main' and post==pub+'\trefs/heads/main'
assert git(v,'rev-parse','HEAD')==pub
assert git(v,'rev-parse','HEAD^{tree}')==tree and git(v,'rev-parse','HEAD^')==previous
assert len(git(v,'ls-files').splitlines())==60 and not git(v,'status','--porcelain')
assert tex(v)==tex(R)
if sys.argv[1]=='preinstall':
 guard_original()
 print('Remote clone and clean copy match.')
 sys.exit(0)
assert tex(v)==tex(O)
assert diff(inventory(O),json.loads((B/'local.json').read_text()))==changed_files
assert sum(source0[f]==tex(v)[f] for f in source0)==48
save(F/'remote-files.csv',[dict(path=f,baseline=source0[f],prepared=tex(L)[f],published=tex(v)[f],installed=tex(O)[f],archived=inz(F/'source.zip')[f]) for f in sorted(tex(v))])
guard_root()
sha_main=git(O.parent,'rev-parse','HEAD')
pubdata=dict(project='https://www.overleaf.com/project/6b1db90be7923ed7e3c571b0',branch='main',baseline=previous,baseline_tree=base_tree,pre_push_main=baseline.split()[0],method='git push origin main',pushed=pub,post_push_main=post.split()[0],fresh_clone_commit=git(v,'rev-parse','HEAD'),fresh_clone_tree=git(v,'rev-parse','HEAD^{tree}'),prepared_tree=tree,root_github_commit_unchanged=sha_main,tracked_tex_files=len(tex(v)),other_tracked_files=0,baseline_preserved_files=48,clean_rebuild=True,stable={k:h(F/('main.'+k)) for k in ('aux','out','toc')},matched_rendered_pages=47,matched_named_destinations=len(dest),matched_link_regions=len(links),same_text=True,rebuild_pdf_sha256=times,published_source_zip_sha256=h(F/'source.zip'),delivery_pdf_sha256=h(F/'main.pdf'))
dump(F/'published.json',pubdata)
print('Verified remote and local installation.',pub)

