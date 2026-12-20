from paper import *
import xml.etree.ElementTree as ET
from pypdf import PdfReader
from statistics import median
from drawing import drawing
def words(p,i):
 pg=ET.fromstring(re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','\ufffd',p.read_text())).findall('.//{*}page')[i-1]
 return [(q.text,float(q.get('xMin')),float(q.get('yMin'))) for q in pg.findall('.//{*}word')]
def check(n,root):
 obj=next(a for a in assets.values() if a['label'].startswith('fig:') and labels(root)[a['label']]['number']==str(n))
 page=labels(root)[obj['label']]['page']
 d=N/f'checks/fig{n}'
 printed=words(root/'bbox.html',page)
 solo=words(d/'bbox.html',1)
 # Determine the translation from the unique number following the caption prefix.
 def find(a):
  return next(i for i,t in enumerate(a) if t[0]=='Figure' and a[i+1][0]==str(n)+'.')
 i,j=find(printed),find(solo)
 offset=[printed[i][k]-solo[j][k] for k in (1,2)]
 drift=[]
 for t,x,y in solo:
  alt=[(abs(b-x-offset[0]),abs(c-y-offset[1])) for a,b,c in printed if a==t]
  assert alt,(n,t,x,y,offset)
  drift.append(min(alt,key=lambda v:sum(v)))
 dx,dy=[max(t[k] for t in drift) for k in (0,1)]
 print(n,page,'words',len(solo),'drift',round(dx,4),round(dy,4))
 assert dx<.08 and dy<.08,(n,[(t,w) for t,w in zip(solo,drift) if max(w)>.08][:3])
 f=PdfReader(F/f'figure-{n}.pdf')
 assert len(f.pages)==1 and not list(f.pages[0].images)
 assert h(d/'source'/obj['source'])==h(root/'source'/obj['source'])
 return dict(number=n,page=page,id=obj['id'],label=obj['label'],source=obj['source'],sha256=h(root/'source'/obj['source']),figure_pdf_sha256=h(F/f'figure-{n}.pdf'),printed_words_matched=len(solo),max_text_origin_drift_bp=[dx,dy],embedded_raster_images=0)
if __name__=='__main__':
 assert h(F/'source'/model)==h(N/'supplied/10-crossing.tex')
 draw=drawing((F/'source'/model).read_text(),(S/model).read_text())
 g=[check(n,F) for n in range(9,16)]
 dump(F/'figures-4.json',g)
 dump(F/'persistence.json',{**g[-1],**draw})

