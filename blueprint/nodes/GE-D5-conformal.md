---
id: GE-D5-conformal
kind: definition
status: audited
source: "§5 sec:selection (overleaf/sections/05-selection.tex:1) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-109"
package: geodesics
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.conformalFamily
lean_module: GrassmannianYangyang.Frozen.Paper.ConformalFamily
lean_fingerprint: n1:00000000aaf29128:00000000aa0a3d79
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D5-conformal: Smooth conformal family

## Statement

For finitely many smooth real tests fᵢ set g_t = exp(2Σ tᵢ fᵢ)g. The exponent for length is half the metric exponent.

Here t ranges over ℝᵏ, k≥1. In particular |v|_{g_t}=exp(Σᵢtᵢfᵢ(x))|v|_g for v∈T_xM.

## Conventions

Use one smooth function u_t=∑tᵢfᵢ, so ds_t=e^{u_t}ds_g and dA_t=e^{2u_t}dA_g. The selection comparison integrates the length factor against fixed dA_g. For g∈O and each finite list restrict t to an open neighborhood of a small closed ball mapped into O (paper/sections/05-selection.tex:105–114,143–166).

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Unfold the family in paper/sections/05-selection.tex:105–114 and distinguish its metric and length factors. The small-ball restriction in lines 143–146 is a consequence of continuity at zero.

### Step 1: Evaluate the defining rescaling

Justification: For the given nonempty finite family, $u_t=∑_i t_i f_i$ is a smooth real function by finite addition and scalar multiplication. The frozen definition is exactly GrassmannianEquidistribution.SmoothMetric.conformal applied to $g,u_t$. It rescales by the strictly positive smooth function $x↦\exp(2u_t(x))$, preserving symmetry and positive definiteness. Thus $g_t(v,w)=\exp(2u_t(x))g(v,w)$ in every fiber, including $g_0=g$.

### Step 2: Check the length and area conventions

Justification: Taking the nonnegative square root on the diagonal gives $|v|_{g_t}=\exp(u_t(x))|v|_g$, also for zero velocity. Apply this to the velocity of a fixed curve to obtain the arclength factor. In dimension two the metric determinant scales by $\exp(4u_t)$, hence the area density scales by $\exp(2u_t)$ independently of orientation. In particular integration of the length factor against the fixed base area uses just $\exp(u_t)$.

### Step 3: Restrict parameters when the initial metric lies in the open locus

Justification: In any chart the coefficient functions are jointly smooth in the parameter and position. On a compact parameter neighborhood times a compact chart test set, each fixed spatial derivative is uniformly continuous. This gives continuity in every smooth metric seminorm. If $g∈O$, the preimage of $O$ is therefore an open neighborhood of zero. Take a positive radius with open ball contained in this preimage and halve the radius for the closed ball. The definition itself is valid for all parameters.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.conformal` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:30` at `836d63c`.

```lean consumer-uses
open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
example {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯)
    (t : Fin m → ℝ) : conformalFamily g f t = g.conformal (∑ i, t i • f i) := rfl
end GrassmannianYangyang
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_f8ea137ea341 | scope: statement | verdict: pass | campaign/reviews/priority-statement-v1.md
