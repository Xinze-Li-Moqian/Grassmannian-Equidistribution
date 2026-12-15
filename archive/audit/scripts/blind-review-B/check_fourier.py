import numpy as np
rng = np.random.default_rng(0)
# (4.12): |sin t| = 2/pi - (4/pi) sum cos(2nt)/(4n^2-1)
t = np.linspace(-7, 7, 2001)
N = 200000
n = np.arange(1, N+1)
def ser(tt, N=20000):
    n = np.arange(1, N+1)
    return 2/np.pi - 4/np.pi*np.sum(np.cos(2*np.outer(tt, n))/(4*n**2-1), axis=1)
tt = np.linspace(-4, 4, 41)
print("max err (4.12):", np.max(np.abs(ser(tt) - np.abs(np.sin(tt)))))
print("sum 1/(4n^2-1) =", np.sum(1/(4*n.astype(float)**2-1)), "(should be 1/2)")
# (4.13) for random atomic probability measures on the circle
for trial in range(5):
    k = rng.integers(1, 8)
    th = rng.uniform(0, 2*np.pi, k)
    w = rng.dirichlet(np.ones(k))
    lhs = np.sum(np.outer(w, w)*np.abs(np.sin(th[:, None]-th[None, :])))
    nn = np.arange(1, 200001)
    a = np.array([np.sum(w*np.exp(1j*2*m*th)) for m in range(1, 4001)])
    m = np.arange(1, 4001)
    rhs = 2/np.pi - 4/np.pi*np.sum(np.abs(a)**2/(4*m**2-1))
    print(k, lhs, rhs, "diff", lhs-rhs)
# uniform measure: integral of |sin| / (2pi) = 2/pi
print("uniform:", 2/np.pi)
# symmetric two-atom (theta, theta+pi): value 0
