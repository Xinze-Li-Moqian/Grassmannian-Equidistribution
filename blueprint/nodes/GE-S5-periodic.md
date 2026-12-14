---
id: GE-S5-periodic
kind: step
status: formalized
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:78-95"
package: geodesics
statement_inputs: [GE-D2-return, GE-D1-region, GE-D5-conformal, GE-D1-jacobi, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-self, GE-S5-Fermi, GE-S5-periodicJacobi, GE-S5-periodicIndex, GE-S5-bumpIndex, GE-D1-base, GE-D1-line, GE-D1-lines]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.periodicNondegenerate
lean_module: GrassmannianYangyang.Frozen.Paper.PeriodicNondegenerate
provider_target: GrassmannianYangyang.Provider.periodicNondegenerate
provider_module: GrassmannianYangyang.Provider.Paper.PeriodicNondegenerate
layer: paper
lean_fingerprint: n1:000000001c4a38e5
---

# GE-S5-periodic: Periodic normal-field contradiction

## Statement

On every closed connected smooth surface, let g belong to the smooth interior O of the metrics without conjugate points. For every marked unit-speed periodic orbit γ of g the return at γ.point and γ.period is nondegenerate, that is, g.HasMultiplier γ.point γ.period 1 is false. This includes all positive iterates and one-sided orbits with no Euler characteristic restriction.

## Conventions

On [0,T] write J=yN in a parallel unit normal, with N(T)=σN(0), σ=±1. The fixed-vector condition for the actual marked return is (y(T),y′(T))=σ(y(0),y′(0)). Thus y(T)y′(T)=y(0)y′(0), even in the antiperiodic case. Use the holonomy sign of the marked traversal, including powers (paper/sections/05-selection.tex:78–95).

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

Use the primitive traversal only to place the curvature bump. Use the entire marked traversal for the Jacobi data, the competitor and both index integrals.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Use the marked field on all traversals and a curvature increase supported on the primitive trace (paper/sections/05-selection.tex:50–56,62–95). A periodic normal variation then has negative index for a metric for which [GE-L5.1](GE-L5.1.md) forces nonnegative second variation.

### Step 1: Obtain a twisted scalar solution at the given period

Justification: Suppose γ has multiplier one at its marked time T. By [GE-S5-periodicJacobi](GE-S5-periodicJacobi.md) take a parallel unit normal N on the real line, a sign σ and a nonzero scalar Jacobi solution y with y and y′ acquiring the same sign σ as N after time T. Put c(t)=π(φᵍ_t γ.point). Then J=yN is a smooth periodic field. Retain these data at T even if γ is a power.

### Step 2: Place the curvature control on a single primitive arc

Justification: The period group of the velocity lift is a closed subgroup of ℝ containing T. Unit speed implies local injectivity of c at zero, so the group has no arbitrarily small positive elements. Its positive infimum T₀ is attained by closedness. Division with remainder gives T=nT₀ with n≥1. Form the marked orbit at the same point with period T₀. By [GE-S5-self](GE-S5-self.md) choose an open interval I compactly inside (0,T₀) avoiding the projections of its finitely many distinct self-pairs. Then each time in I has a unique visit in [0,T₀). Choose a nonnegative smooth interior bump positive at some t₀∈I and extend it T₀-periodically to χ. Its support in [0,T₀) lies in I.

### Step 3: Keep the entire marked geodesic fixed

Justification: Apply [GE-S5-Fermi](GE-S5-Fermi.md) to the primitive orbit, m=1 and χ. For the supplied f the metrics hε=exp(2εf)g have the same chart first jet along c at every real time and K_{hε}(c(t))=K_g(c(t))+εχ(t). The same increment thus recurs on every traversal. Smoothness in ε of each chart derivative gives convergence to g uniformly on compact chart pieces for every finite derivative order. Choose ε>0 sufficiently small that hε∈O. Equality of the metric and Christoffel symbols on c preserves unit speed, zero acceleration and parallel transport. Uniqueness gives the same parametrized velocity lift in TM, hence a marked hε-orbit β at time T and the same parallel unit normal N with the same sign σ.

### Step 4: Compare the two indices on the same test field

Justification: Apply [GE-S5-periodicIndex](GE-S5-periodicIndex.md) to hε, β, σ, N and y using hε∈O⊆{h | NoConjugatePoints h}. Its minimization argument uses [GE-L5.1](GE-L5.1.md) in the marked class. The test J remains periodic and normal for hε without needing to be Jacobi for hε. Thus ∫₀ᵀ ((y′)²−(K_g(c(t))+εχ(t))y²) dt ≥ 0. Apply [GE-S5-bumpIndex](GE-S5-bumpIndex.md) with the original scalar equation and the same χ, positive at t₀∈(0,T). The integral equals −ε∫₀ᵀχ y² dt < 0. Both signs in the boundary term cancel even for σ=−1. This contradiction rules out multiplier one at the arbitrary marked period.

## Lean correspondence

The target `GrassmannianYangyang.periodicNondegenerate` uses the full marked period. Apply the result directly to an iterated marked orbit. The local control and the scalar normal argument use no global orientation or topological restriction.

Provider implementation: `GrassmannianYangyang.Provider.periodicNondegenerate` in `GrassmannianYangyang.Provider.Paper.PeriodicNondegenerate` directly assembles the four proof steps from the five frozen inputs:
- Step 1 calls `GrassmannianYangyang.periodicJacobi` at the full marked period `γ.period` to obtain `(σ, N, y)`.
- Step 2 forms the primitive marked orbit `γ₀` at `(geodesicFlow g).minimalPeriod γ.point`, invokes `GrassmannianYangyang.selfPairs`, and constructs the smooth `γ₀.period`-periodic nonnegative bump `χ` via `ContDiffBump` and `toIcoMod` (`periodic_bump_properties`, `exists_periodic_bump_of_finite`).
- Step 3 applies `GrassmannianYangyang.fermiControls` with `m = 1` and `χ`, chooses `ε > 0` in the `C^∞`-interior via `SmoothMetric.continuous_conformal_ray`, and uses `Bundle.ContMDiffRiemannianMetric.leviCivitaConnection_rescale_apply` and `CovariantDerivative.alongCurve_sub_alongCurve` (`conformal_alongCurve_eq`, `conformal_preserves_orbit_and_normal`) together with `Library.Jacobi.exists_trajectory_of_closed` to keep `c` a marked `h`-orbit `β` of period `γ.period` and `N` an `h`-parallel unit normal.
- Step 4 contrasts `GrassmannianYangyang.periodicIndex` (`periodicIndex_of_eq`) with `GrassmannianYangyang.bumpIndex` on `(y, K, χ)`.

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_f5ace7c946d1 | scope: statement | verdict: pass | campaign/reviews/geodesics-periodic-statement-v1.md
- 2026-12-14 | reviewer: ctx_3878c0a90f0d | scope: expansion | verdict: pass | campaign/reviews/geodesics-periodic-expansion-v1.md
- 2026-12-14 | reviewer: ctx_98dc1007e351 | scope: acceptance | verdict: pass | campaign/reviews/lead2-periodic-acceptance-v1.md
