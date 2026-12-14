# currents: GE-S4-diverge acceptance review (v1)

Verdict: **GE-S4-diverge: PASS**, conditional on exactly the external stub GE-X-morseTracking (not complete; not auditable while it remains).

## Identity and provenance

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Dispatch: ctx_a0dcb7270d8f; Task: task_1c4aa749a516; review Run: run:run_725f39f66e37.
- Assigning lead: Lead 7 (Task task_5dbc3fe000c8 / Dispatch ctx_c7d0b222b5f9, paper Run run:run_cef001381d97).
- Independence: I authored nothing in the currents package and made no proof contribution.

## Reviewed versions

Candidate commit (branch formalize-thm11):

9522ad9d6afaf8d09db0a9123e59d5c1e7712d2c

The integration manifest records the commit below. `git diff --stat` between it and the candidate touches only GE-S4-radon files and the manifest, so no GE-S4-diverge file differs:

951ecf8741cd6d2787974c29dde029f5bbbb834e

Hashes of the reviewed blobs, from `campaign_ops.py receipt-hashes --commit 9522ad9d6afaf8d09db0a9123e59d5c1e7712d2c ...`:

```
sha256 263b16cc371cb32af192b6081ef2da61e5899b6e5607f0783f364e83e2bc5166  blueprint/nodes/GE-S4-diverge.md
sha256 1c503ec2697a8a4ffa4a447397c86b0d8e7a183e6cce81b0777708e96e9d4b2c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectingLinesDisjointEndpoints.lean
sha256 6729677382c09796305d28d2859645650088c0729c760d4344905b0fefd87c09  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IntersectingLinesDisjointEndpoints.lean
sha256 5fae6b6d7bf0b734aea0d73295b1a6fa35755b7e764360733b670f63ac00c281  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IntersectingLinesDisjointEndpoints/Analysis.lean
sha256 7c4b526be6923738351c376c4ef7c46956989bdea44ee143a9c5dcad65c30d8d  campaign/reviews/currents-diverge-integration.json
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
sha256 22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734  audit/CLOSING_LEMMA.md
sha256 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55  blueprint/nodes/GE-X-morseTracking.md
```

Mechanical status is taken from the integration manifest (verdict PASS; conditional_on = {GE-S4-diverge: [GE-X-morseTracking]}). As instructed, I did not run `lake build` or repeat the checker's checks.

## Findings

### 1. Source fidelity (paper/sections/04-currents.tex:91-99, audit/CLOSING_LEMMA.md:198-199)

The paper (lines 94-99) says: "Intersecting lines have no common ideal endpoint. Otherwise the two rays from their intersection to that endpoint would be at bounded Hausdorff distance by tracking, hence at bounded distance at equal times by minimization and the triangle inequality. But by Green's divergence theorem \cite{Green1954}, in the uniform form of \cite[Proposition~A.1]{MR}, distinct rays from a point diverge." The audit (line 198) says the same, and the "Independent divergence check" bullet (line 199) gives a direct polar-coordinate proof of divergence.

The frozen theorem `GrassmannianYangyang.intersectingLinesDisjointEndpoints` states the same thing.
- g has NoConjugatePoints.
- c and d are continuous paths in the disk. Each path projects, through e.symm and UniversalCover.proj, to the base projection of the unit-speed flow of g. These are lifted g-lines.
- Distinctness is `range c ≠ range d`. This identifies parameter translates and reversals of the same line, which is the right notion of "distinct lines".
- Intersection is `∃ s t, c s = d t`.
- Endpoints are the atBot/atTop limits on the unit circle.
- The conclusion is `Disjoint {a, b} {a', b'}` of unordered endpoint sets.

PASS.

Hypotheses not in the paper's wording:
- The Lean statement does not assume χ(M)<0 or orientability. Instead it hypothesises a homeomorphism e from the universal cover to the disk under which the h-lifted Riemannian distance equals the Poincaré distance. That hypothesis forces h to lift to the hyperbolic plane. It is the fixed auxiliary hyperbolic metric of the Conventions, and the statement is otherwise more general.
- The paper passes to the orientation cover. The Lean statement and proof work directly on the universal cover, which is orientable, so nothing is lost.

### 2. Poincaré formula, Real.sqrt and division by zero

The frozen distance is `2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))`. This is the correct disk distance: cosh d = 1 + 2|z−w|²/((1−|z|²)(1−|w|²)) is equivalent to sinh(d/2) = |z−w|/√((1−|z|²)(1−|w|²)).

Both `z = (e x).val` and `w = (e y).val` lie in `Metric.ball 0 1`, because e maps into the subtype disk. So the radicand is strictly positive. Real.sqrt never truncates a negative value, and the denominator is never 0. No junk-value case of Real.sqrt or `x / 0` is reachable. PASS.

### 3. External stub conditionality

The only sorry in the dependency route is GE-X-morseTracking (`GrassmannianYangyang.externalMorseTracking`, `external: true`). It enters only through the proof input GE-S4-track, whose proof_inputs list GE-X-morseTracking.

grep finds no sorry, admit, axiom or native_decide in either provider file. The manifest's conditional_on lists exactly this stub.

