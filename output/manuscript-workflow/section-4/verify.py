"""Offline, read-only verification for this manuscript release. Python >= 3.9, standard library."""
from pathlib import Path, PurePosixPath
from collections import Counter
import argparse, base64, csv, hashlib, json, re, sys, zipfile
if not __debug__:raise SystemExit('请用不带 -O 的 Python 运行。')
ap=argparse.ArgumentParser()
ap.add_argument('--compare',type=Path,help='只读比较一棵外部 TeX 目录')
opts=ap.parse_args()
root=Path(__file__).resolve().parent
B=root/'base';F=root/'final';S=B/'source';R=F/'source'
def text(p):return p.read_text(encoding='utf-8')
def data(p):return json.loads(text(p))
def sha(b):return hashlib.sha256(b).hexdigest()
def h(p):return sha(p.read_bytes())
def rows(f):
 with f.open('r',encoding='utf-8-sig',newline='') as s:return list(csv.DictReader(s))
def read(name):return rows(F/(name+'.csv'))
def tex(d):return {p.relative_to(d).as_posix():h(p) for p in d.rglob('*.tex') if p.is_file()}
def path_ok(s):
 t=PurePosixPath(s)
 return not t.is_absolute() and '..' not in t.parts and '\\' not in s
def archive(path):
 with zipfile.ZipFile(path) as z:
  assert z.testzip() is None
  items=[t for t in z.infolist() if not t.is_dir()]
  assert all(path_ok(t.filename) and t.filename.endswith('.tex') for t in items)
  assert len({t.filename for t in items})==len(items)
  return {t.filename:sha(z.read(t)) for t in items}
def changed(a,b):return sorted(k for k in set(a)|set(b) if a.get(k)!=b.get(k))
units={d['id']:d for d in rows(root/'units.csv')}
arts={d['id']:d for d in rows(root/'assets.csv')}
claims=data(F/'audit.json');published=data(F/'published.json')
old=tex(S);new=tex(R)
if opts.compare:
 if not (opts.compare/'main.tex').is_file():raise SystemExit('指定的目录缺少 main.tex')
 other=tex(opts.compare)
 delta=changed(new,other)
 if delta:
  owners={v['source']:uid for uid,v in units.items()}
  owners.update({v['source']:v['unit'] for v in arts.values()})
  for uid,r in units.items():owners.setdefault(r['index'],uid)
  print('与发布稿存在差异，未改动任何文件。先核对以下项目。')
  for f in delta:print(owners.get(f,'全局依赖'),f,'新增' if f not in new else '缺少' if f not in other else '不同')
  raise SystemExit(2)
 print('外部稿件与 60 份正式 TeX 一致。')
for ledger in (root/'CHECKSUMS.sha256',root/'DELIVERY.sha256'):
 if not ledger.exists():continue
 seen=set()
 for line in text(ledger).splitlines():
  val,file=line.split('  ',1)
  assert path_ok(file) and file not in seen and h(root/file)==val,file
  seen.add(file)
 print('SHA-256',len(seen))
for d,tree in [(B,old),(F,new)]:
 assert len(tree)==60 and archive(d/'source.zip')==tree
 assert {r['file']:r['sha256'] for r in rows(d/'inputs.csv')}==tree
 walk=[]
 def visit(f):
  assert f in tree and f not in walk
  walk.append(f)
  for k in re.findall(r'\\input\{([^}]+)\}',text(d/'source'/f)):visit(k+'.tex')
 visit('main.tex')
 assert walk==[q['file'] for q in rows(d/'inputs.csv')]
for f,rev,count in [('source.zip','inputs.csv',57),('notation-source.zip','notation-inputs.csv',58)]:
 z=archive(root/'before'/f)
 assert len(z)==count and z=={r['file']:r['sha256'] for r in rows(root/'before'/rev)}
