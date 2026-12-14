---
id: GE-D4-length
kind: definition
status: audited
source: "§4 eq:length-current (overleaf/sections/04-currents.tex:40) · overleaf/sections/04-currents.tex:39-42 · paper/sections/04-currents.tex:156-160"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection, GE-D1-metric, GE-D4-current]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.currentLength
lean_module: GrassmannianYangyang.Frozen.Paper.CurrentLength
layer: paper
lean_fingerprint: n1:00000000c6065d04:0000000007e1cfed
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D4-length: Length of a current

## Statement

For g without conjugate points set ℓ_g(α)=(π/2)i(α,C_g). On closed-curve currents this must be shown to agree with marked minimum length.

The argument α ranges over all currents, including arbitrary positive multiples of one curve.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Candidate `GrassmannianYangyang.currentLength` pairs an arbitrary current with a realization of the frozen Liouville current graph on the same endpoint carrier and multiplies the real intersection value by π/2. The Borel transversal is the one used by the ordered intersection. GE-S4-domain supplies finiteness and independence of the transversal, and GE-S4-crofton supplies agreement with marked minimum length.

```lean consumer-uses
noncomputable section
open GrassmannianYangyang Module
open scoped ContDiff Manifold
local notation "EndpointPairs" =>
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
universe u v w
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M] {Γ : Type w} [Group Γ]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    (action : Γ →* (EndpointPairs ≃ₜ EndpointPairs))
    (D : {S : Set (EndpointPairs × EndpointPairs) //
      MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
        ∀ e : EndpointPairs × EndpointPairs, e ∈ (currentIntersection action).1 →
          ∃! z : EndpointPairs × EndpointPairs, z ∈ S ∧ ∃ a : Γ, z = (action a e.1, action a e.2)})
example (α C : (geodesicCurrents action).1) (hC : liouvilleCurrent g p hp C.val) : ℝ :=
  currentLength g p hp action D α C hC
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_7168a0e2f220 | scope: statement | verdict: pass | campaign/reviews/currents-current-length-statement-v1.md
- 2026-12-14 | reviewer: ctx_508d9bdbe1d6 | scope: acceptance | verdict: pass | campaign/reviews/currents-definitions-boundary-acceptance-v1.md
