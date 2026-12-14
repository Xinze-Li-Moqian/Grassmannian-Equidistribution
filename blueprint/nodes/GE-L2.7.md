---
id: GE-L2.7
kind: lemma
status: audited
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:222-237 · paper/sections/03-conjugate-points.tex:22-39"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: [GE-S2-abel, GE-S2-gap]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.abelMeans
lean_module: GrassmannianYangyang.Frozen.Paper.AbelMeans
provider_target: GrassmannianYangyang.Provider.abelMeans
provider_module: GrassmannianYangyang.Provider.Paper.AbelMeans
layer: paper
lean_fingerprint: n1:0000000064574d08
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-L2.7: Lemma 2.7 · Radial Herglotz formula

## Statement

Let $\mu\in\mathcal P_g$ and use the Overleaf §2 convention $u=\mu$ and
$$F=1+2\sum_{k\ge1}u_k.$$
The reference edition calls the positive sum alone $u$ and writes $F=1+2u$.
In a local oriented orthonormal frame, for almost every $y$ and
$0<r<1$ the Abel means of $F$ are
$$
 F_r(y,\theta)
 =1+2\sum_{k\ge1}r^ka_k(y)e^{ik\theta}
 =\int_{S_yM}\frac{1+r e^{i(\theta-\phi)}}{1-r e^{i(\theta-\phi)}}
       \,d\mu_y(\phi).
$$
As $r\uparrow1$, $F_r\to F$ in $\mathcal D'(S_gM)$.
If an open arc $J$ satisfies $\mu_y(J)=0$ for almost every $y$
in a base chart, then on each compact subarc $J'\Subset J$ the
kernel and each of its $\theta$-derivatives converge to their values
at $r=1$ uniformly for $\theta\in J'$ and $\phi\notin J$.

## Conventions

Choose a single probability kernel version and discard one exceptional base set for its normalization, its countably many mode identities and the given gap. No base derivatives are claimed.

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Combine the Abel identity and distributional limit with the independent kernel estimate (overleaf/sections/02-preliminaries.tex:222–237, paper/sections/03-conjugate-points.tex:22–39). Adapt `angular_abel_eq`, `angular_abel_limit`, `Surface.angular_abel_limit` and `Surface.pairing_on_gap` by rewriting their arguments in the project conventions.

### Step 1: Identify the positive modes

Justification: Fix the supplied series witness for F. Apply [GE-S2-abel](GE-S2-abel.md) with that witness, keeping both conclusions. Its first formula holds for every angular probability ν. Outside one null set the chosen conditional probabilities have mass one and satisfy all countably many moment identities. Substitute ν=μ_y there. The term indexed by k≥0 is r^(k+1) exp(i(k+1)θ) a_(k+1)(y), since the moment has negative phase. Thus the formula holds simultaneously for every θ and 0<r<1.

### Step 2: Pass to the distributional limit

Justification: The second conclusion of the same application tests the Liouville density with constant term one and twice the positive radial sum against each smooth f. The limit is exactly F(f) by the specified series convention. This gives weak distributional convergence without taking pointwise boundary values of the conditional series.

### Step 3: Separate the angular variables

Justification: Apply [GE-S2-gap](GE-S2-gap.md) to the given open J, compact K⊆J and arbitrary derivative order n. The estimate is uniform on K×Jᶜ independently of the measure. When μ_y(J)=0 the integral uses just this set of φ, so the same supremum error bounds the integrated error by mass one. Pair the kernel estimate itself with the two Abel conclusions, retaining the full quantification over J,K,n.

## Lean correspondence

Unconditional provider `GrassmannianYangyang.Provider.abelMeans` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AbelMeans.lean`, directly assembling the two accepted project theorems `GrassmannianYangyang.abel` (`GE-S2-abel`, `Frozen/Paper/Abel.lean`) and `GrassmannianYangyang.gap` (`GE-S2-gap`, `Frozen/Paper/Gap.lean`) without importing or wrapping `Paper.Section02.Lemma_2_7.*` (depends only on `[propext, Classical.choice, Quot.sound]`).

- Steps 1–2 (radial Herglotz formula for any angular probability `ν` and distributional Abel limit as `r ↑ 1` against smooth tests): `GrassmannianYangyang.abel g o μ h F hF` (`GE-S2-abel`).
- Step 3 (uniform convergence on `K ×ˢ Jᶜ` of every angular derivative order `n : ℕ`): `GrassmannianYangyang.gap` (`GE-S2-gap`).

Original reference declarations superseded by accepted project providers `GE-S2-abel` and `GE-S2-gap` (not wrapped):
- `GrassmannianEquidistribution.angular_abel_eq` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:67` at `836d63c`.
- `GrassmannianEquidistribution.angular_abel_limit` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:103` at `836d63c`.
- `GrassmannianEquidistribution.Surface.angular_abel_limit` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:68` at `836d63c`.
- `GrassmannianEquidistribution.Surface.pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:99` at `836d63c`.

## Open issues

The reference kernel formula is paper/sections/03-conjugate-points.tex:24–30. The earlier label refers only to the definition of F.

## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
- 2026-12-14 | reviewer: ctx_4cb5ad65324d | scope: acceptance | verdict: pass | campaign/reviews/fourier-abel-means-acceptance-v1.md
