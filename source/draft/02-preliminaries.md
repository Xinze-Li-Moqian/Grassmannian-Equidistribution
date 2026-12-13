# 2. Preliminaries
@page 3
## 2.1. Measures and conjugate points
Fix a reference metric $g_*$. Radial rescaling identifies all $S_gM$ with the compact manifold $Y=S_{g_*}M$. Under this identification, projection and reversal are fixed, the geodesic vector fields $X_g$ vary continuously in the smooth topology, and $m_g$ varies weakly continuously. We fix a metric $d_w$ on $\mathrm{Prob}(Y)$ inducing weak convergence.

Let $\mathcal P_g$ denote the compact set of probabilities satisfying (1.4). If $g_j\to g$ smoothly and $\mu_j\in\mathcal P_{g_j}$ converge weakly to $\mu$, then $\mu\in\mathcal P_g$. Indeed, projection and reversal pass to the limit, and invariance follows from
$$
\int_Y X_{g_j}\phi\,d\mu_j=0\quad\Longrightarrow\quad\int_Y X_g\phi\,d\mu=0\qquad(\phi\in C^\infty(Y)).\tag{2.1}
$$

Along a complete unit-speed geodesic $\gamma$, the normal index form is
$$
I_\gamma(b,b)=\int_{\mathbb R}\big((b')^2-K_g(\gamma(t))b^2\big)\,dt,\qquad b\in C_c^\infty(\mathbb R).\tag{2.2}
$$
We choose a parallel unit normal along the parametrized geodesic; this is possible even when $M$ is nonorientable. By the index theorem, the complete geodesic has conjugate points if and only if (2.2) is negative for some $b$. For the forward implication one may enlarge an interval whose endpoints are conjugate. The strict inequality persists under perturbations of the metric and the initial vector on a fixed compact time interval. In particular, the set of conjugate directions is open and invariant, and $\mathcal C$ is open.

We shall also use the elementary identity
$$
\int\big((b')^2-Kb^2\big)\,dt=\int j^2\left(\frac{d}{dt}\frac{b}{j}\right)^2dt\tag{2.3}
$$
whenever $j>0$ satisfies $j''+Kj=0$ and $b$ is compactly supported. It follows by integration by parts. Thus a geodesic with conjugate points admits no positive global normal Jacobi solution.

## 2.2. Fourier decomposition
Suppose for the moment that $M$ is oriented. Let $V$ generate rotation in the unit tangent fibers and let $X=X_g$. We use the standard notation
$$
X=\eta_++\eta_-,\qquad\eta_\pm:\Omega_k\longrightarrow\Omega_{k\pm1},\qquad Xu=0\iff\eta_+u_{k-1}+\eta_-u_{k+1}=0\quad(k\in\mathbb Z).\tag{2.4}
$$
The conventions and the distributional form of these identities are recalled in [2, Section 2]. We use the following established regularity statement:

> If $Xu=0$ and $u_0,u_1$ are smooth, then the singular support of $u$ is an invariant set consisting of geodesics without conjugate points [2, Corollary 4.2].

@page 4
For $\mu\in\mathcal P_g$, disintegrate
$$
d\mu=\frac{dA_g(x)}{A_g}\,d\mu_x(\theta),\qquad a_k(x)=\int e^{-ik\theta}\,d\mu_x(\theta).\tag{2.5}
$$
Regarding $\mu$ as a scalar distribution relative to $m_g$, its zeroth mode is 1, its odd modes vanish, and $|a_k|\le 1$. Since the density $m_g$ is flow invariant, invariance of the measure is equivalent to the scalar distributional equation $X\mu=0$ in this convention. The positive-frequency part of $\mu-m_g$ is the well-defined distribution
$$
u=\sum_{k\ge 1}a_k(x)e^{ik\theta}=\sum_{j\ge 1}a_{2j}(x)e^{2ij\theta}.\tag{2.6}
$$
It satisfies $Xu=0$. In fact, its positive-mode equations agree with those for $\mu$; the only endpoint equation is $\eta_-\mu_2=-\eta_+1=0$, and all other nonpositive modes of $Xu$ vanish. Consequently,
$$
F=1+2u\tag{2.7}
$$
is invariant as well. Constancy of the zeroth mode is essential here. This positive-frequency and Herglotz construction also appears in [8, Section 2.3]; we have included the endpoint calculation to specify the normalization and hypotheses used below.

## 2.3. Dynamical and analytic inputs
The bumpy metric theorem of Abraham, with the proof and conventions in [1, Section 2, Theorem 1], gives a residual set of smooth metrics for which every closed geodesic, including every iterate, is nondegenerate modulo reparametrization. We also use the following finite-regularity statements from [6, Theorem A and the discussion on p. 4 of arXiv version 2]. For every finite $r\ge 5$, a residual set of $C^r$ surface metrics is Kupka–Smale and has nonzero Birkhoff twist coefficient at every elliptic periodic orbit. For such Kupka–Smale metrics, hyperbolic periodic orbits accumulate on every elliptic twist orbit. Every hyperbolic closed geodesic of a Kupka–Smale surface metric has a transverse homoclinic.

For analytic wavefront sets, we use covariance under analytic diffeomorphisms, analytic microlocal elliptic regularity, and the characterization of analytic singular support stated in [15, Section 2.3 and Appendix C]. We also use analytic unique continuation in the following form: if $Z$ is connected and analytic, $w\in\mathcal D'(Z)$ satisfies
$$
\mathrm{WF}_A(w)\cap(-\mathrm{WF}_A(w))=\varnothing,\tag{2.8}
$$
and $w$ vanishes on a nonempty open set, then $w=0$. The cutoff criterion and this consequence of analytic unique continuation are stated in [15, Propositions B.2 and D.2]. These results will be invoked without reproving them.
