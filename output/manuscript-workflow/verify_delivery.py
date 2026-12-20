"""Offline, read-only integrity check for the English manuscript and its review bundle."""
from pathlib import Path, PurePosixPath
from collections import Counter
from base64 import b64decode
import csv, hashlib, json, re, sys, zipfile
if not __debug__: raise SystemExit("Please run without -O")
W=Path(__file__).resolve().parent
F=W/'final'
# The tables and style file were versioned when a later editing pass began.
# This verifier still checks the original 8296035 release, including its exact hashes.
RECORDS=F/'records' if (F/'records').is_dir() else W
if len(sys.argv) not in (1,3) or (len(sys.argv)==3 and sys.argv[1]!='--compare'):
 raise SystemExit("Usage: python3 verify_delivery.py [--compare /path/to/source]")
def h(b):return hashlib.sha256(b).hexdigest()
def fh(path):return h(path.read_bytes())
def read(rel):
 with ((RECORDS if rel in ('units.csv','assets.csv') else W)/rel).open(encoding='utf-8-sig',newline='') as f:
  return list(csv.DictReader(f))
def j(rel):return json.loads((W/rel).read_text(encoding='utf-8'))
def inventory(path):
 assert path.is_dir() and (path/'main.tex').is_file(),str(path)
 return {p.relative_to(path).as_posix():fh(p) for p in path.rglob('*.tex') if p.is_file()}
def inzip(path):
 with zipfile.ZipFile(path) as z:
  names=[i.filename for i in z.infolist() if not i.is_dir()]
  assert len(set(names))==len(names) and all(legal(n) and n.endswith('.tex') for n in names),path
  return {n:h(z.read(n)) for n in names}
def legal(name):
 p=PurePosixPath(name)
 return (not p.is_absolute()) and '..' not in p.parts and '\\' not in name and p.as_posix()==name
def expanded(root):
 seen=[]
 def walk(name):
  assert name not in seen and legal(name),name
  seen.append(name)
  s=(root/name).read_text(encoding='utf-8')
  return re.sub(r'\\input\{([^}]+)\}%?\n?',lambda m:walk(m[1]+'.tex'),s)
 text=walk('main.tex')
 assert sorted(seen)==sorted(inventory(root))
 return text,seen
manifest=W/'CHECKSUMS.sha256'
if manifest.is_file():
 lines=manifest.read_text(encoding='utf-8').splitlines()
 for l in lines:
  sha,path=l.split('  ',1)
  assert legal(path) and (W/path).resolve().is_relative_to(W) and fh(W/path)==sha,('integrity',path)
 print('Bundle SHA-256 matches:',len(lines),'files')
q=j('final/audit.json');pub=j('final/published.json')
assert q['pdf_sha256']==pub['delivery_pdf_sha256']==fh(F/'main.pdf')
assert q['source_sha256']==pub['published_source_zip_sha256']==fh(F/'source.zip')
assert pub['pushed']==pub['post_push_main']==pub['fresh_clone_commit']==(F/'source-commit.txt').read_text().splitlines()[0]
assert pub['fresh_clone_tree']==pub['prepared_tree']
assert pub['baseline']==pub['pre_push_main']
assert q['source_files']==pub['tracked_tex_files']==57
assert pub['other_tracked_files']==0
assert q['pages']==pub['matched_rendered_pages']==41
assert pub['matched_named_destinations']==q['named_destinations']==211
assert sum(q['annotations'].values())==pub['matched_link_regions']==348
assert not any(q[k] for k in ['missing_labels','unresolved_destinations','inconsistent_page_numbers','final_warnings'])
before=W/'stage0/source';after=F/'source'
old,new=inventory(before),inventory(after)
assert len(old)==32 and len(new)==57
for data,d in ((old,W/'stage0'),(new,F)):
 assert data==inzip(d/'source.zip')=={r['file']:r['sha256'] for r in read(d.relative_to(W)/'inputs.csv')}
 assert expanded(d/'source')[1]==[r['file'] for r in read(d.relative_to(W)/'inputs.csv')]
assert old['macros.tex']==new['macros.tex'] and old['references.tex']==new['references.tex']
assert set(inzip(W/'stage1/source.zip'))==set(inzip(W/'anchors/source.zip'))==set(new)
eq=read('stage1/page-compare.csv')
assert len(eq)==40 and all(row['pixels0']==row['pixels1'] and row['text0']==row['text1'] for row in eq)
for ext in ('aux','toc','out'):
 assert fh(W/('stage0/main.'+ext))==fh(W/('stage1/main.'+ext))
 assert pub['stable'][ext]==fh(F/('main.'+ext))==fh(F/('stable.'+ext))==fh(W/('checks/remote/main.'+ext))==fh(W/('checks/stock/main.'+ext))
