import numpy as np
from math import pi

# (a) Fourier series of |sin t|: 2/pi - (4/pi) sum cos(2nt)/(4n^2-1)
t = np.linspace(0, 2*pi, 2001)
N = 20000
n = np.arange(1, N+1)
approx = 2/pi - (4/pi)*np.sum(np.cos(2*np.outer(t, n))/(4*n**2-1), axis=1)
print("(a) max |abs(sin)-series| =", np.max(np.abs(np.abs(np.sin(t))-approx)))

# (b) (4.13): for a probability measure nu on circle (here: random atoms + density), check
#     ∬|sin(th-ph)| dnu dnu = 2/pi - (4/pi) sum |a_{2n}|^2/(4n^2-1), a_k = ∫ e^{ikθ} dnu
rng = np.random.default_rng(0)
th = rng.uniform(0, 2*pi, 7); w = rng.uniform(0.1, 1, 7); w /= w.sum()
lhs = np.sum(w[:, None]*w[None, :]*np.abs(np.sin(th[:, None]-th[None, :])))
a2n = np.array([np.sum(w*np.exp(1j*2*k*th)) for k in range(1, 200001)])
k = np.arange(1, 200001)
rhs = 2/pi - (4/pi)*np.sum(np.abs(a2n)**2/(4*k**2-1))
print("(b) atoms: lhs=%.8f rhs=%.8f" % (lhs, rhs))

# (c) Crofton constants: (1/pi^2) ∫_0^pi∫_0^pi |sin(a-b)| da db = 2/pi ; (1/(2pi)^2)∫∫_{[0,2pi]^2} = 2/pi
m = 4000
a = (np.arange(m)+0.5)*pi/m
I1 = np.sum(np.abs(np.sin(a[:, None]-a[None, :])))*(pi/m)**2/pi**2
b = (np.arange(m)+0.5)*2*pi/m
I2 = np.sum(np.abs(np.sin(b[:, None]-b[None, :])))*(2*pi/m)**2/(2*pi)**2
print("(c) unoriented:", I1, " oriented:", I2, " 2/pi=", 2/pi)

# (d) Herglotz: F = 1 + 2 sum_{k>=1} a_k e^{ikθ}, a_k=∫e^{-ikφ}dμ ; in a support gap F = i∫cot((θ-φ)/2)dμ
phi = np.array([0.3, 1.1, 2.0]); wt = np.array([0.2, 0.5, 0.3])
theta = 4.0
r = 1-1e-6
K = np.arange(1, 4_000_000)
ak = np.array([np.sum(wt*np.exp(-1j*kk*phi)) for kk in [1]])  # placeholder to show definition
# Abel sum in closed form: sum_{k>=1} r^k e^{ik(θ-φ)} = z/(1-z), z=r e^{i(θ-φ)}
z = r*np.exp(1j*(theta-phi))
F_abel = 1 + 2*np.sum(wt*z/(1-z))
F_gap = 1j*np.sum(wt/np.tan((theta-phi)/2))
print("(d) Abel limit F =", F_abel, "  i∫cot =", F_gap)
dF = -0.5*np.sum(wt/np.sin((theta-phi)/2)**2)
print("    V Im F =", dF, "<= -1/2:", dF <= -0.5)

# (e) Jacobi equation from Lie brackets: W(t)=Dφ_{-t}V, W'=φ^*[X,V], W''=φ^*[X,[X,V]].
#     With structure eqs [V,X]=H, [X,H]=K V  (BLP convention): [X,V]=-H, [X,[X,V]]=-[X,H]=-K V  => W''+K W=0.
print("(e) [X,[X,V]] = -K V under [V,X]=H, [X,H]=KV  -> j''+K j = 0")
