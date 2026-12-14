---
id: GE-T2.14
kind: theorem
status: formalized
source: "§2 thm:homoclinic (overleaf/sections/02-preliminaries.tex:350) · overleaf/sections/02-preliminaries.tex:349-354 · paper/sections/02-preliminaries.tex:161-166"
package: dynamics
statement_inputs: [GE-D2-KS, GE-D1-orbit, GE-D1-metric, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-X-contrerasOliveira]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.homoclinicPoint
lean_module: GrassmannianYangyang.Frozen.Paper.HomoclinicPoint
lean_fingerprint: n1:000000007f6cac65
provider_target: GrassmannianYangyang.Provider.homoclinicPoint
provider_module: GrassmannianYangyang.Provider.Paper.HomoclinicPoint
layer: paper
---

# GE-T2.14: Theorem 2.14 · Homoclinic point

## Statement

For a smooth Kupka--Smale metric on a closed oriented surface,
every hyperbolic periodic orbit $\Gamma$ has a homoclinic point
outside $\Gamma$.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-KS](GE-D2-KS.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Construct a smooth transverse flow box around the marked hyperbolic periodic orbit $\gamma$ on the closed oriented surface $(M,g)$ using an oriented angular frame, extract a nontrivial off-orbit point with exponentially decaying forward or backward Poincaré returns, convert that orbit into a point of the punctured weak stable or unstable set $W^{\mathrm{s}/\mathrm{u}}(\gamma)\setminus\Gamma$, invoke Contreras–Oliveira Theorem A ([GE-X-contrerasOliveira](GE-X-contrerasOliveira.md)) to obtain a strong homoclinic point $q \in (W^{\mathrm{s}}(\gamma) \cap W^{\mathrm{u}}(\gamma)) \setminus \Gamma$, and convert strong asymptotic phase convergence in both time directions into weak approach to the closed orbit $\Gamma$.

### Step 1: Smooth surface flow box and local return diffeomorphism

Construct a smooth flow box $e_0$ centered at $\gamma.\mathrm{point}$ for the geodesic flow $\Phi$ on the unit tangent bundle $S^1 M$ such that $e_0$ is a `ReturnChart` at period $T = \gamma.\mathrm{period}$, the forward and backward Poincaré maps $F = e_0.\mathrm{poincare}(T)$ and $F^{-1} = e_0.\mathrm{poincare}(-T)$ and return times $e_0.\mathrm{returnTime}(\pm T)$ are $C^\infty$ at $0 \in \mathbb{R}^2$, and $F \circ F^{-1} = \mathrm{id}$ on a neighborhood of $0$.

Justification: On the closed oriented surface $(M,g)$ (`finrank ℝ B = 2`), an oriented smooth angular frame around $\gamma.\mathrm{point}$ provides a smooth chart whose coordinate vector field $\partial_1$ is the geodesic spray; the inverse function theorem produces the smooth flow box $e_0$ and smooth return maps (`SurfaceFlowBox.exists_oriented_surface_flowBox`), and the flow-slice identity gives the local inverse relation $F(F^{-1}(y)) = y$ near $0$ (`Provider.poincare_comp_neg`).

### Step 2: Exponentially contracted orbit in a hyperbolic branch

Using hyperbolicity of $\gamma$ (`g.HyperbolicReturn γ.point γ.period`), every complex multiplier $z$ of $DF(0)$ satisfies $|z| \neq 1$. Conclude that either $F$ or $F^{-1}$ admits a contraction rate $\theta \in [0,1)$ such that for every $\varepsilon > 0$ there is a nonzero $y \in \mathbb{R}^2$ with $\|F^{[n]}(y)\| \le \varepsilon \theta^n$ (respectively $\|(F^{-1})^{[n]}(y)\| \le \varepsilon \theta^n$) for all $n \in \mathbb{N}$.

Justification: By the planar spectral trichotomy for the invertible $2\times 2$ linear map $DF(0)$, either both multipliers lie inside the unit disk (so some power of $DF(0)$ has operator norm $< 1$ and $F$ contracts a neighborhood of $0$ exponentially), or both lie outside the unit disk (so $F^{-1}$ contracts a neighborhood of $0$ exponentially), or $DF(0)$ is a real saddle with eigenvalues $|a| < 1 < |b|$ (so the local stable manifold graph theorem produces a nontrivial $C^1$ curve of points contracting exponentially under $F$); formalized in `HyperbolicBranch.exists_hyperbolic_contracted_point`.

### Step 3: Nontrivial point in the punctured weak stable or unstable set

Lift the exponentially contracted transverse orbit to a point $x \in S^1 M \setminus \Phi.\mathrm{orbit}(\gamma.\mathrm{point})$ satisfying the strong asymptotic phase condition either as $t \to +\infty$ (when $F$ contracts) or as $t \to -\infty$ (when $F^{-1}$ contracts, applied to the reversed flow $\Phi^{\mathrm{rev}}$ and time-reversed flow box `reverseFlowCoordinates e₀`).

Justification: For a nonzero slice point $y$ sufficiently close to $0$ whose returns decay as $O(\theta^n)$, the return times satisfy $\tau(F^{[n]}(y)) - T = O(\theta^n)$ by differentiability of $\tau$ at $0$, so the cumulative phase error converges to a finite limit $s_{\lim}$; the tube lemma on compact intervals $[0, 2T]$ then gives strong asymptotic phase convergence with shift $-s_{\lim}$, while $y \neq 0$ near $0$ ensures $e_0.\mathrm{slice}(y) \notin \Phi.\mathrm{orbit}(\gamma.\mathrm{point})$ (`HyperbolicBranch.exists_weak_forward_of_exp_contracted`).

### Step 4: Homoclinic point via Contreras–Oliveira and weak approach

Apply [GE-X-contrerasOliveira](GE-X-contrerasOliveira.md) (`externalHomoclinics`, equipping $M$ locally with its Borel measurable space) to the punctured branch point $x \in W(l) \setminus \Phi.\mathrm{orbit}(\gamma.\mathrm{point})$ ($l \in \{\mathrm{atTop}, \mathrm{atBot}\}$) to obtain $q \in (W(\mathrm{atTop}) \cap W(\mathrm{atBot})) \setminus \Phi.\mathrm{orbit}(\gamma.\mathrm{point})$, and deduce `Approaches (geodesicFlow g) γ.point q atTop` and `Approaches (geodesicFlow g) γ.point q atBot`.

Justification: For any open neighborhood $W \supseteq \Gamma$, compactness of the periodic orbit $\Gamma$ in the Hausdorff space $S^1 M$ implies $\Gamma$ is closed, so $U = (W \times S^1 M) \cup (S^1 M \times \Gamma^{\mathrm{c}})$ is an open neighborhood of the diagonal; since $\Phi(t+s,\gamma.\mathrm{point}) \in \Gamma$, membership $(\Phi(t,q), \Phi(t+s,\gamma.\mathrm{point})) \in U$ forces $\Phi(t,q) \in W$ (`Provider.approaches_of_weak_phase`).

## Lean correspondence

Frozen statement `GrassmannianYangyang.homoclinicPoint` in `GrassmannianYangyang.Frozen.Paper.HomoclinicPoint` (with `[Fact (finrank ℝ B = 2)]` per GE-D2-return advisory A1 and `MarkedOrbit` per advisory A2), proved natively by `GrassmannianYangyang.Provider.homoclinicPoint` in `GrassmannianYangyang.Provider.Paper.HomoclinicPoint` using `GrassmannianYangyang.Library.Dynamics.SurfaceFlowBox` and `GrassmannianYangyang.Library.Dynamics.HyperbolicBranch`, conditional only on the frozen external stub `GE-X-contrerasOliveira` (`GrassmannianYangyang.externalHomoclinics`).

## Open issues

- [note] The registered strong-phase assertion implies the stated weak homoclinic existence. Transversality follows separately from the diagonal condition.

## Review log
- 2026-12-13 | reviewer: ctx_07e88afaa711 | scope: statement | verdict: pass | campaign/reviews/dynamics-wave3-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
