---
id: GE-D4-intersection
kind: definition
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:10-14 · paper/sections/04-currents.tex:13-22"
package: currents
statement_inputs: [GE-D4-current]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.currentIntersection
lean_module: GrassmannianYangyang.Frozen.Paper.CurrentIntersection
lean_fingerprint: n1:00000000c0bf7b6d:00000000d3bf6b7b
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D4-intersection: Linked-pair intersection

## Statement

Take product mass on ordered pairs of linked unoriented lines modulo the diagonal deck group. Alternation requires four distinct endpoints. A transverse self-crossing counts twice.

Linked means four distinct endpoints alternating cyclically. Set i(α,β)=(α⊗β)(D) for any Borel transversal D to the diagonal Γ-action on linked pairs. A self-crossing counts twice.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-current](GE-D4-current.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Candidate `GrassmannianYangyang.currentIntersection` uses the endpoint coordinates and current predicate of GE-D4-current. Its first projection gives the set of ordered linked pairs. The strict determinant sign forces four distinct endpoints and places the two endpoints of the second chord on opposite sides of the first. The second projection is the product mass on a measurable subset of the linked set meeting every linked orbit in exactly one point. It returns extended nonnegative mass. GE-S4-domain supplies finiteness and independence of the transversal.

```lean consumer-uses
noncomputable section
open GrassmannianYangyang
local notation "EndpointPairs" =>
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
universe u
variable {Γ : Type u} [Group Γ] (action : Γ →* (EndpointPairs ≃ₜ EndpointPairs))
example (a b : EndpointPairs) : Prop := (a, b) ∈ (currentIntersection action).1
example := (currentIntersection action).2
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_22f2fcac1d34 | scope: statement | verdict: pass | campaign/reviews/currents-push-intersection-statement-v1.md
- 2026-12-14 | reviewer: ctx_508d9bdbe1d6 | scope: acceptance | verdict: pass | campaign/reviews/currents-definitions-boundary-acceptance-v1.md
