"""What the first extraction (2026-12-11) made of the draft.

Everything in this file is in the extraction's words, not the draft's: the definitions, in-text steps, quoted statements and standard
facts it turned into nodes, the titles it gave, the dependencies it read off, and the proofs it wrote out in more detail than the draft
("expanded proofs"). The draft's own text is in draft/*.md; the audit's is in audit.py. build_data.py puts them together.
"""

NODES = []   # definitions, in-text steps, quoted statements, standard facts, each under the part of the draft it was read from
ENVS = {}    # what the extraction adds to a numbered statement of the draft: a title, the dependencies, an expanded proof
WORKS = {}   # per entry of the draft's bibliography: a short label, a title, a link


_part = None


def part(name):
    """The part of the draft the following nodes were read from."""
    global _part
    _part = name


def node(id, kind, label, title, where, statement, expansion='', about=(), uses=(), said='in-text', work=None):
    """A node the extraction made out of the running text. `said`: 'stated' (a display or an explicit sentence of the draft),
    'in-text' (said in passing), 'cited' (quoted from `work`), 'standard' (used by the draft without a reference)."""
    NODES.append(dict(id=id, kind=kind, label=label, title=title, where=where, said=said, work=work, part=_part,
                      statement=statement.strip(), expansion=expansion.strip(), about=list(about), uses=list(uses)))


def env(id, title, about=(), uses=(), expansion=''):
    """A numbered statement of the draft (its text and proof are in draft/*.md)."""
    ENVS[id] = dict(title=title, about=list(about), uses=list(uses), expansion=expansion.strip())


def work(n, label, title, url):
    """Entry [n] of the draft's bibliography (its text is in draft/07-references.md)."""
    WORKS[n] = dict(label=label, title=title, url=url)

# ---------------------------------------------------------------- the bibliography
work(1, 'Anosov', 'On generic properties of closed geodesics', 'https://doi.org/10.1070/IM1983v021n01ABEH001637')
work(2, 'Bohr–Lefeuvre–Paternain', 'Invariant distributions and the transport twistor space of closed surfaces', 'https://arxiv.org/abs/2301.07391')
work(3, 'Bonahon', 'The geometry of Teichmüller space via geodesic currents', 'https://doi.org/10.1007/BF01393996')
work(4, 'Contreras–Knieper–Mazzucchelli–Schulz', 'Surfaces of section for geodesic flows of closed surfaces', 'https://doi.org/10.1017/etds.2024.86')
work(5, 'Constantine', 'Marked length spectrum rigidity in nonpositive curvature with singularities', 'https://doi.org/10.1512/iumj.2018.67.7545')
work(6, 'Contreras–Oliveira', 'Birkhoff program for geodesic flows of surfaces: homoclinics', 'https://arxiv.org/abs/2205.14848')
work(7, 'Gelfert–Ruggiero', 'Geodesic flows modelled by expansive flows', 'https://arxiv.org/abs/1703.07455')
work(8, 'Han', 'Invariant measures with uniform projection on surfaces and billiards', 'https://arxiv.org/abs/2611.18817')
work(9, 'Hopf', 'Closed surfaces without conjugate points', 'https://doi.org/10.1073/pnas.34.2.47')
work(10, 'Irie', 'Equidistributed periodic orbits of generic 3D Reeb flows', 'https://arxiv.org/abs/1812.01869')
work(11, 'Li–Staffa', 'On the equidistribution of closed geodesics and geodesic nets', 'https://arxiv.org/abs/2205.13694')
work(12, 'Liu–Liu', 'Equidistributed closed geodesics on closed Finsler and Riemannian surfaces', 'https://arxiv.org/abs/2206.15152')
work(13, 'Mamani–Ruggiero', 'Density of expansivity for geodesic flows without conjugate points', 'https://arxiv.org/abs/2409.15768')
work(14, 'Marques–Neves–Song', 'Equidistribution of minimal hypersurfaces for generic metrics', 'https://arxiv.org/abs/1712.06238')
work(15, 'Strohmaier–Witten', 'Analytic states in quantum field theory on curved spacetimes', 'https://doi.org/10.1007/s00023-024-01419-0')
work(16, 'Whitney', 'Differentiable manifolds', 'https://doi.org/10.2307/1968482')

# ---------------------------------------------------------------- what the draft quotes from other papers
part('Quoted from other papers')
node('w1-bumpy', 'cited', 'Bumpy metric theorem', 'Generic metrics are bumpy', '[1, §2, Theorem 1]', r'''
There is a residual subset of $\mathrm{Met}^\infty(M)$ for which every closed geodesic, including every iterate, is nondegenerate modulo reparametrization: the only periodic Jacobi fields along it are the multiples of $\dot\gamma$.''', said='cited', work='w1')
node('w2-fourier', 'cited', 'Fourier decomposition on $SM$', r'Vertical Fourier modes and $\eta_\pm$', '[2, Section 2]', r'''
On an oriented surface, let $V$ generate the rotation of the fibres of $SM$. Every $u\in\mathcal D'(SM)$ splits as $u=\sum_{k\in\mathbb Z}u_k$ with $Vu_k=iku_k$ ($u_k\in\Omega_k$), and the geodesic vector field splits as $X=\eta_++\eta_-$, $\eta_\pm:\Omega_k\to\Omega_{k\pm1}$. Hence
$$Xu=0\iff \eta_+u_{k-1}+\eta_-u_{k+1}=0\quad(k\in\mathbb Z),$$
also for distributions.''', said='cited', work='w2')
node('w2-cor42', 'cited', '[2] Cor 4.2', 'Singular support of invariant distributions', '[2, Corollary 4.2]', r'''
If $u\in\mathcal D'(SM)$ satisfies $Xu=0$ and its modes $u_0,u_1$ are smooth, then the singular support of $u$ is a flow-invariant set consisting of geodesics without conjugate points.''', said='cited', work='w2')
node('w2-lem52', 'cited', '[2] Lemma 5.2', 'Injectivity on the sphere', '[2, Lemma 5.2 and its proof]', r'''
For any metric on $S^2$: if $u\in\mathcal D'(SM)$, $Xu=0$ and $u_0=u_1=0$, then $u=0$. The proof does not use positive curvature.''', said='cited', work='w2')
node('w3-currents', 'cited', 'Density of curves; intersection', 'Bonahon: closed curves are dense in currents', '[3, Propositions 2–3]', r'''
On a closed hyperbolic surface, positive multiples of closed-curve currents are dense in the space of geodesic currents, and the geometric intersection number of closed curves extends to a continuous, symmetric, bilinear intersection pairing $i$ on currents.''', said='cited', work='w3')
node('w4-question', 'cited', 'Open question (CKMS)', 'Phase-space equidistribution left open', '[4, Introduction, pp. 1699–1700]', r'''
Left open: equidistribution in phase space of closed geodesics for generic Riemannian metrics on closed surfaces, including the weaker statement that periodic directions are dense.''', said='cited', work='w4')
node('w5-cor25', 'cited', 'Lifted geodesics minimize', 'No conjugate points: lifted geodesics are minimizing', '[5, Corollary 2.5]', r'''
For a metric without conjugate points, every complete lifted geodesic in the universal cover $\widetilde M$ is globally minimizing.''', said='cited', work='w5')
node('w5-prop26', 'cited', 'Quasi-geodesics, endpoints', 'Lifted geodesics are uniform quasi-geodesics', '[5, Proposition 2.6 and the following boundary discussion]', r'''
For a metric without conjugate points on a closed surface with $\chi(M)<0$, lifted geodesics are uniform quasi-geodesics for an auxiliary hyperbolic metric, and each has two distinct ideal endpoints on $\partial\widetilde M\cong S^1$.''', said='cited', work='w5')
node('w5-liouville', 'cited', 'Liouville current, marked length', 'The Liouville current of a metric without conjugate points', '[5, Proposition 4.1, Definition 4.2, Proposition 4.4]', r'''
For a metric without conjugate points, the Liouville measure defines a geodesic current $\mathcal L_g$ (the customary Liouville current), and $i(c,\mathcal L_g)=\ell_g(c)$ for every closed curve $c$ (marked length).''', said='cited', work='w5')
node('w6-thmA', 'cited', '[6] Theorem A', 'Kupka–Smale with twist is generic in $C^r$', '[6, Theorem A and p. 4 of arXiv v2]', r'''
For every finite $r\ge5$, a residual set of $C^r$ Riemannian metrics on a closed surface is Kupka–Smale (all closed orbits hyperbolic or elliptic and nondegenerate, all stable and unstable manifolds of hyperbolic orbits transverse) and has nonzero Birkhoff twist coefficient at every elliptic periodic orbit.''', said='cited', work='w6')
node('w6-accum', 'cited', 'Hyperbolic orbits near elliptic ones', 'Hyperbolic orbits accumulate on elliptic twist orbits', '[6, p. 4 of arXiv v2]', r'''
For such Kupka–Smale metrics, hyperbolic periodic orbits accumulate on every elliptic periodic orbit with nonzero twist.''', said='cited', work='w6')
node('w6-homoclinic', 'cited', 'Homoclinics exist', 'Every hyperbolic closed geodesic has a transverse homoclinic', '[6, Theorem A]', r'''
Every hyperbolic closed geodesic of a Kupka–Smale metric on a closed oriented surface has a transverse homoclinic orbit.''', said='cited', work='w6')
node('w7-spec', 'cited', 'No focal points: specification', 'Periodic specification of the quotient flow', '[7, Theorems A and 5.1(iv),(vii), Corollary 6.4; Lemma 3.7, Corollary 3.8]', r'''
For a metric without focal points on a surface of higher genus, the time-preserving quotient flow has periodic specification, and the nontrivial fibres of the quotient lie in countably many periodic flat strips, which have Liouville measure zero.''', said='cited', work='w7')
node('w8-thm11', 'cited', '[8] Theorem 1.1', 'Uniqueness when Liouville is ergodic', '[8, Theorem 1.1]', r'''
On a closed oriented surface whose Liouville measure is ergodic, $m_g$ is the only flow-invariant probability measure with normalized area projection.''', said='cited', work='w8')
node('w8-sec23', 'cited', 'Herglotz construction', 'Positive-frequency part of an invariant measure', '[8, Section 2.3]', r'''
For an invariant measure with uniform base projection, its positive-frequency part, and the Herglotz function $1+2u$ built from it, are invariant distributions.''', said='cited', work='w8')
node('w9-hopf', 'cited', 'Hopf’s theorem', 'No conjugate points forces nonpositive total curvature', '[9]', r'''
A closed surface without conjugate points satisfies $\int_M K_g\,dA_g\le0$, and equality forces $K_g\equiv0$.''', said='cited', work='w9')
node('w10-thm', 'cited', 'Irie’s theorem', 'Equidistribution for generic Reeb flows', '[10, Theorem 1.1 and Corollary 1.4]', r'''
For $C^\infty$-generic contact forms adapted to a fixed cooriented contact structure on a closed 3-manifold, there is a sequence of periodic Reeb orbits equidistributed in the whole phase space.''', said='cited', work='w10')
node('w11-thm11', 'cited', 'Base equidistribution', 'Generic metrics have base-equidistributed closed geodesics', '[11, Theorem 1.1]', r'''
For every closed surface $M$ there is a residual set of $\mathrm{Met}^\infty(M)$ such that each of its metrics has a sequence of closed geodesics $\{\gamma_j\}$ equidistributed in $M$:
$$\lim_{N\to\infty}\frac{\sum_{j\le N}\int_0^{\ell_g(\gamma_j)}f(\gamma_j(s))\,ds}{\sum_{j\le N}\ell_g(\gamma_j)}=\frac1{A_g}\int_Mf\,dA_g\quad(f\in C(M)).$$''', said='cited', work='w11')
node('w12-thm14', 'cited', '[12] Theorem 1.4', 'Base equidistribution, second proof', '[12, Theorem 1.4]', 'The same base equidistribution for generic Riemannian metrics on closed surfaces.', said='cited', work='w12')
node('w12-finsler', 'cited', 'Even functions (Finsler)', 'Reversible Finsler: all even test functions', '[12, paragraph after Theorem 1.2]', r'''
The reversible Finsler result of [12] extends to all even functions on the unit cotangent bundle; this is genericity among Finsler metrics, not within Riemannian metrics.''', said='cited', work='w12')
node('w13-a1', 'cited', 'Rays diverge', 'Distinct rays from one point diverge uniformly', '[13, Proposition A.1 in the published version]', r'''
For a metric without conjugate points on a closed surface of higher genus, distinct geodesic rays from the same point of $\widetilde M$ diverge uniformly.''', said='cited', work='w13')
node('w14-question', 'cited', 'Grassmannian question (MNS)', 'Equidistribution in the Grassmannian bundle?', '[14, Introduction, final paragraph]', r'''
After proving equidistribution of embedded minimal hypersurfaces for generic metrics in ambient dimensions 3 to 7, the authors ask whether equidistribution holds in the Grassmannian bundle.''', said='cited', work='w14')
node('w15-wf', 'cited', 'Analytic wavefront sets', 'Covariance, elliptic regularity, analytic singular support', '[15, Section 2.3 and Appendix C]', r'''
The analytic wavefront set $WF_A(u)\subset T^*Z\setminus0$ is covariant under analytic diffeomorphisms; for an analytic differential operator $P$, $WF_A(u)\subset WF_A(Pu)\cup\mathrm{Char}(P)$ (analytic microlocal elliptic regularity); and the projection of $WF_A(u)$ to $Z$ is the analytic singular support of $u$.''', said='cited', work='w15')
node('w15-b2', 'cited', 'Cutoff criterion', 'Fourier decay of a bounded family of cutoffs', '[15, Proposition B.2]', r'''
Let $u_N=\chi_Nu$ for cutoffs equal to $1$ near $z_0$, with a common support and $|\partial^\alpha\chi_N|\le C(CN)^{|\alpha|}$ for $|\alpha|\le N$, so that $\{u_N\}$ is bounded in $\mathcal E'$. If $|\widehat{u_N}(\xi)|\le C(CN)^N(1+|\xi|)^{-N}$ in a closed cone $\Gamma$, then $WF_A(u)$ contains no covector over $z_0$ in the interior of $\Gamma$.''', said='cited', work='w15')
node('w15-d2', 'cited', 'Analytic unique continuation', 'Vanishing on an open set propagates', '[15, Proposition D.2]', r'''
Let $Z$ be a connected analytic manifold and $w\in\mathcal D'(Z)$ with
$$WF_A(w)\cap\bigl(-WF_A(w)\bigr)=\varnothing.\tag{2.8}$$
If $w$ vanishes on a nonempty open set, then $w=0$.''', said='cited', work='w15')
node('w16-thm1', 'cited', 'Analytic structure', 'Compatible analytic structure and embedding', '[16, Section 8, Theorem 1]', r'''
Every smooth manifold carries a compatible real-analytic structure, with a real-analytic embedding $\iota:M\hookrightarrow\mathbb R^N$.''', said='cited', work='w16')
node('w16-thm2', 'cited', 'Analytic approximation', '$C^r$ functions are $C^r$-close to analytic ones', '[16, Section 8, Theorem 2(a),(d)]', r'''
On a compact real-analytic manifold, every $C^r$ function can be approximated in $C^r$ by real-analytic functions.''', said='cited', work='w16')

