"""Elementary sign and indexing checks supplemental to the proof, not numerical evidence for existence."""
from fractions import Fraction as Q
from math import pi,floor,ceil,sqrt
from itertools import product
from paper import N,dump
def mat(A,B):
 a,b,c,d=A;e,f,g,h=B
 return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)
def sub(A,B):return tuple(a-b for a,b in zip(A,B))
def add(A,B):return tuple(a+b for a,b in zip(A,B))
I=(1,0,0,1)
def power(A,n):
 z=I
 for _ in range(n):z=mat(A,z)
 return z
def check_tel(n):
 b=Q(-3,n)
 A=(1,b,0,1)
 # Distinct noncommuting perturbations, both signs of the off-diagonal term.
 mats=[mat(A,(1,0,Q((-1)**j*(j+1),n**3),1)) for j in range(n)]
 z=I;total=(0,)*4
 for j in range(n):
  z=mat(mats[j],z)
  suffix=I
  for i in range(j+1,n):suffix=mat(mats[i],suffix)
  total=add(total,mat(mat(suffix,sub(mats[j],A)),power(A,j)))
 assert total==sub(z,power(A,n))
def verify():
 count=0
 for q in range(1,26):check_tel(q)
 # Construct arbitrary 2-by-2 determinant-one matrices with nonzero angle shear.
 for a,b,d in product(range(-8,9),range(-8,9),range(-8,9)):
  if b==0:continue
  a,b,d=Q(a,3),Q(b,5),Q(d,4)
  c=(a*d-1)/b
  dh=(1-a)/b
  dd=c+(d-1)*dh
  assert a*d-b*c==1
  assert 2-a-d==(a-1)*(d-1)-b*c==-b*dd
  assert (dd==0)==(a+d==2)
  assert (dd*b>0)==(a+d>2)
  count+=1
 choices=0
 for b,alpha,q in product([1,-1,Q(1,7),Q(-7,4)],[1/sqrt(2),-sqrt(2),sqrt(3),sqrt(5)/5],range(1,1025)):
  sg=1 if b>0 else -1
  p=ceil(q*alpha)+1 if sg==1 else floor(q*alpha)-1
  signed=sg*2*pi*(p-q*alpha)
  assert 2*pi<=signed<=4*pi
  left=sg*(b*pi/abs(b)+2*pi*(q*alpha-p))
  right=sg*(b*5*pi/abs(b)+2*pi*(q*alpha-p))
  assert left<=-pi+1e-10 and right>=pi-1e-10
  r2=4*pi*(p/q-alpha)/b
  assert r2>0 and pi/abs(b)<q*r2/2<5*pi/abs(b)
  choices+=1
 return dict(noncommuting_products=25,trace_sign_exact_tests=count,resonance_sign_tests=choices,interpretation='Exact rational identities for product order and det/trace signs. Finite floating-point checks for both signs of b and beta. These are checks of the written arithmetic, not proofs of the nonlinear dynamics or applicability of external theorems.')
if __name__=='__main__':
 d=verify();dump(N/'records/sign-tests.json',d);print(d)

