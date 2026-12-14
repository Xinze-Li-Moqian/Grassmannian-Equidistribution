# Currents · Tracking inputs and tangencies statement review v1

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_25f6878c1550`, Dispatch `ctx_6270689aa859`, session `orca_session_id:962c7cfc-1cf6-4766-ac19-a366bafb20bc`, terminal `structworker_ccfb4a25-3a04-4ffe-aa08-e2ff8b0e7273`, assigning lead Run `run:run_9f77944b8d22` (source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdicts

- `GE-S4-coverComparison` (`GrassmannianYangyang.coverComparison`): **PASS**
- `GE-S4-diskGeometry` (`GrassmannianYangyang.diskGeometry`): **PASS**
- `GE-S4-tangent` (`GrassmannianYangyang.mixedTangenciesNull`): **PASS**

## Candidate and print-log receipts

Candidate commit: `a4bff9635077e440f051a739593a3183a4ed68c3`.

Node and Lean files (computed by `campaign_ops.py receipt-hashes --commit a4bff9635077e440f051a739593a3183a4ed68c3 blueprint/nodes/GE-S4-coverComparison.md blueprint/nodes/GE-S4-diskGeometry.md blueprint/nodes/GE-S4-tangent.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CoverComparison.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedTangenciesNull.lean`; working-tree diff vs candidate was empty for all 6 files before appending verdict lines):

```
commit a4bff9635077e440f051a739593a3183a4ed68c3
sha256 7020e61b630771b64a03789bde048a677ebb6bcc6d538b928aa0b468be8ebea0  blueprint/nodes/GE-S4-coverComparison.md
sha256 a9310750b88448ceb90ea5927e9d5695060552f7c195f3aca54ba4138f8b25ea  blueprint/nodes/GE-S4-diskGeometry.md
sha256 8a4f70f4f5b9431903683a0c9723d891e8bc9869c448c97fa48e9ca3de57a8a7  blueprint/nodes/GE-S4-tangent.md
sha256 88fc2653eead46e093cf6db6adbcc65d4bc69fe094d6e4a745825dc237d3fec0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CoverComparison.lean
sha256 881069cac1bd19a36f4ce892503f801accf7c8699321725c01eaef51e77bad5d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean
sha256 efad294a29ec283188f4a9eb7cae084759abf5aafd5971c234932f09af750bd6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedTangenciesNull.lean
```

Saved `--review` print logs and `--check-print` logs (all verified by `shasum -a 256` against each `-print-check.log`; all report `0 elisions, 0 printer failures/fallbacks, 0 Lean errors`):

- `formalization_Yangyang/.lake/logs/currents-GE-S4-coverComparison-review.log`: `sha256 11ae042c53b94d242b7e4b0cbd5283e1b8bbbbea654c36143663f1d8db3a5f1c` (2911 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-diskGeometry-review.log`: `sha256 60b67bf8497cce2c4b87eec7e58fcda00719a026cbc13c1badbc788c6c35dce9` (7074 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-tangent-review.log`: `sha256 1cca0114d3da19d5e33a84850fd362eb6aa42ce82d615f49970f46c3f58fcb3d` (14735 bytes)

## Node-by-node comparison

### 1. `GE-S4-coverComparison` (`GrassmannianYangyang.coverComparison`) — PASS

- **Source / consumer:** Internal tracking child (`variant: project`), sole consumer `GE-S4-track` (Steps 1–2, `paper/sections/04-currents.tex:65-71, 78-85`), `blueprint/nodes/GE-S4-coverComparison.md`.
- **Statement check:**
  - Base manifold: compact, connected, Hausdorff, second-countable smooth boundaryless surface (`Fact (finrank ℝ B = 2)`), basepoint `o : M`, fixed `h : SmoothMetric B M`, and compact family `K : Set (SmoothMetric B M)` with `IsCompact K` in the scoped chart smooth topology (matching `GE-D1-metric` and `GE-S4-track`).
  - Pullback norms and distances: `liftedNorm g x v = √((g.universalCover o).inner x v v)` uses the common tangent bundle `TangentSpace 𝓘(ℝ, B) x` on `UniversalCover o`; `liftedDistance g x y` constructs the local `RiemannianBundle` instance `⟨(g.universalCover o).toRiemannianMetric⟩` and evaluates `Manifold.riemannianEDist 𝓘(ℝ, B) x y`, matching `GE-S4-track`'s `RiemannianBundle` and `riemannianEDist` setup.
  - Conclusion: produces a single `scale : ℝ` with `1 ≤ scale` such that for every `g ∈ K`, every `x : UniversalCover o`, `v : TangentSpace 𝓘(ℝ, B) x`, `scale⁻¹ * liftedNorm h x v ≤ liftedNorm g x v ≤ scale * liftedNorm h x v`, and for all `x y : UniversalCover o`, `ENNReal.ofReal scale⁻¹ * liftedDistance h x y ≤ liftedDistance g x y ≤ ENNReal.ofReal scale * liftedDistance h x y`.
- **Checked Lean edge-case flags:** invZero is harmless because `1 ≤ scale` forces `scale ≠ 0` (`scale⁻¹ > 0`); `Real.sqrt` is applied only to the positive-definite pulled-back inner product `(g.universalCover o).inner x v v ≥ 0`. Empty `K` is satisfied by `scale = 1`.
- **Assessment:** Exact match with Statement, Conventions, and `GE-S4-track` Step 1.

### 2. `GE-S4-diskGeometry` (`GrassmannianYangyang.diskGeometry`) — PASS

- **Source / consumer:** Internal tracking child (`variant: project`), sole consumer `GE-S4-track` (Steps 1–2, `paper/sections/04-currents.tex:65-71, 78-85`), `blueprint/nodes/GE-S4-diskGeometry.md`.
- **Statement check:**
  - Explicit formulas on `disk := Metric.ball (0 : ℂ) 1`, `circle := Metric.sphere (0 : ℂ) 1`, `ray := Set.Ici (0 : ℝ)`:
    - Poincaré distance `d z w = 2 * Real.arsinh (‖z - w‖ / √((1 - ‖z‖^2) * (1 - ‖w‖^2)))`, matching `GE-S4-hyp` and `GE-S4-track`.
    - Gromov product `gp z w o = (d z o + d w o - d z w) / 2`, matching Conventions, `GE-X-morseTracking`, and `GE-S4-track`.
    - Möbius maps `move a z = (z - a) / (1 - star a * z)` and `back a z = (z + a) / (1 + star a * z)` (`m_a` and `m_a⁻¹`, algebraically inverse on the closed disk).
  - Proper metric structure: `∃ μ : MetricSpace disk` whose topology equals the subspace topology of `disk ⊆ ℂ`, satisfying `@ProperSpace disk μ.toPseudoMetricSpace` and `μ.toDist.dist x y = d x y`.
  - Gromov hyperbolicity: `∀ x y z o : disk, min (gp x y o) (gp y z o) - Real.log 64 ≤ gp x z o`, matching `GE-S4-track` Step 2 and `GE-X-morseTracking` with `δ = log 64`.
  - Jointly continuous isometric real lines: `∃ line : C(disk × circle × ℝ, disk)` with `(line (a, u, t)).val = back a ((Real.tanh (t / 2) : ℂ) * u.val)`, `line (a, u, 0) = a`, unit-speed isometry `d (line (a, u, s)) (line (a, u, t)) = |t - s|`, ideal ends `back a (-u.val) ∈ circle` as `t → -∞` and `back a u.val ∈ circle` as `t → +∞`.
  - Ordered pairs: `∀ x y : disk, x ≠ y → ∃ (u : circle) (t : ℝ), 0 < t ∧ line (x, u, t) = y`.
  - Unit-speed rays: for any `c : C(ray, disk)` with `c ⟨0, le_rfl⟩ = a` and `d (c s) (c t) = |t - s|`, asserts `∃! u : circle, ∀ t : ray, c t = line (a, u, t.val)` and that if `Tendsto (fun t : ray ↦ (c t).val) atTop (𝓝 b.val)` for `b : circle`, then `(c t).val = back a ((Real.tanh (t.val / 2) : ℂ) * move a b.val)`.
- **Checked Lean edge-case flags:** divByZero and `Real.sqrt` occur only with strictly positive denominators (`√((1 - ‖z‖^2)(1 - ‖w‖^2)) > 0`, `2 ≠ 0`, `1 ± star a * z ≠ 0` for `‖a‖ < 1`, `‖z‖ ≤ 1`); `Real.log` is applied only to `64 > 0`.
- **Assessment:** Exact match with Statement, Conventions, `GE-X-morseTracking`, and `GE-S4-track`.

### 3. `GE-S4-tangent` (`GrassmannianYangyang.mixedTangenciesNull`) — PASS

- **Source / consumer:** `paper/sections/04-currents.tex:219-225` (`§4 lem:length-bound`), `blueprint/nodes/GE-S4-tangent.md`, consumer `GE-S4-count`.
- **Statement check:**
  - Setup: closed, connected, Hausdorff, second-countable, Borel smooth surface (`Fact (finrank ℝ B = 2)`), two metrics `g, h : SmoothMetric B M` with `NoConjugatePoints g` and `NoConjugatePoints h`, auxiliary hyperbolic metric `k : SmoothMetric B M` with disk homeomorphism `e : UniversalCover o ≃ₜ disk`, covering map `p : C(disk, M)` (`hp : IsCoveringMap p`, `p (e x) = UniversalCover.proj x`), Poincaré distance identity for `k.universalCover o`, and compatible `deck`, `boundary`, `action` on `closedDisk`, `circle`, and `E`, matching `GE-S4-count`.
  - Explicit predicates:
    - Actual lifted lines: `isLiftG c v := ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)` and `isLiftH d w := ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t w)` on `paths := C(ℝ, disk)` with `borel` σ-algebra.
    - Unordered ideal endpoints: `hasEnds c x` via limits `a, b : ℂ` as `t → -∞` / `t → +∞` with `(a + b, a * b) = x.val` (automatically forcing distinct points on `circle` from `x : E`).
    - Linked pairs: `linked := (currentIntersection action).1`.
  - Clause 1 (meeting forced by linked endpoints): for any lifted `g`-line `(c, v, x)` and lifted `h`-line `(d, w, y)` with `(x, y) ∈ linked`, `∃ s t : ℝ, c s = d t`.
  - Clause 2 (tangency set is transverse `L_h`-null and a.e. linked line crosses transversely): for any unpacked Liouville current/transverse witness `(C, τ, ends, initial)` with `liouvilleCurrent h p hp C`, `(endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ`, `Measurable ends`, `∀ᵐ d ∂τ, hasEnds d (ends d)`, `τ.map ends = C`, `Measurable initial`, `∀ᵐ d ∂τ, isLiftH d (initial d)`:
    - `tangent w s t` compares `radial g h (geodesicFlow g s v)` to `geodesicFlow h t w` or `reversal h (geodesicFlow h t w)` in `UnitSphere h` (exact collinearity of tangent directions at `c s = d t`, in either orientation).
    - `tangentLines := {d | isLiftH d (initial d) ∧ ∃ s t : ℝ, c s = d t ∧ tangent (initial d) s t}`.
    - Concludes `τ tangentLines = 0` and `∀ᵐ d ∂τ, (x, ends d) ∈ linked → ∃ s t : ℝ, c s = d t ∧ ¬tangent (initial d) s t`.
  - Note on `initial`: because `p` is a covering map, `isLiftH d w` uniquely determines `w` from `d`, so `initial` is `τ`-a.e. unique and compatible with the witness inside `(endpointCurrent h p hp).2.1`.
- **Checked Lean edge-case flags:** divByZero and `Real.sqrt` occur only in the Poincaré disk distance hypothesis on `Metric.ball (0 : ℂ) 1`, where `(1 - ‖z‖^2) * (1 - ‖w‖^2) > 0`.
- **Assessment:** Faithful to `paper/sections/04-currents.tex:219-225`, Statement, Conventions, and `GE-S4-count`.

## What was not checked

- No Lake build, compilation, or proof verification was performed (statement-stage review only, using validated `--review` / `--check-print` logs and pinned candidate blobs).
- No expansion or proof-sketch check was performed (those belong to the expansion/proof stages).