# ---------------------------------------------------------------- standard facts the draft uses without a reference
part('Standard facts')
node('std-morse-index', 'standard', 'Morse index theorem', 'Conjugate points and the index form', 'used without a reference', r'''
On a surface, a geodesic segment contains a pair of conjugate points in its interior if and only if its normal index form $\int\bigl((b')^2-K b^2\bigr)dt$ takes a negative value on some $b$ compactly supported in the segment’s interior.''', said='standard')
node('std-structure', 'standard', 'Structure equations of $SM$', 'Transported covectors give Jacobi solutions', 'used without a reference', r'''
On the unit tangent bundle of an oriented surface, with $X_\perp=[V,X]$: $[V,X_\perp]=-X$ and $[X,X_\perp]=K\,V$. Consequently, if $Xh=0$ then $j(t)=(Vh)(\varphi_tz)$ solves $\ddot j+K(\gamma_z(t))\,j=0$; likewise, for a covector $\xi$ with $\xi(X)=0$ transported by the linearized flow, $t\mapsto\xi_t(V)$ is a Jacobi solution, and $\xi_t=0$ iff $\xi_t$ annihilates $X,V,[V,X]$.''', said='standard')
node('std-sturm', 'standard', 'Positive Jacobi solutions', 'A nonnegative Jacobi solution is positive', 'used without a reference', r'''
A nonzero solution of $\ddot j+Kj=0$ with $j\ge0$ everywhere is strictly positive: a zero would be a minimum, hence $j=\dot j=0$ there, and uniqueness gives $j\equiv0$.''', said='standard')
node('std-herglotz', 'standard', 'Herglotz boundary values', 'Boundary values of the Herglotz transform', 'used without a reference', r'''
For a probability $\mu_x$ on the circle with $a_k=\int e^{-ik\varphi}d\mu_x$,
$$1+2\sum_{k\ge1}a_kr^ke^{ik\theta}=\int\frac{1+re^{i(\theta-\varphi)}}{1-re^{i(\theta-\varphi)}}\,d\mu_x(\varphi)\quad(0\le r<1).$$
On an arc disjoint from $\operatorname{supp}\mu_x$, the radial limit is $i\int\cot\frac{\theta-\varphi}2\,d\mu_x(\varphi)$, uniformly with all $\theta$-derivatives on smaller arcs.''', said='standard')
node('std-stable', 'standard', 'Analytic stable manifolds', 'Stable curves of analytic hyperbolic points are analytic', 'used without a reference', r'''
A hyperbolic fixed point of a real-analytic surface map has real-analytic local stable and unstable curves.''', said='standard')
node('std-identity', 'standard', 'Identity theorem', 'Zeros of a one-variable analytic function', 'used without a reference', r'''
A real-analytic function of one variable whose zeros accumulate at a point of its domain vanishes identically near that point.''', said='standard')
node('std-prokhorov', 'standard', r'Compactness of $\mathrm{Prob}(Y)$', 'Probabilities on a compact space are weakly compact', 'used without a reference', r'''
For a compact metric space $Y$, $\mathrm{Prob}(Y)$ is compact for weak convergence (Riesz and Banach–Alaoglu).''', said='standard')
node('std-baire', 'standard', 'Baire category', r'$\mathrm{Met}^\infty(M)$ is a Baire space', 'used without a reference', r'''
$\mathrm{Met}^\infty(M)$ is an open subset of a Fréchet space, so a countable intersection of open dense subsets is dense. A set is residual if it contains such an intersection; a residual subset of an open set $U$ is one that contains a countable intersection of relatively open dense subsets of $U$. Countable unions of meagre sets are meagre.''', said='standard')
node('std-ift', 'standard', 'Continuation of periodic orbits', 'Implicit function theorem for Poincaré maps', 'used without a reference', r'''
A closed geodesic that is nondegenerate modulo reparametrization continues uniquely and smoothly under $C^2$-small changes of the metric (implicit function theorem for the Poincaré map). Hyperbolicity of a periodic orbit, transversality of a homoclinic intersection, and a strict inequality on a fixed compact time interval persist under $C^2$-small perturbations.''', said='standard')
node('std-morse-lemma', 'standard', 'Morse lemma', 'Quasi-geodesics track geodesics', 'used without a reference', r'''
In the hyperbolic plane, a $(\lambda,c)$-quasi-geodesic lies within distance $R(\lambda,c)$ of the geodesic with the same endpoints, and its endpoints depend continuously on it under local uniform convergence.''', said='standard')
node('std-measure', 'standard', 'Fatou, Lebesgue, dominated convergence', 'Real-analysis limit theorems', 'used without a reference', r'''
Fatou’s lemma; the Lebesgue differentiation theorem (ball averages of an $L^\infty$ function converge almost everywhere); dominated convergence.''', said='standard')
node('std-sin', 'standard', r'Fourier series of $|\sin|$', '(4.12)', 'used without a reference', r'''
$$|\sin t|=\frac2\pi-\frac4\pi\sum_{n\ge1}\frac{\cos(2nt)}{4n^2-1},\tag{4.12}$$
absolutely convergent.''', said='standard')
node('std-gauss-bonnet', 'standard', 'Gauss–Bonnet', r'Total curvature is $2\pi\chi$', 'used without a reference', r'$\int_MK_g\,dA_g=2\pi\chi(M)$ for every metric on a closed surface.', said='standard')
node('std-conformal', 'standard', 'Conformal curvature', 'Curvature of a conformal metric', 'used without a reference', r'$K_{e^{2\phi}g}=e^{-2\phi}\bigl(K_g-\Delta_g\phi\bigr)$, and $|v|_{e^{2\phi}g}=e^{\phi}$ on $S_gM$.', said='standard')
node('std-variation', 'standard', 'First and second variation', 'Variations of length at a closed geodesic', 'used without a reference', r'''
At a closed geodesic, the derivative of length along a smooth family of metrics is the derivative of the length functional alone (the curve’s own variation contributes nothing, as it is critical); for $g_t=e^{2tf}g$ it is $\int_\gamma f\,ds$. A closed geodesic whose periodic normal index form takes a negative value is not length-minimizing in its free homotopy class.''', said='standard')