for path in [F/'main.log',W/'checks/stock/main.log',W/'checks/remote/main.log']:
 assert not re.search(r'Warning|[OU][^\n]*full \\[hv]box|Missing character|^!|^.*Error:',path.read_text(encoding='utf-8'),re.M),path
doc=expanded(after)[0]
assert len(re.findall(r'\\reviewed\b',doc))==2 and doc.count(r'\newcommand{\reviewed}')==1
assert re.findall(r'\\label\{([^}]+)\}\s*\\reviewed\b',doc)==['cor:negative']
assert doc.count('Fully AI-generated')==2 and '\\reviewmarksfalse' in doc
assert sum(p.endswith('/index.tex') for p in new)==7
assert not re.search(r'\b[UA]\d{3}\b',doc)
assert [p for p in new if not p.endswith('.tex')]==[]
assert set(new)=={r['file'] for r in read('final/remote-files.csv')}
for r in read('final/remote-files.csv'):
 assert all(v==new[r['file']] for k,v in r.items() if k.endswith('sha256'))
print('Sources: 32 original, 57 final. Input order, label files and two independent builds match.')
us=read('units.csv');assets=read('assets.csv');checks=read('final/checkpoints.csv')
assert [u['id'] for u in us]==['U%03d'%n for n in range(1,26)]
assert [a['id'] for a in assets]==['A%03d'%n for n in range(1,25)]
assert len(checks)==len(us) and all(u['status']=='checked' for u in us)
assert Counter(a['status'] for a in assets)=={'checked':22,'candidate':2}
assert all(r['same']=='True' for r in read('stage0/hashes.csv')) and len(read('stage0/hashes.csv'))==49
parts=[]
def slices(p,nums):
 lines=p.read_text(encoding='utf-8').splitlines()
 spans=[]
 for loc in nums.split('、'):
  bounds=[int(k) for k in loc.split('–')]
  spans.append('\n'.join(lines[bounds[0]-1:bounds[-1]]))
 return '\n\n'.join(spans)
for u,c in zip(us,checks):
 name=u['source'];uid=u['id'];d=W/'units'/uid
 assert c['unit']==uid and u['actual_file']==name and u['verified_hash']==new[name]==c['tex_sha256'],uid
 assert u['snapshot_hash']==new[name][:12] and int(u['end'])==len((after/name).read_text(encoding='utf-8').splitlines())
 assert fh(d/'source.zip')==c['unit_source_zip_sha256'] and fh(d/'main.pdf')==c['main_pdf_sha256']
 assert c['style_sha256']==(d/'style.sha256').read_text().strip()==fh(RECORDS/'STYLE.md')
 z=inzip(d/'source.zip')
 assert set(z)==set(new) and z[name]==new[name]
 assert all(z[a['source']]==new[a['source']] for a in assets if a['unit']==uid and a['status']=='checked')
 rows=read(u['paragraphs']);parts.extend(rows)
 assert len(rows)==int(u['paragraph_count'])
 oldspan=set()
 for v in rows:
  assert v['unit']==uid and v['new_source']==name
  assert v['new_text']==slices(after/name,v['new_lines']),(uid,v['new_lines'])
  assert v['old_text']==slices(before/v['old_source'],v['old_lines']),(uid,v['old_lines'])
  oldspan.update(map(int,v['old_paragraph'].split(',')))
 assert oldspan==set(range(1,max(oldspan)+1))
assert parts==read('final/paragraphs.csv') and len(parts)==274
assert len(set((r['unit'],k) for r in parts for k in r['old_paragraph'].split(',')))==258
for a in assets:
 name=a['source'];p=(after if a['status']=='checked' else W)/name
 assert fh(p)==a['sha256'] and a['snapshot_hash']==a['sha256'][:12]
 if a['status']=='candidate':
  assert name not in new and (W/a['preview_pdf']).exists() and (W/a['preview_tex']).exists()
 else:
  line=(after/a['host_file']).read_text(encoding='utf-8').splitlines()[int(a['input_at'])-1]
  assert '\\input{'+name[:-4]+'}' in line
