---
id: GE-S6-spec
kind: step
status: accepted
source: "paper/sections/06-conclusion.tex:79-98"
package: special
statement_inputs: [GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D4-chi]
proof_inputs: [GE-S2-liouville, GE-S6-convex, GE-X-GR-spec, GE-X-GR-strip, GE-S4-hyp]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.quotientSpecification
lean_module: GrassmannianYangyang.Frozen.Paper.QuotientSpecification
lean_fingerprint: n1:00000000fd222cca
provider_target: GrassmannianYangyang.Provider.quotientSpecification
provider_module: GrassmannianYangyang.Provider.Paper.QuotientSpecification
layer: paper
---

# GE-S6-spec: Periodic specification approximates the quotient law

## Statement

For finitely many tests approximate the mean of time averages by equal weights with repetitions and at least three blocks. Periodic specification gives error bounded by the modulus at δ plus O((T+δ)/L) times the test norm independently of block count.

For every finite family of continuous real quotient tests and ε>0 there exists a single periodic probability whose integrals differ from those of q∗m_g by less than ε simultaneously.

## Conventions

Use the same phase and period P>0 for all tests. The quotient integral of f against a periodic law is P⁻¹∫₀ᴾ f(ψ_t x) dt for ψ_P x=x. The target integral is ∫ f(q(v)) dm_g(v). A multiple of the least period gives exactly the same average by partitioning the interval into repeated periods. No reversal average enters this comparison (paper/sections/06-conclusion.tex:79–106).

Use the specified GR quotient for periodic specification directly by GR Corollary 6.4, with the shifts of §6.1 p. 27, as in paper/sections/06-conclusion.tex:79–98. No transfer to an arbitrary expansive system is needed.

