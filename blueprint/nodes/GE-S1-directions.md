---
id: GE-S1-directions
kind: step
status: audited
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · paper/sections/01-introduction.tex:83-91 · audit/CLOSING_LEMMA.md:39-47"
package: closing
statement_inputs: [GE-D1-line, GE-D1-flow, GE-D1-reverse, GE-D1-metric, GE-D1-sphere, GE-D1-lines]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.denseDirections
lean_module: GrassmannianYangyang.Frozen.Paper.DenseDirections
lean_fingerprint: n1:000000002e62cc64
provider_target: GrassmannianYangyang.Provider.denseDirections
provider_module: GrassmannianYangyang.Provider.Paper.DenseDirections
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-directions: Density of periodic vectors

## Statement

Dense periodic lines imply dense periodic vectors, since the line projection is open and the reverse of a periodic vector is periodic.

At any fixed g, if the union of tangent line lifts of periodic orbits is dense in G₁(M), the periodic vectors are dense in S_gM.

## Conventions

These are auxiliary steps for the Overleaf closing corollary. Convergence of metrics and diffeomorphisms is smooth, and marked vectors converge in TM. A marked period is any positive return time.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-line](GE-D1-line.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse](GE-D1-reverse.md).

## Proof

Outline. Use the open-image and reversal arguments in GrassmannianEquidistribution.dense_periodic_of_dense_lines and GrassmannianEquidistribution.periodic_directions_of_grassmannian, starting at the given density of projected periodic vectors (audit/CLOSING_LEMMA.md:39–47).

### Step 1: Show the line projection is open

Justification: Write $q$ for the line projection and $R$ for reversal. Every line has a unit representative by normalization. At a fixed base point any two unit representatives differ by a scalar of absolute value one, hence $q(u)=q(v)$ exactly when $v=u$ or $v=Ru$. These are the surjectivity and fiber identities of the smooth metric line map. The continuous surjection $q$ is closed since the sphere bundle over the compact base is compact and the tangent line bundle is Hausdorff (locally the product with real projective space). It is therefore a quotient map. For open $U$, the saturation $q^{-1}(q(U))=U∪R^{-1}(U)$ is open by continuity of reversal, so $q(U)$ is open.

### Step 2: Lift a periodic line into any nonempty open set

Justification: For $U$ nonempty and open, density in the hypothesis supplies $u∈U$ and a periodic $y$ with $q(y)=q(u)$. Choose $T>0$ with $φ_T y=y$. Applying $φ_{-T}$ gives $φ_{-T}y=y$. Reversal of the unit-speed geodesic changes the sign of the velocity and of time, so the flow reversal identity gives $φ_T(Ry)=R(φ_{-T}y)=Ry$. Both possible values of $u$ thus have the same positive return time. Every such $U$ meets the periodic set, proving density.

## Lean correspondence

The hypothesis is density of the projected set of all periodic vectors. The proof must work without a chosen sequence or equidistribution.

- Provider: `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DenseDirections.lean` (`GrassmannianYangyang.Provider.denseDirections`).
- Adapt `GrassmannianEquidistribution.dense_periodic_of_dense_lines` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Directions.lean:36` at `836d63c`.
- Adapt `GrassmannianEquidistribution.periodic_directions_of_grassmannian` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:72` at `836d63c`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_f507c956cec4 | scope: statement | verdict: pass | campaign/reviews/closing-helpers-statement-v1.md
- 2026-12-14 | reviewer: ctx_95a7b1ba96e6 | scope: acceptance | verdict: pass | campaign/reviews/closing-directions-acceptance-v1.md
