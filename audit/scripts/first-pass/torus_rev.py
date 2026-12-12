# Sanity test (not a proof): torus of revolution, r(s) in [rmin, rmax].
# Invariant even densities rho(I) (I = Clairaut integral) relative to Liouville have base projection
#   (A rho)(r) = (2/pi) * int_0^r rho(c) / sqrt(r^2 - c^2) dc ,  r in [rmin, rmax].
# We build sigma != 0 bounded with (A sigma)(r) = 0 on [rmin, rmax]: free on [0, rmin/2] (non-conjugate
# directions), then forced on [rmin, rmax] by an Abel equation (conjugate directions).
import numpy as np
from numpy.polynomial.legendre import leggauss
from math import pi

rmin, rmax = 1.0, 3.0
xg, wg = leggauss(400)

def quad(f, a, b):
    t = 0.5*(b-a)*xg + 0.5*(b+a)
    return 0.5*(b-a)*np.sum(wg*f(t))

# free part on [0, 1/2]: sigma = s1 - lam*s2 (rough/discontinuous is allowed; here a step and a bump)
s1 = lambda c: np.where(c < 0.25, 1.0, -0.4)
s2 = lambda c: np.cos(3*c)
def G_of(s, r):   # G(r) = int_0^{1/2} s(c)/sqrt(r^2-c^2) dc, r >= rmin  (split at the jump 0.25)
    f = lambda c: s(c)/np.sqrt(r*r - c*c)
    return quad(f, 0, 0.25) + quad(f, 0.25, 0.5)
lam = G_of(s1, rmin)/G_of(s2, rmin)
sig_free = lambda c: s1(c) - lam*s2(c)
G = lambda r: G_of(s1, r) - lam*G_of(s2, r)
print("lam =", lam, "  G(rmin) =", G(rmin))

# Abel equation in y=c^2, x=r^2:  int_{1}^{x} psi(y) (x-y)^{-1/2} dy = g(x) := -G(sqrt x),  psi(y)=sigma(sqrt y)/(2 sqrt y)
g = lambda x: -G(np.sqrt(x))
def dg(x, h=1e-5): return (g(x+h)-g(x-h))/(2*h)
def psi(y):       # psi(y) = (1/pi) int_1^y g'(x) (y-x)^{-1/2} dx  (g(1)=0); substitute x = y - u^2
    if y <= 1: return 0.0
    U = np.sqrt(y-1)
    f = lambda u: 2*np.array([dg(y-uu*uu) for uu in u])
    return quad(f, 0, U)/pi
ys = np.linspace(1, rmax**2, 2001)
ps = np.array([psi(y) for y in ys])
sig_forced = lambda c: 2*c*np.interp(c*c, ys, ps)
print("sup |sigma| on [rmin,rmax] =", np.max(np.abs(2*np.sqrt(ys)*ps)), "(bounded)")

def sigma(c):
    c = np.abs(c)
    return np.where(c <= 0.5, sig_free(c), np.where(c < rmin, 0.0, sig_forced(c)))

# verify zero fibre mean: (1/2pi) int_0^{2pi} sigma(r cos a) da = 0 for r in [rmin, rmax]
M = 400000
a = (np.arange(M)+0.5)*2*pi/M
for r in [1.0, 1.3, 1.7, 2.2, 2.9, 3.0]:
    print("r=%.2f  fibre mean of sigma = %+.2e   fibre mean of |sigma| = %.3f" % (r, np.mean(sigma(r*np.cos(a))), np.mean(np.abs(sigma(r*np.cos(a))))))
# Lemma 3.1 mechanism: if rho>=0 vanished for c in (c1,c2) subset (rmin,rmax) then (A rho)(r) would be
# strictly decreasing for r in (c1,c2): check monotonicity of r -> int_0^{c1} rho/sqrt(r^2-c^2)
c1, c2 = 1.5, 2.0
vals = [quad(lambda c: (1+0.05*sigma(c))/np.sqrt(r*r-c*c), 0, 0.25)+quad(lambda c: (1+0.05*sigma(c))/np.sqrt(r*r-c*c), 0.25, 0.5)
        +quad(lambda c: (1+0.05*sigma(c))/np.sqrt(r*r-c*c), 0.5, 1.0)+quad(lambda c: (1+0.05*sigma(c))/np.sqrt(r*r-c*c), 1.0, c1) for r in np.linspace(c1+0.01, c2, 6)]
print("truncated projection on the gap (must be strictly decreasing):", np.round(np.array(vals)*2/pi, 4))