GR arXiv 1703.07455v2, SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`. Use the final prefix of §6.1 p. 27 with n=k−1, tⱼ=j(L+T), k≥3. Project adaptation. Given the source transition time T₀>0, take T>max(T₀,δ). For spacing L+T the source traces through time L+T−T₀ in each block. Restrict to [0,L] without changing the shifts or period bound.

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Check the exact stable relation for the given quotient. Apply periodic specification to an equal-weight list, controlling the end of the last traced interval separately from the period (paper/sections/06-conclusion.tex:62–71, 79–98).

### Step 1: Set up the lifted metric and forward levels

Justification: Give the open disk the smooth structure and metric pulled back by the covering charts of $p$. No smoothness of $p$ in the original Euclidean coordinates is assumed. This is the simply connected universal cover. Its length distance is the displayed $d$ on disk points, because piecewise smoothness of order one can be checked after projection and lengths agree. Paths on the compact interval extend constantly outside it. Lifts are complete unit geodesics by local isometry and unique path lifting. Completeness follows by lifting complete base geodesics.

In polar coordinates about any point the metric is $dr^2+A(r,θ)^2dθ^2$ by the Gauss lemma, with $A$ the normal Jacobi scalar of initial data $(0,1)$. The no-focal hypothesis gives $A>0$ and $A'>0$ for $r>0$, so the exponential has no singularity. Its pullback metric on the tangent plane is complete since length bounds radial change and closed bounded radial disks are compact. Thus the exponential is a covering (lift short radial paths in a normal ball by completeness to produce inverse sheets), hence a diffeomorphism by simple connectivity. In particular every lifted line minimizes, and distance from a point is convex on geodesics by the polar tangential Hessian $A'/A$ and the absolute-value formula through the center.

For a lifted line $c$ set $B_c(x)=\lim_{T→∞}(d(x,c(T))-T)$, a finite decreasing limit by the triangle inequality and $d(c(0),c(T))=T$. It is 1-Lipschitz and $B_c(c(u))=-u$. The source stable condition is $B_c(b(u))=-u$ for every real $u$.

### Step 2: Show that a stable lift stays forward bounded

Justification: Suppose $b$ satisfies this condition. The convex functions $u↦d(b(u),c(T))-T$ converge pointwise to $-u$. Their derivatives at zero converge to $-1$ by squeezing between the two secant slopes on $[-1,0]$ and $[0,1]$. First variation gives convergence of the initial direction from $b(0)$ toward $c(T)$ to $b'(0)$. Thus for fixed $s≥0$ the points at length $s$ along those segments converge to $b(s)$.

Moving every point toward $c(T)$ by distance $s$, stopping at the center, is 1-Lipschitz. In the polar metric the radial coordinate is truncated by $r↦\max(r-s,0)$ and the angular length coefficient decreases, so path lengths cannot increase. Apply this to $b(0),c(0)$ and pass to the limit to get $d(b(s),c(s))≤d(b(0),c(0))$.

For any two forward bounded-distance rays their forward levels differ by a constant. Here are details for this implication. At a fixed polar center $x$, the minimum over directions of $A(r,θ)$ tends to infinity. Indeed along any ray take the Jacobi scalar $J$ vanishing at time $-1$ with derivative one there. It stays positive for $r≥0$, and the constant Wronskian gives $(J/A)'=-J(0)/A^2$ for $r>0$. Bounded $A$ would force $J/A$ negative. Monotonicity and compactness of the direction circle make growth uniform for this center. Join the time-$T$ points of the two rays by a segment of uniformly bounded length. Its minimum radius from $x$ tends to infinity, so the polar angular variation tends to zero by the length bound divided by that minimum angular coefficient. First variation now shows that the gradients at $x$ of the two distance functions differ by a vector tending to zero. Integrate the difference along any fixed compact connecting path, using the bound twice the speed and dominated convergence. The limiting difference is independent of $x$. In particular a stable $b$ has $B_b=B_c$ by evaluation at $b(0)$.

### Step 3: Exclude a second stable lift and identify the two relations

Justification: If $b$ and $hb$ are stable lifts of the same marked direction relative to $c$, where $h$ is a deck transformation, Step 2 gives $B_b=B_{hb}=B_b∘h^{-1}$. Also $d(b(t),hb(t))$ is bounded for $t≥0$. Use [GE-S4-hyp](GE-S4-hyp.md) at a base point, identifying the two universal covers by the based covering equivalence. The auxiliary hyperbolic distance and $d$ are uniformly comparable by compactness of the base applied to the two tangent norms and then to lengths. Deck maps are isometries for both.

If $h$ is nonidentity, its hyperbolic action translates along an axis. Indeed it preserves the pulled-back orientation, and displacements have a uniform positive lower bound for all nonidentity deck maps by lifting a finite evenly covered cover with positive Lebesgue number. In the upper half-plane the orientation-preserving isometries are real fractional linear maps (translations, positive dilations and the stabilizer rotations realize every oriented frame, which determines an isometry by geodesics). A map with an interior fixed point is excluded by freeness, and one double boundary fixed point gives a translation after conjugating that point to infinity, with arbitrarily small displacement high in the half-plane. The remaining case is $z↦λz$ with $λ>1$ after ordering the two fixed points. The displacement formula $\cosh d_{\rm hyp}(z,λz)=1+(λ-1)^2|z|^2/(2λ(\Im z)^2)$ bounds $|\Re z|/\Im z$ on $b([0,∞))$. Powers of $h$ therefore move every such point into one compact set by scaling the height into $[1,λ]$. This contradicts invariance of the continuous $B_b$ with values $-t$ there. Thus $h=1$.

A source-related pair gives the project condition by using its stable witnesses at $u=0$ and their bounded distance. Conversely take project witnesses $c,b$. Apply [GE-X-GR-strip](GE-X-GR-strip.md) at $c$ with the given covering, Euler, orientation and no-focal data. Both $c$ and $b$ belong to its sectionLines. Its distance formula gives $d(b(u),c(T))=\sqrt{a^2+(T-u)^2}$ for a fixed transverse separation $a$, hence the full stable condition. For any other stable pair, move its first lift to $c$ by a common deck transformation, preserving the equations. The second lift must then be $b$ by the uniqueness just proved, so the required synchronous bound holds for every stable pair.

### Step 4: Check the quotient and fix the approximation parameters

Justification: The shared theorem `GrassmannianYangyang.Library.Dynamics.grRelated_iff_related` establishes the equivalence in Steps 1–3 using [GE-X-GR-strip](GE-X-GR-strip.md) and [GE-S4-hyp](GE-S4-hyp.md). Composing the given fibre equivalence for $q$ with this equivalence identifies its fibres with those of the canonical GR projection $χ$. The continuous surjections $χ$ and $q$ then induce a continuous bijection from the canonical compact quotient to the Hausdorff space $X$, hence a homeomorphism. The two flow identities make it a time-preserving conjugacy. [GR, Theorem A and §4](https://arxiv.org/pdf/1703.07455v2#page=3)

The surface is closed, connected, smooth and orientable. Negative Euler characteristic gives genus at least two, and the given normal Jacobi condition gives absence of focal points, so the source construction applies. The hypotheses of Corollary 6.4 are supplied as follows. Compact metrizability and continuity of $ψ$ are given for $X$ and also hold on the canonical quotient by Theorem A. Theorem 5.1(i), (iv) and (vii) supply expansivity, the cited local product structure and topological mixing on the canonical quotient. Proposition 4.8 constructs local flow boxes on the lifted quotient in which small time translates change the time coordinate. Theorem 4.3 and Remark 4.9 give a covering onto the canonical quotient that intertwines the flows. Restricting a box to a sheet where this covering is injective shows that sufficiently small nonzero time translates move each point of the canonical quotient, so it has no stationary points. The conjugacy transports these properties to $X$, with metric tolerances transferred by uniform continuity on the two compact spaces. [GR, Theorem A](https://arxiv.org/pdf/1703.07455v2#page=3), [Theorem 4.3](https://arxiv.org/pdf/1703.07455v2#page=11), [Proposition 4.8 and Remark 4.9](https://arxiv.org/pdf/1703.07455v2#page=18), [Theorem 5.1](https://arxiv.org/pdf/1703.07455v2#page=19), [Corollary 6.4](https://arxiv.org/pdf/1703.07455v2#page=28)

Give $X$ its Borel structure and set $ν=q_*m_g$. The flow invariance field of [GE-S2-liouville](GE-S2-liouville.md) and $qΦ_t=ψ_tq$ give $(ψ_t)_*ν=ν$ by composition of continuous pushforwards. Write $A_i=∫ f_i\,dν=∫ f_i(qz)\,dm_g(z)$ and $B=1+∑_i‖f_i‖_∞$. For the requested $ε>0$ choose $δ>0$ so that distance below $δ$ makes every test vary by less than $ε/3$, by uniform continuity and finiteness. For the empty list any positive $δ$ works.

Apply [GE-X-GR-spec](GE-X-GR-spec.md), already specialized to the geometric quotient, directly to the given $ψ,q$ with the covering and surface data, surjectivity, the time identity and the fibre equivalence from the shared theorem. At tolerance $δ$ get transition time $T_0$. Choose $T>\max(T_0,δ)$ and then $L>0$ with $4B(T+δ)/L<ε/3$. These choices precede the number of blocks.

### Step 5: Obtain a single period for all the tests

Justification: Apply [GE-S6-convex](GE-S6-convex.md) to $ν$, its invariance, the list, length $L$ and tolerance $ε/3$. This gives $k≥3$ and points $x_0,…,x_{k-1}$ whose block integrals, summed and divided by $kL$, approximate each $A_i$ within $ε/3$. Extend the list by $x_0$ and put $t_j=j(L+T)$. The increments exceed $T_0$. Use the specification conclusion with $n=k-1≥2$ and take the final prefix at that index. It gives $r_0=0$, consecutive differences of absolute value below $δ$, and one point $y$ with $ψ_τ y=y$, $τ>0$ and $|τ-k(L+T)|≤kδ$.

Put $s_j=t_j+r_j$. The source interval ends at $t_{j+1}-T_0≥t_j+L$. Substituting $u=t_j+t$ therefore gives $d_X(ψ_{s_j+t}y,ψ_t x_j)<δ$ throughout $0≤t≤L$, for every $j<k$. The shift is applied only to the tracing orbit.

### Step 6: Estimate gaps, endpoint and normalization

Justification: Fix any test $f_i$. Replacing its block integrals by integrals on the tracing intervals $[s_j,s_j+L]$ costs at most $kLε/3$. These intervals start at zero for $j=0$ and are disjoint since the gaps lie between $T-δ$ and $T+δ$. Writing $E=s_{k-1}+L$, the omitted internal gaps have total length at most $(k-1)(T+δ)$. Also
$$
 |E-τ|≤T+|r_{k-1}|+kδ≤T+(2k-1)δ.
$$
Thus replacing the sum of traced integrals by the integral $I$ over $[0,τ]$ costs at most $3kB(T+δ)$, even if $E>τ$, by the uniform bound on the entire real orbit. Finally $|I|≤Bτ$ and $|τ-kL|≤k(T+δ)$ give
$$
 |I/τ-I/(kL)|≤B(T+δ)/L.
$$
This uses the full-period normalization of GrassmannianEquidistribution.integral_orbitProbability directly on the quotient flow. Adding the block approximation and tracing errors yields at most $2ε/3+4B(T+δ)/L<ε$. The same $y,τ$ work simultaneously, as required.

## Lean correspondence

`GrassmannianYangyang.Provider.quotientSpecification` composes the given fibre identity with `GrassmannianYangyang.Library.Dynamics.grRelated_iff_related` and applies `GrassmannianYangyang.externalGRSpec` to $q$ and $ψ$. It uses `GrassmannianYangyang.liouvilleMemAdmissible` for invariance of the pushed-forward law and `GrassmannianYangyang.orbitBlocks` for equal-weight block averages. Its schedule and integral estimates control the consecutive gaps, the final endpoint, and the change from block length to period normalization. The map integral identity then expresses the target average against the original Liouville law.

## Open issues

The specification input is the frozen literature stub [GE-X-GR-spec](GE-X-GR-spec.md), which supplies Corollary 6.4 for the canonical geometric quotient with the conventions of §6.1. Its cited local product hypothesis is recorded there. Step 4 identifies the given quotient by its fibres and accounts for nonsingularity by the source flow boxes. The equal-block specialization is internal. For every $δ>0$, choose $T>\max(T_0,δ)$ so that for all $L>0$ and $k≥3$ prescribed points $x_j$ there are $y$, $τ>0$ and shifts with $r_0=0$, $|r_{j+1}-r_j|<δ$, $ψ_τy=y$, $|τ-k(L+T)|≤kδ$ and $d_X(ψ_{j(L+T)+r_j+t}y,ψ_t x_j)<δ$ for $0≤j<k$ and $0≤t≤L$.

## Review log
- 2026-12-14 | reviewer: ctx_3995c7dc4255 | scope: statement | verdict: pass | campaign/reviews/special-fibres-statement-v1.md
- 2026-12-14 | reviewer: ctx_fcf997937050 | scope: expansion | verdict: pass | campaign/reviews/lead-3-quotient-spec-expansion-v2.md
- 2026-12-14 | reviewer: ctx_a95d46fc5ff9 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-quotient-spec-acceptance.md
