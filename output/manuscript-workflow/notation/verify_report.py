from paper import *
from pypdf import PdfReader
D=N/'reports'
r=PdfReader(D/'report.pdf')
assert not re.search(r'Warning|[OU][^\n]*full \\[hv]box|Missing character|^!|^.*Error:',(D/'report.log').read_text(),re.M)
assert len(r.pages)==5 and [r.get_destination_page_number(x) for x in r.outline]==list(range(5))
assert all(t.split()[-5:-2]==['yes','yes','yes'] for t in (D/'fonts.txt').read_text().splitlines()[2:])
assert len(list((D).glob('page-*.png')))==5
def cjk(t):return ''.join(re.findall(r'[\u4e00-\u9fff]',t))
o=[]
for i,(pg,txt) in enumerate(zip(r.pages,(D/'text.txt').read_text().split('\f')[:-1]),1):
 t=pg.extract_text()
 assert cjk(t)==cjk(txt) and len(cjk(t))>80,(i,len(cjk(t)))
 assert r.outline[i-1].title in txt
 assert not re.search(r'[\x00-\x08\x0b\x0c\x0e-\x1f\ufffd]',txt)
 o.append(dict(page=i,title=r.outline[i-1].title,cjk_chars=len(cjk(t)),same_text_cjk=True,rendered=h(D/f'page-{i}.png')))
uris=[q.get_object()['/A']['/URI'] for p in r.pages for q in p.get('/Annots',[])]
assert set(uris)=={'https://www.overleaf.com/project/6b1db90be7923ed7e3c571b0','https://arxiv.org/pdf/2309.08091v2#page=13','https://arxiv.org/pdf/1703.07455v2#page=28'}
assert re.findall('U[0-9]{3}',r.pages[4].extract_text())==list(us)
save(F/'report-inspection.csv',o)
shutil.copyfile(D/'report.pdf',F/'report.pdf')
print('Verified report',len(o),'pages,',sum(a['cjk_chars'] for a in o),'Han characters, all fonts embedded and mapped.',h(F/'report.pdf'))

