# CLAIM_LEDGER.md — claim-by-claim verification record

Manuscript: *Grassmannian Equidistribution of Closed Geodesics for Generic Metrics on Surfaces* (14 pp.). Audit date 2026-12-11.

**Statuses** (exactly one per claim): `VERIFIED` · `GAP` · `ERROR` · `NOT CHECKED`.
`VERIFIED` is given only when (a) I reconstructed a complete argument myself and (b) every essential external statement it uses was confirmed at its source (statement and hypotheses; see DEPENDENCIES.md). A claim whose own argument I reconstructed but which rests on an external statement I could not open is `NOT CHECKED`, with the note **"internal argument reconstructed"**.
External references `[n]` follow the manuscript's bibliography. "Dep." lists the immediate dependencies.

Notation: $X$ geodesic vector field, $V$ vertical field, $H=[V,X]$, $\eta_\pm=\tfrac12(X\mp iH)$; $\mathcal P_g$ = invariant, flip-invariant probabilities with normalized area projection; $\mathcal N$ = metrics without conjugate points, $\mathcal C=\mathrm{Met}^\infty\setminus\mathcal N$, $\mathcal O=\operatorname{Int}_{C^\infty}\mathcal N$.

---

## Dependency graph (essential edges only)

```
[2] BLP Cor 4.2 ──► L3.1 ──► C3.2 ──┐
[11] Li–Staffa ─────────────────────┼─► P3.5 ──► T1.2 ──┐
[1] bumpy ──────────────────────────┤                   │
[6] Contreras–Oliveira ─────────────┤                   │
[16] Whitney ───────────────────────┤                   │
[15]/Hörmander ──► L3.3 ──► P3.4 ───┘                   ├─► T1.1
                                                        │
[3] Bonahon ──► §4 currents ─┐                          │
no-conj-pt geometry ([5],[13])┼─► L4.1, L4.2, P4.3 ─┐   │
                              │                     ├─► P5.3 ──► T1.3 ─┤
L5.1 ──► L5.2 ──► (5.3) ──────┴─────────────────────┘                  │
[9] Hopf ──► §6 (χ ≥ 0) ───────────────────────────────────────────────┤
[11] Li–Staffa ─────────────────────────────────────────────────────────┘
[2] BLP Lemma 5.2 ──► C6.1
```

No circular dependency was found. Theorem 1.2 and Theorem 1.3 are logically independent of each other; Theorem 1.1 uses both plus [11] and [9].

Minimal dependency sets:
- **T1.2:** L3.1, C3.2, L3.3, P3.4, P3.5, closed-graph property (2.1); externals [2], [11], [1], [6], [15], [16].
- **T1.3:** §4 (currents), L4.1, L4.2, P4.3, L5.1, L5.2, (5.3), P5.3; externals [3], classical geometry of surfaces without conjugate points.
- **T1.1:** T1.2, T1.3, [11], [9].
- **C6.1:** [2, Lemma 5.2] only (re-proved here).

---

## Section 1 — main statements

### T1.1 — Theorem 1.1 (generic Grassmannian equidistribution)
- **Statement.** $M$ closed connected smooth surface (possibly nonorientable). There is a residual $\mathcal R\subset\mathrm{Met}^\infty(M)$ such that every $g\in\mathcal R$ has a sequence of nonconstant closed geodesics $\gamma_j$ with $\sum_{j\le N}\int_0^{\ell(\gamma_j)}H(\gamma_j,[\dot\gamma_j])\,ds\big/\sum_{j\le N}\ell(\gamma_j)\to\int_{G_1(M)}H\,d\Lambda_g$ for all $H\in C(G_1(M))$. Cumulative; traversals counted; no distinctness claimed.
- **Dep.** T1.2, T1.3, [11], C6a, C6b.
- **Status.** `GAP` — inherited from T1.2 (gap G1) on the part of $\mathcal C$ with $\chi(M)\le0$; the assembly itself (C6b) is reconstructed. Also uses C6a ([9], original not opened).
- **Sub-cases with no open item.**
  - $M=S^2$ and $M=\mathbb{RP}^2$: the theorem follows from C6.1 and [11] alone (no use of P3.5, of T1.3, or of [9]): **`VERIFIED`**. (For $\mathbb{RP}^2$ this presupposes that [11] covers nonorientable surfaces, as its statement for "closed 2-manifolds" says.)
  - $\chi(M)<0$, metrics in the residual subset of $\mathcal O$: by T1.3: **`VERIFIED`**.
- **Unresolved obligations.** G1; original source of [9] for the tori and Klein bottles.

### T1.2 — Theorem 1.2 (generic uniqueness on $\mathcal C$)
- **Statement.** There is a residual subset of $\mathcal C$ on which $\mathcal P_g=\{m_g\}$; for such $g$ every base-equidistributed sequence of closed geodesics satisfies (1.2).
- **Dep.** P3.5, C2.1b.
- **Status.** `GAP` (inherited from P3.5, gap G1). Everything else in the chain is reconstructed.
- **Unresolved obligations.** G1 (regularity class when invoking [6, Thm A]); source locator of [1].

### T1.3 — Theorem 1.3 (individual approximation on $\mathcal O$)
- **Statement.** There is a residual subset of $\mathcal O$ on which some sequence of geometrically distinct closed geodesics has $\eta_{\gamma_j}\rightharpoonup m_g$.
- **Dep.** P5.3, L5.2.
- **Status.** `VERIFIED` for $\chi(M)<0$, the only non-vacuous case. The internal argument was reconstructed in full by me and, independently, by the blind reviewer of §4–6 (no gap found by either); the two facts needed from Bonahon were confirmed in his 1986 paper (Props 4.4, 4.5, read in English translation).
- **Footnote on $\chi(M)\ge0$.** The statement is vacuous there because $\mathcal O=\varnothing$, which rests on Hopf's theorem (C6a): original paper not opened, statement confirmed through an exposition with proof.
- **Unresolved obligations.** None mathematical. Bibliographic: the manuscript cites "[3, Propositions 2–3]" (1988 paper), which I could not open; cite the 1986 paper for continuity.

