import sympy as sp
s, r, eps = sp.symbols('s r epsilon', real=True)
K0 = sp.Function('K0')(s)       # curvature along the geodesic r=0
chi = sp.Function('chi')(s)
c3 = sp.Function('c3')(s)       # generic cubic term
# Fermi coordinates: g = dr^2 + G^2 ds^2, G(s,0)=1, G_r(s,0)=0, G_rr(s,0) = -K0
G = 1 - K0*r**2/2 + c3*r**3
def gauss_curv(E, F2):
    # metric E dr^2 + F2 ds^2 (orthogonal), general formula
    # K = -1/(2 sqrt(EF)) [ d_r( F_r / sqrt(EF) ) + d_s( E_s / sqrt(EF) ) ]
    W = sp.sqrt(E*F2)
    return sp.simplify(-(sp.diff(sp.diff(F2, r)/W, r) + sp.diff(sp.diff(E, s)/W, s))/(2*W))
Kg = gauss_curv(sp.Integer(1), G**2)
print("K_g at r=0:", sp.simplify(Kg.subs(r, 0)))
f = -r**2*chi/2
u = eps*f
E2 = sp.exp(2*u); F2 = sp.exp(2*u)*G**2
Kge = gauss_curv(E2, F2)
print("K_{g_eps} at r=0:", sp.simplify(Kge.subs(r, 0)))
# Laplacian of f at r=0
lap = (sp.diff(G*sp.diff(f, r), r) + sp.diff(sp.diff(f, s)/G, s))/G
print("Delta f at r=0:", sp.simplify(lap.subs(r, 0)))
# Christoffel symbols of g_eps on r=0 agree with those of g (f = df = 0 there): check geodesic curvature of r=0
# Gamma^r_{ss} = -(1/2) d_r(F2)/E
Gam = sp.simplify((-sp.diff(F2, r)/(2*E2)).subs(r, 0))
print("Gamma^r_ss for g_eps on r=0:", Gam)
