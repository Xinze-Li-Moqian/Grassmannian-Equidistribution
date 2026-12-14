---
id: GE-D2-return
kind: definition
status: audited
source: "§2 sec:dynamics (overleaf/sections/02-preliminaries.tex:297) · overleaf/sections/02-preliminaries.tex:299-305 · paper/sections/02-preliminaries.tex:151-159"
package: dynamics
statement_inputs: [GE-D1-flow, GE-D1-orbit, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.HasMultiplier
lean_module: GrassmannianYangyang.Frozen.Paper.HasMultiplier
lean_fingerprint: n1:00000000bc0b32ab:0000000036b867fa
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D2-return: Return multipliers and nondegeneracy

## Statement

For every smooth metric g and marked orbit (z,T), T>0 and φᵍ_T(z)=z, use a regular transverse disk e:(ℝ²,0)→(S_gM,z) in a flow box. The return is the pair of germs (P,τ) at zero with P(0)=0, τ(0)=T and e(P(u))=φᵍ_{τ(u)}(e(u)). Take the hit near T. A complex number λ is a multiplier if it is an eigenvalue of the complexification of DP(0) in some such chart with differentiable return. Nondegeneracy excludes 1, hyperbolicity excludes every multiplier of modulus one, and ellipticity requires two nonreal unit multipliers. Irrational ellipticity also excludes λⁿ=1 for every integer n≥1.

## Conventions

The regular disk has rank two and its tangent plus the flow direction spans T_z(S_gM). Work on a small open domain where τ is positive. A germ identity imposes no behavior outside it. For k successive hits require every prefix in the domain and use (Pᵏ,∑_{j=0}^{k−1}τ∘Pʲ). For a prime period T₀ the germ at nT₀ is this iterate of the first return. Retain the actual time both for powers in selection and for lifted returns. See overleaf/sections/02-preliminaries.tex:299–305,338–345, paper/sections/03-conjugate-points.tex:229–251 and paper/sections/05-selection.tex:97–104.

Use the geodesic flow on S_gM. A local section is transverse to X at the marked point.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Existence of a chart follows locally by transversality and the implicit function theorem. At a return to the very same point the time derivative term is along X, so the derivative modulo ℝX is induced by Dφ_T. Different regular disks thus give conjugate derivatives. Prove this identification before transferring a multiplier or trace. Use a smooth symplectic disk for jets, an analytic disk for an analytic metric in GE-S3-stable, and a fixed radially identified section for continuation. These choices need not coincide.

Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen statement candidate `GrassmannianYangyang.HasMultiplier` in `GrassmannianYangyang.Frozen.Paper.HasMultiplier`. Transparent `abbrev` reusing `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` and publicly re-exporting `ReturnChart`, `NondegenerateReturn`, `HyperbolicReturn`, `IrrationalElliptic`, `SaddleReturn`, and `hasMultiplier_iff`.

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.ReturnChart` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:35` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.IrrationalElliptic` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.SaddleReturn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Saddle.lean:30` at `836d63c`.

```lean consumer-uses
noncomputable section
open GrassmannianYangyang
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (γ : MarkedOrbit g)
    (e : GrassmannianEquidistribution.FlowCoordinates (geodesicFlow g) γ.point (ℝ × ℝ)) :
    Prop :=
  g.ReturnChart γ.period e

example (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    g.NondegenerateReturn γ.point γ.period ↔ ¬ HasMultiplier g γ.point γ.period 1 :=
  Iff.rfl

example (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    g.HyperbolicReturn γ.point γ.period ↔
      ∀ z : ℂ, HasMultiplier g γ.point γ.period z → ‖z‖ ≠ 1 :=
  Iff.rfl

example (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    g.IrrationalElliptic γ.point γ.period ↔
      ∀ z : ℂ, HasMultiplier g γ.point γ.period z →
        z.im ≠ 0 ∧ ‖z‖ = 1 ∧ ∀ n : ℕ, 0 < n → z ^ n ≠ 1 :=
  Iff.rfl

example (g : SmoothMetric B M) (γ : MarkedOrbit g) : Prop :=
  g.SaddleReturn γ.point γ.period

example (g : SmoothMetric B M) (γ : MarkedOrbit g)
    {d : GrassmannianEquidistribution.FlowCoordinates (geodesicFlow g) γ.point (ℝ × ℝ)}
    (hd : g.ReturnChart γ.period d) (z : ℂ) :
    HasMultiplier g γ.point γ.period z ↔
      GrassmannianEquidistribution.Planar.Multiplier
        (fderiv ℝ (d.poincare γ.period) 0).toLinearMap z :=
  g.hasMultiplier_iff γ.apply_period hd
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_31816740a1f6 | scope: statement | verdict: pass | campaign/reviews/dynamics-return-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