### Introductory claims (§1.1), not used in proofs
| ID | Claim | Status | Evidence |
|---|---|---|---|
| I-a | Li–Staffa / Liu–Liu prove base equidistribution for generic Riemannian metrics | `VERIFIED` | [11, Thm 1.1], [12, Thm 1.4] confirmed |
| I-b | Irie: phase-space equidistribution for generic contact forms, not within Riemannian metrics | `VERIFIED` | [10, Thm 1.1, Cor. 1.4] confirmed |
| I-c | Liu–Liu observe (paragraph after their Thm 1.2) that the reversible Finsler result extends to even functions on $S^*\Sigma$ | `ERROR` (attribution) | not present in v3; see E1 |
| I-d | CKMS left open phase-space equidistribution / density of periodic directions for generic Riemannian metrics | `VERIFIED` | [4] Introduction confirmed |
| I-e | MNS asked about Grassmannian equidistribution | `VERIFIED` | [14] confirmed |
| I-f | $S^2$, $\mathbb{RP}^2$: base ⇒ Grassmannian by [2, Lemma 5.2] | `VERIFIED` | = C6.1 |
| I-g | No-focal-points metrics: individual periodic measures approximate Liouville (via [7]) | `NOT CHECKED` | cited items exist; the lifting step is asserted, not proved |
| I-h | Han: uniqueness on oriented surfaces when Liouville is ergodic | `VERIFIED` | [8, Thm 1.1] confirmed |

---

## Section 2 — preliminaries

### C2.1a — $\mathcal N$ is closed; $\mathcal C\cup\mathcal O$ is open and dense
- **Evidence.** A conjugate pair gives a compactly supported $b$ with $I_\gamma(b,b)<0$; this strict inequality is stable under $C^2$-small changes of $g$ and of the initial vector, so $\mathcal C$ is open. $\partial\mathcal N=\mathcal N\setminus\mathcal O$ is closed with empty interior.
- **Status.** `VERIFIED`.

### C2.1b — compactness of $\mathcal P_g$ and closed-graph property (2.1)
- **Evidence.** Under the radial identification with $Y=S_{g_*}M$, $X_{g_j}\phi\to X_g\phi$ uniformly for $\phi\in C^\infty(Y)$; weak limits therefore remain invariant; flip-invariance and $\pi_*\mu_j=dA_{g_j}/A_{g_j}\to dA_g/A_g$ pass to the limit. Works verbatim for finite measures of bounded mass (used in P5.3).
- **Status.** `VERIFIED`.

### C2.1c — conjugate points ⇔ negative compactly supported index variation; openness and invariance of the conjugate set
- **Evidence.** Standard (enlarge an interval with conjugate endpoints; conversely Morse index theorem). Parallel unit normal exists along a parametrized geodesic regardless of orientability.
- **Status.** `VERIFIED`.