# ---------------------------------------------------------------- §1 Introduction
part('§1 Introduction')
node('def-g1', 'definition', r'$G_1(M)$, $\mathrm{Met}^\infty(M)$', 'Grassmannian bundle of lines; space of metrics', 'p. 1', r'''
$M$ is a closed connected smooth surface, possibly nonorientable; $\mathrm{Met}^\infty(M)$ is the space of smooth Riemannian metrics with the $C^\infty$ topology, and
$$G_1(M)=\{(x,P):x\in M,\ P\subset T_xM\text{ a one-dimensional unoriented subspace}\}.$$''', said='stated')
node('def-liouville', 'definition', r'Liouville $m_g$, $\Lambda_g$ (1.1)', 'Normalized Liouville measure and its pushforward to lines', 'p. 1, (1.1)', r'''
$A_g=\mathrm{Area}_g(M)$. The normalized Liouville measure $m_g$ on $S_gM$ and its pushforward $\Lambda_g$ to $G_1(M)$ are, in a local orthonormal frame,
$$dm_g=\frac{dA_g}{A_g}\frac{d\theta}{2\pi},\qquad\int_{G_1(M)}H\,d\Lambda_g=\frac1{A_g}\int_M\frac1\pi\int_0^\pi H(x,[v_\theta])\,d\theta\,dA_g(x).$$
No orientation of $M$ is needed. $\Lambda_g$ has full support in $G_1(M)$.''', about=['def-g1'], said='stated')
node('def-equidist', 'definition', 'Equidistribution (1.2)', 'Cumulative equidistribution: base and Grassmannian', 'p. 1, (1.2)', r'''
A sequence of nonconstant closed geodesics $\{\gamma_j\}$, parametrized by arclength and counted with traversals, is Grassmannian-equidistributed if
$$\lim_{N\to\infty}\frac{\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}H(\gamma_j(s),[\dot\gamma_j(s)])\,ds}{\sum_{j=1}^N\ell_g(\gamma_j)}=\int_{G_1(M)}H\,d\Lambda_g\quad(H\in C(G_1(M))).\tag{1.2}$$
It is base-equidistributed if this holds for $H$ depending only on $x$, the right side then being $A_g^{-1}\int_MH\,dA_g$, as in [11]. Both are cumulative: normalized by total length, not curve by curve.''', about=['def-liouville'], said='stated')
env('thm-1-1', 'Main theorem: Grassmannian equidistribution for generic metrics', about=['def-g1', 'def-equidist', 'def-liouville'], uses=['thm-1-2', 'thm-1-3', 'w11-thm11', 'step-indiv-cum', 'step-co-dense', 'step-hopf-empty', 'std-baire'], expansion=r'''
On $\mathcal C$: intersect the residual subset of $\mathcal C$ from Theorem 1.2 with the Li–Staffa residual set (intersected with the open set $\mathcal C$). A metric in both has a base-equidistributed sequence, and by Theorem 1.2 that sequence satisfies (1.2).

On $\mathcal O$: Theorem 1.3 gives a residual subset of $\mathcal O$ with individual convergence $\eta_{\gamma_j}\rightharpoonup m_g$, which implies the cumulative convergence (1.2) (step “individual ⇒ cumulative”). When $\chi(M)\ge0$, $\mathcal O=\varnothing$ and there is nothing to do.

Assembly: $\mathcal C\cup\mathcal O=\mathrm{Met}^\infty(M)\setminus\partial\mathcal N$ is open and dense. The exceptional sets in $\mathcal C$ and in $\mathcal O$ are relatively meagre in open sets, hence meagre in $\mathrm{Met}^\infty(M)$; $\partial\mathcal N$ is closed with empty interior, hence nowhere dense. The union of these is meagre, so its complement contains a dense $G_\delta$; take this as $\mathcal R$.

Density of lifts: $\Lambda_g$ has full support, so by (1.2) every nonempty open subset of $G_1(M)$ meets the tangent-line lift of some $\gamma_j$.''')
node('def-nco', 'definition', r'$\mathcal N,\mathcal C,\mathcal O$ (1.3)', 'No-conjugate set, its complement and its interior', 'p. 2, (1.3)', r'''
$$\mathcal N=\{g\in\mathrm{Met}^\infty(M):g\text{ has no conjugate points}\},\quad\mathcal C=\mathrm{Met}^\infty(M)\setminus\mathcal N,\quad\mathcal O=\mathrm{Int}_{C^\infty}\mathcal N.\tag{1.3}$$''', said='stated')
node('def-flow', 'definition', r'Flow $\varphi^g_t$, reversal $R$', 'Geodesic flow and reversal', 'p. 2', r'''
$\varphi^g_t$ is the geodesic flow on $S_gM$, generated by $X_g$; $R(x,v)=(x,-v)$ is reversal; $\pi:S_gM\to M$ is the projection.''', said='stated')
node('def-p', 'definition', r'$\mathcal P_g$ (1.4)', 'Invariant, reversal-symmetric probabilities with area projection', 'p. 2, (1.4)', r'''
$\mathcal P_g$ is the set of probability measures $\mu$ on $S_gM$ with
$$(\varphi^g_t)_*\mu=\mu\ (t\in\mathbb R),\qquad R_*\mu=\mu,\qquad\pi_*\mu=A_g^{-1}dA_g.\tag{1.4}$$
$m_g\in\mathcal P_g$. It is a compact convex set.''', about=['def-flow', 'def-liouville'], said='stated')
env('thm-1-2', 'Generic uniqueness on the conjugate-point side', about=['def-nco', 'def-p', 'def-equidist'], uses=['prop-3-5', 'step-bn-closed', 'step-weak-limit', 'std-prokhorov', 'std-baire', 'def-cumul'], expansion=r'''
$G_\delta$: for $n\ge1$ let $B_n=\{g:\exists\mu\in\mathcal P_g,\ d_w(\mu,m_g)\ge1/n\}$. Each $B_n$ is closed (step “$B_n$ closed”), so $\{g:\mathcal P_g=\{m_g\}\}=\bigcap_n(\mathrm{Met}^\infty(M)\setminus B_n)$ is a $G_\delta$.

Residual in $\mathcal C$: its intersection with the open set $\mathcal C$ is a relative $G_\delta$, dense in $\mathcal C$ by Proposition 3.5, hence residual in $\mathcal C$.

Consequence: let $\{\gamma_j\}$ be base-equidistributed and $\mu_N$ the cumulative symmetrized measures (3.4). Every weak subsequential limit lies in $\mathcal P_g$ (step “weak limits”), hence equals $m_g$. By compactness of $\mathrm{Prob}(Y)$ the whole sequence converges to $m_g$. Pushing forward under $S_gM\to G_1(M)$, $(x,v)\mapsto(x,[v])$ (which identifies $v$ and $-v$, so the symmetrization costs nothing) gives (1.2).''')
node('def-orbit', 'definition', r'$\nu_\gamma$, $\eta_\gamma$ (1.5)', 'Symmetrized orbital measure and probability', 'p. 2, (1.5)', r'''
For a closed geodesic $\gamma$ of length $\ell$,
$$\nu_\gamma(\phi)=\frac12\int_0^\ell\bigl(\phi(\gamma(s),\dot\gamma(s))+\phi(\gamma(s),-\dot\gamma(s))\bigr)ds,\qquad\eta_\gamma=\ell^{-1}\nu_\gamma.\tag{1.5}$$
$\nu_\gamma$ is flow-invariant and reversal-symmetric, of mass $\ell$, and $\pi_*\nu_\gamma$ is arclength along $\gamma$.''', about=['def-flow'], said='stated')
env('thm-1-3', 'Individual approximation on the interior of the no-conjugate set', about=['def-nco', 'def-orbit', 'def-liouville'], uses=['def-ek', 'lem-5-2', 'prop-5-3', 'step-hopf-empty', 'std-ift', 'std-baire'], expansion=r'''
If $\chi(M)\ge0$, $\mathcal O=\varnothing$ and the statement is vacuous (step “$\mathcal O=\varnothing$ for $\chi\ge0$”). Assume $\chi(M)<0$. For $k\ge1$ let $E_k=\{h\in\mathcal O:\exists$ closed $h$-geodesic $\gamma$ with $d_w(\eta_\gamma,m_h)<1/k\}$.

$E_k$ is open in $\mathcal O$: a witnessing geodesic is nondegenerate (Lemma 5.2), so it continues smoothly to nearby metrics, and its orbital probability and $m_h$ depend continuously on $h$.

$E_k$ is dense in $\mathcal O$: given $g\in\mathcal O$, Proposition 5.3 gives $h_j\to g$ in $\mathcal O$ and closed $h_j$-geodesics with $\eta_{\gamma_j}\rightharpoonup m_g$; since $m_{h_j}\to m_g$, eventually $d_w(\eta_{\gamma_j},m_{h_j})<1/k$.

So $\bigcap_kE_k$ is residual in $\mathcal O$. For $g$ in it, choose a witness $\gamma_k$ for each $k$; then $\eta_{\gamma_k}\rightharpoonup m_g$. Since $m_g$ has full support it is not the probability of a single closed orbit, so no image occurs infinitely often along a convergent subsequence and one can pass to geometrically distinct images; replacing each by its primitive representative does not change $\eta$.''')

