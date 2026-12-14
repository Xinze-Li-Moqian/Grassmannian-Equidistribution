# Statement Review: `main` line applications (`main-lineapplications-statement-v1`)

## Provenance

- **Date:** 2026-12-14
- **Reviewer:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Role / Stage:** `reviewer` / `statement` (independent; authored nothing in package `main`)
- **Orca Session:** `orca_session_id:01486b10-49a5-4e90-9a78-17e896f82479`
- **Terminal Handle:** `structworker_fd2888d5-346e-4277-966f-c4eb93d92f19`
- **Task / Dispatch:** `task_1a3b8e7b58d4` / `ctx_7f92fae9ca38`
- **Assigning Lead Session:** `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`
- **Independent Copy Targets:** intake `dispatch:ctx_6b3063b291d6`, coordinator `run:run_cef001381d97`

## Candidate Commit and Verified File Hashes

Verified with `campaign_ops.py receipt-hashes --commit b819780773ead7df1d55457a357bc174479ca1bc ...` (and confirmed identical to working-tree `shasum -a 256` before appending Review log lines):

- **Candidate commit:** `b819780773ead7df1d55457a357bc174479ca1bc` (`Prepare main statement candidates for review`)
- `ecf94ea60057d45b133d47ee442c528ad5aa2cc540e6bfdce790951464550108`  `blueprint/nodes/GE-S1-frame.md`
- `fe73f99a1cd58249dd1122e83feed1b991abd4ab1ed5c69a0292a1f298531438`  `blueprint/nodes/GE-S1-even.md`
- `fd7c0e0e53913e86020367d917671afb625e38ac8540c06b080edcdd556391d2`  `blueprint/nodes/GE-S1-disk.md`
- `b78d2ad357894730b6d1cc1e445c97316853cf85eb2fca5b989b09cbd786b0e4`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HalfTurn.lean`
- `a1e587104399497cba88c82afc4b70f4f8c230fd5b2fe277dfea51dcdd1646ea`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EvenTests.lean`
- `fea2e86751c05c42fb5bf55f79a043472cade7ed61a3834ca02ae895e2e92dc6`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskLimit.lean`

## Summary of Verdicts

| Node | Declaration | `--review --no-build` Check | Verdict |
| --- | --- | --- | --- |
| `GE-S1-frame` | `GrassmannianYangyang.halfTurn` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S1-even` | `GrassmannianYangyang.evenTests` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S1-disk` | `GrassmannianYangyang.diskLimit` | Exit 0, complete print, 0 elisions | **PASS** |

## Mechanical Statement Checks

Ran serially in `formalization_Yangyang/`:

1. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S1-frame --no-build` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 8 statement inputs (`GE-D1-line`, `GE-D1-law`, `GE-D1-angle`, `GE-D1-normal`, `GE-D1-sphere`, `GE-D1-lines`, `GE-D1-metric`, `GE-D1-base`) recorded `audited`. Division-by-zero check: denominators are `2 * π` and `π`, both strictly positive.
2. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S1-even --no-build` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 11 statement inputs (`GE-D1-metric`, `GE-D1-flow`, `GE-D1-orbit`, `GE-D1-projected`, `GE-D1-line`, `GE-D1-law`, `GE-D1-sym`, `GE-D1-liouville`, `GE-D1-sphere`, `GE-D1-lines`, `GE-D1-reverse`) recorded `audited`. Division-by-zero check: denominator is `2`, nonzero.
3. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S1-disk --no-build` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 11 statement inputs (`GE-D1-metric`, `GE-D1-flow`, `GE-D1-orbit`, `GE-D1-projected`, `GE-D1-line`, `GE-D1-law`, `GE-D1-sphere`, `GE-D1-lines`, `GE-D1-area`, `GE-D1-sym`, `GE-D1-reverse`) recorded `audited`. Division-by-zero check: denominator is `π * (area g : Measure M).real univ`, strictly positive since `M` is connected (hence nonempty) and `area g` is a finite open-positive measure.

## Node-by-Node Statement Review

