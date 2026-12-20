from paper import *
import xml.etree.ElementTree as ET
from pypdf import PdfReader
def words(p,i):
 pg=ET.fromstring(re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','\ufffd',p.read_text())).findall('.//{*}page')[i-1]
 return [(q.text,float(q.get('xMin')),float(q.get('yMin'))) for q in pg.findall('.//{*}word')]
printed=[x for x in words(F/'bbox.html',23) if 257<x[2]<524]
solo=words(N/'checks/figure/bbox.html',1)
assert [z[0] for z in printed]==[z[0] for z in solo] and len(solo)==113
dx=max(abs(p[1]-q[1]-89) for p,q in zip(printed,solo))
dy=max(abs(p[2]-q[2]-252.897) for p,q in zip(printed,solo))
print(dx,dy)
assert dx<.04 and dy<.003
g=json.loads((N/'checks/geometry.json').read_text())
figure=PdfReader(F/'figure-12.pdf')
assert len(figure.pages)==1 and not list(figure.pages[0].images)
assert 'Proposition 4.4' in ' '.join(figure.pages[0].extract_text().split())
report=PdfReader(F/'report.pdf')
assert len(report.pages)==7 and len(report.outline)==7
assert all(report.get_destination_page_number(t)==i for i,t in enumerate(report.outline))
assert not re.findall(r'Warning|Overfull|Underfull|Missing character', (N/'reports/report.log').read_text())
assert all(z.split()[-5]=='yes' for z in (N/'reports/fonts.txt').read_text().splitlines()[2:])
assert h(N/'reports/report.pdf')==h(F/'report.pdf')
assert h(F/'source'/model)==h(N/'supplied/ks-plate.tex')==inz(N/'supplied/ks-figures.zip')['ks-plate.tex']==g['sha256']
g.update(figure=12,page=23,figure_pdf_sha256=h(F/'figure-12.pdf'),printed_words_matched=len(solo),max_text_origin_drift_bp=[dx,dy],embedded_raster_images=0,report_pages=len(report.pages),report_bookmarks=len(report.outline))
dump(F/'geometry.json',g)
reviews=['符号对照、页码与原始下标星号的分类。','统一约定、径向逆映射、线性对偶与映射方向。','接触形式图式、链式法则、面积与行列式。','图 9 原图和乘子，两组坐标值、非线性限制与图号。','图 12、三类截痕、正负时间极限和命题 4.4。','流与测度的表示、弱收敛、拉回、商概率和图 20、21。','25 个单元、编译和发布核验、文献疑点与优先复读页。']
save(F/'report-inspection.csv',[dict(page=i,review=s,rendered=h(N/'reports'/f'page-{i}.png')) for i,s in enumerate(reviews,1)])
print('captions and positions matched, embedded vectors, 7 report pages verified')
