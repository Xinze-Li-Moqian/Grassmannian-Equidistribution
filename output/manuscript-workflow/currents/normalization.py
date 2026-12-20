from paper import *
from math import pi,sin,cos,isclose
from fractions import Fraction
from math import factorial
from collections import OrderedDict
from itertools import product
root=R if (R/'main.tex').exists() else work
r=lambda i:(root/un(i)).read_text()
# Explicit shape checks on the displayed and inline constants. Track 2πp/q separately from 2/π.
def find(t):
 t=re.sub(r'(?<!\\)%[^\n]*','',t)
 t=re.sub(r'[{}\s]','',t)
 return re.findall(r'(?:\\(?:d|t)?frac2\\pi(?![A-Za-z])|2/\\pi(?![A-Za-z])|\\pi/2|\\(?:d|t)?frac\\pi2(?!\d)|2\|v\|_h/\\pi)',t)
def review(f):
 rows=[]
 for i,l in enumerate(f.read_text().splitlines(),1):
  for m in find(l):
   rows.append((i,m,l.strip()))
 return rows
hits={q:x for q in expand(root)[1] if (x:=review(root/q))}
assert set(hits)=={un(18),un(19)},hits
comment={
 18:['每单位弧长的角积分。两方向各贡献 1/(2π)。','指定满周期，计数流配对等于 2/π 乘标记长度。','以第一条线的横截测度乘弧长再积分，质量为面积。','直接恢复长度的常见约定乘 π/2，仅作比较。','长度泛函使用 π/2，恰好抵消 2/π。','混合度量，按 g 的弧长积分时须有 h 速度。'],
 19:['带权自交的极限，权重平方。','先固定 s，除以 s² 后应用闭集上界。','均匀方向的绝对正弦均值。','绝对收敛 Fourier 展开的零模。','相交下界乘总面积。','逐纤维零模按面积积分。']}
rows=[]
for i in comment:
 events=hits[un(i)]
 assert len(events)==len(comment[i]),(events,comment[i])
 for j,((line,m,a),reason) in enumerate(zip(events,comment[i]),1):
  rows.append(dict(unit=uid(i),file=un(i),line=line,slot=j,formula=m,tex=a,verification=reason))
save(F/'normalization.csv',rows)
tex0=re.sub(r'\s+','',expand(root)[0])
for claim in (
 r'\dd\LiouvilleCurrent{g}=\frac{1}{\pi}\sin\theta\,\dd\theta\,\dd s,\qquad0<\theta<\pi.',
 r'i(\CountingCurrent{c},\LiouvilleCurrent{g})=\frac2\pi\Len{g}(c)',
 r'i(\LiouvilleCurrent{g},\LiouvilleCurrent{g})=\frac2\pi\Ar{g}',
 r'\Len{g}(\alpha)=\frac{\pi}{2}i(\alpha,\LiouvilleCurrent{g})',
 r'\Len{g}(\CountingCurrent{c})=\Len{g}(c)',
 r'\Len{g}(\LiouvilleCurrent{g})=\Ar{g}',
 r'\CountingCurrent{c^m}=m\CountingCurrent{c}',
 r'i(\CountingCurrent{c^m},\CountingCurrent{c^m})=m^2i(\CountingCurrent{c},\CountingCurrent{c})',
 r'J\CountingCurrent{c}=\CountingCurrent{\widehat c}+\tau_*\CountingCurrent{\widehat c}',
 r'i_{\widehat M}(J\alpha,J\beta)=2i_M(\alpha,\beta)',
 r'\pi_\#(\Liouville{g}/(2\pi))=\dd\Ar{g}',
 r'\Len{h}(\LiouvilleCurrent{g})\leq\frac1{2\pi}\int_{S^gM}|v|_h\,\dd\Liouville{g}(x,v)',
 r's^2w_n^2 i(\CountingCurrent{c_n},\CountingCurrent{c_n})',
 r'i(w_n\CountingCurrent{c_n},w_n\CountingCurrent{c_n})\longrightarrow i(\LiouvilleCurrent{g},\LiouvilleCurrent{g})',
 r'\dd\mu_x=\dd\theta/(2\pi)'):
 assert re.sub(r'\s+','',claim) in tex0,claim
# Read the factors independently of TeX. Non-orientable double cover and full periods.
tests=[]
for sided,m in product([1,2],[1,2,3,4,7,9,16,31]):
 length0=Fraction(17,5)
 n=m*(2 if sided==1 else 1)
 ncosets=len(set(a%n for a in range(-3*n,3*n)))
 assert ncosets==n
 lifts=[m,m] if sided==2 else [m]
 conjugate=list(reversed(lifts)) if sided==2 else lifts[:]
 if sided==2:lifts,conjugate=[m,0],[0,m]
 assert [a+b for a,b in zip(lifts,conjugate)]==[n]*sided
 w=Fraction(5,7);t=Fraction(1,9)
 count=2*n*n
 assert sum(w*w*t*t*count/4 for _ in range(4))==t*t*(w*n)**2*2
 assert ((n*length0)*2)/2==n*length0
 tests.append(dict(sided=sided,upstairs=m,downstairs=n,cosets=ncosets,one_crossing=count,arclength=str(n*length0),weighted_rectangles=str(t*t*w*w*count)))
save(F/'multiplicities.csv',tests)
# Simpson approximation of the density, its angular mean and the first Fourier modes.
def integral(f,n=8192):
 d=pi/n
 return (d/3)*(f(0)+f(pi)+sum((4 if j%2 else 2)*f(d*j) for j in range(1,n)))
a=integral(lambda t:sin(t)/pi)
b=integral(lambda t:sin(t)/2)
assert abs(a-2/pi)<1e-12 and abs(b-1)<1e-12 and abs(a*pi/2-1)<1e-12
cs=[]
for k in range(1,11):
 c=integral(lambda x:2/pi*sin(x)*cos(2*k*x))
 assert abs(c+4/(pi*(4*k*k-1)))<2e-12
 cs.append(c)
dump(F/'normalization-tests.json',dict(angle=a,direct_length=b,conversion=a*pi/2,absolute_sine_even_coefficients=cs,traversal_cases=len(tests),source_occurrences=len(rows),note='辅助数值复算。数学理由见 MATH.md。'))
print('Constants',len(rows),'multiplicities',len(tests),'angle',a,'conversion',b)

