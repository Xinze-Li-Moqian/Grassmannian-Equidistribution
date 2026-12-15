import numpy as np
rng = np.random.default_rng(3)
# Crofton for a NON-geodesic curve (as used in Lemma 4.2): hyperbolic plane, curve = hyperbolic circle of radius R.
# Prediction: L_h{ w : forward s-segment crosses curve }, counted with multiplicity, = s * (2/pi) * length_h(curve) = 4 s sinh R
# with dL_h = dA dtheta/(2 pi).
R = 0.7; s = 0.4
N = 4_000_000
Rb = R + s + 0.05
area = 2*np.pi*(np.cosh(Rb)-1)
U = rng.uniform(size=N)
rr = np.arccosh(1 + U*(np.cosh(Rb)-1)); al = rng.uniform(0, 2*np.pi, N)
Y = np.stack([np.sinh(rr)*np.cos(al), np.sinh(rr)*np.sin(al), np.cosh(rr)], axis=1)
er = np.stack([np.cosh(rr)*np.cos(al), np.cosh(rr)*np.sin(al), np.sinh(rr)], axis=1)
ea = np.stack([-np.sin(al), np.cos(al), np.zeros(N)], axis=1)
ph = rng.uniform(0, 2*np.pi, N)
W = np.cos(ph)[:, None]*er + np.sin(ph)[:, None]*ea
# gamma(t) = cosh t Y + sinh t W ; cosh d(0,gamma(t)) = z-coordinate = cosh t * Yz + sinh t * Wz
Yz = Y[:, 2]; Wz = W[:, 2]
z0 = Yz; z1 = np.cosh(s)*Yz + np.sinh(s)*Wz
c = np.cosh(R)
# z(t) = Yz cosh t + Wz sinh t is convex in t; minimum at tanh t* = -Wz/Yz
tstar = np.arctanh(np.clip(-Wz/Yz, -0.999999, 0.999999))
zmin = np.where((tstar > 0) & (tstar < s), np.cosh(tstar)*Yz + np.sinh(tstar)*Wz, np.minimum(z0, z1))
in0 = z0 < c; in1 = z1 < c
cross = np.where(in0 ^ in1, 1, 0) + np.where((~in0) & (~in1) & (zmin < c), 2, 0)
est = cross.mean()*area
print("MC:", est, " predicted 4 s sinh R =", 4*s*np.sinh(R), " +-", cross.std()/np.sqrt(N)*area)
