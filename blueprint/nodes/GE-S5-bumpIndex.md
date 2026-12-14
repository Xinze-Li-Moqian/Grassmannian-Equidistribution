---
id: GE-S5-bumpIndex
kind: step
status: audited
source: "Periodic index argument · paper/sections/05-selection.tex:62–95"
package: geodesics
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.bumpIndex
lean_module: GrassmannianYangyang.Frozen.Paper.BumpIndex
provider_target: GrassmannianYangyang.Provider.bumpIndex
provider_module: GrassmannianYangyang.Provider.Paper.BumpIndex
layer: paper
lean_fingerprint: n1:00000000d809e73e
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-bumpIndex: Strictly negative periodic index after increasing curvature

## Statement

For T>0, σ∈{−1,1}, ε>0, smooth y:ℝ→ℝ, and continuous K,χ:ℝ→ℝ, assume (y(0),y′(0))≠(0,0), y(T)=σy(0), y′(T)=σy′(0), and y″(t)+K(t)y(t)=0 for all real t. Assume χ≥0 on [0,T] and χ(t₀)>0 at some t₀∈(0,T). Then

∫₀ᵀ ((y′)²−(K+εχ)y²) dt = −ε∫₀ᵀ χ y² dt < 0.

## Conventions

Both integrals are real interval integrals of continuous functions. The curvature increment is evaluated along the entire marked traversal. No periodicity of χ beyond the tested interval is required.

## Proof

Outline. Calculate the scalar index on the marked interval (paper/sections/05-selection.tex:82–91).

### Step 1: Cancel both boundary signs

Justification: Differentiate y y′ to obtain (y′)²+y y″=(y′)²−K y². Its integral is y(T)y′(T)−y(0)y′(0)=0 since σ²=1. Linearity and integrability of all terms on the compact interval give the displayed equality.

### Step 2: Find a strictly positive subinterval

Justification: Continuity makes χ positive on an open interval about t₀ inside (0,T). If y vanished throughout this interval, then y and y′ would vanish at an interior point. The first-order system for (y,y′) has continuous matrix coefficients, so uniqueness on the segment back to zero forces both initial data to vanish. Thus χ y² is positive at some interior point and bounded below by a positive constant on a smaller closed interval of positive length. Elsewhere it is nonnegative. Its integral is strictly positive, giving strict negativity after multiplication by −ε.

## Lean correspondence

Unconditional pure-Mathlib provider `GrassmannianYangyang.Provider.bumpIndex` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/BumpIndex.lean` (depends only on `[propext, Classical.choice, Quot.sound]`, zero `sorryAx`, no metric or bundle imports).

- Step 1 (boundary sign cancellation & integral identity): `hasDerivAt_mul_deriv`, `integral_index_eq_zero` (via `intervalIntegral.integral_eq_sub_of_hasDerivAt` and `σ ∈ {-1, 1}`), and linear splitting of `(y')^2 - (K + ε χ) y^2` in `GrassmannianYangyang.Provider.bumpIndex`.
- Step 2 (ODE uniqueness on `[0, T]` & strict positivity of `∫₀ᵀ χ y²`): `ode_zero_at_zero_of_zero_in_Icc` (exponential energy `G(t) = exp(L t) (y(t)^2 + (y'(t))^2)` monotone on `[0, T]` via `monotoneOn_of_deriv_nonneg` for `L = 1 + max C 0`), `integral_chi_sq_pos` (via `intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt`), and multiplication by `-ε < 0` in `GrassmannianYangyang.Provider.bumpIndex`.

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_f5ace7c946d1 | scope: statement | verdict: pass | campaign/reviews/geodesics-periodic-statement-v1.md
- 2026-12-14 | reviewer: ctx_6d7a44327257 | scope: expansion | verdict: pass | campaign/reviews/geodesics-periodic-children-expansion-v1.md
- 2026-12-14 | reviewer: ctx_eaa72e377035 | scope: acceptance | verdict: pass | campaign/reviews/geodesics-bump-index-acceptance-v1.md
