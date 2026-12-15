"""
Explicit test family on a torus of revolution  g = ds^2 + r(s)^2 dphi^2,  r(s)=R+cos(s), R=2 (r in [1,3]).
theta = angle of the unit vector to d/ds ;  Clairaut integral c = r sin(theta).
mu_a = rho_a(c) * Liouville,  rho_a(c) = |c|/sqrt(c^2-a^2) for |c|>a, 0 otherwise,  0 < a <= r_min.

Checks:
 (i)   fibre average of rho_a(r sin theta) equals 1 for all r >= a   (normalized area projection)
 (ii)  Fourier coefficients a_k = (1/2pi) int f e^{-ik theta} equal Taylor coefficients of
       Phi(w) = (1-w^2)/sqrt((1-w^2)^2+4 alpha^2 w^2), alpha=a/r   (Herglotz function F = 1+2u)
 (iii) in the gap |c|<a: Im F = -sgn(cos th) c/sqrt(a^2-c^2);  V Im F = -(1/2) int csc^2((th-phi)/2) dmu_x <= -1/2
 (iv)  conjugate points along geodesics as a function of c (numerical Jacobi equation)
 (v)   Liouville-torus family rho_{beta,gamma}
"""
import mpmath as mp
import numpy as np
from scipy.integrate import solve_ivp

mp.mp.dps = 30

def rho(c, a):
    c = abs(c)
    return c/mp.sqrt(c*c-a*a) if c > a else mp.mpf(0)

def fibre_avg(r, a, g=lambda th: 1):
    # (1/2pi) int_0^{2pi} rho_a(r sin th) g(th) dth ; support: |sin th| > a/r
    al = mp.mpf(a)/r
    t0 = mp.asin(al)
    f = lambda th: rho(r*mp.sin(th), a)*g(th)
    val = mp.quad(f, mp.linspace(t0, mp.pi-t0, 5)) + mp.quad(f, mp.linspace(mp.pi+t0, 2*mp.pi-t0, 5))
    return val/(2*mp.pi)

print("(i) fibre averages of rho_a(r sin th) (should be 1):")
for a in (0.3, 0.7, 1.0):
    print("  a=%.1f:" % a, [mp.nstr(fibre_avg(r, a), 12) for r in (1.0001, 1.3, 2.0, 2.9, 3.0)])
print("  with a=1.2 > r_min=1 the projection vanishes over r<a (not admissible): r=1.1 ->",
      mp.nstr(fibre_avg(mp.mpf('1.25'), 1.2), 8), "(r=1.25, ok)  but for r<1.2 the fibre is empty")

print("\n(ii) Fourier coefficients vs Taylor coefficients of Phi (alpha=a/r):")
a, r = 0.7, 1.6
al = mp.mpf(a)/r
Phi = lambda w: (1-w*w)/mp.sqrt((1-w*w)**2 + 4*al*al*w*w)
tay = mp.taylor(Phi, 0, 10)
for k in range(0, 9):
    ak = fibre_avg(r, a, lambda th: mp.e**(-1j*k*th))
    print("  k=%d  a_k=% .10f %+.1ej   Taylor/2 (k>=1) or Taylor (k=0)= % .10f" %
          (k, float(mp.re(ak)), float(mp.im(ak)), float(tay[k]/(2 if k else 1))))

print("\n(iii) gap |c|<a : boundary values of Phi and the csc^2 formula")
for th in (0.05, 0.2, -0.3, mp.pi-0.1, mp.pi+0.25):
    c = r*mp.sin(th)
    if abs(c) >= a: continue
    w = (1-mp.mpf('1e-12'))*mp.e**(1j*th)
    F = Phi(w)
    h_closed = -mp.sign(mp.cos(th))*c/mp.sqrt(a*a-c*c)
    # V Im F via the measure:
    t0 = mp.asin(al)
    ker = lambda ph: -0.5/mp.sin((th-ph)/2)**2*rho(r*mp.sin(ph), a)/(2*mp.pi)
    VImF = mp.quad(ker, mp.linspace(t0, mp.pi-t0, 5)) + mp.quad(ker, mp.linspace(mp.pi+t0, 2*mp.pi-t0, 5))
    VImF_closed = -a*a*r*abs(mp.cos(th))/(a*a-c*c)**1.5
    cot = lambda ph: mp.cot((th-ph)/2)*rho(r*mp.sin(ph), a)/(2*mp.pi)
    ImF_cot = mp.quad(cot, mp.linspace(t0, mp.pi-t0, 5)) + mp.quad(cot, mp.linspace(mp.pi+t0, 2*mp.pi-t0, 5))
    print("  th=%+.3f  Re F=%.2e  Im F=%.8f  closed=%.8f  cot-formula=%.8f | V Im F=%.8f closed=%.8f (<= -1/2: %s)" %
          (float(th), float(mp.re(F)), float(mp.im(F)), float(h_closed), float(ImF_cot), float(VImF), float(VImF_closed), VImF <= -0.5))

