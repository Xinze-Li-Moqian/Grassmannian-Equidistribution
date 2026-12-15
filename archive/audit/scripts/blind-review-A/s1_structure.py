"""
Symbolic check (isothermal coordinates g = e^{2 lam}(dx1^2+dx2^2), theta = angle to d/dx1):
 (a) structure equations [X,V]=Xp, [Xp,V]=-X, [X,Xp]=-K V   (Xp := [X,V])
 (b) X = eta_+ + eta_-,  eta_pm : Omega_k -> Omega_{k pm 1}
 (c) eta_-(a e^{ik theta}) = e^{-(k+1)lam} d_zbar(e^{k lam} a) e^{i(k-1)theta}
 (d) cotangent transport: if zeta(t)=aX+bXp+cV is flow-invariant then b''+Kb=0, c=-b';
     and for a transported covector xi_t, gamma=xi_t(V) satisfies gamma''+K gamma=0, gamma'=xi_t(Xp)
"""
import sympy as sp

x1, x2, th = sp.symbols('x1 x2 theta', real=True)
lam = sp.Function('lam')(x1, x2)
F = sp.Function('F')(x1, x2, th)

def X(f):
    return sp.exp(-lam)*(sp.cos(th)*sp.diff(f, x1) + sp.sin(th)*sp.diff(f, x2)
                         + (-sp.diff(lam, x1)*sp.sin(th) + sp.diff(lam, x2)*sp.cos(th))*sp.diff(f, th))
def V(f):
    return sp.diff(f, th)
def br(A, B):
    return lambda f: A(B(f)) - B(A(f))

Xp = br(X, V)            # X_perp := [X,V]
K = -sp.exp(-2*lam)*(sp.diff(lam, x1, 2) + sp.diff(lam, x2, 2))

e1 = sp.simplify(br(Xp, V)(F) + X(F))            # [Xp,V] = -X
e2 = sp.simplify(br(X, Xp)(F) + K*V(F))          # [X,Xp] = -K V
print("[Xp,V]+X =", e1)
print("[X,Xp]+K V =", e2)

# explicit formula for Xp
Xp_explicit = lambda f: -sp.exp(-lam)*(-sp.sin(th)*sp.diff(f, x1) + sp.cos(th)*sp.diff(f, x2)
                                       - (sp.diff(lam, x1)*sp.cos(th) + sp.diff(lam, x2)*sp.sin(th))*sp.diff(f, th))
print("Xp explicit check:", sp.simplify(Xp(F) - Xp_explicit(F)))

# eta_pm
I = sp.I
def eta_p(f): return (X(f) + I*Xp(f))/2
def eta_m(f): return (X(f) - I*Xp(f))/2
k = sp.symbols('k', integer=True)
a = sp.Function('a')(x1, x2)
f = a*sp.exp(I*k*th)
up = sp.simplify(sp.expand(eta_p(f)*sp.exp(-I*(k+1)*th)).rewrite(sp.exp))
dn = sp.simplify(sp.expand(eta_m(f)*sp.exp(-I*(k-1)*th)).rewrite(sp.exp))
print("d/dtheta of eta_+(a e^{ik th}) e^{-i(k+1)th}:", sp.simplify(sp.diff(up, th)))
print("d/dtheta of eta_-(a e^{ik th}) e^{-i(k-1)th}:", sp.simplify(sp.diff(dn, th)))
# which of eta_p / eta_m raises? (depends on sign convention of Xp); report
# formula (c):
dzbar = lambda g: (sp.diff(g, x1) + I*sp.diff(g, x2))/2
dz = lambda g: (sp.diff(g, x1) - I*sp.diff(g, x2))/2
cand_m = sp.exp(-(k+1)*lam)*dzbar(sp.exp(k*lam)*a)
cand_p = sp.exp((k-1)*lam)*dz(sp.exp(-k*lam)*a)
print("eta_m lowering formula residual:", sp.simplify(dn - cand_m))
print("eta_p raising formula residual:", sp.simplify(up - cand_p))

# (d) transport ODEs from the structure equations.
t = sp.symbols('t', real=True)
Kt = sp.Function('K')(t)
aa, bb, cc = [sp.Function(n)(t) for n in ('a', 'b', 'c')]
# [X, aX+bXp+cV] = a' X + b' Xp + c' V + b[X,Xp] + c[X,V] = a'X + (b'+c)Xp + (c'-K b)V = 0
print("invariant vector field: a'=0, b'=-c, c'=K b  => b''+K b=0")
# covector xi_t = al X* + be Xp* + ga V*, pairing constant for all solutions:
al, be, ga = [sp.Function(n)(t) for n in ('alpha', 'beta', 'gamma')]
pair = al*aa + be*bb + ga*cc
dpair = sp.diff(pair, t).subs({sp.diff(aa, t): 0, sp.diff(bb, t): -cc, sp.diff(cc, t): Kt*bb})
dpair = sp.expand(dpair)
print("d/dt pairing =", dpair)
print("coefficient of a:", sp.simplify(dpair.coeff(aa)), " of b:", sp.simplify(dpair.coeff(bb)), " of c:", sp.simplify(dpair.coeff(cc)))
print("=> alpha'=0, beta'=-K gamma, gamma'=beta => gamma''+K gamma=0 with gamma=xi_t(V), gamma'=xi_t(Xp)")