# ---------------------------------------------------------------- §2 Preliminaries
part('§2 Preliminaries')
node('def-y', 'definition', 'Common space $Y$', 'Identifying all unit tangent bundles', 'p. 3, §2.1', r'''
Fix $g_*$. Radial rescaling identifies every $S_gM$ with the compact manifold $Y=S_{g_*}M$. Under this identification projection and reversal are fixed, $X_g$ varies continuously in the smooth topology, and $m_g$ varies weakly continuously. $d_w$ is a fixed metric on $\mathrm{Prob}(Y)$ inducing weak convergence.''', about=['def-liouville', 'def-flow'], said='stated')
node('step-2-1', 'step', r'Closed graph of $g\mapsto\mathcal P_g$ (2.1)', r'$\mathcal P_g$ is closed under limits of metrics', 'p. 3, (2.1)', r'''
If $g_j\to g$ smoothly and $\mu_j\in\mathcal P_{g_j}$ converge weakly to $\mu$, then $\mu\in\mathcal P_g$.''', expansion=r'''
Projection and reversal are fixed maps on $Y$, so $\pi_*\mu_j\to\pi_*\mu$ and $R_*\mu=\mu$; since $A_{g_j}^{-1}dA_{g_j}\to A_g^{-1}dA_g$, $\pi_*\mu=A_g^{-1}dA_g$. Invariance is $\int X_g\phi\,d\mu=0$ for $\phi\in C^\infty(Y)$; as $X_{g_j}\phi\to X_g\phi$ uniformly,
$$\int_YX_{g_j}\phi\,d\mu_j=0\ \Longrightarrow\ \int_YX_g\phi\,d\mu=0.\tag{2.1}$$''', about=['def-p', 'def-y'], said='stated')
node('def-index', 'definition', 'Index form (2.2)', 'Normal index form along a complete geodesic', 'p. 3, (2.2)', r'''
Along a complete unit-speed geodesic $\gamma$, with a parallel unit normal (which exists even when $M$ is nonorientable, since it is chosen along the parametrized geodesic),
$$I_\gamma(b,b)=\int_{\mathbb R}\bigl((b')^2-K_g(\gamma(t))b^2\bigr)dt,\qquad b\in C^\infty_c(\mathbb R).\tag{2.2}$$
A direction has a negative compact index variation if $I_\gamma(b,b)<0$ for some such $b$.''', said='stated')
node('step-conj-open', 'step', r'Conjugate directions: open, invariant; $\mathcal C$ open', 'Index characterization of conjugate points', 'p. 3', r'''
A complete geodesic has conjugate points iff $I_\gamma(b,b)<0$ for some $b\in C_c^\infty(\mathbb R)$. Consequently the set of conjugate directions in $S_gM$ is open and flow-invariant, $\mathcal C$ is open, and $\mathcal N$ is closed.''', expansion=r'''
Forward: if $\gamma(a),\gamma(b)$ are conjugate, slightly enlarging $[a,b]$ puts a conjugate pair in the interior, and the Morse index theorem gives a negative variation. Backward: a negative variation supported in $[a,b]$ forces a conjugate pair inside $[a,b]$. The strict inequality $I(b,b)<0$ involves only $K_g$ on a fixed compact time interval of the geodesic, so it persists under small changes of the initial vector and of the metric: this gives openness in $S_gM$ and of $\mathcal C$. Invariance: the complete geodesic is the same for all points of an orbit.''', about=['def-index', 'def-nco'], uses=['std-morse-index'], said='in-text')
node('step-2-3', 'step', 'Identity (2.3)', 'No positive Jacobi solution along a conjugate geodesic', 'p. 3, (2.3)', r'''
If $j>0$ solves $j''+Kj=0$ and $b$ has compact support, then
$$\int\bigl((b')^2-Kb^2\bigr)dt=\int j^2\Bigl(\frac{d}{dt}\frac bj\Bigr)^2dt\ \ge0.\tag{2.3}$$
Thus a geodesic with conjugate points admits no positive global normal Jacobi solution.''', expansion=r'''
Write $b=j\,w$ with $w=b/j$. Then $b'=j'w+jw'$ and $(b')^2=j^2(w')^2+2jj'ww'+(j')^2w^2$. Integrating $2jj'ww'=jj'(w^2)r'$ by parts gives $-\int\bigl((j')^2+jj'r'\bigr)w^2$, so $\int(b')^2=\int j^2(w')^2-\int jj'r'w^2=\int j^2(w')^2+\int Kj^2w^2$, which is (2.3). If the geodesic had conjugate points, some $b$ would make the left side negative (previous step), which is impossible.''', about=['def-index'], uses=['step-conj-open'], said='stated')
node('step-co-dense', 'step', r'$\mathcal C\cup\mathcal O$ is open and dense', '', 'p. 2 and p. 13', r'''
$\mathcal C\cup\mathcal O=\mathrm{Met}^\infty(M)\setminus\partial\mathcal N$ is open and dense, and $\partial\mathcal N$ is nowhere dense.''', expansion=r'''
$\mathcal N$ is closed, so $\mathcal C$ is open, $\mathcal O$ is open, and $\mathrm{Met}^\infty(M)=\mathcal C\sqcup\mathcal O\sqcup\partial\mathcal N$. The boundary of a closed set is closed with empty interior, i.e. nowhere dense, so its complement is open and dense.''', about=['def-nco'], uses=['step-conj-open'], said='in-text')
node('def-fourier', 'definition', 'Fourier decomposition (2.4)', r'Vertical modes; $X=\eta_++\eta_-$', 'p. 3, (2.4)', r'''
For oriented $M$, with $V$ the fibre rotation and $X=X_g$:
$$X=\eta_++\eta_-,\quad\eta_\pm:\Omega_k\to\Omega_{k\pm1},\quad Xu=0\iff\eta_+u_{k-1}+\eta_-u_{k+1}=0\ (k\in\mathbb Z).\tag{2.4}$$''', about=['w2-fourier'], said='stated')
node('def-modes', 'definition', r'Modes $a_k$ of $\mu$ (2.5)', 'Disintegration of an invariant measure', 'p. 4, (2.5)', r'''
For $\mu\in\mathcal P_g$, disintegrate
$$d\mu=\frac{dA_g(x)}{A_g}\,d\mu_x(\theta),\qquad a_k(x)=\int e^{-ik\theta}d\mu_x(\theta).\tag{2.5}$$
As a scalar distribution relative to $m_g$, $\mu$ has zeroth mode $1$, its odd modes vanish (reversal: $\theta\mapsto\theta+\pi$), $|a_k|\le1$, and invariance of $\mu$ is the equation $X\mu=0$ (since the density $m_g$ is invariant).''', about=['def-p', 'def-fourier'], said='stated')
node('def-u', 'definition', '$u$ and $F=1+2u$ (2.6)–(2.7)', r'Positive-frequency part of $\mu-m_g$', 'p. 4, (2.6)–(2.7)', r'''
$$u=\sum_{k\ge1}a_k(x)e^{ik\theta}=\sum_{j\ge1}a_{2j}(x)e^{2ij\theta},\tag{2.6}$$
$$F=1+2u.\tag{2.7}$$
Both satisfy $Xu=0$, $XF=0$. Moreover $u_0=0$ and $u_1=a_1=0$.''', expansion=r'''
Apply (2.4) to $\mu$ (modes $\mu_0=1$, $\mu_k=a_ke^{ik\theta}$). For $k\ge2$ the mode-$k$ equations of $Xu$ and $X\mu$ involve only positive modes, so they coincide and vanish. Mode $1$: $(Xu)_1=\eta_+u_0+\eta_-u_2=\eta_-\mu_2$, and from $X\mu=0$ at mode $1$, $\eta_-\mu_2=-\eta_+\mu_0=-\eta_+1=0$. Here constancy of the zeroth mode is essential. Mode $0$: $(Xu)_0=\eta_-u_1=0$ since $u_1=a_1=0$. Modes $\le-1$ of $Xu$ vanish because $u$ has no modes $\le0$. Hence $Xu=0$, and $XF=2Xu=0$. The same positive-frequency (Herglotz) construction is [8, §2.3].''', about=['def-modes'], uses=['def-fourier', 'w8-sec23'], said='stated')