The stub's frozen statement is Gouëzel–Shchur, Theorem 1.1:
- 4-point Gromov δ-hyperbolicity;
- a (L, C)-quasi-geodesic f on `[a, b]`;
- an isometric segment c on `[0, dist (f a) (f b)]` from `f a` to `f b`;
- `hausdorffDist ≤ 92 L²(C+δ)`.

This is the cited result. It was statement-reviewed by ctx_5a844ccc4a16. The image of f is bounded by the upper quasi-geodesic bound, so Metric.hausdorffDist does not hit its infinite-distance junk value.

The paper's citations Cite-P4-97 (Green1954) and Cite-P4-98 (MR Prop. A.1) are **not** stubbed. Divergence is proved directly, following the audit's independent check (line 199). That is legitimate and removes a dependency. Accepted as conditional on exactly **GE-X-morseTracking**.

### 4. Mathematical route and API, against the passed expansion (ctx_d1e76c50f872)

Main provider file:
- common_end_bdd_dh (Step 1). It applies uniformHyperbolicTracking to the constant metric family `fun _ ↦ g`, with signs ε chosen so that each line's ray goes to the common ideal end. It uses diskGeometry's uniqueness of the ideal ray from a point (huniq) to identify the two auxiliary rays (`l₁ = l₂`). This gives a 2D bound on the hyperbolic matching.
- false_of_bdd_dh_matching (Step 1, continued):
  - coverComparison on `{g}` converts the hyperbolic bound to a lifted g-distance bound.
  - universalCoverMinimization (rays minimize) plus the reverse triangle inequality bounds |t−s|, which gives the equal-time bound 2·scale'·B_h.
  - Distinct initial vectors come from range inequality via the exp representation of both rays. This matches the expansion's "uniqueness of the lifted initial value problem".
- isNormalDomain_univ_universalCover: exp is a global normal domain. It uses GE-S4-min bijectivity and local diffeomorphism from no conjugate points, as in Step 2's "global exponential coordinates".
- exists_companion_jacobi builds the companion b as the polar Jacobian centred at γ(−1). tendsto_polarJacobian_atTop combines:
  - the Wronskian bound integral_inv_sq_le_of_wronskian, with exactly the bound b(1)/(b(0)j(1)) of Step 2;
  - the Riccati bound abs_deriv_le_of_second_deriv_le (Step 3), with A = max 5 (√(2K₀)+1), consistent with A > max(4, √(2K₀));
  - tendsto_atTop_of_integral_inv_sq_bdd.
  Curvature is `scalarCurvature/2`, which is the Gaussian curvature in dimension 2. It is bounded via compactness of M and scalarCurvature_universalCover.
- not_bdd_dist_two_rays (Step 4):
  - rat_tail_iInf_properties gives a measurable tail infimum over rationals, matching Step 4's "countable dense set".
  - arc_min_le_of_dist_lt uses connector_polar_lift and polar_speed_ge_jacobian_mul_abs_deriv for the polar line element. It also uses arc_integral_lower_bound for the lesser of the two complementary arcs, with winding allowed.
  - Fatou (lintegral_liminf_le) forces both arc integrals to ∞.

The Analysis file exports one-dimensional lemmas (Wronskian, Riccati, growth, continuous_sInf_Icc, angle lift, arc bound, circle angles) under the namespace GrassmannianYangyang.Provider.IntersectingLinesAnalysis. Their hypotheses are explicit and minimal, and they are reusable. The private geometric helpers in the main file are appropriately scoped.

The route matches the four expansion steps and the node's Lean correspondence paragraph. Every cited frozen input (GE-S4-track, GE-S4-min, GE-S4-diskGeometry, GE-S4-coverComparison) is used in the case the step states. PASS.

Minor, non-blocking:
- Step 4 in the node says "piecewise smooth paths", but the Lean connectors are C¹ (`ContMDiff ... 1`). This works only because the project's Riemannian distance is approximated by such curves (compiled).
- The node prose could note this; no change is required.

### 5. Freeze/provider chronology

The node was frozen at commit 92cecedf4, 2026-12-13T22:18:12-05:00 ("Freeze GE-S4-diverge after its independent statement review"). The provider and Analysis files were first created at commit 8d7304657, 2026-12-14T01:19:28-05:00. `git merge-base --is-ancestor 92cecedf4 8d7304657` succeeds.

The frozen Lean file has two commits:
- a92dfb490, which prepared the statement;
- bc686a262, whose diff only adds the provider import and replaces `by sorry` by `Provider.intersectingLinesDisjointEndpoints x₀ g h hg`.

The theorem type is unchanged. PASS.

## Not checked

- I did not run `lake build`, the axiom check or `check_blueprint.py --lean`. Compilation, holes, joint import, import closure and config pins rest on the integration manifest.
- I did not re-verify the content of GE-S4-track, GE-S4-min, GE-S4-diskGeometry and GE-S4-coverComparison. They are accepted or audited inputs; I checked only that the cases used match their frozen conclusions as consumed.
- I did not re-review the cited Gouëzel–Shchur PDF; I relied on the passed statement review of GE-X-morseTracking.
- I did not line-by-line check the Lean proof terms inside the scalar ODE lemmas beyond their statements; their correctness is mechanical.

## Name check

I ran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/currents-diverge-acceptance-v1.md` from formalization_Yangyang. It printed:

`OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`

Run from the project root, the same check reports both names as unresolved, because it does not search the lake_dir sources. Private helpers and Mathlib identifiers are written in this report without backticks.
