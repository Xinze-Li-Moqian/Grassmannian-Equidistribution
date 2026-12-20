"""Check the six local pictures directly against the author's control points."""
from paper import *
from fractions import Fraction as Q
from math import comb
raw=(L/model).read_text()
assert h(L/model)==h(N/'supplied/ks-plate.tex')==inz(N/'supplied/ks-figures.zip')['ks-plate.tex']
disk=raw[raw.index(r'\newcommand{\ksDisk}'):raw.index('% Row headings')]
assert r'\foreach \xx/\kk in {181/0,279/1,377/2}' in raw
assert r'\foreach \yy in {88,0}' in raw and raw.count(r'\ksDisk{\kk}')==1
assert r'\node[km] at (0,0)' in disk and r'\ifnum#1>0' in disk and r'\clip (0,0) ellipse (39bp and 24bp)' in disk
for i,k in enumerate('abcdef'):
 x=(181,279,377)[i%3];y=51 if i<3 else -37
 assert r'\node[ktitle] at ('+str(x)+','+str(y)+') {('+k+')};' in raw
assert all(x in raw for x in [r'$W^u(\Gamma_2)$',r'$W^s(\Gamma_1)$',r'$W^u(\Gamma)$',r'$W^s(\Gamma)$'])
curves=[]
for name,line in re.findall(r'\\draw\[(ks|ku)\] ([^;]+);',disk):
 ctrl=[tuple(Q(f) for f in both) for both in re.findall(r'\(([-.0-9]+),([-.0-9]+)\)',line)]
 assert len(ctrl)==4 and all(ctrl[j][0]<ctrl[j+1][0] for j in range(3))
 def power(v):return [v[0],3*(v[1]-v[0]),3*(v[2]-2*v[1]+v[0]),v[3]-3*v[2]+3*v[1]-v[0]]
 def midpoint(v):return sum(Q(comb(3,j),8)*x for j,x in enumerate(v))
 def derivative(v):return sum(Q(3*comb(2,j),4)*(v[j+1]-v[j]) for j in range(3))
 xs,ys=zip(*ctrl)
 curves.append(dict(pair=len(curves)//2,branch=name,points=ctrl,mid=(midpoint(xs),midpoint(ys)),tangent=(derivative(xs),derivative(ys)),x=power(xs),y=power(ys)))
assert [q['branch'] for q in curves]==['ks','ku']*3
a,b,c,d,e,f=curves
assert a['y']==[-20,57,-57,0] and b['y']==[20,-57,57,0] and a['x']==b['x']
assert a['mid'][1]==-Q(23,4) and b['mid'][1]==Q(23,4)
assert all(q['mid']==(0,0) for q in [c,d,e,f])
for q,sign in ((c,1),(d,-1)):
 assert all(sign*(q['points'][i+1][1]-q['points'][i][1])>0 for i in range(3))
x1,y1=c['tangent'];x2,y2=d['tangent'];det=x1*y2-y1*x2
assert det==-8811 and y1/x1==Q(24,59) and y2/x2==Q(-4,5)
for q,sign in ((e,-1),(f,1)):
 assert q['tangent']==(84,0) and q['x']==[-42,84,0,0]
 assert [z*70 for z in q['y']]==[sign*v for v in (1764,-7056,7056,0)]
assert '(-36,0)--(36,0)' in disk
dest=N/'checks/geometry.json'
dest.write_text(json.dumps(dict(asset='A027',unit='U014',label=key,model=model,sha256=h(L/model),source_zip=h(N/'supplied/ks-figures.zip'),shared_rows=True,parameters='0 <= t <= 1; coefficients in ascending powers of t, bp',curves=curves,disjoint=dict(panels='a,d',min_gap_bp=11.5,scope='Displayed arcs only'),crossing=dict(panels='b,e',slopes=[y1/x1,y2/x2],det=det,point='q outside periodic orbits'),tangency=dict(panels='c,f',stable='-x^2/70',unstable='x^2/70',common_tangent='y=0',KS='excluded'),connection='(e) corresponds to the transverse homoclinic required by prop:analytic'),default=str,indent=2)+'\n')
print('min gap 11.5 bp, slopes',y1/x1,y2/x2,'determinant',det,'tangent y=0')