# ---------------------------------------------------------------- §3 Metrics with conjugate points
part('§3 Metrics with conjugate points')
node('step-3-1', 'step', 'Herglotz bound (3.1)', r'On a support gap, $V\operatorname{Im}F\le-1/2$', 'p. 4–5, (3.1)', r'''
Let $U\times J$ be a product chart disjoint from $\operatorname{supp}\mu$, so $\mu_x(J)=0$ for a.e. $x\in U$. On a smaller angular interval,
$$F(x,\theta)=i\int\cot\Bigl(\frac{\theta-\varphi}2\Bigr)d\mu_x(\varphi),\qquad V\,\mathrm{Im}F(x,\theta)=-\frac12\int\csc^2\Bigl(\frac{\theta-\varphi}2\Bigr)d\mu_x(\varphi)\le-\frac12.\tag{3.1}$$''', expansion=r'''
$F(x,\cdot)=1+2\sum_{k\ge1}a_k(x)e^{ik\theta}$ is the boundary value of the Herglotz transform of $\mu_x$. Taking radial Abel limits $r\uparrow1$, the kernel and its angular derivatives converge uniformly on arcs strictly inside the gap, which gives the formula for $F$ ($F$ is purely imaginary there). Differentiating in $\theta$: $\partial_\theta\cot(\psi/2)=-\frac12\csc^2(\psi/2)$, and $\csc^2\ge1$ with $\mu_x$ a probability gives the bound. Where $F$ is smooth, the inequality holds everywhere by continuity.''', about=['def-u'], uses=['std-herglotz'], said='stated')
node('step-double-cover', 'step', 'Orientation double cover', 'Reduction of the nonorientable case', 'p. 5, p. 6–7, p. 7', r'''
If $M$ is nonorientable, let $\hat M\to M$ be its connected orientation double cover with deck involution $\tau$, and $\hat g$ the lifted metric. A measure $\mu\in\mathcal P_g$ lifts to the measure $\hat\mu$ that gives each sheet probability $1/2$, and $\hat\mu\in\mathcal P_{\hat g}$. Conclusions about the support of $\hat\mu$ descend, and $\mathcal P_{\hat g}=\{m_{\hat g}\}$ implies $\mathcal P_g=\{m_g\}$. Closed geodesics lift (possibly with twice the period); Kupka–Smale, hyperbolicity, negative index variations and stable/unstable transversality lift, because return maps of lifted orbits are iterates of downstairs return maps and covering maps are local isometries.''', about=['def-p'], said='in-text')
env('lem-3-1', r'Conjugate directions lie in the support of every $\mu\in\mathcal P_g$', about=['def-p', 'step-conj-open'], uses=['def-u', 'w2-cor42', 'step-3-1', 'std-structure', 'step-2-3', 'step-double-cover'], expansion=r'''
Oriented case. Form $F=1+2u$. Suppose a conjugate direction $z$ lies outside $\operatorname{supp}\mu$. The complement of the support is open and flow-invariant, so the whole orbit of $z$ lies in it. Since $Xu=0$ and $u_0=0$, $u_1=0$ are smooth, [2, Cor. 4.2] says the singular support of $u$ consists of geodesics without conjugate points; hence $F$ is smooth near every point of the orbit of $z$.

Near each point of the orbit, (3.1) gives $V\,\mathrm{Im}F\le-\frac12$. Put $h=\mathrm{Im}F$. Then $Xh=0$, so $dh$ is transported by the cotangent (linearized) geodesic flow and annihilates $X$; by the structure equations
$$j(t)=-dh_{\varphi^g_tz}(V)$$
solves $j''+K_g(\gamma_z(t))j=0$, and $j(t)\ge\frac12$ for all $t$. But $z$ has conjugate points, so the identity (2.3) forbids a positive global Jacobi solution: contradiction.

Nonorientable case. Lift $g$ and $\mu$ to the connected orientation double cover with equal sheet weights; the lift lies in $\mathcal P_{\hat g}$, the oriented argument applies there, and the conclusion descends because conjugate directions lift to conjugate directions.''')
node('def-cumul', 'definition', r'Cumulative measures $\mu_N$ (3.4)', 'Length-weighted average of orbital probabilities', 'p. 7, (3.4)', r'''
For closed geodesics $\gamma_1,\gamma_2,\dots$,
$$\mu_N=\frac{\sum_{j=1}^N\ell_g(\gamma_j)\,\eta_{\gamma_j}}{\sum_{j=1}^N\ell_g(\gamma_j)}.\tag{3.4}$$''', about=['def-orbit'], said='stated')
node('step-weak-limit', 'step', r'Weak limits of $\mu_N$ lie in $\mathcal P_g$', 'Base equidistribution gives the projection', 'p. 5 and p. 7', r'''
If $\{\gamma_j\}$ is base-equidistributed, every weak subsequential limit of the measures $\mu_N$ of (3.4) belongs to $\mathcal P_g$.''', expansion=r'''
Each $\eta_{\gamma_j}$ is flow-invariant and reversal-symmetric, so each $\mu_N$ is too, and both properties pass to weak limits (test against $X\phi$ and $\phi\circ R$). $\pi_*\mu_N$ is the length-weighted average of arclength on the $\gamma_j$, which converges to $A_g^{-1}dA_g$ by base equidistribution.''', about=['def-cumul', 'def-p', 'def-equidist'], uses=['def-orbit'], said='in-text')
env('cor-3-2', 'A base-equidistributed sequence meets conjugate points', about=['def-nco', 'def-equidist'], uses=['lem-3-1', 'step-weak-limit', 'step-conj-open'], expansion=r'''
Otherwise every $\gamma_j$ lies in the set $\Sigma$ of directions without conjugate points, which is closed (complement of an open set) and invariant. Then every $\mu_N$ is supported in $\Sigma$, and so is every weak limit $\mu$. By the previous step $\mu\in\mathcal P_g$. Since $g\in\mathcal C$, the set of conjugate directions is nonempty and open; by Lemma 3.1 it lies in $\operatorname{supp}\mu\subset\Sigma$, a contradiction.''')
node('step-3-3', 'step', 'Half-cone estimate (3.3)', r'Positive frequencies have no wavefront at $\xi(V)<0$', 'p. 5, (3.3)', r'''
With $u_N=\chi\psi_Nu$ (base cutoff $\chi$, angular cutoffs $\psi_N$ with a common support and plateau, bounded derivatives through order two, $\|\psi_N^{(N+2)}\|_\infty\le C(CN)^N$), in a cone $\xi_\theta\le-c|\xi|$:
$$|\widehat{u_N}(\xi_x,\xi_\theta)|\le C(CN)^N\sum_{k\ge1}(1+|\xi_\theta-k|)^{-N-2}\le C'(C'N)^N(1+|\xi|)^{-N}.\tag{3.3}$$''', expansion=r'''
Such $\psi_N$ exist: convolve a fixed cutoff with $N$ mollifiers of scale $N^{-1}$, keeping the total enlargement of the support fixed; put two derivatives on the fixed cutoff and one on each mollifier. The family $\{u_N\}$ is bounded in $\mathcal E'$: two angular integrations by parts give a bound by $\sum_{k\ge1}k^{-2}$. Since $u$ has only frequencies $k\ge1$, the angular Fourier transform of $\psi_Ne^{ik\theta}$ at $\xi_\theta$ is controlled by $N+2$ integrations by parts as $C(CN)^N(1+|\xi_\theta-k|)^{-N-2}$, and the base Fourier transforms of $\chi a_k$ are bounded (only the $L^1$ norm of $\chi$ against the bounded $a_k$ enters). In the cone, $\xi_\theta<0<k$ so $|\xi_\theta-k|\ge c'|\xi|+k$, and the sum gives the right side.''', about=['def-u'], uses=['w15-b2'], said='stated')
env('lem-3-3', 'Analytic wavefront set of positive-frequency invariant distributions', about=['def-u'], uses=['step-3-3', 'w15-b2', 'w15-wf', 'std-structure', 'std-sturm', 'step-2-3', 'def-index'], expansion=r'''
Half cone. By (3.3) and the cutoff criterion, $WF_A(u)\subset\{\xi(V)\ge0\}$.

Characteristic set. $X$ is an analytic operator and $Xu=0$, so analytic elliptic regularity gives $WF_A(u)\subset\mathrm{Char}(X)=\{\xi(X)=0\}$. By covariance under the analytic flow maps and $Xu=0$, $WF_A(u)$ is invariant under cotangent transport $\xi_t=(D\varphi^g_t(z)^{-1})^*\xi$.

Strict positivity. For $(z,\xi)\in WF_A(u)$ put $j(t)=\xi_t(V_{\varphi^g_tz})$. By the structure equations $j'r'+K_g(\gamma_z(t))j=0$, and $j\ge0$ for all $t$ by the half cone and invariance. $j\not\equiv0$: if $j=j'=0$ at one time, then $\xi_t$ annihilates $X,V,[V,X]$, a frame, so $\xi=0$. A nonzero nonnegative Jacobi solution is strictly positive. This proves (3.2).

Analyticity. If $z$ has a negative compact index variation, a positive Jacobi solution along $\gamma_z$ contradicts (2.3), so there is no covector of $WF_A(u)$ over $z$. The projection of $WF_A(u)$ is the analytic singular support, so $u$ is analytic near $z$.''')
env('prop-3-4', r'Analytic rigidity: $\mathcal P_g=\{m_g\}$', about=['def-p'], uses=['def-u', 'def-modes', 'lem-3-3', 'std-stable', 'std-identity', 'w15-d2'], expansion=r'''
1. Analyticity near $\Gamma$. For $\mu\in\mathcal P_g$ form $u$ by (2.6); $|a_k|\le1$, so Lemma 3.3 applies and $u$ is analytic near $\Gamma$. Analyticity propagates along flow images, since $u$ is flow-invariant and each $\varphi_t$ is analytic.

2. Constant on stable and unstable curves. Take an analytic transverse section through $p\in\Gamma$. The Poincaré map is analytic and hyperbolic, so the local stable curve is analytic; choose analytic coordinates with $W^s_{loc}=\{y=0\}$ and $p=(0,0)$, and set $c=u(p)$. Points of $W^s_{loc}$ converge to $p$ under forward iteration, so invariance and continuity give $u=c$ on $W^s_{loc}$. For a point on a global unstable arc meeting the analytic neighbourhood, follow it backward until it stays in that neighbourhood and take the limit: $u=c$ on every such arc.

3. Constant on an open set. Let $H=u|_{\text{section}}-c$. If its germ at $p$ were nonzero, write $H(x,y)=y^mB(x,y)$ with $m\ge1$ (it vanishes on $y=0$) and $B(x,0)\not\equiv0$. Forward iterates of the transverse homoclinic give distinct points $q_n=(x_n,0)\to(0,0)$, $x_n\ne0$, where global unstable arcs cross the stable curve transversely. $H$ vanishes on those arcs; dividing by $y^m$ away from $y=0$ and passing to the crossing gives $B(x_n,0)=0$. By the identity theorem $B(\cdot,0)\equiv0$, a contradiction. So $u=c$ on a nonempty open flow box.

4. Unique continuation. By (3.2), $WF_A(u-c)\subset\{\xi(V)>0\}$, so $WF_A(u-c)\cap(-WF_A(u-c))=\varnothing$. As $u-c$ vanishes on an open set of the connected manifold $S_gM$, unique continuation gives $u\equiv c$; since $u_0=0$, $c=0$.

5. Conclusion. $u=0$, i.e. all positive modes of $\mu-m_g$ vanish; the negative modes are their conjugates (μ is real), and the zeroth and odd modes vanish. Therefore $\mu=m_g$.''')
env('prop-3-5', r'Rigid metrics are dense in $\mathcal C$', about=['def-p', 'def-nco'], uses=['cor-3-2', 'prop-3-4', 'w1-bumpy', 'w11-thm11', 'w6-thmA', 'w6-accum', 'w6-homoclinic', 'w16-thm1', 'w16-thm2', 'step-conj-open', 'step-double-cover', 'std-ift', 'std-baire'], expansion=r'''
Let $\mathcal U\subset\mathcal C$ be nonempty and open.

1. Choose $g_0\in\mathcal U$ bumpy and in the Li–Staffa residual set (the intersection of two residual sets is residual, hence meets $\mathcal U$). By Corollary 3.2, $g_0$ has a closed geodesic with conjugate points, i.e. (index characterization) a nondegenerate periodic orbit with a negative compact index variation.

2. $\mathcal U$ contains all smooth metrics in some $C^k$-ball about $g_0$. Choose a finite $r\ge\max(5,k)$ and a small $C^r$-ball $B$ about $g_0$ on which the orbit continues and keeps its strict negative index inequality (both persist on a fixed compact time interval); every smooth metric of $B$ lies in $\mathcal U$.

3. Choose $g_1\in B$ of class $C^r$ that is Kupka–Smale with nonzero twist at every elliptic orbit [6, Thm A]. The continued orbit is hyperbolic or elliptic. If elliptic, hyperbolic orbits accumulate on it [6], and a nearby hyperbolic orbit has the same negative compact index property by openness on the fixed interval.

4. Homoclinic. If $M$ is oriented, [6] gives a transverse homoclinic to this hyperbolic orbit. If not, lift $g_1$ to the orientation double cover: the lift is Kupka–Smale, the orbit lifts to a hyperbolic orbit (perhaps of twice the period) with its negative variation, and [6] on the cover gives a transverse homoclinic.

5. Analytic approximation. Take the compatible analytic structure and embedding $\iota:M\hookrightarrow\mathbb R^N$ of [16, Thm 1]. With $P_x:\mathbb R^N\to T_xM$ orthogonal projection, the $C^r$ functions $a_{jk}(x)=g_1(P_xe_j,P_xe_k)$ satisfy $g_1=\sum_{j,k}a_{jk}\,d\iota_j\otimes d\iota_k$. Approximate the finitely many $a_{jk}$ in $C^r$ by symmetric analytic coefficients [16, Thm 2(a),(d)]; the resulting analytic tensor $g_2$ is a metric when close enough, lies in $B$ (hence in $\mathcal U$), and keeps hyperbolicity, the transverse homoclinic and the strict index inequality. In the nonorientable case the approximation is made downstairs and pulled back.

6. Rigidity. Proposition 3.4 applies to $g_2$, or to its orientation lift; in the latter case every $\mu\in\mathcal P_{g_2}$ has the equal-sheet lift in $\mathcal P_{\hat g_2}=\{m_{\hat g_2}\}$, so rigidity descends. Thus $g_2\in\mathcal U$ and $\mathcal P_{g_2}=\{m_{g_2}\}$.''')
node('step-bn-closed', 'step', '$B_n$ is closed', r'Non-uniqueness at distance $\ge1/n$ is a closed condition', 'p. 7', r'''
$B_n=\{g\in\mathrm{Met}^\infty(M):\text{some }\mu\in\mathcal P_g\text{ satisfies }d_w(\mu,m_g)\ge1/n\}$ is closed.''', expansion=r'''
Let $g_j\in B_n$, $g_j\to g$, with witnesses $\mu_j$. By compactness of $\mathrm{Prob}(Y)$ a subsequence converges weakly to some $\mu$; by (2.1), $\mu\in\mathcal P_g$; since $m_{g_j}\to m_g$ weakly and $d_w$ is continuous, $d_w(\mu,m_g)\ge1/n$. So $g\in B_n$.''', about=['def-p', 'def-y'], uses=['std-prokhorov', 'step-2-1'], said='in-text')

