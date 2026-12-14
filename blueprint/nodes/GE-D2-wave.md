---
id: GE-D2-wave
kind: definition
status: audited
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:254-259 · paper/sections/02-preliminaries.tex:249-258"
package: fourier
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticWaveFront
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
lean_fingerprint: n1:00000000efcb4f25:000000007cff90af
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D2-wave: Analytic wavefront convention

## Statement

Use nonzero cotangent directions, the negative Fourier phase and the bounded local sequence convention of SW B.2.

A pair (x,ξ), ξ≠0, is absent if there exist a neighborhood U of x, an open cone Γ containing ξ, a constant C>0 and a bounded sequence u_N in compactly supported distributions agreeing with u on U such that |η|ᴺ |û_N(η)|≤C(C(N+1))ᴺ for all η∈Γ and integers N≥1.

## Conventions

Taking the SW B.2 criterion as the definition is a project adaptation. GE-X-swCriterion compares it with Hörmander’s analytic wavefront. Work in an analytic chart on a real analytic manifold. Boundedness means common compact support K inside the chart and one finite order and constant bounding the sequence on tests by the corresponding supremum seminorm on a fixed compact neighborhood of K. Evaluate the negative exponential against u_N with a cutoff identically one near K. Define WF_A only on ξ≠0 by failure of the stated estimate. Under analytic chart pullback by f use (x,Df(x)ᵀη) for (f(x),η). Forward transport therefore uses the inverse transpose (paper/sections/02-preliminaries.tex:80). See SW Proposition B.2, pp. 32–33, overleaf/sections/02-preliminaries.tex:260–284 and paper/sections/03-conjugate-points.tex:105–156.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.Microlocal.IsAnalyticDirection` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean:57` at `836d63c`.

```lean consumer-uses
open TopologicalSpace
open scoped Distributions
namespace GrassmannianYangyang

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E}

example (u : 𝓓'(Ω, ℂ)) (p ξ : E) : (p, ξ) ∈ analyticWaveFront u ↔
    p ∈ Ω ∧ ξ ≠ 0 ∧ ¬ GrassmannianEquidistribution.Microlocal.IsAnalyticDirection u p ξ := Iff.rfl
end GrassmannianYangyang
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_a87d63136a35 | scope: statement | verdict: pass | campaign/reviews/fourier-definitions-statement-v1.md
