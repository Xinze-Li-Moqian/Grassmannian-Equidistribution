"""
(3.1) for a SINGULAR conditional probability mu_x (atoms + a.c. part), reversal symmetric, with a gap J.
Compare the Abel means F_r = 1 + 2 sum_{k>=1} r^k a_k e^{ik theta} with i * int cot((theta-phi)/2) dmu(phi) on the gap,
and d/dtheta Im F with -(1/2) int csc^2.  Also check Re F_r -> 0 on the gap, and the lower bound -1/2.
"""
import numpy as np

# measure: atoms at phi_i and phi_i+pi (weights w_i/2 each), plus a.c. part uniform on arcs [2.0,2.6] and +pi
atoms = np.array([0.9, 1.3, 2.9]); wat = np.array([0.15, 0.25, 0.2])
arc = (2.0, 2.6); wac = 0.4
def a_k(k):
    s = np.sum(wat/2*(np.exp(-1j*k*atoms) + np.exp(-1j*k*(atoms+np.pi))))
    if k == 0:
        return s + wac
    # uniform density wac/2 on each arc (length L): integral of e^{-ik phi}
    L = arc[1]-arc[0]
    seg = (np.exp(-1j*k*arc[1]) - np.exp(-1j*k*arc[0]))/(-1j*k)/L
    return s + wac/2*seg*(1+np.exp(-1j*k*np.pi))

Kmax = 400000
ks = np.arange(1, Kmax+1)
ak = np.array([a_k(k) for k in range(1, 2001)])
print("a_0 =", a_k(0), " max|a_k| =", np.abs(ak).max(), " max|a_odd| =", np.abs(ak[0::2]).max())

def F_abel(theta, r):
    # closed form of the Abel sum via the Herglotz kernel, to avoid slow series: int (e^{i phi}+z)/(e^{i phi}-z) dmu
    z = r*np.exp(1j*theta)
    val = 0
    for ph, w in zip(atoms, wat):
        for p in (ph, ph+np.pi):
            e = np.exp(1j*p); val += w/2*(e+z)/(e-z)
    ph = np.linspace(arc[0], arc[1], 200001)
    for sh in (0, np.pi):
        e = np.exp(1j*(ph+sh)); val += wac/2*np.trapezoid((e+z)/(e-z), ph)/(arc[1]-arc[0])
    return val
def F_series(theta, r, K=2000):
    k = np.arange(1, K+1)
    return 1 + 2*np.sum(r**k*ak[:K]*np.exp(1j*k*theta))
def cot_formula(theta):
    val = 0; d = 0
    for ph, w in zip(atoms, wat):
        for p in (ph, ph+np.pi):
            val += w/2/np.tan((theta-p)/2); d += -0.5*w/2/np.sin((theta-p)/2)**2
    ph = np.linspace(arc[0], arc[1], 200001)
    for sh in (0, np.pi):
        val += wac/2*np.trapezoid(1/np.tan((theta-ph-sh)/2), ph)/(arc[1]-arc[0])
        d += wac/2*np.trapezoid(-0.5/np.sin((theta-ph-sh)/2)**2, ph)/(arc[1]-arc[0])
    return 1j*val, d

print("series vs kernel at r=0.99, theta=0.3:", F_series(0.3, 0.99), F_abel(0.3, 0.99))
print("gap J = (-0.2, 0.85) (mod pi).  theta | F_r (r=1-1e-7) | i*cot formula | dIm/dtheta (num) | -(1/2)int csc^2")
for th in (-0.1, 0.1, 0.4, 0.7, np.pi+0.3):
    Fr = F_abel(th, 1-1e-7)
    Fc, d = cot_formula(th)
    eps = 1e-5
    dnum = (cot_formula(th+eps)[0].imag - cot_formula(th-eps)[0].imag)/(2*eps)
    print("  %+.3f | %.6f%+.6fj | %.6f%+.6fj | %.6f | %.6f  (<= -1/2: %s)" % (th, Fr.real, Fr.imag, Fc.real, Fc.imag, dnum, d, d <= -0.5))
