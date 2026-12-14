---
id: GE-D4-current
kind: definition
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:3-8 · paper/sections/04-currents.tex:9-13"
package: currents
statement_inputs: [GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.geodesicCurrents
lean_module: GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
lean_fingerprint: n1:00000000b39408f3:000000005cf8f95c
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D4-current: Current and vague topology

## Statement

Fix one auxiliary hyperbolic metric for all comparisons. A current is a deck-invariant Radon measure on distinct unordered boundary pairs. Convergence is on continuous compactly supported tests.

Thus α is a positive Γ-invariant Radon measure on E, tested against every ψ∈C_c(E).

## Conventions

Parameterize the definition by any auxiliary hyperbolic model (existence in GE-S4-hyp). Fix the universal covering, deck group Γ and boundary circle B once for the whole metric family. Use E=((B×B)∖Δ)/(swap) with the quotient topology and diagonal Γ-action. The swap acts freely here. This locally compact second-countable space carries positive Borel Radon measures finite on compact sets, with no total mass bound. Use vague convergence on E, without quotienting E by Γ. Pass to ordered linked pairs modulo Γ only for intersection (paper/sections/04-currents.tex:9–22,31–43).

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-chi](GE-D4-chi.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Candidate `GrassmannianYangyang.geodesicCurrents` takes the induced deck action on the common boundary-pair space. Its carrier realizes the unordered pair `{a,b}` as the coefficients `(a+b,a*b)` of its monic quadratic. This symmetric map identifies the compact full quotient with its image in `ℂ × ℂ` and restricts off the diagonal. The first projection selects the invariant regular measures. The second projection supplies the induced topology of all compactly supported continuous test integrals.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter
open GrassmannianYangyang
local notation "BoundaryPairs" =>
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
universe u
variable {Γ : Type u} [Group Γ] (action : Γ →* (BoundaryPairs ≃ₜ BoundaryPairs))
example (α : Measure BoundaryPairs) : Prop := α ∈ (geodesicCurrents action).1
example (α : ℕ → Measure BoundaryPairs) (β : Measure BoundaryPairs) : Prop :=
  letI := (geodesicCurrents action).2
  Tendsto α atTop (nhds β)
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_da88faa6f78e | scope: statement | verdict: pass | campaign/reviews/currents-boundary-model-statement-v1.md
- 2026-12-14 | reviewer: ctx_508d9bdbe1d6 | scope: acceptance | verdict: pass | campaign/reviews/currents-definitions-boundary-acceptance-v1.md
