---
id: GE-S5-primitive
kind: step
status: audited
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:218-224"
package: special
statement_inputs: [GE-D1-sym, GE-D1-orbit, GE-D1-base, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-reverse, GE-D1-liouville]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.primitiveSymmetrization
lean_module: GrassmannianYangyang.Frozen.Paper.PrimitiveSymmetrization
lean_fingerprint: n1:00000000276f15fe
layer: paper
provider_target: GrassmannianYangyang.Provider.primitiveSymmetrization
provider_module: GrassmannianYangyang.Provider.Paper.PrimitiveSymmetrization
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-primitive: Symmetrization and primitive representatives

## Statement

Time shifts, reversal and iterates preserve the symmetrized probability. Any fixed geometric image gives a singular law relative to Liouville. Passing to primitive representatives preserves the limit.

For any nonconstant unit periodic trajectory, its symmetrized orbit probability equals that of the underlying unoriented primitive geodesic.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Reduce the time average to a single primitive period and separate the resulting orbit law from Liouville probability by its base trace (paper/sections/05-selection.tex:218–224).

### Step 1: Divide every marked period into primitive periods

Justification: Put $x=a.point$, $T=a.period$ and $P=a.primitive.period$. By Flow.PeriodicTrajectory.point_primitive and Flow.PeriodicTrajectory.period_primitive the primitive mark starts at $x$ and has the least positive return time there. Return times form an additive subgroup by the flow identities. Subtracting $⌊T/P⌋P$ leaves a return in $[0,P)$, necessarily zero. Thus $T=nP$ for a positive integer $n$.

For a continuous real test $f$ on the compact unit bundle put $F=(f+f∘R)/2$, where $R$ reverses velocity. Adapt GrassmannianEquidistribution.integral_symmetrizedOrbit by integrating the two terms of the mixture to get
$$
 \int f\,dσ_a=T^{-1}\int_0^T F(φ_t x)\,dt .
$$
Split into $n$ intervals of length $P$ and translate each to $[0,P]$. Periodicity makes the integrals equal, so the normalized answer equals that for the primitive mark. Continuous tests determine probabilities, proving the first conjunct and preserving any weak limit under termwise primitive replacement.

### Step 2: Compare arbitrary markings of either orientation

Justification: The last premise already gives the orbit alternatives used in GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset. Write $b.point=φ_s x$ or $φ_s R x$. Translation preserves the return subgroup since $φ_s$ is invertible and commutes with the flow. Geodesic uniqueness applied to the reversed unit geodesic gives $φ_t R=Rφ_{-t}$, so reversal negates that subgroup and hence preserves it as well. Consequently $P$ is also the minimal period at $b.point$. Reduce its average to length $P$ by Step 1. In the first case the integrand is $F(φ_{t+s}x)$ and in the second it is $F(φ_{-t-s}x)$ since $F∘R=F$. Changing variables gives a forward integral over an interval of length $P$ in both cases. Reduce its left endpoint modulo $P$ and translate the part beyond $P$ back by one period. This gives the same integral as for $a$ and proves the final universal assertion.

### Step 3: Separate the two measures by a Borel cylinder

Justification: The compact base trace $C=π(φ_{[0,T]}x)$ has area zero. Subdivide the compact time interval into finitely many closed intervals each mapped inside a surface chart. On each, the coordinate curve has bounded derivative, say by $L$. Cutting an interval of length $d$ into $N$ equal parts covers its image by $N$ disks of radius $(L+1)d/N$. For large $N$ these lie in a fixed compact chart region where the smooth area density is bounded, giving area at most a constant times $1/N$. Take the limit and the finite union.

The closed set $π^{-1}C$ has zero Liouville mass by the normalized area marginal (integrate the fibre probabilities). It has full $σ_a$ mass because $πR=π$ and both terms project onto the trace. Its complement is thus null for $σ_a$ with Liouville-null complement, the witness for mutual singularity in the stated order.

## Lean correspondence

- Provider module: `GrassmannianYangyang.Provider.Paper.PrimitiveSymmetrization`
- Provider declaration: `GrassmannianYangyang.Provider.primitiveSymmetrization` (exact signature match for `GrassmannianYangyang.primitiveSymmetrization` in `GrassmannianYangyang.Frozen.Paper.PrimitiveSymmetrization`; unconditional, zero `sorry`)
- Step 1: `intervalIntegral_nat_mul_period`, `orbitProbability_eq_primitive` (via `GrassmannianEquidistribution.integral_orbitProbability` and `MeasureTheory.FiniteMeasure.ext_of_forall_integral_eq`)
- Step 2: `orbitProbability_vadd`, `orbitProbability_eq_of_mem_orbit`, `reverseMarkedOrbit`, `orbitProbability_reverseMarkedOrbit`, `symmetrizedOrbit_eq_of_mem_orbit_or_reverse`
- Step 3: `area_baseTrace_eq_zero` (via `TauCeti.IsNullSet.image_of_mdifferentiableOn` and `TauCeti.IsNullSet.riemannianVolume_eq_zero`), `mutuallySingular_symmetrizedOrbit_liouville` (via `GrassmannianEquidistribution.SmoothMetric.liouville_base` and `GrassmannianEquidistribution.symmetrizedOrbit_map`)
- Prior ingredients: uses `GrassmannianEquidistribution.integral_orbitProbability` and `GrassmannianEquidistribution.symmetrizedOrbit_map` from `GrassmannianPorted.Paper.Definitions.Measures.Orbital`.

## Open issues

- [note] Independent of the sufficient Portmanteau argument for distinct traces.

## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
- 2026-12-14 | reviewer: ctx_89b57ae28022 | scope: expansion | verdict: pass | campaign/reviews/special-primitive-expansion-v1.md
- 2026-12-14 | reviewer: ctx_9bddbfe74b02 | scope: acceptance | verdict: pass | campaign/reviews/lead2-s5-primitive-acceptance-v1.md