# ---------------------------------------------------------------- §4 Geodesic currents
part('§4 Geodesic currents')
node('def-current', 'definition', 'Geodesic currents; $i$', 'Currents and the intersection pairing', 'p. 7', r'''
Assume $\chi(M)<0$. Fix an auxiliary hyperbolic metric and identify $\partial\widetilde M$ with a circle. A geodesic current is a $\pi_1(M)$-invariant Radon measure on the space of unordered pairs of distinct boundary points. $i$ is the continuous symmetric bilinear intersection pairing; it is the mass of ordered pairs of crossing unoriented lines modulo deck transformations, so a transverse self-crossing of a closed curve counts twice. Closed-curve currents include traversal multiplicities.''', about=['w3-currents'], said='stated')
node('step-4-1', 'step', 'Nonorientable surfaces (4.1)', 'Bonahon’s statements descend from the orientation cover', 'p. 7, (4.1)', r'''
Let $\hat M\to M$ be the orientation cover with deck involution $\tau$, and $J$ the map regarding a downstairs current as an upstairs one on the same boundary-pair space. Single-curve density and the pairing descend, with
$$i_{\hat M}(J\alpha,J\beta)=2\,i_M(\alpha,\beta).\tag{4.1}$$''', expansion=r'''
If $w_n\hat c_n\to JC$ upstairs with $\hat c_n$ single curves, then $\frac{w_n}2(\hat c_n+\tau_*\hat c_n)\to JC$ by $\tau$-invariance of $JC$. For the projected parametrized curve $c_n$, $Jc_n=\hat c_n+\tau_*\hat c_n$ (including one-sided curves and multiplicities), so $\frac{w_n}2c_n\to C$ downstairs. (4.1) follows by comparing deck fundamental domains: one downstairs domain is covered by two upstairs. Continuity and bilinearity then descend.''', about=['def-current'], uses=['w3-currents'], said='stated')
node('step-lines', 'step', 'Lines of a metric without conjugate points', 'Lifted geodesics meet at most once', 'p. 8', r'''
For $g$ without conjugate points (and $\chi(M)<0$), complete lifted geodesics are globally minimizing, are uniform quasi-geodesics for the auxiliary hyperbolic metric and have ideal endpoints. Distinct lifted $g$-geodesics meet at most once, and they cross precisely when their endpoints alternate. All of this holds on nonorientable $M$ via the orientation cover.''', expansion=r'''
Minimization is [5, Cor. 2.5]; quasi-geodesics and endpoints are [5, Prop. 2.6]. Two distinct minimizing lines meeting twice would give two minimizing segments between the same points, which, with uniform divergence of distinct rays from a point [13, Prop. A.1], is impossible. Lines whose endpoints alternate must cross by the Jordan curve theorem in the disc; lines whose endpoints do not alternate and met once would have to meet a second time.''', uses=['w5-cor25', 'w5-prop26', 'w13-a1'], said='in-text')
node('def-c-nu', 'definition', r'Current $C_g(\nu)$ of a measure', 'From invariant measures to currents', 'p. 8', r'''
For $g$ without conjugate points and a finite invariant reversal-symmetric measure $\nu$ on $S_gM$: lift $\nu$ to $S_g\widetilde M$, disintegrate along oriented flow lines with respect to arclength, add the transverse measures of the two orientations, and push this measure on actual unoriented $g$-geodesics to endpoint pairs. The result is a current $C_g(\nu)$. No inverse of the endpoint map is chosen: different geodesics with the same endpoints are allowed. Local finiteness follows from uniform tracking and the cutoff formula (4.6). $C_g(\nu_\gamma)=c$, the current of the closed curve of $\gamma$.''', about=['def-current', 'def-orbit'], uses=['step-lines', 'step-4-6'], said='stated')
node('def-lg', 'definition', r'$L_g$, $C_g$, $\ell_g(\alpha)$ (4.2), (4.5)', 'Unnormalized Liouville measure and current; length of a current', 'p. 8, (4.2), (4.5)', r'''
$$dL_g=dA_g\,\frac{d\theta}{2\pi},\qquad C_g=C_g(L_g),\tag{4.2}$$
$$\ell_g(\alpha)=\frac\pi2\,i(\alpha,C_g).\tag{4.5}$$
$C_g$ is $2/\pi$ times the customary Liouville current. $\ell_g$ agrees with marked length on curve currents, and $\ell_g(C_g)=A_g$.''', about=['def-c-nu', 'def-liouville'], uses=['step-crofton'], said='stated')
node('step-crofton', 'step', 'Crofton identities (4.3)–(4.4)', 'Local density of lines and the two Crofton formulas', 'p. 8, (4.3)–(4.4)', r'''
The local transverse density, with respect to $L_g$, of actual unoriented lines crossing a geodesic arc at angle $\theta$ is
$$\frac1\pi\sin\theta\,d\theta\,ds,\qquad0<\theta<\pi,\tag{4.3}$$
and
$$i(c,C_g)=\frac2\pi\ell_g(c),\qquad i(C_g,C_g)=\frac2\pi A_g.\tag{4.4}$$''', expansion=r'''
Integrating (4.3) over $\theta\in(0,\pi)$ gives $2/\pi$ crossings per unit length, hence the first identity; the construction and the marked-length identity in the no-conjugate setting are [5, Prop. 4.1, Def. 4.2, Prop. 4.4], whose normalization differs by the factor $2/\pi$. The second counts all crossings against $L_g$: integrate the first over the lines of $C_g$, whose total length is the mass $A_g$ of $L_g$.''', about=['def-c-nu'], uses=['w5-liouville', 'step-lines'], said='stated')
node('step-4-6', 'step', 'Cutoff formula (4.6)', r'Currents tested by a compactly supported $\psi$', 'p. 9, (4.6)', r'''
For $\psi$ continuous with compact support on endpoint pairs, a cutoff $\chi\ge0$ equal to $1$ on a large ball, and $T_h(v)=\int_{\mathbb R}\chi(\gamma^h_v(t))\,dt$,
$$\int\psi\,dC_h(\nu_h)=\int_{S_h\widetilde M}\frac{\chi(\pi v)\,\psi(v_h^-,v_h^+)}{T_h(v)}\,d\tilde\nu_h(v),\tag{4.6}$$
the integrand being $0$ where the numerator vanishes.''', expansion=r'''
Flow disintegration: along each line, $\int\chi(\gamma(t))dt/T_h=1$, so integrating over arclength and then over the transverse measure recovers $\int\psi\,dC_h$. $T_h$ is bounded below on the relevant lines (they meet the ball where $\chi=1$ along a definite length) and, by global minimization, every return to $\operatorname{supp}\chi$ happens within a fixed time, so $T_h$ is an integral over a fixed finite interval and continuous in $h$ and $v$.''', uses=['step-lines'], said='stated')
env('lem-4-1', 'Continuity of the current map', about=['def-c-nu'], uses=['step-lines', 'std-morse-lemma', 'step-4-6', 'def-y', 'def-lg'], expansion=r'''
Uniform metric comparison and global minimization make all lifted geodesics uniform quasi-geodesics for the fixed hyperbolic metric; the Morse lemma gives uniform tracking and continuous dependence of ideal endpoints under local convergence of geodesics and metrics.

Let $\psi$ be continuous with compact support on endpoint pairs. The corresponding hyperbolic lines meet a fixed compact ball; by tracking, all corresponding actual $g_j$-lines and $g$-lines meet a common larger ball. Choose $\chi$ equal to $1$ on a still larger ball and use (4.6). The integrand is continuous, supported over a common compact base set, and converges uniformly as $h\to g$; the lifted measures converge weakly on compact sets (finitely many covering charts). Hence $\int\psi\,dC_{g_j}(\nu_j)\to\int\psi\,dC_g(\nu)$.''')
env('lem-4-2', 'Length of the Liouville current in another metric', about=['def-lg'], uses=['step-lines', 'step-crofton', 'std-conformal'], expansion=r'''
Consider pairs of an actual lifted $g$-line and an actual lifted $h$-line. Alternating endpoints force at least one intersection. For a fixed $g$-line, the $h$-lines tangent to it form a Liouville-null family (in each flow box, the image of a one-dimensional smooth family in the two-dimensional transverse space); after discarding them, every linked pair contributes at least one transverse crossing. The local Crofton formula for $h$ along the $g$-line counts all crossings with density $2|v|_h/\pi$. Integrating against the transverse $g$-Liouville measure, using deck fundamental domains,
$$i(C_g,C_h)\le\frac2\pi\int_{S_gM}|v|_h\,dL_g.$$
Multiply by $\pi/2$ and use (4.5) for $h$. For $h=e^{2f}g$, $|v|_h=e^f$ on $S_gM$ and $\int\frac{d\theta}{2\pi}=1$, giving (4.8).''')
node('step-4-10', 'step', 'Pair count (4.10)', r'$P_s$ counts short crossing segments', 'p. 9, (4.10)', r'''
Fix $0<s<\mathrm{inj}_g(M)/3$; let $P_s$ be the $\nu\otimes\nu$ mass of pairs of vectors whose forward length-$s$ segments cross transversely. Then
$$P_s=s^2\,i\bigl(C_g(\nu),C_g(\nu)\bigr).\tag{4.10}$$''', expansion=r'''
Two forward segments of length $s$ meet at most once transversely; otherwise they bound a short contractible bigon, contrary to uniqueness of a lifted geodesic between two points. Disintegrate the lifted measures into transverse line measures and arclength. For each ordered pair of crossing unoriented lines, each starting time that puts the crossing in the forward segment ranges over an interval of length $s$; the four choices of orientations each have weight $1/4$. The endpoint pairing counts exactly these crossings, even when several lines share endpoints: for alternating endpoint pairs every pair of representatives crosses once. Crossings at segment endpoints have product measure zero.''', about=['def-c-nu', 'def-current'], uses=['step-lines'], said='stated')
node('step-4-11', 'step', 'Fatou bound (4.11)', 'Crossings bounded by a sine-weighted near-diagonal integral', 'p. 10, (4.11)', r'''
With $K_\varepsilon(x,y)=\mathbf 1_{\{d_g(x,y)<\varepsilon\}}/(\pi\varepsilon^2)$ and parallel transport $P_{y\to x}$ along the short joining geodesic,
$$P_s\le s^2\liminf_{\varepsilon\downarrow0}\iint K_\varepsilon(x,y)\,\bigl|\sin\angle(v,P_{y\to x}w)\bigr|\,d\nu(x,v)\,d\nu(y,w),\tag{4.11}$$
and the limit equals $\int_M\iint|\sin(\theta-\varphi)|\,d\nu_x(\theta)d\nu_x(\varphi)\,dA_g(x)$.''', expansion=r'''
For a pair $(v,w)$ let $I_\varepsilon(v,w)=\int_0^s\int_0^sK_\varepsilon(\gamma_v(t),\gamma_w(a))\,|\sin\angle(\dot\gamma_v(t),P\dot\gamma_w(a))|\,dt\,da$. At an interior transverse crossing the displacement map $(t,a)\mapsto$ (difference of points) has Jacobian $|\sin|$ of the crossing angle, so by the inverse function theorem the contribution tends to $1$: $\mathbf 1_{\text{crossing}}\le\liminf I_\varepsilon$. Fatou and flow invariance give (4.11).

Identifying the limit when the conditional measures are singular: work in local orthonormal frames with a partition of unity; transport changes angles by $O(\varepsilon)$. The absolutely convergent series (4.12) reduces each term to ball averages of the bounded functions $a_k(x)=\int e^{ik\theta}d\nu_x$; Lebesgue differentiation gives a.e. convergence, boundedness gives dominated convergence, and absolute summability passes the limit through the series. Local base-pair masses are uniformly bounded because $\pi_*\nu=dA_g$, so the $O(\varepsilon)$ error vanishes.''', uses=['step-4-10', 'std-measure', 'std-sin'], said='stated')
node('step-4-13', 'step', 'Fourier form (4.13)', 'The sine integral in Fourier coefficients', 'p. 10, (4.13)', r'''
$$\iint|\sin(\theta-\varphi)|\,d\nu_x(\theta)d\nu_x(\varphi)=\frac2\pi-\frac4\pi\sum_{n\ge1}\frac{|a_{2n}(x)|^2}{4n^2-1}.\tag{4.13}$$''', expansion=r'''
Insert (4.12) and use $\iint\cos(2n(\theta-\varphi))\,d\nu_xd\nu_x=\bigl|\int e^{2in\theta}d\nu_x\bigr|^2=|a_{2n}(x)|^2$.''', uses=['std-sin'], said='stated')
env('prop-4-3', 'Sharp angular inequality and current rigidity', about=['def-c-nu', 'def-lg'], uses=['step-4-10', 'step-4-11', 'step-4-13', 'step-crofton'], expansion=r'''
First inequality: combine (4.10) and (4.11) and divide by $s^2$.

Second inequality: by (4.13) the inner integral is at most $2/\pi$ for every $x$.

Rigidity: if $C_g(\nu)=C_g$, the left side of (4.9) equals $i(C_g,C_g)=\frac2\pi A_g$ by (4.4), so equality holds throughout. By (4.13) every $a_{2n}(x)$, $n\ge1$, vanishes for a.e. $x$; reversal symmetry kills the odd coefficients. Hence $\nu_x=d\theta/2\pi$ a.e., i.e. $\nu=L_g$.''')

