---
id: GE-S1-disk
kind: step
status: audited
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:47-53"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-sphere, GE-D1-lines, GE-D1-area, GE-D1-sym, GE-D1-reverse]
proof_inputs: [GE-S1-frame, GE-D1-angle]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.diskLimit
lean_module: GrassmannianYangyang.Frozen.Paper.DiskLimit
lean_fingerprint: n1:00000000c34cb039
layer: paper
provider_target: GrassmannianYangyang.Provider.diskLimit
provider_module: GrassmannianYangyang.Provider.Paper.DiskLimit
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-disk: Disk and angle continuity sets

## Statement

For a sequence satisfying the continuous-test limit and a smoothly bounded framed disk D, the length fraction with line angle in an interval I modulo π tends to Area(D)|I|/(π A_g). Boundaries have zero limiting mass.

Here |I| is angular length on ℝ/πℤ. The assertion holds for any inclusion or exclusion of the interval endpoints.

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md).

## Proof

Outline. Compute the mass using fibre coordinates on the interior and discard the area-null frontier of the base. This handles the full measurable-domain hypothesis and all endpoint conventions in paper/sections/01-introduction.tex:47–53.

### Step 1: Identify the interior trivialization

Justification: Let $π_Y$ send a line to its footpoint. On the interior of $D$, the given continuous line map $H$ is periodic modulo $π$ and descends to a continuous map from the product with the angle circle of period $π$. Continuity follows since the open quotient in the second coordinate remains open after taking the product. This map is a fibrewise bijection by orthonormality. Restricting it over any compact neighborhood contained in the interior gives a continuous bijection from a compact space onto a Hausdorff space, hence a homeomorphism. Such neighborhoods cover the interior, giving a product chart there without any frame extension across the frontier.

### Step 2: Compute the continuity set and its mass

Justification: The image of $J$ in the angle circle is Borel, differing from the open arc by at most the two endpoint classes. Its boundary is contained in these classes, even for length zero or $π$. Its normalized angular mass is $(r-l)/π$ by using the fundamental interval starting at $l$. By Step 1, above the interior the frontier of $W$ can only occur at those endpoint classes. Outside the closure of $D$, the inverse image of the open exterior misses $W$.

By [GE-S1-frame](GE-S1-frame.md) the fibre line law equals the image of normalized half-turn length, since the two probabilities agree on every continuous line test. Use the disintegration underlying GrassmannianEquidistribution.SmoothMetric.integral_liouville and GrassmannianEquidistribution.UnitTangent.framedLaw_eq, extending continuous-test equalities to Borel laws by uniqueness of finite measures. The inverse image of the base frontier is null by the marginal and the hypothesis. The remaining frontier has zero conditional mass by the finite endpoint bound. Integrating over the interior gives $Λ(W)=A(D)(r-l)/(π A(M))$ in real masses. Indeed the interior part is Borel in the product chart and the remainder lies in a Borel null set, so monotonicity and subadditivity suffice even for outer measure.

### Step 3: Apply weak convergence at this set

Justification: For each continuous line test the integral against the displayed projected weighted probability is exactly the cumulative quotient in the hypothesis. Reversal keeps the line, and each positive period weight cancels the orbit normalization. Hence these probabilities tend weakly to $Λ$ on the compact line space. Apply the open lower and closed upper bounds to the interior and closure of $W$. Their limiting masses coincide by Step 2. Squeezing gives the claimed convergence of real masses, with no requirement that a finite-stage orbit misses the boundary.

## Lean correspondence

- Provider module: `GrassmannianYangyang.Provider.Paper.DiskLimit`
- Provider declaration: `GrassmannianYangyang.Provider.diskLimit` (exact signature match for `GrassmannianYangyang.diskLimit` in `GrassmannianYangyang.Frozen.Paper.DiskLimit`; unconditional, zero `sorry`)
- Step 1: `framedLine_eq_iff`, `framedLineDescend`, `interiorTrivialization`, `isOpen_framedLineDescend_image`, `measurableSet_framedLineDescend_closed`
- Step 2: `haarAddCircle_singleton`, `haarAddCircle_mk_Ioo`, `frontier_mk_subset`, `frontier_and_sandwich_W`, `fiber_line_law_eq` (via `GrassmannianYangyang.halfTurn` from `GE-S1-frame`), `lineProbability_apply_eq_lintegral`, `lineProbability_null_boundary_pieces`, `lineProbability_frontier_and_mass`
- Step 3: `tendsto_projected_weightedProbability`, `diskLimit` (via `MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto'`)

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_7f92fae9ca38 | scope: statement | verdict: pass | campaign/reviews/main-lineapplications-statement-v1.md
- 2026-12-14 | reviewer: ctx_0e94e12c86f6 | scope: acceptance | verdict: pass | campaign/reviews/lead2-s1-disk-acceptance-v1.md
