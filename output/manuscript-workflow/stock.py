from preflight import *
from pypdf import PdfReader
from collections import Counter
V=L.parent/'stock';D=V.parent/'stock-output'
assert tex(V)==tex(O)==tex(L)==tex(F/'source')==t1
assert '/Users/' not in (D/'main.fls').read_text()
assert '/texmf-dist/tex/latex/etoolbox/etoolbox.sty' in (D/'main.log').read_text()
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
 rows.append(dict(page=i+1,delivered_png_sha256=png(F),stock_png_sha256=png(D),pixels_identical=True,text_sha256=digest(texts[0][i].encode()),text_identical=True,link_rectangles=len(aa),links_identical=True))
assert sum(i['link_rectangles'] for i in rows)==348
write('stock-compare',rows,F)
out=W/'checks/stock';out.mkdir(exist_ok=True)
for f in ['main.aux','main.toc','main.out','main.log','main.pdf','info.txt']:shutil.copyfile(D/f,out/f)
print('Stock',len(rows),stable)