assert list(units)==['U%03d'%i for i in range(1,26)]
assert list(arts)==['A%03d'%i for i in range(1,28)]
active={k for k,r in units.items() if r['status']=='checked'}
assert active=={'U%03d'%i for i in range(10,16)}
assert all(r['status']in ('checked','unchanged-checked') for r in units.values())
assert Counter(t['status'] for t in arts.values())=={'checked':1,'unchanged-checked':24,'candidate':2}
assert claims['files_changed']==changed(old,new)==sorted([units[k]['source']for k in active]+[arts['A015']['source']])
assert claims['source_sha256']==h(F/'source.zip')==published['published_source_zip_sha256']
assert claims['pdf_sha256']==h(F/'main.pdf')==published['delivery_pdf_sha256']
assert claims['style_sha256']==h(root/'STYLE.md')==h(B/'STYLE.md')
assert new[arts['A015']['source']]==archive(root/'supplied/orbit-persistence-tikz.zip')['10-crossing.tex']
assert not claims['final_warnings'] and claims['formal_comparison']=={'逐字保留':36}
pub,tree,previous=text(F/'source-commit.txt').splitlines()
parent=published['baseline']
assert pub==published['fresh_clone_commit']==published['pushed']==published['post_push_main']
assert parent==published['first_push']['baseline']==published['first_push']['pre_push_main']==text(B/'revision.txt').splitlines()[0]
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
assert [r['page'] for r in rows(root/'records'/'proofread-pages.csv') if r['before']!=r['after']]==['30']
assert tree==published['fresh_clone_tree']==published['prepared_tree']
def objid(kind,payload):
 return hashlib.sha1(kind+b' '+str(len(payload)).encode('ascii')+b'\x00'+payload).digest()
def git_tree(p):
 entries=[]
 for child in p.iterdir():
  if child.is_dir():
   entries.append((child.name.encode()+b'/',b'40000 '+child.name.encode()+b'\x00'+git_tree(child)))
  elif child.suffix=='.tex':
   entries.append((child.name.encode(),b'100644 '+child.name.encode()+b'\x00'+objid(b'blob',child.read_bytes())))
 return objid(b'tree',b''.join(v for k,v in sorted(entries)))
assert git_tree(R).hex()==tree and git_tree(S).hex()==text(B/'revision.txt').splitlines()[1]
for r in read('remote-files'):
 f=r['path'];assert r['baseline']==old[f] and all(r[k]==new[f] for k in ['prepared','published','installed','archived'])
assert len(read('remote-files'))==60
for uid,u in units.items():
 f=u['source'];assert u['verified_hash']==new[f] and u['baseline_hash']==old[f]
 assert int(u['end'])==len(text(R/f).splitlines())
 assert u['release']==pub[:7] and u['baseline_release']==parent[:7]
 assert len(rows(root/'units'/uid/'paragraphs.csv'))==int(u['comparison_groups'])
 assert (root/'units'/uid/'review.md').is_file()
for aid,a in arts.items():
 if a['status']=='candidate':
  assert a['source'] not in new and h(root/a['source'])==a['sha256']
  assert all((root/a[k]).exists() for k in ['preview_tex','preview_pdf'])
  continue
 assert a['unit'] in units and a['sha256']==new[a['source']] and a['baseline_hash']==old[a['source']]
 assert r'\input{'+a['source'][:-4]+'}' in text(R/a['host_file']).splitlines()[int(a['input_at'])-1]
for r in rows(root/'records/unit-status.csv'):
 t=root/r['run']
 assert r['status']=='checked' and r['result']==new[r['path']]
 info=data(t/'result.json')
 assert info['file']==r['result'] and info['stable'] and info['unchanged_statements']
 assert h(t/'main.pdf')==r['verified']==info['pdf']
 assert h(t/'source'/r['path'])==new[r['path']]
def getlabels(p):
 return {k:(n,page,d) for k,n,page,d in re.findall(r'^\\newlabel\{([^}]+)\}\{\{(.+?)\}\{(\d+)\}\{.*\}\{([^}]+)\}\{\}\}$',text(p/'main.aux'),re.M) if not k.startswith('tocindent')}
leg,cur=getlabels(B),getlabels(F)
assert len(leg)==129 and len(cur)==131 and set(cur)-set(leg)=={'sec:choosing-orbit','sec:rigid-genericity'}
assert all((cur[k][0],cur[k][2])==(v[0],v[2])for k,v in leg.items())
dests={q['destination']:q['page']for q in read('targets')}
assert len(dests)==224 and all(dests[d]==p for _,p,d in cur.values())
assert len(read('links'))==383 and all(t['kind']=='外链' or dests.get(t['destination'])==t['target_page'] for t in read('links'))
assert len(read('headings'))==41 and len(read('literature'))==40 and len(read('citations'))==67
assert len(read('references'))==254 and all(cur[t['target']]==(t['number'],t['page'],t['dest'])for t in read('references'))
for k in ('statements','equations'):
 v=read(k)
 assert len(v)==(36 if k=='statements' else 26)
 for t in v:
  assert (t['original']==t['final'])==(t['label']!='eq:twist-scale')
  if t['label']=='eq:twist-scale':assert t['original'].replace(r'\Delta\theta',r'\Delta_q\theta')==t['final']
  assert cur[t['label']][0]==t['number']
