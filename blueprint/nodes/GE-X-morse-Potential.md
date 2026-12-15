---
id: GE-X-morse-Potential
kind: definition
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, definition of Main"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.morsePotential
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.Potential
lean_fingerprint: n1:0000000082caf909:0000000005c0777f
---

# GE-X-morse-Potential: Potential for the forward Morse induction

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, definition of Main. Specialized coefficient and decay as functions of η, λ, C and span.

```lean
def morsePotential (η L C t : ℝ) : ℝ :=
  L ^ 2 * (83 * η + 11 * C / 2) - 2 * η +
    (3200 * L ^ 2 * η * Real.exp (- (459 / 50 : ℝ) * Real.log 2) / Real.log 2) *
      (1 - Real.exp (- (11 * Real.log 2 / (2000 * η * L)) * t))
```

## Conventions

η is the strict hyperbolicity slack parameter, λ the multiplicative quasi-geodesic constant, C its additive constant and t the interval span. The subsequent proof uses η>0, λ≥1, C≥0 and t≥0. The formula is the AFP induction bound after substituting 18η, 55η and 3/25.

## Proof

Outline. This definition is given by the displayed expression.

## Lean correspondence

The proposed declaration occupies its own frozen statement module. Estimated implementation is 15 Lean lines.

```lean consumer-uses
open GrassmannianYangyang.Hyperbolic
example (η L C t : ℝ) :
    morsePotential η L C t =
      L ^ 2 * (83 * η + 11 * C / 2) - 2 * η +
        (3200 * L ^ 2 * η * Real.exp (- (459 / 50 : ℝ) * Real.log 2) / Real.log 2) *
          (1 - Real.exp (- (11 * Real.log 2 / (2000 * η * L)) * t)) := rfl
```

## Open issues

- [note] Statement candidate for independent review before canonical freeze.

## Review log

- 2026-12-14 | reviewer: ctx_d7389f80c139 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave1-review.md
