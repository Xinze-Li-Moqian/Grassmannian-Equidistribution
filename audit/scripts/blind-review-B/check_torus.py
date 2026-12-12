import numpy as np
rng = np.random.default_rng(2)
# Degenerate test (chi=0): flat torus R^2/Z^2, nu = dA x nu_x with nu_x a fixed reversal-symmetric atomic probability.
# P_s = (nu x nu){(v,w): forward s-segments cross transversally}; prediction s^2 * A * sum w_i w_j |sin(th_i-th_j)|.
def seg_cross(p1, p2, q1, q2):
    def cr(a, b): return a[...,0]*b[...,1]-a[...,1]*b[...,0]
    d1 = cr(p2-p1, q1-p1); d2 = cr(p2-p1, q2-p1)
    d3 = cr(q2-q1, p1-q1); d4 = cr(q2-q1, p2-q1)
    return (d1*d2 < 0) & (d3*d4 < 0)
s = 0.1
for trial in range(4):
    k = rng.integers(1, 5)
    th = rng.uniform(0, np.pi, k); w = rng.dirichlet(np.ones(k))
    th = np.concatenate([th, th+np.pi]); w = np.concatenate([w, w])/2   # reversal symmetric
    N = 3_000_000
    i = rng.choice(len(th), N, p=w); j = rng.choice(len(th), N, p=w)
    x = rng.uniform(0, 1, (N, 2)); y = rng.uniform(0, 1, (N, 2))
    xe = x + s*np.stack([np.cos(th[i]), np.sin(th[i])], 1)
    cnt = np.zeros(N, bool)
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            yy = y + np.array([dx, dy])
            ye = yy + s*np.stack([np.cos(th[j]), np.sin(th[j])], 1)
            cnt |= seg_cross(x, xe, yy, ye)
    pred = s*s*np.sum(np.outer(w, w)*np.abs(np.sin(th[:, None]-th[None, :])))
    print(f"k={k}: P_s MC={cnt.mean():.6f}  s^2*int|sin|={pred:.6f}  (2/pi s^2={2/np.pi*s*s:.6f})")