for d in [B,F,root/'checks/stock',root/'checks/remote']:
 for ext in ['aux','toc','out']:
  assert h(d/('main.'+ext))==h(d/('stable.'+ext))
 if d!=B: assert getlabels(d)==cur
 assert not re.search(r'Warning|(?:Over|Under)full \\[hv]box|Missing character|^!',text(d/'main.log'),re.M)
 assert text(d/'main.log').count('Output written on')==1
for kind in ['remote','stock']:
 assert h(root/'checks'/kind/'main.pdf')==published['rebuild_pdf_sha256'][kind]
 pairs=read(kind+'-compare')
 assert len(pairs)==46
 for j,(m,q) in enumerate(zip(read('pages'),pairs),1):
  assert int(m['page'])==j and m['rendered']==q['delivered']==q['independent']==h(F/'pages'/f'page-{j:02d}.png')
assert len(read('pages'))==46 and len(read('figures'))==21 and len(data(F/'figures-4.json'))==7
assert [t['label']for t in read('figures')]==list(dict.fromkeys(t['target']for t in read('references')if t['target'].startswith('fig:')))
for r in data(F/'figures-4.json'):
 assert r['figure_pdf_sha256']==h(F/('figure-'+str(r['number'])+'.pdf')) and max(r['max_text_origin_drift_bp'])<.08 and r['embedded_raster_images']==0
def content(p,x):
 lines=text(p).splitlines()
 return '\n\n'.join('\n'.join(lines[a[0]-1:a[-1]]) for a in [list(map(int,x0.split('–'))) for x0 in x.split(', ') if x0])
pairrows=read('reading-index')
assert len(pairrows)==len(read('section-comparison'))==87 and len(read('samples'))==5
for i in pairrows:
 assert i['after']==content(R/i['new_source'],i['new_lines']),i['id']
 if i['before']:assert i['before']==content(S/i['old_source'],i['old_lines']),i['id']
assert len(read('paragraphs'))==274
for side,folder in [('old',S),('new',R)]:
 touched={}
 for r in read('paragraphs'):
  file=r[side+'_source'];rg=r[side+'_lines']
  if not rg:continue
  assert r[side+'_text']==content(folder/file,rg)
  for t in rg.split(', '):
   a=list(map(int,t.split('–')))
   touched.setdefault(file,set()).update(range(a[0],a[-1]+1))
 for u in units.values():
  file=u['source']
  assert all(i in touched[file]for i,s in enumerate(text(folder/file).splitlines(),1) if s.strip())
syms=read('notation-delta')
assert len(syms)==353 and sum(q['version']=='定稿'for q in syms)==180
assert all(t['tex']==r'_\#' for t in syms if t['meaning'].startswith('测度前推'))
assert len([t for t in syms if t['version']=='定稿'and t['tex']=='_*'])==22
assert len([t for t in syms if t['version']=='定稿'and t['tex']==r'_\#'])==36
assert len([t for t in read('notation')if t['version']=='基线'and t['tex']=='_*'and t['meaning'].startswith('测度前推')])==24
html=text(F/'review.html')
db=json.loads(html.split('<script id="dataset" type="application/json">',1)[1].split('</script>',1)[0])
def exact(item,path):assert base64.b64decode(item.split(',',1)[1],validate=True)==path.read_bytes(),path
for a in db['art']:
 for k,ext in [('img','png'),('pdf','pdf')]:exact(a[k],F/f"figure-{a['n']}.{ext}")
for k,p in {'paper':F/'main.pdf','base':B/'main.pdf','report':F/'report.pdf','tex':F/'source.zip','style':root/'STYLE.md','pairs':F/'reading-index.csv','symbols':F/'notation-delta.csv'}.items():exact(db['docs'][k],p)
assert len(db['rows'])==87 and len(db['art'])==7 and len(db['heads'])==6
for v,t in zip(db['rows'],pairrows):
 assert v['old']==t['before'] and v['new']==t['after'] and v['id']==t['id']
for mode,d in [('before',B),('after',F)]:
 for i,v in db['views'][mode].items():exact(v,d/'pages'/f'page-{int(i):02d}.png')
qa=data(root/'checks/reader/reader-qa.json')
assert qa['pageErrors']==qa['externalRequests']==[] and qa['groups']=={'n':87,'sections':6,'fragments':191,'sourceViews':87}
assert qa['downloads']==qa['figures']==7 and all(a==b and not over for _,a,b,over in qa['screenMetrics'])
assert len(re.findall(r'^\\BOOKMARK',text(root/'reports/report.out'),re.M))==6
print('PASS',pub[:7],'· 60 份源文件 · 46 页 · 6 页报告 · 87 组段落 · 224 个目标 · 383 处链接')