# ---------------------------------------------------------------- §5 Interior of the no-conjugate set
part('§5 Interior of the no-conjugate set')
env('lem-5-1', 'Closed geodesics minimize in their free homotopy class', uses=['w5-cor25'], expansion=r'''
Lift a period-$T$ geodesic to an axis of a deck transformation $\delta$ and let $x$ be on the axis. If a competitor of length $B$ in the same class lifts to a path from $y$ to $\delta y$, then, as the axis is globally minimizing,
$$nT=d_g(x,\delta^nx)\le2d_g(x,y)+nB.$$
Divide by $n$ and let $n\to\infty$: $T\le B$. The argument includes iterates and orientation-reversing deck transformations.''')
env('lem-5-2', r'In $\mathcal O$: uniqueness and nondegeneracy of closed geodesics', about=['def-nco'], uses=['lem-5-1', 'std-conformal', 'std-variation', 'def-index'], expansion=r'''
Existence: length minimization in the class.

Uniqueness: suppose two representatives have different traces. By Lemma 5.1 they have the same length. Choose $f\ge0$ supported near a point of the first trace, away from the whole second trace, with positive integral on the first. For small $\varepsilon>0$, $g_\varepsilon=e^{-2\varepsilon f}g\in\mathcal O$ (openness). The second curve is still a geodesic of unchanged length, while the first trace is a strictly shorter competitor in the same class, contradicting Lemma 5.1 for $g_\varepsilon$. Representatives with identical traces differ by shift, reversal or iteration; the class fixes the traversal multiplicity, and reversal is identified for unoriented classes.

Nondegeneracy: a primitive closed geodesic has finitely many self-intersections, all transverse (equal tangents would give a shorter period; opposite tangents would, by uniqueness for the geodesic equation, force zero velocity at a midpoint; transverse self-pairs are isolated, and compactness away from the diagonal makes them finite). So there is an embedded arc whose small coordinate box meets no other part of the trace. In Fermi coordinates $(s,r)$ take $f$ supported in the box with $f=-r^2\chi(s)/2$ near the trace, $\chi\ge0$, $\chi\ne0$: on the trace $f=df=0$ and $\Delta_gf=-\chi$. For $g_\varepsilon=e^{2\varepsilon f}g$ the curve remains a geodesic with the same arclength and connection along it, and its curvature becomes $K_g+\varepsilon\chi$ on the arc. If some iterate had a nonzero periodic normal Jacobi field $J$ (periodic index $0$),
$$I_{g_\varepsilon}(J,J)=-\varepsilon\int\chi|J|^2ds<0,\tag{5.1}$$
since a nonzero Jacobi field cannot vanish on an interval. For small $\varepsilon$, $g_\varepsilon\in\mathcal O$, and a negative periodic index variation contradicts free-class minimization. Tangential periodic Jacobi fields are the reparametrization direction. The construction is local and applies to one-sided geodesics.''')
node('step-5-3', 'step', 'Continuation and first variation (5.2)–(5.3)', 'Lengths along a conformal family', 'p. 11, (5.2)–(5.3)', r'''
Each marked closed geodesic of $g\in\mathcal O$ continues smoothly in a finite-dimensional family contained in $\mathcal O$, and uniqueness makes local branches agree. For
$$g_t=e^{2\sum_{i=1}^mt_if_i}g\tag{5.2}$$
and a closed-curve current $c$,
$$\partial_{t_i}\ell_{g_t}(c)=\int_{\gamma_c(g_t)}f_i\,ds_{g_t}.\tag{5.3}$$
No common continuation neighbourhood for infinitely many curves is asserted.''', expansion=r'''
Nondegeneracy (Lemma 5.2) and the implicit function theorem for Poincaré maps give the smooth continuation; uniqueness in the free class identifies branches. (5.3) is the first variation of length: the curve is critical, so only the metric’s change contributes, and $\frac{d}{d\tau}e^{\tau f_i}=f_i$ at $\tau=0$.''', about=['def-nco'], uses=['lem-5-2', 'std-ift', 'std-variation'], said='stated')
node('step-5-4', 'step', 'Single-curve approximation (5.4)–(5.5)', r'Weighted closed curves approximating $C_g$', 'p. 11, (5.4)–(5.5)', r'''
For $g\in\mathcal O$ choose $\alpha_n=w_nc_n\to C_g$ with $w_n>0$ and $c_n$ individual closed-curve currents, and put $F_n(h)=w_n\ell_h(c_n)$. Then for every nearby $h$ without conjugate points
$$F_n(h)\to\ell_h(C_g).\tag{5.5}$$''', expansion=r'''
Single-curve density [3] (and its nonorientable form (4.1)) gives (5.4). $F_n(h)=w_n\frac\pi2i(c_n,C_h)=\frac\pi2i(\alpha_n,C_h)\to\frac\pi2i(C_g,C_h)=\ell_h(C_g)$ by continuity of $i$.''', about=['def-lg'], uses=['w3-currents', 'step-4-1'], said='stated')
node('step-5-6', 'step', 'Uniform convergence (5.6)', r'$\log F_n$ is uniformly Lipschitz in $t$', 'p. 12, (5.6)', r'''
Fix smooth $f_1,\dots,f_m$ including the constant function, and a small closed ball $B_r\subset\mathbb R^m$ with $\{g_t\}_{t\in B_r}\subset\mathcal O$. Then
$$\bigl|\log F_n(g_t)-\log F_n(g_a)\bigr|\le\Bigl\|\sum_i(t_i-a_i)f_i\Bigr\|_\infty,\tag{5.6}$$
and $F_n(g_t)\to\ell_{g_t}(C_g)$ uniformly on $B_r$.''', expansion=r'''
$\ell_{g_t}(c_n)$ is the minimal $g_t$-length in the free class (Lemma 5.1), and pointwise $e^{-\|\cdot\|_\infty}|v|_{g_a}\le|v|_{g_t}\le e^{\|\cdot\|_\infty}|v|_{g_a}$, which gives (5.6). Since $F_n(g)\to\ell_g(C_g)=A_g$, the family is uniformly bounded and equicontinuous; pointwise convergence (5.5) on the compact ball becomes uniform (Arzelà–Ascoli).''', uses=['lem-5-1', 'step-5-4'], said='stated')
node('step-5-7', 'step', 'The maximization (5.7)', 'Q has a unique maximum at 0', 'p. 12, (5.7)', r'''
$$S(t)=\int_Me^{\sum_it_if_i}dA_g,\qquad Q_n(t)=F_n(g_t)-S(t)-|t|^2.\tag{5.7}$$
The uniform limit $Q(t)=\ell_{g_t}(C_g)-S(t)-|t|^2$ satisfies $Q\le-|t|^2$, $Q(0)=0$, so $0$ is its unique maximum; maximizers $t_n$ of $Q_n$ on $B_r$ tend to $0$ and are interior for large $n$.''', expansion=r'''
By (4.8) with $f=\sum t_if_i$, $\ell_{g_t}(C_g)\le S(t)$, so $Q(t)\le-|t|^2$; and $Q(0)=A_g-A_g=0$. Uniform convergence $Q_n\to Q$ forces maximizers of $Q_n$ to converge to the unique maximizer of $Q$.''', uses=['lem-4-2', 'step-5-6'], said='stated')
node('step-5-8', 'step', 'Moment identities (5.8)', 'Critical points give prescribed base moments', 'p. 12, (5.8)', r'''
With $\nu_n=w_n\,\nu_{\gamma_{c_n}(g_{t_n})}$, for $1\le i\le m$,
$$\int_Mf_i\,d(\pi_*\nu_n)=\int_Mf_ie^{\sum_j(t_n)_jf_j}dA_g+2(t_n)_i\ \longrightarrow\ \int_Mf_i\,dA_g.\tag{5.8}$$''', expansion=r'''
At the interior maximum $\nabla Q_n(t_n)=0$. By (5.3), $\partial_iF_n(g_t)=w_n\int_{\gamma_{c_n}(g_t)}f_i\,ds=\int f_i\,d(\pi_*\nu_n)$ (since $\pi_*\nu_\gamma$ is arclength on $\gamma$), $\partial_iS=\int f_ie^{\sum t_jf_j}dA_g$, and $\partial_i|t|^2=2t_i$. Convergence uses $t_n\to0$.''', about=['def-orbit'], uses=['step-5-3', 'step-5-7'], said='stated')
node('step-5-9', 'step', 'Diagonal choice (5.9)', r'Metrics $h_m\to g$ with prescribed base projection', 'p. 12, (5.9)', r'''
There are metrics $h_m\to g$ smoothly in $\mathcal O$ and weighted individual orbital measures $\nu_m$ with
$$\pi_*\nu_m\rightharpoonup dA_g,\qquad C_{h_m}(\nu_m)=\alpha_{n(m)}\to C_g.\tag{5.9}$$
The constant test gives $\nu_m(Y)\to A_g$.''', expansion=r'''
Take a countable uniformly dense family of smooth base tests, the constant first. For each $m$ apply the construction to its first $m$ members, with the parameter ball chosen so every metric in it is within $1/m$ of $g$ in the first $m$ seminorms and lies in $\mathcal O$; choose the curve index $n(m)$ increasing so that the first $m$ moment errors in (5.8) are at most $1/m$. $C_{h_m}(\nu_m)=w_{n(m)}c_{n(m)}=\alpha_{n(m)}$ because $C_h(\nu_\gamma)=c$.''', uses=['step-5-8', 'step-5-4', 'def-c-nu'], said='stated')
env('prop-5-3', 'Approximation by orbital measures of nearby metrics', about=['def-nco', 'def-orbit'], uses=['step-5-4', 'step-5-6', 'step-5-7', 'step-5-8', 'step-5-9', 'step-2-1', 'lem-4-1', 'prop-4-3'], expansion=r'''
Approximate the Liouville current by weighted single curves (5.4), turn the lengths into functions of a finite conformal parameter, and maximize $Q_n$ (5.7): the critical-point equations (5.8) say that the orbital measures of the continued curves have the right base moments. A diagonal choice (5.9) gives $h_m\to g$ and $\nu_m$ with $\pi_*\nu_m\rightharpoonup dA_g$ and $C_{h_m}(\nu_m)\to C_g$.

Let $\nu$ be any weak subsequential limit of $\nu_m$. It is $g$-invariant by (2.1), reversal-symmetric, and has base projection $dA_g$. By Lemma 4.1, $C_g(\nu)=\lim C_{h_m}(\nu_m)=C_g$. By Proposition 4.3, $\nu=L_g$. Every subsequential limit is the same, so $\nu_m\rightharpoonup L_g$; normalizing by total mass cancels the weights $w_{n(m)}$ and gives $\eta_{\gamma_m}\rightharpoonup m_g$.''')
node('def-ek', 'definition', '$E_k$', 'Metrics with a 1/k-good closed geodesic', 'p. 12', r'''
$E_k=\{h\in\mathcal O:\text{there is a closed }h\text{-geodesic }\gamma\text{ with }d_w(\eta_\gamma,m_h)<1/k\}$.''', about=['def-nco', 'def-orbit', 'def-y'], said='stated')