assert len([a for a in assets if a['number']])==19 and sum(a['kind']=='display' for a in assets)==3
assert len(read('final/labels.csv'))==127 and len(read('final/headings.csv'))==39
unnum=read('final/displays.csv')
assert len(unnum)==113 and Counter(r['action'] for r in unnum)=={'相同':89,'嵌入图式':3,'核对陈列':9,'转为正文或回引':5,'正文转为陈列':7}
for r in unnum:
 for k,folder,val in [('old',before,'original'),('new',after,'revised')]:
  if r[k+'_lines']:
   text=slices(folder/r[k+'_file'],r[k+'_lines'])
   assert r[val] in text,(r['unit'],k,r[k+'_lines'])
  for span in [r['from_context' if k=='old' else 'to_context']]:
   assert span and int(span.split('–')[-1])<=len((folder/r[k+'_file']).read_text(encoding='utf-8').splitlines())
inline=read('final/inline.csv')
assert Counter(r['version'] for r in inline)=={'基线':1708,'定稿':1810}
cache={}
for r in inline:
 f=(before if r['version']=='基线' else after)/r['file']
 if f not in cache:cache[f]=f.read_text(encoding='utf-8').splitlines()
 assert r['expression'] in '\n'.join(cache[f][int(r['first'])-1:int(r['last'])]),(r['unit'],r['first'])
print('Math inventory: 26 numbered groups, 106 to 108 unnumbered displays. Inline occurrence lines checked.')
labels={v['label']:v for v in read('final/labels.csv')}
assert set(labels)==set(re.findall(r'\\label\{([^}]+)\}',doc))
assert {v['label'] for v in read('stage0/labels.csv')}=={k for k,v in labels.items() if v['legacy']}
assert {v['label'] for v in labels.values() if v['change']=='顺延'}=={'lem:length-bound','prop:angular'}
assert all(x['target'] in labels for x in read('final/references.csv'))
st=read('final/statements.csv');formulae=read('final/equations.csv')
assert len(st)==36 and len(formulae)==26 and all(r['same']=='True' for r in formulae)
assert all(s['statement'].replace('\\label{eq:closing}','')==s['previous'] and s['kind']=='theorem' for s in st[:4])
assert len(read('final/links.csv'))==348 and len(read('final/references.csv'))==218
assert len(read('final/citations.csv'))==68 and len(read('final/literature.csv'))==40
assert {r['key'] for r in read('final/citations.csv')}=={r['key'] for r in read('final/literature.csv')}
print('Checkpoints: 25/25. Original blocks: 258. Final blocks: 274. Figures and displays: 22 plus 2 candidates.')
for filename in ('remote-compare','stock-compare'):
 compare=read('final/'+filename+'.csv')
 assert len(compare)==41
 for r,p in zip(compare,read('final/pages.csv')):
  assert r['page']==p['page'] and p['result']=='通过'
  assert r['pixels_identical']=='True' and r['text_identical']=='True'
  assert r['delivered_png_sha256']==p['final_sha256']==fh(F/'pages'/('page-%02d.png'%int(p['page'])))
reader=(F/'review.html').read_text(encoding='utf-8')
def payload(id):
 return json.loads(re.search('<script type="application/json" id="'+id+'">(.*?)</script>',reader,re.S)[1])
for k,path in [('new',F/'main.pdf'),('old',W/'stage0/main.pdf')]:assert b64decode(payload('pdf')[k])==path.read_bytes()
rd=payload('data')
assert len(rd['paras'])==275 and len(rd['labels'])==127 and len(rd['bib'])==40 and len(rd['assets'])==24
qa=j('checks/reader/reader-qa.json')
assert not qa['errors'] and all(not r['elems'] and r['over']<=1 for r in qa['cssChecks'])
assert (F/'report.pdf').read_bytes().startswith(b'%PDF-')
print('Review: original and revised PDFs, 41 rendered pages, booklet and interactive comparison verified.')
if len(sys.argv)==3:
 compare=Path(sys.argv[2]).resolve()
 other=inventory(compare)
 changes={k for k in set(new)|set(other) if new.get(k)!=other.get(k)}
 if changes:
  for k in sorted(changes): print('NEW' if k not in new else 'MISSING' if k not in other else 'CHANGED', k)
  for u in us:
   if u['source'] in changes or u['index'] in changes or any(a['unit']==u['id'] and a['source'] in changes for a in assets):
    print('REVIEW',u['id'],u['anchor'])
  raise SystemExit('The supplied source differs. Preserve edits and review dependencies before resuming.')
 print('Supplied TeX tree matches all 57 files.')
print('OK')

