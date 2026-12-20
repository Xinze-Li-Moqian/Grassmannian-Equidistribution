from paper import *
from math import sqrt, pi, radians, degrees, sin, cos, atan2, hypot
import xml.etree.ElementTree as ET
from pypdf import PdfReader
R=F/'source'
a=(R/model).read_text()
def find(pattern):
 m=re.search(pattern,a)
 if not m:raise ValueError(pattern)
 return tuple(map(float,m.groups()))
v=find(r'\\coordinate \(vv\) at \(([0-9.]+),([0-9.]+)\)')
h1=find(r'\\coordinate \(av\) at \(([0-9.]+),([0-9.]+)\)')
angle=find(r'\\def\\angleB\{([0-9.]+)\}')[0]
phi=find(r'\\def\\anglev\{([0-9.]+)\}')[0]
rho=find(r'\\coordinate \(av\) at \(\{\\anglev\+\\angleB\}:([0-9.]+)\)')[0]
r3=find(r'\\def\\rpex#1\{([0-9.]+)\*cos')[0]
assert find(r'\\def\\rpey#1\{([0-9.]+)\*sin')[0]==r3
torus=find(r'\\def\\loopx#1#2\{\(40\+([0-9.]+)\*cos')[0]
scale=find(r'\\def\\rpsx#1\{([0-9.]+)\*pow')[0]/v[0]
assert scale==find(r'\\def\\rpsy#1\{([0-9.]+)\*pow')[0]/v[1]
assert a.count(r'\node[start]')==2 and a.count(r'\node[finish]')==2 and r'\foreach \mode/\offset in {0/0,1/217}' in a
assert 'draw=RpT,fill=white' in a and 'draw=white,fill=RpT' in a
assert r'\node[start] at (vv)' in a and r'\node[finish] at (av)' in a
assert r'\node[start] at \xy{\baseangle}{\XX{0}}{\YY{0}}' in a and r'\node[finish] at \xy{\baseangle}{\XX{1}}{\YY{1}}' in a
assert h(R/model)==h(N/'supplied/return-pair.tex')==inz(N/'supplied/linear-return-models.zip')['return-pair.tex']
assert r'\rpsx#1{12.15*pow(2,-(#1))}' in a and r'\rpsy#1{4.5*pow(2,#1)}' in a
assert h1==(v[0]/2,2*v[1]) and h1[0]*h1[1]==v[0]*v[1]==270
beta=pi/sqrt(2)
def xy(theta,r):return r*cos(theta),r*sin(theta)
e1=v[0]*cos(beta)-v[1]*sin(beta),v[0]*sin(beta)+v[1]*cos(beta)
norm=hypot(*v)
assert abs(degrees(beta)-angle)<1e-5 and abs(degrees(atan2(v[1],v[0]))-phi)<1e-5
assert abs(norm-hypot(*e1))<1e-11 and abs(norm-rho)<1e-5
err=max(hypot(*[u-w for u,w in zip(xy(atan2(v[1],v[0])+beta*t/140,norm),xy(radians(phi+angle*t/140),rho))]) for t in range(141))
err3=max(hypot(*[u-w for u,w in zip(xy(atan2(v[1],v[0])+beta*t/140,norm*scale),xy(radians(phi+angle*t/140),r3))]) for t in range(141))
assert err<1e-5 and err3<.001 and abs(torus-r3)<.001
def words(p,i):
 pg=ET.fromstring(re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','\ufffd',p.read_text())).findall('.//{*}page')[i-1]
 return [(q.text,float(q.get('xMin')),float(q.get('yMin'))) for q in pg.findall('.//{*}word')]
printed=[x for x in words(F/'bbox.html',18) if x[2]>538]
solo=words(N/'checks/figure/bbox.html',1)
assert [z[0] for z in printed]==[z[0] for z in solo] and len(solo)==112
dx=max(abs(p[1]-q[1]-86) for p,q in zip(printed,solo))
dy=max(abs(p[2]-q[2]-535.937) for p,q in zip(printed,solo))
assert dx<.02 and dy<.002
figure=PdfReader(F/'figure-9.pdf')
assert len(figure.pages)==1 and not list(figure.pages[0].images)
assert 'rigid rotation model' in ' '.join(figure.pages[0].extract_text().split())
report=PdfReader(F/'report.pdf')
assert len(report.pages)==6 and len(report.outline)==6
assert all(report.get_destination_page_number(t)==i for i,t in enumerate(report.outline))
assert not re.findall(r'Warning|Overfull|Underfull|Missing character', (N/'reports/report.log').read_text())
assert all(z.split()[-5]=='yes' for z in (N/'reports/fonts.txt').read_text().splitlines()[2:])
assert h(N/'reports/report.pdf')==h(F/'report.pdf')
dump(F/'models.json',dict(figure=9,label=key,unit='U012',asset='A026',file=model,supplied_zip_sha256=h(N/'supplied/linear-return-models.zip'),tikz_sha256=h(R/model),figure_pdf_sha256=h(F/'figure-9.pdf'),v=v,start='open',finish='filled',section_scale=scale,hyperbolic=dict(eigenvalues=[0.5,2],det=1,Av=h1,xy=270),elliptic=dict(beta='pi/sqrt(2)',degrees=degrees(beta),tikz_degrees=angle,Av=e1,det=1,r_squared=829,maximum_coordinate_rounding_bp={'2d':err,'3d':err3},torus_radius=torus,scope='Rigid rotation only'),printed_words_matched=len(solo),max_text_origin_drift_bp=[dx,dy],embedded_raster_images=0,report_pages=len(report.pages),report_bookmarks=len(report.outline)))
print('vectors and model precision',v,h1,e1,err,err3,'text placement',dx,dy)
