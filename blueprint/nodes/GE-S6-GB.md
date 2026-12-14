---
id: GE-S6-GB
kind: theorem
status: audited
source: "paper/sections/06-conclusion.tex:7-9 · substitute Claire Burrin, Spectral theory of hyperbolic surfaces, ETH Spring 2021, §1.5 Theorem 6 p. 11"
package: conclusion
statement_inputs: [GE-D4-chi, GE-D1-area, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.gaussBonnet
lean_module: GrassmannianYangyang.Frozen.Paper.GaussBonnet
lean_fingerprint: n1:00000000393dccdc
provider_target: GrassmannianYangyang.Provider.gaussBonnet
provider_module: GrassmannianYangyang.Provider.Paper.GaussBonnet
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S6-GB: Gauss–Bonnet with the surface convention

## Statement

[Burrin, Theorem 6, p. 11](https://user.math.uzh.ch/burrin/download/spectral.pdf#page=11). “Let $M$ be a compact Riemannian surface. Then $\int_M K\,dA=2\pi\chi(M)$, where $\chi(M)$ is the Euler characteristic of $M$.”

For every closed connected smooth Riemannian surface (M,g), possibly nonorientable, ∫_M K_g(x) dA_g(x)=2πχ(M), with K_g(x)=g.scalarCurvature(x)/2 and the integer Euler characteristic mapped into ℝ.

## Conventions

Burrin’s Definition 11 (p. 9) uses second countable connected Hausdorff manifolds locally modeled on open subsets of Euclidean space. Definition 14 (p. 10) adds a smooth atlas and the discussion immediately following includes the Klein bottle. Neither definition requires orientability. Theorem 6 (§1.5, p. 11) assumes a compact Riemannian surface. Theorem 7 on the same page explicitly restricts its classification to orientable surfaces. Thus Theorem 6 applies directly to either orientation type.

**Project normalization.** Use unnormalized Riemannian area and the intrinsic Gaussian curvature convention of GE-S6-Hopf, K_g(x)=g.scalarCurvature(x)/2. This gives curvature −1 on the hyperbolic plane of Example 16 (p. 11). The Euler characteristic is that of GE-D4-chi.

Checked PDF SHA-256 `df67fa9ff240385e832440847b021e16254867ea85cac49da106ef063555c49a`.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-area](GE-D1-area.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use Chern–Weil on the tangent Hermitian line of an oriented surface. Apply this calculation to the orientation double cover, and identify the two invariants on the cover with twice their values downstairs. A smooth change of coordinates transports the calculation from universe zero to the frozen universes.

### Step 1: The positive tangent quarter-turn is parallel

Justification: In a tangent plane with a positive orthonormal frame, let \(J\) be positive rotation by a right angle. Smoothness follows from the smooth dependence of \(J\) on the metric and orientation. For a local unit section \(u\), metric compatibility gives \(\langle\nabla_v u,u\rangle=0\) and \(\langle\nabla_v Ju,Ju\rangle=0\). Differentiating \(\langle u,Ju\rangle=0\) then gives \(\nabla_v Ju=J\nabla_v u\). The same argument applies to \(Ju\), and \(u,Ju\) span each plane. Thus the Levi-Civita connection gives the tangent bundle the structure of a Hermitian line.

### Step 2: Evaluate the oriented curvature integral

Justification: The rank-two curvature polarization identity gives \(R(e,Je)=-(\mathrm{Scal}/2)J\) on a positive orthonormal frame. Hence the Hermitian line curvature form is \(-(\mathrm{Scal}/2)dA\). Its top-form integral is \(-2\pi\) times the tangent Euler number by rank-one Chern–Weil. Evaluation of the tangent Euler class on the fundamental class equals the finite-CW Euler characteristic. Converting the top-form integral to the Riemannian area integral and cancelling the negative sign gives the oriented formula. This argument follows [TauCeti PR #56495](https://github.com/TauCetiProject/TauCeti/pull/56495).

### Step 3: Descend from the orientation double cover

Justification: The orientation cover carries a canonical orientation and the pullback metric. The projection is a local isometry, so its scalar curvature is the pullback of the scalar curvature downstairs. Integration against the pulled-back metric multiplies the base integral by the number of sheets. Finite-cover multiplicativity gives the same factor for the Euler characteristic. Cancelling this positive factor gives the formula on the base. The oriented calculation applies to the whole cover, which may be disconnected.

### Step 4: Transport to the frozen universes

Justification: Identify the model space linearly with the standard real plane. Compactness gives a countable chart cover and therefore a universe-zero copy of the surface. Transport each chart to the copy and postcompose with the linear equivalence. This conjugates the chart transitions, and the homeomorphism of the surfaces is a diffeomorphism in the transported charts. Pull the metric back along this diffeomorphism. Scalar curvature pulls back pointwise and the resulting isometry preserves the Riemannian area measure. The Euler characteristic is invariant under the underlying homeomorphism. Apply Steps 1–3 on the small copy and substitute these identities.

## Lean correspondence

The frozen declaration is `GrassmannianYangyang.gaussBonnet`. The project proof candidate is `GrassmannianYangyang.Provider.gaussBonnet`. The Hermitian curvature and oriented integral lemmas establish the oriented formula with the pinned Euler-class results. The provider then applies the two covering identities and transports the equality to the frozen universes.

## Open issues

- [note] The cited orientation-free formula requires no double-cover reduction. The scalar-curvature and finite CW conventions are project identifications.
- [filled] The internal route authorized in msg_afaf9096cd37 obtains the orientation-free result and handles the universes of the frozen statement while preserving the pinned dependencies.

## Review log
- 2026-12-13 | reviewer: ctx_e3df3afe28c6 | scope: statement | verdict: pass | campaign/reviews/conclusion-gauss-bonnet-statement.md
- 2026-12-14 | reviewer: ctx_724f17fd030b | scope: acceptance | verdict: pass | campaign/reviews/conclusion-gauss-bonnet-acceptance-v1.md