### 1. `GE-S1-frame` (`GrassmannianYangyang.halfTurn`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S1-frame.md`, `overleaf/sections/01-introduction.tex:15-23` (`eq:liouville`), and `paper/sections/01-introduction.tex:19-28`. On a closed, connected, smooth 2-manifold `M` (no orientability assumption) with `g : SmoothMetric B M`:
  - **Full support:** `∀ U : Set Y, IsOpen U → U.Nonempty → 0 < Λ U` states that every nonempty open subset of `TangentLines g` has strictly positive `lineProbability g`-mass.
  - **Frame independence & half-turn normalization:** With `letI : R := ⟨g.toRiemannianMetric⟩` active before quantifying over `e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x`, `e` ranges over all `g`-orthonormal frames at `x` of either orientation (`O(2)`, including reflections). For every `f : C(Y, ℝ)` and `h t := f (lineProjection g (UnitTangent.framedDirection ⟨x, e⟩ (t : AddCircle (2 * π))))`, the theorem states:
    1. `(∫ t in 0..2*π, h t) / (2 * π) = (∫ t in 0..π, h t) / π` (half-turn normalization by `π`-periodicity of `lineProjection g ∘ framedDirection`), and
    2. `(∫ t in 0..π, h t) / π = ∫ z, f (lineProjection g z) ∂(angularLaw g x : Measure S)` (identifying the half-turn fibre average with the frame-independent uniform angular law at `x`).
  - **Note on base integration:** The outer disintegration over `areaProbability g` (`dA_g / A_g`) in `eq:liouville` is already encoded transparently in `lineProbability g = (mixture (areaProbability g) (angularLaw g)).map (lineProjection g)` (`GE-D1-law`, `GE-D1-liouville`, `GE-D1-normal`); `GE-D1-normal` and `GE-D1-base` remain listed in `statement_inputs` and imported by `HalfTurn.lean` without causing any statement defect.
- **Consumer interface:** Directly supplies the fibrewise half-turn formula and full support used by `GE-S1-disk`.
- **Adaptation markings:** `UnitTangent.framedLaw_eq`, `SmoothMetric.integral_liouville`, and `SmoothMetric.line_reverse` at `836d63c` are accurately marked `Adapt` as ingredients only.

### 2. `GE-S1-even` (`GrassmannianYangyang.evenTests`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S1-even.md` and `paper/sections/01-introduction.tex:83-91`. For any `g : SmoothMetric B M` and sequence `a : ℕ → MarkedOrbit g` satisfying `h : ProjectedEquidistributed a (lineProjection g) (lineProbability g)` (in particular, any metric and sequence from Theorem 1.1):
  - **Simultaneous marked traversal weighting:** The cumulative symmetrized probability at stage `n` is `GrassmannianEquidistribution.weightedProbability (Finset.range (n + 1)) (fun i ↦ (a i).period) _ _ (fun i ↦ symmetrizedOrbit (reversal g) (a i))`. By `weightedProbability` and `symmetrizedOrbit`, each orbit `a i` (for `i ∈ {0, ..., n}`) contributes its full marked period `(a i).period > 0` with equal weights `1/2` on the forward and reversed orientations, normalized by `∑ i ∈ Finset.range (n + 1), (a i).period`. Convergence `Tendsto ... atTop (𝓝 (liouville g))` in `ProbabilityMeasure (UnitSphere g)` is weak convergence on continuous tests to `liouville g`.
  - **Descent of the even part:** For every `f : C(S, ℝ)`, asserts `∃ F : C(Y, ℝ)` with `∀ z : S, F (lineProjection g z) = (f z + f (reversal g z)) / 2` and `(∫ y, F y ∂Λ) = ∫ z, f z ∂(liouville g : Measure S)`. This matches `f⁺(z) = (f(z) + f(-z)) / 2` and flip-invariance of `liouville g`.
- **Direct inputs & adaptation markings:** All 11 `statement_inputs` are audited and imported; `symmetrizedOrbit_map`, `UnitTangent.line_eq_iff`, and `SmoothMetric.line_eq_iff` at `836d63c` are accurately marked `Adapt` as ingredients only.

