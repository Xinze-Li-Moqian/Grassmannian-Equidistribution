---
id: GE-S6-spec
kind: step
status: statement-frozen
source: "paper/sections/06-conclusion.tex:79-98"
package: special
statement_inputs: [GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D4-chi]
proof_inputs: [GE-S6-quotient, GE-S6-lift, GE-S2-liouville, GE-S6-convex, GE-X-GR-spec, GE-X-GR-strip, GE-S4-hyp]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.quotientSpecification
lean_module: GrassmannianYangyang.Frozen.Paper.QuotientSpecification
lean_fingerprint: n1:00000000fd222cca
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

Outline. Let E be the last shadow endpoint and τ the supplied period. Since r₀=0 and |rⱼ₊₁−rⱼ|<δ, the k intervals are disjoint with total internal gap ≤(k−1)(T+δ), and |E−τ|≤T+(2k−1)δ. Compare integrals first on [0,E], then on [0,τ], allowing E>τ by periodic extension. Dividing by kL and correcting the normalization costs at most (T+δ)‖f‖∞/L for the latter correction since |τ−kL|≤k(T+δ). The total error relative to the selected block mean is ≤ω_f(δ)+4(T+δ)‖f‖∞/L, independently of k.

Reference argument (paper/sections/06-conclusion.tex:79–98).

~~~tex
By \cite[Section~6.1, Corollary~6.4]{GR} the quotient has periodic
specification. We explain why this gives approximation of the image
of $m_g$ by single periodic probabilities. Fix finitely many
continuous tests, a shadowing tolerance $\delta$ and a corresponding
transition time $T>\delta$. By invariance the desired integrals
are the mean of the vectors of time averages over intervals of
length $L$, with initial point distributed according to the image
of $m_g$. Approximate this mean by an equally weighted average of
$k\ge3$ such vectors, using compactness and rational approximation
of finite convex weights, with repetitions allowed.

Apply specification with $k$ blocks of length $L+T$ starting at zero.
The shadowing intervals have length $L$, successive gaps are
$T\pm\delta$, and the period differs from $k(L+T)$ by at most
$k\delta$. The final endpoint can therefore differ from the period
by at most $T+2k\delta$. For each test, the error in replacing the
finite average by the periodic average is bounded by its modulus of
continuity at $\delta$ plus $O((T+\delta)/L)$ times its uniform
norm, independently of $k$. Taking $\delta$ small and then $L$ large
gives the claimed weak approximation.
~~~

Use [GE-S6-quotient](GE-S6-quotient.md), [GE-S6-lift](GE-S6-lift.md), [GE-S2-liouville](GE-S2-liouville.md), [GE-S6-convex](GE-S6-convex.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:79-98.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

Propose external GE-X-GR-spec for periodic orbit specification as in Cor. 6.4 p. 28 and the definition p. 27, with source transition time T₀>0. Derive the following equal-block project specialization internally. For the GR quotient of GE-S6-quotient, every δ>0 admits T>δ so for all L>0 and k≥3 prescribed points xⱼ there are y, τ>0 and shifts r₀=0 with successive differences below δ in absolute value, ψ_τ y=y, |τ−k(L+T)|≤kδ and d(ψ_{j(L+T)+rⱼ+t}y,ψ_t xⱼ)<δ for 0≤j<k and 0≤t≤L. GE-S6-lift supplies absence of stationary points.

## Review log
- 2026-12-14 | reviewer: ctx_3995c7dc4255 | scope: statement | verdict: pass | campaign/reviews/special-fibres-statement-v1.md