### C2.1d — identity (2.3) and "no positive Jacobi solution if conjugate points"
- **Evidence.** With $b=j\phi$: $\int(b'^2-Kb^2)=\int j^2\phi'^2$ after one integration by parts using $j''+Kj=0$. Verified by hand.
- **Status.** `VERIFIED`.

### C2.2a — mode equations (2.4)
- **Evidence.** In isothermal coordinates $\eta_-(he^{ik\theta})=e^{-(1+k)\lambda}\bar\partial(he^{k\lambda})e^{i(k-1)\theta}$, $\eta_+(he^{ik\theta})=e^{(k-1)\lambda}\partial(he^{-k\lambda})e^{i(k+1)\theta}$; hence $Xu=0\iff\eta_+u_{k-1}+\eta_-u_{k+1}=0$ for all $k$, also for distributions. Matches [2, §2].
- **Status.** `VERIFIED`.

### C2.2b — quoted regularity statement ([2, Cor. 4.2])
- **Statement.** $Xu=0$, $u_0,u_1$ smooth ⇒ $\operatorname{sing\,supp}u$ is an invariant set of geodesics without conjugate points.
- **Evidence.** Source statement confirmed; independent derivation for fibrewise holomorphic $u$: $\mathrm{WF}(u)\subset\{\xi(V)\ge0\}\cap\{\xi(X)=0\}$, flow-invariant; $j(t)=\xi_t(V)$ is a nonnegative nontrivial Jacobi solution, hence positive; contradiction with (2.3) on conjugate directions.
- **Extra test.** Torus of revolution (see "Counterexample tests" below): the density of every constructed element of $\mathcal P_g$ is forced to be analytic exactly on the conjugate range of the Clairaut integral and is arbitrary on the non-conjugate range — as predicted.
- **Status.** `VERIFIED`.

### C2.2c — properties in (2.5): zeroth mode $1$, odd modes $0$, $|a_k|\le1$; $X\mu=0$
- **Evidence.** $\pi_*\mu=dA_g/A_g$ gives $\mu_x(S_x)=1$ a.e.; flip-invariance gives $a_k=(-1)^ka_k$; Liouville is $X$-invariant. The $a_k$ depend on the local frame by a phase $e^{ik\alpha(x)}$ (they are sections of $\Omega_k$); the manuscript leaves this implicit.
- **Status.** `VERIFIED`.

### C2.2d — $u=\sum_{k\ge1}a_ke^{ik\theta}$ is a well-defined distribution with $Xu=0$; $F=1+2u$ is invariant
- **Evidence.** The fibrewise Szegő projection is continuous on $C^\infty(SM)$, hence defined on $\mathcal D'$. $(Xu)_k=\eta_+u_{k-1}+\eta_-u_{k+1}$: for $k\ge2$ it equals $(X\mu)_k=0$; for $k=1$ it is $\eta_-\mu_2=-\eta_+\mu_0=-\eta_+1=0$ (**uses $\mu_0\equiv1$**); for $k=0$ it is $\eta_-\mu_1=0$ (**uses $\mu_1=0$, i.e. flip-invariance**); for $k<0$ it is $0$.
- **Hypotheses actually used.** Constant zeroth mode and vanishing first mode. The manuscript's sentence names only the $k=1$ endpoint explicitly; the $k=0$ endpoint is covered by "odd modes vanish".
- **Status.** `VERIFIED`.

### C2.3a — bumpy metric theorem ([1])
- **Status.** `NOT CHECKED` (source not accessible; standard statement).

### C2.3b — Kupka–Smale + nonzero twist is residual in $C^r$, $r\ge5$ ([6])
- **Evidence.** Confirmed in the Introduction of [6] (attributed there to Contreras–Paternain).
- **Status.** `VERIFIED` (as a statement of the source; the underlying reference was not opened).

### C2.3c — hyperbolic periodic orbits accumulate on elliptic twist orbits of Kupka–Smale metrics ([6])
- **Evidence.** Confirmed in [6]: hyperbolic minimizing orbits for rational rotation numbers on one side of $\omega$ accumulate on the fixed point.
- **Status.** `VERIFIED`.

### C2.3d — every hyperbolic closed geodesic of a Kupka–Smale surface metric has a transverse homoclinic ([6, Thm A])
- **Evidence.** Thm A gives homoclinics in every branch; transversality is Kupka–Smale condition (ii) with $\gamma=\eta$.
- **Open point.** Regularity class of the metric in Thm A is not stated in the source (see G1).
- **Status.** `GAP` (as used at finite regularity); `VERIFIED` for smooth Kupka–Smale metrics would require only the missing regularity statement.

### C2.3e — analytic wavefront facts ([15]; Hörmander)
- **Evidence.** Bounded-sequence criterion = [15, Prop. B.2]; covariance and microlocal ellipticity = [15, §2.3, App. C]; empty $\mathrm{WF}_a$ ⇒ analytic = [15, §2.3].
- **Status.** `VERIFIED`.

### C2.3f — analytic unique continuation in the form (2.8)
- **Evidence.** [15, Prop. D.2] confirmed; re-derived from Hörmander's $N(\operatorname{supp}u)\subset\mathrm{WF}_A(u)$ and symmetry of the normal set.
- **Status.** `VERIFIED`.

---

## Section 3 — metrics with conjugate points

### L3.1 — support rigidity
- **Statement.** $g$ smooth, $\mu\in\mathcal P_g$ ⇒ every conjugate direction lies in $\operatorname{supp}\mu$.
- **Dep.** C2.2b, C2.2d, C2.1d.
- **Reconstruction.**
  1. Oriented case. $F=1+2u$ is invariant with $F_0=1$, $F_1=0$ ⇒ smooth near every conjugate direction (C2.2b).
  2. Let $z$ be conjugate, $z\notin\operatorname{supp}\mu$. The orbit of $z$ consists of conjugate directions outside the (closed, invariant) support. On a product chart $U\times J$ disjoint from the support, $\mu_x(J)=0$ for a.e. $x$. Abel means $F_r(x,\theta)=\int\frac{1+re^{i(\theta-\phi)}}{1-re^{i(\theta-\phi)}}d\mu_x(\phi)$ converge to $F$ in $\mathcal D'$ and, on $U\times J'$ ($J'\Subset J$), boundedly and pointwise to $i\int\cot\frac{\theta-\phi}2\,d\mu_x(\phi)$; so $F$ equals that function there. Hence $V\operatorname{Im}F=-\tfrac12\int\csc^2\frac{\theta-\phi}2\,d\mu_x\le-\tfrac12$ a.e., and everywhere by smoothness.
  3. $h=\operatorname{Im}F$ is smooth and invariant near the orbit; $dh_{\varphi_tz}=dh_z\circ D\varphi_{-t}$; $W(t)=D\varphi_{-t}V(\varphi_tz)$ satisfies $W''=-K(\gamma_z(t))W$ because $[X,[X,V]]=-KV$; so $j(t)=-dh_{\varphi_tz}(V)$ solves the Jacobi equation and $j\ge\tfrac12$. Contradiction with C2.1d.
  4. Nonorientable case: equal-weight lift to the orientation cover lies in $\mathcal P_{\hat g}$; supports and conjugate directions lift and descend.
- **Checks.** Numerical sanity check of the Herglotz identities (Abel limit versus the cotangent formula, with atoms). Torus-of-revolution test: a nonnegative even density $\rho(I)$ with uniform projection cannot vanish on an $I$-interval inside the conjugate range, because $r\mapsto\int_0^{c_1}\rho(c)(r^2-c^2)^{-1/2}dc$ is strictly decreasing — the same sign mechanism.
- **Status.** `VERIFIED`.

### C3.2 — a base-equidistributed sequence on $g\in\mathcal C$ contains a closed geodesic with conjugate points
- **Evidence.** Otherwise the symmetrized cumulative measures live on the closed invariant set of non-conjugate directions; any weak limit lies in $\mathcal P_g$ (base equidistribution extends from $C^\infty$ to $C^0$ test functions) and misses the nonempty open conjugate set, contradicting L3.1.
- **Status.** `VERIFIED`.

### L3.3 — analytic wavefront set (critical)
- **Statement.** $g$ real-analytic, $M$ closed oriented, $Xu=0$, $u=\sum_{k\ge1}a_k(x)e^{ik\theta}$ with $\sup_k\|a_k\|_{L^\infty_{loc}}<\infty$ ⇒ $\mathrm{WF}_A(u)\subset\{\xi(X)=0,\ \xi(V)>0\}$; $u$ is analytic near directions with a negative compact index variation.
- **Dep.** C2.3e, C2.1d.
- **Reconstruction.**
  1. *Half-cone.* $u_N=\chi(x)\psi_N(\theta)u$ equals $u$ on a fixed neighbourhood; bounded in $\mathcal E'$ (two integrations by parts in $\theta$ give $|\langle u_N,\phi\rangle|\le C\|\phi\|_{C^2}\sum k^{-2}$, uniformly in $N$ because $\psi_N$ is bounded in $C^2$). $\hat u_N(\xi)=\sum_k\widehat{\chi a_k}(\xi_x)\hat\psi_N(\xi_\theta-k)$, $|\widehat{\chi a_k}|\le\|\chi\|_{L^1}\sup\|a_k\|_\infty$, $|\hat\psi_N(\tau)|\le C(CN)^N|\tau|^{-N-2}$. On $\xi_\theta\le-c|\xi|$, $|\xi_\theta-k|=|\xi_\theta|+k\ge c|\xi|+k$, so $|\hat u_N(\xi)|\le C(CN)^N(c|\xi|)^{-N}\sum_kk^{-2}$. This is the bounded-sequence criterion. The decay is produced entirely by the $\theta$-cutoffs, so a fixed non-analytic $\chi$ is admissible.
  2. *Cutoffs.* Ehrenpreis–Hörmander cutoffs: $|D^{\alpha+\beta}\psi_N|\le C_\alpha(CN)^{|\beta|}$, $|\beta|\le N$; take $|\alpha|=2$.
  3. *Characteristic set.* Analytic microlocal ellipticity: $\mathrm{WF}_A(u)\subset\{\xi(X)=0\}$.
  4. *Invariance.* $\varphi_t$ are analytic diffeomorphisms and $\varphi_t^*u=u$; covariance of $\mathrm{WF}_A$ gives invariance. No propagation theorem is needed.
  5. *Exclusion of $\xi(V)=0$.* $j(t)=\xi_t(V)\ge0$ solves Jacobi; if $j(t_0)=0$ then $j'(t_0)=0$ (minimum), so $\xi_{t_0}$ kills $V$, $[X,V]$ and $X$, i.e. $\xi=0$. Hence $j>0$.
  6. *Analyticity.* A positive Jacobi solution contradicts a negative index variation; so no analytic wavefront over such $z$.
- **Smooth vs analytic.** Every step was carried out in the analytic category; the smooth analogue is [2, Cor. 4.3].
- **Status.** `VERIFIED`.

### P3.4 — analytic rigidity
- **Statement.** $g$ real-analytic on a closed connected oriented surface, with a hyperbolic periodic orbit $\Gamma$ carrying a negative compact index variation and a transverse homoclinic ⇒ $\mathcal P_g=\{m_g\}$.
- **Dep.** L3.3, C2.3f.
- **Reconstruction.** $u$ analytic on a neighbourhood $\mathcal V$ of $\Gamma$ (L3.3) and on its flow saturation. On an analytic section through $p\in\Gamma$ the Poincaré map is analytic with a hyperbolic fixed point; the local stable curve is analytic (analytic stable-manifold theorem — uncited but standard), straightened to $\{y=0\}$. Pointwise invariance of the analytic function $u$ gives $u=c:=u(p)$ on $W^s_{loc}$ and at every point of $W^u(\Gamma)$ lying in the analytic region. If $H=u-c\not\equiv0$ near $p$ on the section, $H=y^mB$ with $B(\cdot,0)\not\equiv0$; unstable arcs through the homoclinic points $q_n=(x_n,0)\to p$ are transverse to $\{y=0\}$ and carry $H=0$, so $B(x_n,0)=0$ for infinitely many $x_n\to0$, $x_n\ne0$: contradiction. So $u\equiv c$ on an open set; $\mathrm{WF}_A(u-c)\subset\{\xi(V)>0\}$ is disjoint from its negative; C2.3f gives $u\equiv c$; $u_0=0$ gives $c=0$; reality of $\mu$ and vanishing of odd/zeroth modes give $\mu=m_g$.
- **Degenerate cases checked.** Negative multipliers (the $q_n$ may alternate sides — still accumulate); complex-valued $u$ (factorisation holds for complex-valued real-analytic germs); the section meets only the region where $u$ is analytic.
- **Is a one-sided wavefront condition enough?** Yes: the boundary of $\operatorname{supp}(u-c)$ would carry normals $\pm\xi$ both in $\mathrm{WF}_A$.
- **Second, elementary route for the last step (from blind review A; checked by me; valid for smooth metrics).** If $u=c$ on a product chart $U\times J$, then for a.e. $x\in U$ the Herglotz function $F_x(w)=1+2\sum_{k\ge1}a_k(x)w^k$ has distributional boundary value $1+2c$ on the arc $J$, hence continues analytically across $J$ and is constant; $F_x(0)=1$ gives $c=0$ and $a_k(x)=0$. So $u=0$ on $\pi^{-1}(U)$, hence on its flow saturation, which meets every fibre in a nonempty open set (Hopf–Rinow); repeating the argument gives $a_k=0$ a.e. on $M$. This removes the dependence of the last step on C2.3f.
- **Consistency test.** Analytic torus of revolution: $\mathcal P_g\ne\{m_g\}$, and indeed the flow is integrable (no transverse homoclinic) — hypothesis cannot be dropped.
- **Limitation.** No explicitly computable metric satisfies the hypotheses (every computable example is integrable), so this proposition has been checked at the level of proof only.
- **Status.** `VERIFIED`.

### P3.5 — density of the uniqueness property in $\mathcal C$
- **Dep.** C3.2, [11], C2.3a–d, [16], P3.4.
- **Reconstruction and checks.**
  - $g_0\in\mathcal U$ bumpy and in the Li–Staffa residual set; C3.2 gives a nondegenerate closed geodesic with $I_{[-T,T]}(b,b)<0$. ✔
  - A basic $C^\infty$-neighbourhood is a $C^r$-ball for some finite $r$; so a small $C^r$-ball around $g_0$ ($r\ge5$) has all its smooth members in $\mathcal U$. ✔ Persistence of the orbit ($r\ge2$) and of the strict index inequality ($C^2$) ✔.
  - $g_1$: a $C^r$ Kupka–Smale twist metric in the ball; the continued orbit is hyperbolic or elliptic; in the elliptic case a hyperbolic periodic orbit passing near the base point inherits the negative index on $[-T,T]$. ✔
  - **Homoclinic:** [6, Thm A] applied to the **$C^r$** metric $g_1$ — see G1. Only the branch where the continued orbit is hyperbolic needs Theorem A; in the elliptic branch the nearby hyperbolic orbit can be taken to be a minimizing Birkhoff orbit, whose homoclinics come from twist-map theory as quoted in the introduction of [6] (refinement due to blind review A).
  - Nonorientable case: the lift of a Kupka–Smale metric is Kupka–Smale (multipliers of lifted orbits are those downstairs or their squares; roots of unity excluded by (i)); hyperbolicity and the index inequality lift. ✔ ([6] itself also reduces to the orientable case by a double cover.)
  - Whitney: $g_1=\sum a_{jk}d\iota_j\otimes d\iota_k$ with $a_{jk}=g_1(P_xe_j,P_xe_k)$ verified; analytic $C^r$-approximation gives an analytic metric $g_2$ in the ball. ✔ Persistence of hyperbolicity, of the chosen transverse homoclinic and of the index inequality under $C^r$-small ($r\ge2$) perturbation ✔. P3.4 applies to $g_2$ (or its orientation lift, with descent via equal-weight lifts) ✔.
- **Status.** `GAP` (G1). No other defect found.
- **Unresolved obligations.** State the regularity hypothesis of [6, Thm A] or re-route through a smooth Kupka–Smale metric (REPAIR_PLAN R1); confirm [1] or drop it (R1 also removes it).

### T1.2-proof — Baire argument
- **Evidence.** $B_n=\{g:\exists\mu\in\mathcal P_g,\ d_w(\mu,m_g)\ge1/n\}$ is closed by compactness of $\mathrm{Prob}(Y)$, C2.1b and weak continuity of $g\mapsto m_g$; $\{\mathcal P_g=\{m_g\}\}=\bigcap_n B_n^c$ is $G_\delta$ in $\mathrm{Met}^\infty(M)$, dense in the open set $\mathcal C$ by P3.5, hence residual in $\mathcal C$. For such $g$, weak limits of the cumulative symmetrized measures (3.4) lie in $\mathcal P_g$; push forward to $G_1(M)$.
- **Status.** `VERIFIED` given P3.5.

---

## Section 4 — geodesic currents without conjugate points ($\chi(M)<0$)

### C4a — density of weighted closed curves; continuity of $i$ ([3])
- **Evidence.** The cited 1988 paper could not be opened. Both statements were read in an English translation of Bonahon's 1986 Annals paper: Prop. 4.4 (positive multiples of closed-geodesic currents are dense) and Prop. 4.5 (continuous symmetric bilinear $i$; the proof passes to the oriented double cover, so nonorientable surfaces are included). Two later papers cite "[Bon88, Prop. 2]" for density.
- **Status.** `VERIFIED` (the facts, at statement level). The locator "[3, Propositions 2–3]" itself is unconfirmed.

### C4b — transfer to nonorientable surfaces; $Jc_n=\hat c_n+\tau_*\hat c_n$; (4.1)
- **Evidence.** $\pi_1(\hat M)$ has index 2 in $\pi_1(M)$; for a two-sided class the $\pi_1(M)$-orbit of the axis splits into two $\pi_1(\hat M)$-orbits; for the closed lift of $\sigma^2$, $\sigma$ one-sided, both coincide and the factor 2 is the traversal multiplicity. $\tau_*J=J$, so averaging preserves the limit. A fundamental domain upstairs is two copies of one downstairs, giving the factor 2 in (4.1).
- **Status.** `VERIFIED`.

### C4.1a — geometry without conjugate points: global minimization, quasi-geodesics, endpoints, "meet at most once", "cross iff endpoints alternate"
- **Evidence.** Unique geodesic between two points of $\tilde M$ ⇒ minimizing, embedded, meet at most once. Bi-Lipschitz comparison with the hyperbolic metric + Morse lemma ⇒ uniform quasi-geodesics with endpoints. Linked endpoints ⇒ intersection (Jordan). Conversely a crossing with a shared endpoint would give two rays from one point with the same endpoint, contradicting divergence of rays (Green; [13, Prop. A.1]); a crossing with unlinked distinct endpoints would force a second intersection.
- **Sources.** [5, Cor. 2.5, Prop. 2.6], [13, Prop. A.1] confirmed.
- **Status.** `VERIFIED`.

### C4.1b — $C_g(\nu)$ is a well-defined current; local finiteness; no inverse of the endpoint map is needed
- **Evidence.** Lines with endpoints in a compact set of pairs meet a fixed compact ball (uniform tracking); the transverse measure of lines meeting a ball is finite; push-forward under the continuous endpoint map. Non-injectivity (strips) is harmless because only the push-forward is used.
- **Status.** `VERIFIED`.

### C4.1c — normalisations (4.2)–(4.5): density $\tfrac1\pi\sin\theta\,d\theta\,ds$; $C_g=\tfrac2\pi\times$ customary; $i(c,C_g)=\tfrac2\pi\ell_g(c)$; $i(C_g,C_g)=\tfrac2\pi A_g$; $C_g(\nu_\gamma)=c$
- **Evidence.** In a flow box over a geodesic arc, $dA=\sin\theta\,ds\,dt$, so $L_g=\tfrac1{2\pi}\sin\theta\,ds\,d\theta\,dt$; two orientations add to $\tfrac1\pi\sin\theta$ on $(0,\pi)$. $\int_0^\pi\tfrac1\pi\sin\theta\,d\theta=\tfrac2\pi$. For ordered pairs of unoriented lines crossing at $x$: $dp_1dp_2=|\sin(\theta_1-\theta_2)|dA$ and $\tfrac1{\pi^2}\int_0^\pi\!\!\int_0^\pi|\sin|=\tfrac2\pi$ (numerically confirmed). Consistent with Bonahon's $i(L,L)=\tfrac\pi2\mathrm{Area}$ and [5, Def. 4.2, Prop. 4.4]. $\nu_\gamma$ gives each unoriented lift mass $\tfrac12+\tfrac12$; a $k$-fold iterate gives $k$.
- **Status.** `VERIFIED`.

### L4.1 — continuity $C_{g_j}(\nu_j)\to C_g(\nu)$
- **Evidence.** Formula (4.6) holds because $\int\chi(\gamma(t))/T\,dt=1$ along each line; $T_h(v)$ is an integral over a fixed finite time window (global minimization bounds the return times to $\operatorname{supp}\chi$ by its diameter) and is bounded below where the numerator is nonzero; endpoints depend continuously on $(h,v)$ by uniform quasi-geodesicity; the integrand is continuous, compactly supported over the base, and converges uniformly; lifted measures converge weakly on compacta.
- **Status.** `VERIFIED`.

### L4.2 — $\ell_h(C_g)\le\int_{S_gM}|v|_h\,dL_g$; conformal case (4.8)
- **Evidence.** Linked endpoints force at least one intersection of a $g$-line with an $h$-line; tangential intersections are $C_h$-null for a fixed $g$-line; Crofton for $h$ along an arbitrary curve counts all crossings with total $\tfrac2\pi\operatorname{length}_h$; integrate against $C_g$ over a fundamental domain. $|v|_{e^{2f}g}=e^f$ on $S_gM$.
- **Status.** `VERIFIED`.

### P4.3 — sharp angular inequality and equality case (critical)
- **Statement.** $g$ without conjugate points, $\nu$ finite, invariant, flip-symmetric, $\pi_*\nu=dA_g$ ⇒ $i(C_g(\nu),C_g(\nu))\le\int_M\iint|\sin(\theta-\phi)|d\nu_xd\nu_x\,dA\le\tfrac2\pi A_g$; and $C_g(\nu)=C_g$ ⇒ $\nu=L_g$.
- **Reconstruction.**
  1. $s<\operatorname{inj}/3$: two length-$s$ segments crossing twice bound a loop of length $<2\operatorname{inj}$, hence contractible, hence two geodesics between two points of $\tilde M$ — impossible.
  2. (4.10): $\tilde\nu=\tau\otimes dt$ on oriented lines, $\tau$ flip-invariant, $C(\nu)=\tau+R_*\tau$, so $\tau=\tfrac12C$ on each orientation. For an ordered pair of crossing unoriented lines, each of the 4 orientation choices contributes $\tfrac12\cdot\tfrac12\cdot s\cdot s$; hence $P_s=s^2\,(C\otimes C)(\text{crossing ordered pairs})/\pi_1=s^2\,i(C,C)$. Crossing ⇔ linked endpoints (C4.1a), so the count on actual lines equals the count on endpoint pairs even with strips. Uniqueness of the lifted crossing follows from step 1.
  3. Mollified count: at an interior transverse crossing the map $(t,a)\mapsto$ displacement has Jacobian $|\sin\alpha|$, so $I_\varepsilon\to1$ there; elsewhere $I_\varepsilon\ge0$. Fatou + invariance of $\nu$ under $\varphi_t$ in each factor give (4.11).
  4. Limit: in local frames, $\iint|\sin(\theta-\phi+O(\varepsilon))|d\nu_xd\nu_y=\tfrac2\pi-\tfrac4\pi\sum_n\frac{\operatorname{Re}(a_{2n}(x)\overline{a_{2n}(y)})}{4n^2-1}+O(\varepsilon)$; Lebesgue differentiation and $|a_k|\le1$ with $\sum(4n^2-1)^{-1}<\infty$ give the limit $\int_M[\tfrac2\pi-\tfrac4\pi\sum_n\frac{|a_{2n}|^2}{4n^2-1}]dA$. The $O(\varepsilon)$ error is controlled because $\iint K_\varepsilon\,d\nu\,d\nu=\iint K_\varepsilon\,dA\,dA$ is bounded.
  5. (4.12), (4.13) confirmed (numerically too, including atomic $\nu_x$).
  6. Equality: $C(\nu)=C_g$ ⇒ $i(C(\nu),C(\nu))=\tfrac2\pi A_g$ ⇒ $a_{2n}=0$ a.e. for $n\ge1$; odd coefficients vanish by flip-symmetry; so $\nu_x=d\theta/2\pi$ a.e.
- **Direction check.** For smooth $\nu$ the first inequality is an equality; the right-hand side is weakly upper semicontinuous in $\nu$ (the $L^2$ norms of $a_{2n}$ are weakly lower semicontinuous) while the left-hand side is continuous in the current — consistent with "$\le$".
- **Status.** `VERIFIED` (the only external input is that $i$ on currents is the mass of linked pairs modulo the group — definition — and classical geometry C4.1a).

---

## Section 5 — the interior of the no-conjugate-point set

### L5.1 — closed geodesics minimize in their free homotopy class
- **Evidence.** $nT=d(x,\delta^nx)\le2d(x,y)+nB$; divide by $n$. Valid for orientation-reversing $\delta$ and for iterates.
- **Status.** `VERIFIED`.

### L5.2 — for $g\in\mathcal O$: uniqueness of the closed geodesic in each class; nondegeneracy of all closed geodesics and iterates
- **Evidence (uniqueness).** Two representatives with different traces have equal length (L5.1); pick a point of one trace off the other, shrink the metric conformally there by $e^{-2\varepsilon f}$, staying in the open set $\mathcal O$: the untouched curve is still a closed geodesic of unchanged length but no longer minimizing. Same trace + same class ⇒ same parametrized curve up to shift (a deck transformation cannot conjugate a hyperbolic element to its inverse, since it would fix a point of the axis).
- **Evidence (nondegeneracy).** $f=-r^2\chi(s)/2$ in Fermi coordinates on an embedded arc: $f=df=0$ on the trace (curve stays geodesic, same arclength and normal parallel transport), $\Delta_gf=-\chi$ on the arc, $K_{e^{2\varepsilon f}g}=K_g+\varepsilon\chi$ there. A nonzero periodic normal Jacobi field $J$ has $I_g(J,J)=0$ (boundary terms cancel also in the anti-periodic, one-sided case), so $I_{g_\varepsilon}(J,J)=-\varepsilon\int\chi|J|^2<0$, contradicting minimality (L5.1) for $g_\varepsilon\in\mathcal O$.
- **Status.** `VERIFIED`.

### C5a — smooth continuation and first variation (5.3)
- **Evidence.** Nondegeneracy + uniqueness; $\partial_{t_i}\ell_{g_t}(c)=\int_{\gamma_c(g_t)}f_i\,ds_{g_t}$ by the envelope formula for $g_t=e^{2\sum t_if_i}g$.
- **Status.** `VERIFIED`.

### P5.3 — conformal selection (critical)
- **Statement.** For $g\in\mathcal O$ there are $h_j\in\mathcal O$, $h_j\to g$ in $C^\infty$, and closed $h_j$-geodesics $\gamma_j$ with $\eta_{\gamma_j}\rightharpoonup m_g$.
- **Dep.** C4a, C4.1c, L4.1, L4.2, P4.3, L5.1, L5.2, C5a, C2.1b.
- **Reconstruction.** $\alpha_n=w_nc_n\to C_g$; $F_n(h)=w_n\ell_h(c_n)=\tfrac\pi2i(\alpha_n,C_h)\to\ell_h(C_g)$ pointwise; equi-Lipschitz in $\log$ on the parameter ball by L5.1 and pointwise comparison of conformal metrics ⇒ uniform convergence. $Q(t)=\ell_{g_t}(C_g)-S(t)-|t|^2\le-|t|^2$ by L4.2 and $Q(0)=A_g-A_g=0$; maximizers $t_n$ of $Q_n$ tend to $0$ and are interior; first-order condition + (5.3) give $\int f_i\,d(\pi_*\nu_n)=\int f_ie^{\sum(t_n)_jf_j}dA_g+2(t_n)_i$. Diagonal choice over a countable dense family (constant function first) gives $h_m\to g$, $\pi_*\nu_m\rightharpoonup dA_g$, masses $\to A_g$, and $C_{h_m}(\nu_m)=\alpha_{n(m)}\to C_g$. A weak limit $\nu$ is $g$-invariant, flip-symmetric, projects to $dA_g$, and $C_g(\nu)=C_g$ by L4.1; P4.3 gives $\nu=L_g$. Normalizing removes the weights.
- **Status.** `VERIFIED`.

### T1.3-proof
- **Evidence.** $E_k$ open in $\mathcal O$ (nondegenerate continuation, continuity of $h\mapsto m_h$), dense (P5.3); $\bigcap E_k$ residual; distinctness because $m_g$ is not a periodic-orbit measure; passing to primitive geodesics does not change $\eta$.
- **Status.** `VERIFIED`.

---

## Section 6 — assembly

### C6a — Hopf's theorem; $\mathcal N=\varnothing$ for $\chi>0$; $\mathcal N=\{\text{flat}\}$, $\mathcal O=\varnothing$ for $\chi=0$
- **Evidence.** Statement ($\int K\,dA\le0$ without conjugate points, equality only if flat; no orientability needed) read in an exposition with proof (Howard's note on Hopf–Green); mechanism: integrate the Riccati equation $u'+u^2+K=0$ of the limiting solution over $SM$. The deductions ($\mathcal N=\varnothing$ for $\chi>0$; $\mathcal N$ = flat metrics and $\mathcal O=\varnothing$ for $\chi=0$, since $K_{e^{2u}g}=-e^{-2u}\Delta u\not\equiv0$ for nonconstant $u$ on a flat surface) are correct.
- **Status.** `NOT CHECKED` (original paper [9] not opened; the statement itself is confirmed as above).

### C6b — Baire bookkeeping and passage from individual to cumulative convergence
- **Evidence.** On $\mathcal C$: residual set of T1.2 ∩ Li–Staffa residual set. On $\mathcal O$: T1.3; individual convergence + lengths bounded below ⇒ cumulative convergence (weighted Cesàro). A set meagre in an open subspace is meagre; $\partial\mathcal N$ is nowhere dense; complements of meagre sets in the Baire space $\mathrm{Met}^\infty(M)$ contain dense $G_\delta$'s. Full support of $\Lambda_g$ ⇒ density of tangent lines. All six topological types ($S^2$, $\mathbb{RP}^2$, $T^2$, Klein bottle, $\chi<0$ orientable/nonorientable) are covered.
- **Status.** `VERIFIED` (as a deduction from T1.2, T1.3, [11], C6a).

### C6.1 — Corollary 6.1 ($S^2$, $\mathbb{RP}^2$, every metric)
- **Evidence.** $u=\mu-m_g$ has $u_0=0$, $u_{\pm1}=0$, $Xu=0$; $\eta_-$ is injective on $\Omega_k$, $k\ge1$, in genus $0$ (no holomorphic $k$-differentials), likewise $\eta_+$ on $\Omega_{-k}$; induction on the mode equations gives $u=0$. Source [2, Lemma 5.2] confirmed, including the remark that positive curvature is not used. $\mathbb{RP}^2$ by equal-weight lift. Cross-check: on the round sphere this is injectivity of the Funk transform on even functions; on a sphere of revolution the Abel equation $\tfrac2\pi\int_0^r\rho(c)(r^2-c^2)^{-1/2}dc=1$ on $(0,r_{\max}]$ has the unique solution $\rho\equiv1$.
- **Status.** `VERIFIED`.

### R6.2 — Remark 6.2 (flat torus)
- **Status.** `VERIFIED` (trivial).

---

## Counterexample tests carried out (Phase III)

| Test | Target | Outcome |
|---|---|---|
| Round $S^2$ | C6.1, L3.1, L3.3 | Consistent: uniqueness = Funk injectivity; fibrewise holomorphic invariant distributions are constants. |
| Sphere of revolution | C6.1 | Consistent: Abel equation from $0$ has a unique solution. |
| Flat torus | T1.2 (outside $\mathcal C$), P4.3 | Non-uniqueness (as in R6.2); equality in the first inequality of (4.9) for $\nu=dA\otimes$ (finite combination of antipodal pairs of directions). |
| **Torus of revolution** (in $\mathcal C$, analytic) | L3.1, C2.2b, L3.3, P3.4, T1.2 | $\mathcal P_g$ is infinite-dimensional: $\rho=1+\varepsilon\sigma(I)$, $\sigma$ free on $|I|\le r_{\min}/2$ with one linear constraint, then determined on $[r_{\min},r_{\max}]$ by an Abel equation (bounded, analytic in the interior). Non-conjugate directions are exactly $|I|\le r_{\min}$ (the Killing Jacobi field $-r\sin\alpha$ has no zeros), conjugate directions are $|I|>r_{\min}$. So: (i) T1.2 cannot hold for all $g\in\mathcal C$ — only generically, as claimed; (ii) densities are free on the non-conjugate set and forced analytic on the conjugate set — as C2.2b/L3.3 predict; (iii) no density can vanish on part of the conjugate set — as L3.1 predicts; (iv) the flow is integrable, so P3.4 does not apply. Numerical confirmation: fibre means of the constructed $\sigma$ vanish to $10^{-6}$. **No contradiction with any claim.** |
| Torus of revolution, closed form (blind review A; re-derived by me) | L3.1, T1.2 | $\rho_a(I)=\frac{\lvert I\rvert}{\sqrt{I^2-a^2}}\mathbf 1_{\lvert I\rvert>a}$, $0<a\le r_{\min}$, has fibre mean $\tfrac2\pi\int_a^r\frac{c\,dc}{\sqrt{(c^2-a^2)(r^2-c^2)}}=1$, so $\rho_am_g\in\mathcal P_g\setminus\{m_g\}$. Admissibility $a\le r_{\min}$ is exactly "support contains all conjugate directions": L3.1 is sharp. |
| Liouville tori (blind review A; not re-derived by me) | T1.2 | Reported: explicit non-Liouville elements of $\mathcal P_g$ for analytic metrics in $\mathcal C$. |
| Drop flip-invariance (blind review A; checked) | T1.2, L3.1 | With $A$ a KAM invariant set around an oriented elliptic twist closed geodesic, $A\cap RA=\varnothing$: $(1+\mathbf 1_A-\mathbf 1_{RA})m_g$ is invariant with normalized-area projection and is not $m_g$. Uniqueness without the flip hypothesis fails on a nonempty open subset of $\mathcal C$. Odd densities $1+\kappa(I)$ on a torus of revolution show L3.1 also fails without it. |
| Drop constancy of the base density (blind review A) | L3.1 | An even $\rho(I)\ge0$ vanishing on part of the conjugate range is invariant with smooth nonconstant projection; its support misses conjugate directions. Hypothesis needed. |
| Hyperbolic surfaces | T1.2-type uniqueness, P4.3 | Consistent with Han's theorem; endpoint map injective, P4.3 equality case trivial. |
| Atomic fibre measures | (4.13) | Identity holds (numerical check). |
| Inverse-hyperbolic orbit; one-sided geodesics; iterates | P3.4, L5.2, C4b | Arguments go through (see entries). |

Numerical experiments were sanity checks only; none is used as a proof.

---

## Second pass

Two independent reviewers, given only the manuscript and the review rules (not the first-pass verdicts), re-audited §2–3 + Cor. 6.1 (reviewer A) and §4–6 (reviewer B). Agreement between AI reviewers is not mathematical evidence; it shows only that three independent reconstructions found no error.

| Claim | First pass | Blind review | Final |
|---|---|---|---|
| C2.1a–d, C2.2a–d | VERIFIED | A: VERIFIED | VERIFIED |
| L3.1, C3.2 | VERIFIED | A: VERIFIED | VERIFIED |
| L3.3 | VERIFIED | A: VERIFIED (two proofs: Hörmander's definition; FBI transform) | VERIFIED |
| P3.4 | VERIFIED | A: VERIFIED (+ elementary route for the last step) | VERIFIED |
| P3.5 | GAP (G1) | A: same GAP, same location; scope narrowed to the hyperbolic branch | GAP (G1) |
| T1.2 | not yet established | A: not yet established in the strict sense; not false; no internal gap | GAP (G1) |
| C6.1 | VERIFIED | A and B: VERIFIED (self-contained) | VERIFIED |
| C4a | NOT CHECKED ([3] unopened) | B: statements found as Props 4.4/4.5 of Bonahon 1986 | VERIFIED (facts); locator unconfirmed |
| C4b, C4.1a–c, L4.1, L4.2 | VERIFIED | B: VERIFIED | VERIFIED |
| P4.3 | VERIFIED | B: VERIFIED (Monte Carlo and flat-torus tests of (4.9), no violation) | VERIFIED |
| L5.1, L5.2, C5a | VERIFIED | B: VERIFIED | VERIFIED |
| P5.3, T1.3 | NOT CHECKED (because of C4a) | B: VERIFIED | VERIFIED ($\chi<0$) |
| C6b | VERIFIED | B: VERIFIED | VERIFIED |

Disagreements and additions are itemised in AUDIT.md §8.3. None concerns whether a mathematical assertion holds.
