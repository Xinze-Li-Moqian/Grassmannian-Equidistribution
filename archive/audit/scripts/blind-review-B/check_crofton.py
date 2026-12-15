import numpy as np
rng = np.random.default_rng(1)
def seg_cross(p1, p2, q1, q2):
    # Euclidean segment crossing test (proper crossing), vectorised: arrays (...,2)
    def cr(a, b): return a[...,0]*b[...,1]-a[...,1]*b[...,0]
    d1 = cr(p2-p1, q1-p1); d2 = cr(p2-p1, q2-p1)
    d3 = cr(q2-q1, p1-q1); d4 = cr(q2-q1, p2-q1)
    return (d1*d2 < 0) & (d3*d4 < 0)
# hyperbolic plane, hyperboloid model x^2+y^2-z^2=-1; Klein projection (x/z, y/z) maps geodesics to chords
def klein(P): return P[..., :2]/P[..., 2:3]
def geod(p, u, t):  # p on hyperboloid, u unit tangent
    return np.cosh(t)*p + np.sinh(t)*u
s = 0.5
p0 = np.array([0., 0., 1.]); u0 = np.array([1., 0., 0.])
A = klein(p0[None]); B = klein(geod(p0, u0, s)[None])
N = 4_000_000
R = 2*s + 0.2
# sample y uniformly in hyperbolic disc of radius R around p0: density sinh r
area = 2*np.pi*(np.cosh(R)-1)
U = rng.uniform(size=N)
rr = np.arccosh(1 + U*(np.cosh(R)-1))
al = rng.uniform(0, 2*np.pi, N)
Y = np.stack([np.sinh(rr)*np.cos(al), np.sinh(rr)*np.sin(al), np.cosh(rr)], axis=1)
# orthonormal tangent frame at Y: radial e_r, angular e_a
er = np.stack([np.cosh(rr)*np.cos(al), np.cosh(rr)*np.sin(al), np.sinh(rr)], axis=1)
ea = np.stack([-np.sin(al), np.cos(al), np.zeros(N)], axis=1)
ph = rng.uniform(0, 2*np.pi, N)
W = np.cos(ph)[:, None]*er + np.sin(ph)[:, None]*ea
Yend = np.cosh(s)*Y + np.sinh(s)*W
cross = seg_cross(A, B, klein(Y), klein(Yend))
est = cross.mean()*area   # L-measure with dL = dA dtheta/(2 pi)
print("hyperbolic K=-1: L-measure of w crossing =", est, " predicted 2 s^2/pi =", 2*s*s/np.pi,
      " +- ", np.sqrt(cross.mean()*(1-cross.mean())/N)*area)
# Euclidean check
Yb = np.stack([rng.uniform(-s, 2*s, N), rng.uniform(-s, s, N)], axis=1)
ph = rng.uniform(0, 2*np.pi, N)
Ye = Yb + s*np.stack([np.cos(ph), np.sin(ph)], axis=1)
cross = seg_cross(np.array([[0., 0.]]), np.array([[s, 0.]]), Yb, Ye)
print("Euclidean: ", cross.mean()*6*s*s, " predicted ", 2*s*s/np.pi)
