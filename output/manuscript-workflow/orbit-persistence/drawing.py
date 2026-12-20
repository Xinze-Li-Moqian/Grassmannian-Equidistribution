"""Read the new TikZ control points and compare the continuation panels."""
from fractions import Fraction as Q
from math import cos,sin,pi
import re
def drawing(raw,old):
 s=raw.index('% Top row.')
 e=raw.index(' \x5cbegin{scope}\n  % A section through z,',s)
 assert (raw[:s]+raw[e:]).replace('(b) Finite-time','(a) Finite-time').replace('(c) Persistence','(b) Persistence')==old
 a,b,c=raw[s:e],raw[e:raw.index(' \x5cbegin{scope}[shift={(337,58)}]')],raw[raw.index(' \x5cbegin{scope}[shift={(337,58)}]'):]
 def xy(q):return tuple(map(Q,q))
 def pos(s,n):return xy(re.search(r'\\coordinate \('+n+r'\) at \(([-.0-9]+),([-.0-9]+)\)',s).groups())
 def pts(line):return [xy(t) for t in re.findall(r'\(([-.0-9]+),([-.0-9]+)\)',line)]
 def sub(x,y):return (x[0]-y[0],x[1]-y[1])
 def slope(x):return str(x[1]/x[0])
 def det(x,y):return x[0]*y[1]-x[1]*y[0]
 def linestr(q):return [str(x) for x in q]
 assert all(x in a for x in [r'$\Phi_g(z)=z$',r'$\Phi_h(z_h)=z_h$',r'$\Gamma$',r'$\Gamma_h$',r'(a) Periodic orbits and their fixed points on $\Sigma$','(337,57) ellipse (68bp and 52bp)','shift={(149,34)},x={(1bp,-.50bp)},y={(0bp,1bp)}','23*cos','26*sin'])
 assert a.count('start angle=-60,end angle=120')==a.count('start angle=120,end angle=193')==a.count('start angle=193,end angle=300')==2
 assert a.count('old,-latex')==a.count('new,-latex')==2
 points=[]
 for name,explicit,marking in [('z0',(103,72,84,37),'old'),('zh',(103,70,100,49),'new')]:
  X,Y,R,r=explicit
  assert f'({X},{Y}) ++(193:{R}bp and {r}bp)' in a and f'[{marking}] ({name}) arc[start angle=-60,end angle=120,x radius={R}bp,y radius={r}bp]' in a
  p=pos(a,name)
  assert f'\\node[ptmark] at ({name})' in a
  err=max(abs(float(p[j])-v) for j,v in enumerate([X+R*cos(-pi/3),Y+r*sin(-pi/3)]))
  assert err<0.0005
  u=p[0]-149;v=p[1]-34+u/2
  assert (u/23)**2+(v/26)**2<1
  points.append(dict(name=name,section_point=linestr(p),rounding_bp=err))
 inset=pts(' '.join(re.findall(r'\\node\[ptmark\] at \([0-9]+,[0-9]+\)',a)))
 assert inset==[(325,74),(349,40)] and all(((x-337)/68)**2+((y-57)/52)**2<1 for x,y in inset)
 Z,A,B,P=[pos(b,n) for n in ['Z','A','B','Q']]
 assert all(x in b for x in [r'\draw[unst,-latex] (A)',r'\draw[stab,-latex] (B)',r'ContRed] at (134,113) {forward}',r'ContBlue] at (141,6) {backward}',r'(b) Finite-time transport to $D$',r'W^s_{\mathrm{loc}}(z)',r'W^u_{\mathrm{loc}}(z)'])
 assert b.count('..(Q);')==2 and 'and (70,81)..(A)' in b and 'and (73,55)..(B)' in b
 assert 'and (192,89.5)..(Q)' in b and 'and (192,25)..(Q)' in b
 assert P==(192,55) and (2*P[0],2*P[1])==(181+203,Q('42.5')+Q('67.5'))
 assert det(sub((68,56),Z),sub((63,70),Z))==111
 assert all(t in c for t in [r'(c) Persistence of the crossing',r'{$a_h$}',r'{$a_g$}',r'{$b_g$}',r'{$b_h$}',r'{$q_h$}',r'{$q$}'])
 strokes=re.findall(r'\\draw\[(stab|unst)([^]]*)\]\s*([^;]+);',c)
 assert [m[0] for m in strokes]==['stab','unst','stab','unst']
 assert [('dash pattern' in m[1]) for m in strokes]==[True,True,False,False]
 tests=[]
 for i,point in [(0,(0,0)),(2,(14,14))]:
  vectors=[]
  for _,_,s in strokes[i:i+2]:
   q=pts(s)
   assert len(q)==7 and q[3]==point and sub(point,q[2])==sub(q[4],point)
   vectors.append(sub(q[4],point))
  assert f'\\node[ptmark] at ({point[0]},{point[1]})' in c
  assert (Q(point[0],68))**2+(Q(point[1],52))**2<1
  u,v=vectors;d=det(u,v)
  assert d==[397,441][i//2]
  tests.append(dict(mark='q' if not i else 'q_h',position=point,blue=linestr(u),red=linestr(v),slopes=[slope(u),slope(v)],determinant=int(d)))
 return dict(panel_a=points,inset=[linestr(p) for p in inset],panel_b=dict(unstable='forward',stable='backward',fixed_section='Sigma',crossing_disk='D'),panel_c=tests,old_lower_panels_preserved=True,interpretation='Coordinates in bp. Tangent vectors are one third of the derivatives of the drawn Bezier segments. Their determinants only test the drawing. The proof uses the columns a_g and minus b_g differentiated in their parameters.')
if __name__=='__main__':
 from paper import *
 data=drawing((L/model).read_text(),(S/model).read_text())
 dump(N/'checks/drawing.json',data)
 print(data)

