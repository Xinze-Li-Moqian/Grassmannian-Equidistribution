---
id: GE-S4-end
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:74-89"
package: currents
statement_inputs: [GE-D4-current, GE-D2-radial, GE-D1-region, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S4-track, GE-S4-diskGeometry]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.jointEndpointContinuity
lean_module: GrassmannianYangyang.Frozen.Paper.JointEndpointContinuity
lean_fingerprint: n1:000000004da5250e
provider_target: GrassmannianYangyang.Provider.jointEndpointContinuity
provider_module: GrassmannianYangyang.Provider.Paper.JointEndpointContinuity
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-end: Joint endpoint continuity

## Statement

For hⱼ→h smoothly in N and vⱼ→v radially, both ordered endpoints converge. Compactness gives subsequential endpoints and bounded parameters transfer the tracking estimate to the limit.

This is joint continuity into the ordered distinct boundary pairs for all h∈N and lifted initial unit vectors v.

## Conventions

Use the same auxiliary disk for all metrics. The ordered ends are the limits at −∞ and +∞ respectively. Normalize a lifted initial vector to hⱼ-unit length by a positive radial factor at the lifted base point. On each [−R,R], smooth convergence of metrics gives convergence of geodesic sprays on compact sets. Continuous dependence along the limiting compact orbit segment gives uniform convergence of the lifted paths there. This supplies the compact-open hypothesis of the endpoint argument (paper/sections/04-currents.tex:73–89).

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-current](GE-D4-current.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Lift the jointly continuous flow in the initial vector parameters. Choose the two limits supplied by tracking, then prove sequential continuity by compactness of the ideal circle. The smooth metric topology on the compact surface reduces continuity to sequences (paper/sections/04-currents.tex:73–89).

### Step 1: Construct the lifted paths continuously in all initial data

Justification: The joint base flow with reference-sphere initial data is continuous by `GrassmannianYangyang.Library.Measures.continuous_geodesic_from_reference` at smooth regularity. Use the covering homotopy lift with the parameter space consisting of time and an admissible initial triple. At homotopy parameter $s\in[0,1]$, evaluate the base geodesic at time $st$, and start its lift at the specified point of the disk. At $s=0$ the compatibility condition is the initial triple's incidence equality and the footpoint identity for radial normalization. `IsCoveringMap.liftHomotopy` gives a continuous lift of this family. Evaluate it at $s=1$. This is jointly continuous in time and the initial data, with initial point and projection as in the frozen theorem. For a sequence of initial triples tending to a limit, compact-open continuity gives uniform convergence on each compact time interval.

### Step 2: Define the endpoint values and reduce the continuity check to sequences

Justification: Apply [GE-S4-track](GE-S4-track.md) to a constant metric sequence at any admissible initial triple and use the lifted path of Step 1. It gives two distinct limits in the circle, uniquely determined in the Hausdorff ambient disk plane. This defines the ordered pair at each triple.

By compactness, finitely many chart domains cover the surface. Apply `Bundle.ContMDiffRiemannianMetric.chartCkTopology_eq_induced` at $k=\infty$ with the finite set of their centers. The metric topology is induced by the product of the compact-open spaces of chart metric derivatives, indexed by those centers and the natural-number derivative orders.

Each extended chart target is an open subset of a finite-dimensional Euclidean space. It has an increasing compact exhaustion with interiors covering the target. For example, when the complement is nonempty, use points of norm at most $n$ and distance at least $1/n$ from the complement. When the target is the whole space, use the closed balls of radius $n$. Every compact subset is contained in one exhaustion set. The uniform norm balls with radii $1/n$ on these compact sets give a countable neighborhood basis at each derivative in the compact-open topology. The countable product is first countable by taking finite intersections of preimages of those basis sets. Its induced topology on the smooth metrics is also first countable. The disk and reference unit sphere bundle are first countable, the latter by local bundle charts. Their product with the metric space of parameters, equipped with the chart topology just described, is first countable, and the admissible subspace inherits this property. Thus sequential convergence of the ordered ends suffices for their joint continuity.

### Step 3: Pass the common tracking estimates to a subsequential limit

Justification: Apply GE-S4-track to the metric sequence of such triples and its limit. The paths from Step 1 have the required unit-speed projections, so all rays have one factor $\lambda$ and one bound $D$. Take a subsequence on which the future circle endpoints converge. The auxiliary rays have the same initial points as the corresponding lifted paths. In the disk model a unit-speed ray from $a$ to $b$ is $t\mapsto m_a^{-1}(\tanh(t/2)m_a(b))$, with the fractional-linear map from the tracking proof. To see that every ray in the frozen specification is of this form, move $a$ to zero. Its distance from zero forces its norm to be $\tanh(t/2)$, and its pairwise distance formula forces equality in the Euclidean reverse triangle inequality for points at positive times. They therefore lie on the same radial half-line. Since initial points and ideal ends converge, these explicit rays converge uniformly on compact parameter intervals to the ray at the limit initial point with the subsequential ideal end.

For a fixed lifted time $s\ge0$, the track parameter on every auxiliary ray is at most $D+\lambda s$. For a fixed auxiliary time $t\ge0$, the parameter of a matching lifted point is at most $\lambda(D+t)$. These bounds follow by comparison with the common initial point. Extract matching parameters in these compact intervals, using uniform convergence of both path families on them. The continuous disk distance preserves the two track bounds in the limit.

### Step 4: Identify the subsequential ends and conclude joint continuity

Justification: Along the limit lifted future ray, a matching auxiliary parameter is at least $s/\lambda-D$ and tends to infinity. The auxiliary ray tends to the subsequential ideal end. The distance formula bounds the Euclidean separation of two points within $D$ by $\sinh(D/2)\sqrt{(1-|x|^2)(1-|y|^2)}$, so the lifted future ray has the same ideal limit. Uniqueness from Step 2 identifies it with the future value of the limiting initial triple. Every subsequence has a convergent further subsequence because the circle is compact. If the full sequence failed to converge to this value, a subsequence in the closed complement of a neighborhood would contradict the identification. The argument for the past uses the negative sign in the frozen tracking statement. Thus the map into the product of circles is continuous, and its lift to the open subspace of distinct pairs is continuous as well.

## Lean correspondence

Frozen target `GrassmannianYangyang.jointEndpointContinuity` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/JointEndpointContinuity.lean` (fingerprint `n1:000000004da5250e`) uses the subspace of metric, lifted footpoint and radially identified initial vector triples satisfying the incidence and no-conjugate-points conditions, giving a single continuous map into ordered distinct circle pairs whose values are the past and future limits of the lifted flow line. Provider `GrassmannianYangyang.Provider.jointEndpointContinuity` is implemented in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/JointEndpointContinuity.lean` (`layer: paper`), lifting `GrassmannianYangyang.Library.Measures.continuous_geodesic_from_reference` along `UniversalCover.isCoveringMap`, proving `FirstCountableTopology (SmoothMetric B M)` via `chartCkTopology_eq_induced`, and combining `GE-S4-track` and `GE-S4-diskGeometry`.

## Open issues

- [filled] Step 1 supplies the compact-open convergence hypothesis through a continuous covering lift.
- [filled] Step 2 explains why a sequential argument proves joint continuity for the frozen smooth metric topology. Step 3 derives the explicit dependence of the comparison rays on their initial points and ideal ends.

## Review log
- 2026-12-13 | reviewer: ctx_db0dc52b99e9 | scope: statement | verdict: pass | campaign/reviews/currents-lifted-endpoints-statement-v1.md
- 2026-12-13 | reviewer: ctx_d1e76c50f872 | scope: expansion | verdict: fail | campaign/reviews/currents-lifted-endpoints-expansion-v1.md
- 2026-12-13 | reviewer: ctx_75df0eeb10e7 | scope: expansion | verdict: pass | campaign/reviews/currents-joint-endpoint-expansion-v2.md
- 2026-12-14 | reviewer: ctx_7778417329de | scope: acceptance | verdict: pass | campaign/reviews/currents-end-acceptance-v1.md