print("\n(iv) conjugate points along geodesics, by Clairaut constant c (r_min=1, r_max=3)")
R = 2.0
rr = lambda s: R+np.cos(s)
drr = lambda s: -np.sin(s)
ddrr = lambda s: -np.cos(s)
def rhs(t, y):
    s, th, j, dj = y
    K = -ddrr(s)/rr(s)
    return [np.cos(th), -drr(s)/rr(s)*np.sin(th), dj, -K*j]
def count_zeros(c, s0, T=400.0, branch=+1):
    th0 = np.arcsin(c/rr(s0))
    if branch < 0: th0 = np.pi-th0
    best = 0
    # index test: max number of zeros of a Jacobi field vanishing at t0, for several t0 (Sturm): conjugate iff >=2 zeros
    for shift in np.linspace(0, 6, 4):
        sol0 = solve_ivp(rhs, [0, shift+1e-9], [s0, th0, 0, 1], rtol=1e-10, atol=1e-12)
        y0 = [sol0.y[0, -1], sol0.y[1, -1], 0.0, 1.0]
        sol = solve_ivp(rhs, [0, T], y0, rtol=1e-9, atol=1e-11, dense_output=True)
        tt = np.linspace(1e-6, T, 200001)
        j = sol.sol(tt)[2]
        z = int(np.sum(j[:-1]*j[1:] < 0))
        best = max(best, z)
    return best
for c in (0.0, 0.5, 0.9, 0.99, 1.01, 1.2, 2.0, 2.9):
    s0 = 0.0  # outer equator r=3, all levels pass over it
    z = count_zeros(c, s0)
    print("  c=%.2f : zeros (t>0) of Jacobi field with j(0)=0 on [0,400]: %d  -> %s" %
          (c, z, "CONJUGATE POINTS" if z >= 1 else "no conjugate point found"))

print("\n   Killing Jacobi field j=r cos(theta): residual of j''+K j along a geodesic (c=0.5):")
def rhs2(t, y):
    s, th = y
    return [np.cos(th), -drr(s)/rr(s)*np.sin(th)]
sol = solve_ivp(rhs2, [0, 50], [0.3, np.arcsin(0.5/rr(0.3))], rtol=1e-11, atol=1e-13, dense_output=True)
tt = np.linspace(0, 50, 20001)
s, th = sol.sol(tt)
j = rr(s)*np.cos(th)
K = -ddrr(s)/rr(s)
d2 = np.gradient(np.gradient(j, tt), tt)
print("   max |j''+K j| (finite differences) =", np.max(np.abs(d2+K*j)[5:-5]), "  min j =", j.min())

print("\n(v) Liouville tori  g=(f(x)+h(y))(dx^2+dy^2), integral I=h cos^2 - f sin^2 = m + l cos(2 vartheta),")
print("    rho_{beta,gamma}(I)=sqrt((I-beta)/(I-gamma)) outside [beta,gamma], 0 inside; need fibre average 1")
def rho_bg(I, b, g):
    if b <= I <= g: return mp.mpf(0)
    return mp.sqrt((I-b)/(I-g))
rng = np.random.default_rng(1)
for _ in range(5):
    s_, b, g, t_ = sorted(rng.uniform(-2, 2, 4))
    m, l = (s_+t_)/2, (t_-s_)/2
    p1 = mp.acos((g-m)/l); p2 = mp.acos((b-m)/l)   # I>gamma for psi<p1 ; I<beta for psi>p2
    f = lambda psi: rho_bg(m+l*mp.cos(psi), b, g)
    val = (mp.quad(f, mp.linspace(0, p1, 4)) + mp.quad(f, mp.linspace(p2, mp.pi, 4)))/mp.pi
    print("    s=%.3f beta=%.3f gamma=%.3f t=%.3f : fibre average = %s" % (s_, b, g, t_, mp.nstr(val, 12)))
