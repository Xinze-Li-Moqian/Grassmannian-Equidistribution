---
id: GE-S5-match
kind: step
status: audited
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:56-60"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-reverse, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: [GE-S5-shrink, GE-S5-exist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.matchClass
lean_module: GrassmannianYangyang.Frozen.Paper.MatchClass
lean_fingerprint: n1:00000000b99038eb
provider_target: GrassmannianYangyang.Provider.matchClass
provider_module: GrassmannianYangyang.Provider.Paper.MatchClass
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-match: Trace determines the marked geodesic

## Statement

If the traces agree, compare short meetings in exponential coordinates and match velocities up to sign. Flow uniqueness gives the same orbit up to shift and reversal. Equal length fixes multiplicity.

For every g∈O each nontrivial class therefore has exactly one unit-speed representative up to time shift and reversal, including the prescribed multiplicity.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-reverse, GE-D1-region](GE-D1-reverse.md).

## Proof

Outline. Match the two representatives at a limiting visit using a single normal chart (paper/sections/05-selection.tex:41–48,56–60). Rewrite the arguments of `SmoothMetric.line_eq_of_meet`, `SmoothMetric.orbit_of_trace_subset` and `SmoothMetric.exists_unique_geodesic` with marked periods.

### Step 1: Choose a representative and retain its marking

Justification: For the given nonidentity class take γ and its representation proof from [GE-S5-exist](GE-S5-exist.md). Let β be any other marked representative. Apply [GE-S5-shrink](GE-S5-shrink.md) at the interior metric to obtain equality of marked periods and of the traversal ranges. Rescaling traversal parameters by the positive periods identifies these ranges with the base traces over one period. Write c,d for the unit-speed base geodesics of γ,β and T for the common marked period.

### Step 2: Find a limiting visit of the second curve

Justification: Let x=c(0). Choose a normal ball at x and a sequence of positive times tⱼ<T tending to zero with tⱼ c′(0) in its injectivity domain. Then c(tⱼ) differs from x. By range equality choose sⱼ∈[0,T] with d(sⱼ)=c(tⱼ). Compactness gives a subsequence converging to s∈[0,T]. Continuity gives d(s)=x. The closed interval permits s=T, and the geodesic exists for times on both sides of s.

### Step 3: Compare velocities without choosing a branch at a crossing

Justification: For all sufficiently large indices both tⱼ c′(0) and (sⱼ−s)d′(s) lie in the same injectivity domain at x because the velocities have norm one. Their exponential images are c(tⱼ)=d(sⱼ). Thus the tangent vectors are equal. Taking norms gives |sⱼ−s|=tⱼ>0, so one such equality yields d′(s)=c′(0) or d′(s)=−c′(0). This works even when x admits several visits.

### Step 4: Return the required shift

Justification: With the common base point the velocity equality gives φᵍ_s β.point=γ.point or its reversal. Uniqueness of the geodesic equation then identifies the full trajectories after the shift and possible time reversal. The original equality of marked periods ensures the same traversal multiplicity even for iterates. Supply that equality and this s together with the chosen representative.

## Lean correspondence

Frozen target `GrassmannianYangyang.matchClass` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MatchClass.lean` (fingerprint `n1:00000000b99038eb`). Native provider `GrassmannianYangyang.Provider.matchClass` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MatchClass.lean` (`layer: paper`), adapting the normal-chart velocity comparison and uniqueness argument directly on top of `GrassmannianYangyang.classMinimizer` (`GE-S5-exist`) and `GrassmannianYangyang.sameTrace` (`GE-S5-shrink`) using `TauCeti.Manifold.isLocalDiffeomorphAt_riemannianExp_zero` without importing `Paper.Section05.*`.

Reference library implementation (source-only, adapted natively above rather than imported):

- `GrassmannianEquidistribution.SmoothMetric.line_eq_of_meet` in `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:28` at `2341bde`.
- `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` in `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70` at `2341bde`.
- `GrassmannianEquidistribution.SmoothMetric.exists_unique_geodesic` in `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:127` at `2341bde`.

## Open issues

- [note] The proof by accumulating meetings bypasses the separate self-crossing lemma.

## Review log

- 2026-12-13 | reviewer: ctx_a222261f9c01 | scope: statement | verdict: pass | campaign/reviews/geodesics-bridges-statement-v1.md
- 2026-12-14 | reviewer: ctx_da1930f88465 | scope: expansion | verdict: pass | campaign/reviews/geodesics-match-expansion-v1.md
- 2026-12-14 | reviewer: ctx_c3d91f33db87 | scope: acceptance | verdict: pass | campaign/reviews/geodesics-match-acceptance-v1.md