### 3. `GE-S1-disk` (`GrassmannianYangyang.diskLimit`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S1-disk.md` and `paper/sections/01-introduction.tex:47-53`. Given `h : ProjectedEquidistributed a (lineProjection g) (lineProbability g)`, a measurable set `D : Set M` with `A (frontier D) = 0`, `l r : ℝ` with `l ≤ r` and `r - l ≤ π`, any `J : Set ℝ` with `Ioo l r ⊆ J ⊆ Icc l r`, and any `e : ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x` such that `H (x, θ) := lineProjection g (UnitTangent.framedDirection ⟨x, e x⟩ θ)` is `ContinuousOn H (D ×ˢ univ)`, defines `W := H '' (D ×ˢ J)` and concludes:
  1. `Λ (frontier W) = 0` (`W` is a `Λ`-continuity set), and
  2. `Tendsto (fun n ↦ ((weightedProbability ... (fun i ↦ symmetrizedOrbit (reversal g) (a i))).map (lineProjection g) : Measure Y).real W) atTop (𝓝 (A.real D * (r - l) / (π * A.real univ)))`.
- **Continuity set, frame generality, and endpoint / degenerate-length checks:**
  - **Smoothly bounded framed disks covered:** Every smoothly bounded disk `D` is measurable with `A (frontier D) = 0`, and any continuous local orthonormal frame on `D` extends pointwise outside `D` (via `frameAtPoint`, with no continuity needed outside `D`, hence valid on nonorientable surfaces) to a global dependent function `e` satisfying `ContinuousOn H (D ×ˢ univ)`.
  - **Frontier nullity:** On the open set `interior D`, `H` descends to a homeomorphism `(interior D) × (ℝ/πℤ) ≃ₜ π⁻¹(interior D)`, so `(frontier W) ∩ π⁻¹(interior D)` is contained in the union of the two continuous angle-endpoint graphs over `interior D` (each fibre-null for `angularLaw g x`), `(frontier W) ∩ π⁻¹((closure D)ᶜ) = ∅`, and `(frontier W) ∩ π⁻¹(frontier D) ⊆ π⁻¹(frontier D)` (base-null since `A (frontier D) = 0`). Thus `Λ (frontier W) = 0` holds unconditionally.
  - **Intervals of length `0` (`l = r`):** Both `J = ∅` (`W = ∅`) and `J = {l}` (`W` is a single continuous graph over `D`) satisfy `Λ (frontier W) = 0` and `Λ.real W = 0 = A.real D * 0 / (π * A.real univ)`.
  - **Intervals of length `π` (`r - l = π`):** For `J = Ioo l (l + π)`, `W ∩ π⁻¹(interior D)` omits only the single graph `θ = l` (so `frontier W` is null and `Λ.real W = A.real D / A.real univ`); for `J ∈ {Ico l (l + π), Ioc l (l + π), Icc l (l + π)}`, `W = π⁻¹(D)` with `frontier W = π⁻¹(frontier D)` null and `Λ.real W = A.real D / A.real univ = A.real D * π / (π * A.real univ)`.
  - **All endpoint conventions & wrap-around arcs:** Because `l, r : ℝ` are unconstrained modulo `π` apart from `0 ≤ r - l ≤ π`, every arc on `ℝ/πℤ` and every endpoint inclusion/exclusion (`Ioo`, `Ico`, `Ioc`, `Icc`) is covered. Using `Measure.real` (outer measure) in `Tendsto` is sound without a separate `MeasurableSet W` proof because Portmanteau bounds `interior W ⊆ W ⊆ closure W` and `Λ (frontier W) = 0`.
  - **Length-fraction weighting:** By `symmetrizedOrbit_map` and `map_weightedProbability`, pushing forward the period-weighted cumulative symmetrized probability by `lineProjection g` yields the exact cumulative length fraction spent in `W` across `Finset.range (n + 1)`.
- **Direct inputs & adaptation markings:** All 11 `statement_inputs` are audited and imported; `Lean correspondence` is accurately marked `Open`.

## Scope Not Checked

- This is a **statement review only**. No proofs, proof sketches, full builds, axiom closures (`--lean` / `--deep`), or edits to `formalization/` or `formalization_Yangyang/` were performed.