# ---------------------------------------------------------------- §6 Proof of the main theorem
part('§6 Proof of the main theorem')
node('step-hopf-empty', 'step', r'$\mathcal O=\varnothing$ when $\chi\ge0$', 'Hopf + Gauss–Bonnet', 'p. 12–13', r'''
$\mathcal N$ is empty if $\chi(M)>0$ and consists of flat metrics if $\chi(M)=0$; in both cases $\mathcal O=\varnothing$.''', expansion=r'''
By Hopf (also for nonorientable $M$, via the orientation cover) a metric without conjugate points has $\int K\le0$ with equality only if $K\equiv0$; by Gauss–Bonnet $\int K=2\pi\chi(M)$. So $\chi>0$ allows none and $\chi=0$ only flat metrics. Flat metrics have empty $C^\infty$ interior: an arbitrarily small nonconstant conformal perturbation $e^{2\phi}g$ has curvature $-e^{-2\phi}\Delta\phi\ne0$ somewhere.''', about=['def-nco'], uses=['w9-hopf', 'std-gauss-bonnet', 'std-conformal', 'step-double-cover'], said='in-text')
node('step-indiv-cum', 'step', 'Individual ⇒ cumulative', '(1.6) implies (1.2)', 'p. 13', r'''
If $\eta_{\gamma_j}\rightharpoonup m_g$, then the cumulative averages (3.4) converge to $m_g$, and (1.2) holds.''', expansion=r'''
For a test function, split the length-weighted average into a fixed finite initial part and a tail on which the normalized orbit errors are uniformly small. The initial part is negligible because the total length $\sum_{j\le N}\ell_g(\gamma_j)\to\infty$: nonconstant closed geodesics of a fixed compact metric have a positive lower bound on length. Push forward to $G_1(M)$.''', about=['def-equidist', 'def-orbit'], uses=['def-cumul'], said='in-text')
env('cor-6-1', 'On S² and RP²: base implies Grassmannian', about=['def-equidist'], uses=['w2-lem52', 'def-modes', 'step-weak-limit', 'step-double-cover'], expansion=r'''
For $S^2$, apply [2, Lemma 5.2] to $u=\mu-m_g$ with $\mu\in\mathcal P_g$: $Xu=0$, $u_0=0$ (equal base projections) and $u_1=0$ (reversal). So $u=0$ and $\mathcal P_g=\{m_g\}$, and the weak-limit argument after (3.4) applies. For $\mathbb{RP}^2$, lift to $S^2$ and descend.''')
env('rem-6-2', 'Base projection alone does not determine the measure', about=['def-p'], uses=['prop-4-3'])


# ---------------------------------------------------------------- how the draft refers to these nodes
# Which node each equation number of the draft belongs to.
EQUATIONS = {
    '2.8': 'w15-d2', '5.1': 'lem-5-2',
    '1.1': 'def-liouville', '1.2': 'def-equidist', '1.3': 'def-nco', '1.4': 'def-p', '1.5': 'def-orbit', '1.6': 'thm-1-3',
    '2.1': 'step-2-1', '2.2': 'def-index', '2.3': 'step-2-3', '2.4': 'def-fourier', '2.5': 'def-modes', '2.6': 'def-u',
    '2.7': 'def-u', '3.1': 'step-3-1', '3.2': 'lem-3-3', '3.3': 'step-3-3', '3.4': 'def-cumul', '4.1': 'step-4-1',
    '4.2': 'def-lg', '4.3': 'step-crofton', '4.4': 'step-crofton', '4.5': 'def-lg', '4.6': 'step-4-6', '4.7': 'lem-4-2',
    '4.8': 'lem-4-2', '4.9': 'prop-4-3', '4.10': 'step-4-10', '4.11': 'step-4-11', '4.12': 'std-sin', '4.13': 'step-4-13',
    '5.2': 'step-5-3', '5.3': 'step-5-3', '5.4': 'step-5-4', '5.5': 'step-5-4', '5.6': 'step-5-6', '5.7': 'step-5-7',
    '5.8': 'step-5-8', '5.9': 'step-5-9',
}

# Which quoted statement a citation "[n, locator]" refers to: the draft's own locators, and the shorter forms the extraction used.
# A citation not listed here refers to the work [n] as a whole.
CITATIONS = {
    '1, Section 2, Theorem 1': 'w1-bumpy',
    '2, Section 2': 'w2-fourier', '2, §2': 'w2-fourier',
    '2, Corollary 4.2': 'w2-cor42', '2, Cor. 4.2': 'w2-cor42',
    '2, Lemma 5.2 and its proof': 'w2-lem52', '2, Lemma 5.2': 'w2-lem52',
    '3, Propositions 2–3': 'w3-currents',
    '4, Introduction, pp. 1699–1700': 'w4-question',
    '5, Corollary 2.5': 'w5-cor25', '5, Cor. 2.5': 'w5-cor25',
    '5, Proposition 2.6 and the following boundary discussion': 'w5-prop26', '5, Prop. 2.6': 'w5-prop26',
    '5, Proposition 4.1, Definition 4.2, and Proposition 4.4': 'w5-liouville', '5, Prop. 4.1, Def. 4.2, Prop. 4.4': 'w5-liouville',
    '6, Theorem A and the discussion on p. 4 of arXiv version 2': 'w6-thmA', '6, Thm A': 'w6-homoclinic', '6, Theorem A': 'w6-homoclinic',
    '7, Theorems A and 5.1(iv), (vii), and Corollary 6.4': 'w7-spec', '7, Lemma 3.7 and Corollary 3.8': 'w7-spec',
    '8, Theorem 1.1': 'w8-thm11', '8, Section 2.3': 'w8-sec23', '8, §2.3': 'w8-sec23',
    '10, Theorem 1.1 and Corollary 1.4': 'w10-thm',
    '11, Theorem 1.1': 'w11-thm11', '11, Thm 1.1': 'w11-thm11',
    '12, Theorem 1.4': 'w12-thm14', '12, Thm 1.4': 'w12-thm14', '12, the paragraph following Theorem 1.2': 'w12-finsler',
    '13, Proposition A.1 in the published version': 'w13-a1', '13, Prop. A.1': 'w13-a1',
    '14, Introduction, final paragraph': 'w14-question',
    '15, Section 2.3 and Appendix C': 'w15-wf', '15, Propositions B.2 and D.2': 'w15-b2', '15, Prop. B.2': 'w15-b2', '15, Prop. D.2': 'w15-d2',
    '16, Section 8, Theorem 1': 'w16-thm1', '16, Thm 1': 'w16-thm1',
    '16, Section 8, Theorem 2(a), (d)': 'w16-thm2', '16, Thm 2(a),(d)': 'w16-thm2',
}

# Phrases of the draft that name a result without a number; the first mention in each paragraph is linked.
PHRASES = [
    (r'\bstructure equations\b', 'std-structure'), (r'\blinearized geodesic equations\b', 'std-structure'),
    (r'\b(?:Morse )?index theorem\b', 'std-morse-index'), (r'\bidentity theorem\b', 'std-identity'),
    (r'\banalytic unique continuation\b', 'w15-d2'), (r'\bunique continuation\b', 'w15-d2'), (r'\bcutoff criterion\b', 'w15-b2'),
    (r'\banalytic(?: microlocal)? elliptic regularity\b', 'w15-wf'), (r'\bMorse lemma\b', 'std-morse-lemma'),
    (r'\bGauss–Bonnet\b', 'std-gauss-bonnet'), (r'\bimplicit function theorem\b', 'std-ift'), (r'\bbumpy\b', 'w1-bumpy'),
    (r'\bLi–Staffa residual set\b', 'w11-thm11'), (r'\borientation (?:double )?cover\b', 'step-double-cover'),
    (r'\bHerglotz (?:kernel|transform)\b', 'std-herglotz'), (r'\bLebesgue differentiation\b', 'std-measure'), (r'\bFatou\b', 'std-measure'),
    (r'\bHopf’s theorem\b', 'w9-hopf'), (r'\bBy Hopf\b', 'w9-hopf'), (r'\bContreras–Oliveira\b', 'w6-homoclinic'),
    (r'\blocal stable curve\b', 'std-stable'), (r'\bBaire\b', 'std-baire'), (r'\bfirst variation\b', 'std-variation'),
]
