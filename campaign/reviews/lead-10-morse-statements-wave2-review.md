# Lead 10 Morse Statement Review (Wave 2)

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / effort `default`, role `reviewer`, stage `statement`
- **Session / Task / Dispatch / Terminal:** `orca_session_id:633d7c0f-189e-4ab6-8878-d50a813f9c68` / `task_57f1bf6ea3be` / `ctx_14a975911418` / `structworker_d903d5b0-586d-405a-9260-da0449c379c7`
- **Independence:** Fresh review session; authored nothing in package `literature` or the candidate commit.
- **Package / Scope:** `literature` / pre-freeze `statement` review of 12 wave-2 statement candidates supporting `GE-X-morseTracking` (`GE-X-morse-Geodesic` and `GE-X-morse-SegmentBetween` prioritized first due to their downstream gates).
- **Assigning lead:** Run `run:run_e27c9cc4c701` (source Task `task_246afa2aa004`, Dispatch `ctx_ba3e352a9d6f`)
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`
- **Reviewed candidate commit:** `e813b66ab1b9ecec7e11627a678de9703ad51c73` (`Prepare the second batch of Morse tracking statements`)

## Summary Verdicts

| # | Node ID | Lean Declaration | Module | Verdict |
| --- | --- | --- | --- | --- |
| 1 | `GE-X-morse-Geodesic` | `GrassmannianYangyang.Hyperbolic.HasSegments` | `GrassmannianYangyang.Frozen.Hyperbolic.Geodesic` | **PASS** |
| 2 | `GE-X-morse-SegmentBetween` | `GrassmannianYangyang.Hyperbolic.SegmentBetween` | `GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween` | **PASS** |
| 3 | `GE-X-morse-FourPoint` | `GrassmannianYangyang.Hyperbolic.productBound_iff_fourPoint` | `GrassmannianYangyang.Frozen.Hyperbolic.FourPoint` | **PASS** |
| 4 | `GE-X-morse-TriangleSide` | `GrassmannianYangyang.Hyperbolic.triangleSideBounds` | `GrassmannianYangyang.Frozen.Hyperbolic.TriangleSide` | **PASS** |
| 5 | `GE-X-morse-ThickProjection` | `GrassmannianYangyang.Hyperbolic.thickProjection` | `GrassmannianYangyang.Frozen.Hyperbolic.ThickProjection` | **PASS** |
| 6 | `GE-X-morse-ReverseTracking` | `GrassmannianYangyang.Hyperbolic.continuousReverseTracking` | `GrassmannianYangyang.Frozen.Hyperbolic.ReverseTracking` | **PASS** |
| 7 | `GE-X-morse-ReplacementUpper` | `GrassmannianYangyang.Hyperbolic.replacementUpper` | `GrassmannianYangyang.Frozen.Hyperbolic.ReplacementUpper` | **PASS** |
| 8 | `GE-X-morse-ReplacementLower` | `GrassmannianYangyang.Hyperbolic.replacementLower` | `GrassmannianYangyang.Frozen.Hyperbolic.ReplacementLower` | **PASS** |
| 9 | `GE-X-morse-TightRetraction` | `GrassmannianYangyang.Hyperbolic.existsTightRetraction` | `GrassmannianYangyang.Frozen.Hyperbolic.TightRetraction` | **PASS** |
| 10 | `GE-X-morse-TightMetric` | `GrassmannianYangyang.Hyperbolic.tightMetricBounds` | `GrassmannianYangyang.Frozen.Hyperbolic.TightMetric` | **PASS** |
| 11 | `GE-X-morse-TightGeodesic` | `GrassmannianYangyang.Hyperbolic.tightGeodesic` | `GrassmannianYangyang.Frozen.Hyperbolic.TightGeodesic` | **PASS** |
| 12 | `GE-X-morse-TightFourPoint` | `GrassmannianYangyang.Hyperbolic.tightFourPoint` | `GrassmannianYangyang.Frozen.Hyperbolic.TightFourPoint` | **PASS** |

All 12 statement candidates **PASS** independent pre-freeze statement review.

## Reviewed Candidate Hashes

Computed via `campaign_ops.py receipt-hashes --commit e813b66ab1b9ecec7e11627a678de9703ad51c73 ...`:

```text
commit e813b66ab1b9ecec7e11627a678de9703ad51c73
sha256 90e67f808e43daa8cfb0e9e6eac068f1902c86222efea56204dc4ad27565fa75  blueprint/nodes/GE-X-morse-Geodesic.md
sha256 fcfa6fc8870d0b93470312d72a23f16083b295f9d9e28fa3e18dff3d67a34cd8  blueprint/nodes/GE-X-morse-SegmentBetween.md
sha256 27a9fd78934dc46cb846abb7089cc9b42c46889614c4303bb01acce665fd132c  blueprint/nodes/GE-X-morse-FourPoint.md
sha256 6983060f6888fe7cdda51a1368d808c8b6264b3a23c4e366e96f309c81b49d45  blueprint/nodes/GE-X-morse-TriangleSide.md
sha256 8139afeded99d4ab97168837d4c41262cf379359e6b365affc8e8f603e6d0b78  blueprint/nodes/GE-X-morse-ThickProjection.md
sha256 6265ee9ed047766013621ca8519f170384adf1bd4adf92adede7c1d8ac345324  blueprint/nodes/GE-X-morse-ReverseTracking.md
sha256 7699fa277cc00b63f63c962384b2ac8fb2eaf1e6f24391de2bee5e7b0d1c8eb8  blueprint/nodes/GE-X-morse-ReplacementUpper.md
sha256 d5f045846654f5212b6b47807e07883f78c3671cf1ac1f9de11ada9d14eca92e  blueprint/nodes/GE-X-morse-ReplacementLower.md
sha256 838d1f35a1793ca6cbd09fd3893972e78370f79691e006551334231da2c632af  blueprint/nodes/GE-X-morse-TightRetraction.md
sha256 d44d419e9b6a716876427d4b46d57ffb75a3c4dae88d799e8a02c81219d481ac  blueprint/nodes/GE-X-morse-TightMetric.md
sha256 99b2d2567751b1e1a53485d647b5c6220bd0bb2954ebe2a2d92d789da4485045  blueprint/nodes/GE-X-morse-TightGeodesic.md
sha256 30cc97c240f553f39b91e679f390ac95407e2338f59739a840211b5ef47b5794  blueprint/nodes/GE-X-morse-TightFourPoint.md
sha256 99bf329a9ce16c1edbcfe5fd6db05a4d7509fb37a4504b6f23c785d8fbcbbed2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Geodesic.lean
sha256 ec118084ecc65515da06d47c6f030c51c418681c3f627c0ca5cfc4facfb742b2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentBetween.lean
sha256 99b42bb1d7152487a7beab2929576cfe5598e9ec22006d681f17929f7cf63d00  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FourPoint.lean
sha256 daeb1540a22cbff51c34382f5fe48890c04ec0343619b48ece74ab36f7fc2fa0  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TriangleSide.lean
sha256 2b56e9d8204b77f093b43197377828a837ac81b433ba2328243dee853aa05ad6  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ThickProjection.lean
sha256 2490a427cb455a757126b30493e74541faf92989fae6f0a9e57f5dd2d67e702f  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReverseTracking.lean
sha256 447a70f06f8e1e092bc45e05694bde2b3918bf02fc827d561514e37384862bd7  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementUpper.lean
sha256 7150208e558f1a2fc9f523468ac04d8d9761b7341ba43c1d14ff7201ca6fc95e  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementLower.lean
sha256 a67a80abe163f8c0d299b6a1ca0e8ee4027e7ba858f18a7c9ace641380b85c30  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightRetraction.lean
sha256 9af0fd0a0b6dde37c48d2addd7c27431cd47b2c8aa49aef751590e78ea3497ec  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightMetric.lean
sha256 523c802b3a38d5c61b055ca0bed955fe5da6b7577976b17f16ab48e75c1ac9a1  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightGeodesic.lean
sha256 3610dde3ffe547fe3b4c7f070bfd27ca1c2f9772f067e15948e6534c60df6fb9  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightFourPoint.lean
```

Local AFP source snapshots (`shasum -a 256 .lake/logs/lead8-*.thy`):

```text
1a0baf6a0a30fd5436e24e2134634c6ca11375ef6a2e7fee4d839a04977c2ea0  .lake/logs/lead8-Bonk_Schramm_Extension.thy
a8474fd1d3b2cd82163203bccb252b5b623c20b6b9582f6c931a428602d9dbd2  .lake/logs/lead8-Gromov_Hyperbolicity.thy
f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952  .lake/logs/lead8-Isometries.thy
318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975  .lake/logs/lead8-Morse_Gromov_Theorem.thy
```

## Mechanical Verification Receipts

Ran `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review <ID>` individually and sequentially from `formalization_Yangyang/` (checking active Lean process count before each batch; max 1 active Lean process at any time):

- All 12 nodes exited with code `0`, printed `[statement checked]`, and displayed complete elaborated types (plus full definition bodies for `GE-X-morse-Geodesic` and `GE-X-morse-SegmentBetween`) with **zero elisions (`⋯`)** and no printer fallbacks.
- Both definition nodes (`GE-X-morse-Geodesic` and `GE-X-morse-SegmentBetween`) elaborated `1 consumer-use block(s)` downstream.
- `GE-X-morse-ReplacementUpper` and `GE-X-morse-ReplacementLower` flagged `divByZero: x / 0 = 0`; in both statements, every denominator is strictly positive under the stated hypotheses (`1 ≤ L` from `QuasiGeodesicOn`, and `0 < C / L ≤ p (i + 1) - p i` from `0 < C` and `hwidth`), so division by zero cannot occur.

## Per-Node Review

### 1. `GE-X-morse-Geodesic` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.HasSegments` in `GrassmannianYangyang.Frozen.Hyperbolic.Geodesic`
- **Elaborated print (complete, zero elisions):**
  ```lean
  (X : Type u_1) → [MetricSpace.{u_1} X] → Prop
  -- definition body (proof subterms elided) --
  fun (X : Type u_1) [MetricSpace.{u_1} X] =>
    ∀ (x y : X), ∃ (c : ℝ → X), GrassmannianYangyang.Hyperbolic.SegmentMap.{u_1} c x y
  ```
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Isometries.thy` line 1091 (geodesic_space: every pair of points in the metric space is joined by a geodesic segment).
  - Handles coincident pairs `x = y` via `SegmentMap` (constant map on `[0, 0]`).
  - No completeness clause is included, matching the node's Conventions and the AFP class.
  - Exact match with `blueprint/nodes/GE-X-morse-Geodesic.md`; downstream consumer-use block elaborated.

### 2. `GE-X-morse-SegmentBetween` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.SegmentBetween` in `GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween`
- **Elaborated print (complete, zero elisions):**
  ```lean
  {X : Type u_1} → [MetricSpace.{u_1} X] → Set.{u_1} X → X → X → Prop
  -- definition body (proof subterms elided) --
  fun {X : Type u_1} [MetricSpace.{u_1} X] (G : Set.{u_1} X) (x y : X) =>
    ∃ (c : ℝ → X),
      GrassmannianYangyang.Hyperbolic.SegmentMap.{u_1} c x y ∧
        Eq.{u_1 + 1} G (Set.image.{0, u_1} c (Set.Icc.{0} (0 : ℝ) (Dist.dist.{u_1} x y)))
  ```
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Isometries.thy` lines 252–253 (geodesic_segment_between: existence of a unit-speed isometry on the closed interval from 0 to dist x y with endpoints x and y whose image is G).
  - Handles `x = y` cleanly (`G = {x}`).
  - Exact match with `blueprint/nodes/GE-X-morse-SegmentBetween.md`; downstream consumer-use block elaborated.

### 3. `GE-X-morse-FourPoint` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.productBound_iff_fourPoint` in `GrassmannianYangyang.Frozen.Hyperbolic.FourPoint`
- **Elaborated print (complete, zero elisions):**
  `∀ {X : Type u_1} [MetricSpace X] (δ : ℝ), 0 ≤ δ → (ProductBound X δ ↔ ∀ x y z w : X, dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ)` (all operations in `ℝ`).
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Gromov_Hyperbolicity.thy` lines 76–85 (Gromov_hyperbolic_subsetI2) and lines 187–190, 225–228 (hyperb_quad_ineq and hyperb_ineq).
  - Expanding `Metric.gromovProduct w x y = (dist w x + dist w y - dist x y) / 2`, the inequality `min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z` is algebraically equivalent to `dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ`.
  - The explicit `0 ≤ δ` hypothesis is required for the equivalence on an empty metric space, since `ProductBound X δ` includes `0 ≤ δ`.
  - Exact match with `blueprint/nodes/GE-X-morse-FourPoint.md`.

### 4. `GE-X-morse-TriangleSide` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.triangleSideBounds` in `GrassmannianYangyang.Frozen.Hyperbolic.TriangleSide`
- **Elaborated print (complete, zero elisions):**
  Under `ProductBound X δ` and `SegmentMap c x y`, letting `G := c '' Set.Icc 0 (dist x y)`:
  1. `dist z (c (Metric.gromovProduct x z y)) ≤ Metric.gromovProduct z x y + 2 * δ`
  2. `Metric.gromovProduct z x y ≤ Metric.infDist z G ∧ Metric.infDist z G ≤ Metric.gromovProduct z x y + 2 * δ`
  3. `∀ m ∈ G, dist m z ≤ max (dist x z) (dist y z) + δ`
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Gromov_Hyperbolicity.thy` lines 377–445 (dist_triangle_side_middle, infdist_triangle_side, dist_le_max_dist_triangle) plus the elementary lower bound `gromovProduct z x y ≤ infDist z G` (which holds because `G` is nonempty via `c 0 = x` and every `m ∈ G` satisfies `dist x m + dist m y = dist x y`).
  - Argument order of `Metric.gromovProduct` is consistent: `Metric.gromovProduct x z y` lies in `[0, dist x y]`, so `c (Metric.gromovProduct x z y) ∈ G` is at distance `(z | y)_x` from `x`.
  - No ambient geodesicity is needed beyond `SegmentMap c x y`.
  - Exact match with `blueprint/nodes/GE-X-morse-TriangleSide.md`.

### 5. `GE-X-morse-ThickProjection` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.thickProjection` in `GrassmannianYangyang.Frozen.Hyperbolic.ThickProjection`
- **Elaborated print (complete, zero elisions):**
  Under `IsProjection G x p`, `SegmentMap c p x`, `0 ≤ D`, `D ≤ E`, and `E ≤ dist p x`:
  `IsProjection (⋃ g ∈ G, Metric.closedBall g D) (c E) (c D) ∧ Metric.infDist (c E) (⋃ g ∈ G, Metric.closedBall g D) = E - D`.
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Isometries.thy` lines 840–886 (proj_set_thickening and proj_set_thickening', using proj_set_geodesic_same_basepoint).
  - Since `p ∈ G` and `dist (c D) p = D`, `c D` lies in the thickening `⋃ g ∈ G, Metric.closedBall g D` (which is therefore nonempty). For any `y ∈ Metric.closedBall g D` with `g ∈ G`, the triangle inequality and `dist x p ≤ dist x g` yield `E - D ≤ dist (c E) y`, attained at `y = c D` where `dist (c E) (c D) = E - D`.
  - Exact match with `blueprint/nodes/GE-X-morse-ThickProjection.md`.

### 6. `GE-X-morse-ReverseTracking` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.continuousReverseTracking` in `GrassmannianYangyang.Frozen.Hyperbolic.ReverseTracking`
- **Elaborated print (complete, zero elisions):**
  Under `ProductBound X δ`, `0 ≤ D`, `a ≤ b`, `ContinuousOn f (Set.Icc a b)`, `SegmentMap c (f a) (f b)`, and `∀ t ∈ Set.Icc a b, Metric.infDist (f t) (c '' Set.Icc 0 (dist (f a) (f b))) ≤ D`:
  `∀ x ∈ c '' Set.Icc 0 (dist (f a) (f b)), Metric.infDist x (f '' Set.Icc a b) ≤ D + δ`.
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 2374–2445 (the reverse estimate inside Morse_Gromov_theorem_aux2).
  - Connectedness of `f '' Set.Icc a b` (since `a ≤ b` and `f` is continuous on `Set.Icc a b`) and closedness of the `D`-thickenings of the two compact half-segments give a point `y ∈ f '' Set.Icc a b` within `D` of points on both sides of `x`, after which the triangle-side max bound yields `dist x y ≤ D + δ`.
  - Exact match with `blueprint/nodes/GE-X-morse-ReverseTracking.md`.

### 7. `GE-X-morse-ReplacementUpper` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.replacementUpper` in `GrassmannianYangyang.Frozen.Hyperbolic.ReplacementUpper`
- **Elaborated print (complete, zero elisions):**
  Under `QuasiGeodesicOn a b L C f`, `0 < C`, `0 < n`, `p 0 = a`, `p n = b`, cell widths in `[C / L, 3 * (C / L) / 2]`, knot agreement `g (p i) = f (p i)` for `i ≤ n`, and constant-speed cell distance `dist (g s) (g t) = dist (f (p i)) (f (p (i + 1))) / (p (i + 1) - p i) * |s - t|` on each cell:
  1. `LipschitzOnWith (Real.toNNReal (2 * L)) g (Set.Icc a b)`
  2. `∀ s t ∈ Set.Icc a b, dist (g s) (g t) ≤ L * |s - t| + 3 * C`
  3. `∀ t ∈ Set.Icc a b, dist (f t) (g t) ≤ 4 * C`
  4. `Metric.hausdorffDist (f '' Set.Icc a b) (g '' Set.Icc a b) ≤ 2 * C`
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Isometries.thy` lines 2680–2909 (quasi_geodesic_made_lipschitz: Lipschitz constant `2 * L`, upper quasi-isometry bound with `+ 3 * C` at line 2888, pointwise deviation `≤ 4 * C`, and Hausdorff distance `≤ 2 * C`).
  - `Real.toNNReal (2 * L)` equals `2 * L` in `ℝ` since `1 ≤ L`.
  - Both images `f '' Set.Icc a b` and `g '' Set.Icc a b` are nonempty and bounded under `QuasiGeodesicOn` and `LipschitzOnWith`, so `Metric.hausdorffDist` is finite and genuinely bounded by `2 * C`.
  - Division-by-zero check: `L ≥ 1 > 0` and `p (i + 1) - p i ≥ C / L > 0`.
  - Exact match with `blueprint/nodes/GE-X-morse-ReplacementUpper.md`.

### 8. `GE-X-morse-ReplacementLower` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.replacementLower` in `GrassmannianYangyang.Frozen.Hyperbolic.ReplacementLower`
- **Elaborated print (complete, zero elisions):**
  Same mesh and cell hypotheses as `replacementUpper`, plus `hearly : ∀ i, i + 2 < n → p (i + 1) - p i = C / L` and `hlip : LipschitzOnWith (Real.toNNReal (2 * L)) g (Set.Icc a b)`; concludes `∀ s t ∈ Set.Icc a b, |s - t| / L - 4 * C ≤ dist (g s) (g t)`.
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Isometries.thy` lines 2910–3150 (lower bound in quasi_geodesic_made_lipschitz).
  - For `s < t` in cells `i` and `j`: when `j ≤ i + 1`, `t - s ≤ 3 * (C / L)` makes `|s - t| / L - 4 * C ≤ 0`; when `j ≥ i + 2`, since `j < n`, we have `i + 2 < n`, so `hearly` supplies `p (i + 1) - p i = C / L` for the earlier cell while `hwidth` supplies `p (j + 1) - p j ≤ 3 * (C / L) / 2` for the later cell, enabling the exact `3/5` threshold four-case analysis.
  - Division-by-zero check: `L ≥ 1 > 0` and `p (i + 1) - p i ≥ C / L > 0`.
  - Exact match with `blueprint/nodes/GE-X-morse-ReplacementLower.md`.

### 9. `GE-X-morse-TightRetraction` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.existsTightRetraction` in `GrassmannianYangyang.Frozen.Hyperbolic.TightRetraction`
- **Elaborated print (complete, zero elisions):**
  On `[MetricSpace X] [Nonempty X]`, letting `A f := ∀ x y : X, dist x y ≤ f x + f y`, there exists `P : (X → ℝ) → (X → ℝ)` mapping `A` into `IsTightFunction`, fixing every `IsTightFunction`, and preserving every uniform coordinate bound `∀ x, |f x - g x| ≤ r` on `A`.
- **Source and mathematical check:**
  - Mathematically sound (the iterated averaged-dual map `p f x = (f x + ⨆ y, (dist x y - f y)) / 2` decreases monotonically on `A`, is 1-Lipschitz in `ℓ^∞`, fixes tight functions, and converges pointwise in ω steps to a tight function).
  - `[Nonempty X]` ensures all suprema over `X` are taken over nonempty sets and prevents vacuous negative `r` issues.
  - Matches `blueprint/nodes/GE-X-morse-TightRetraction.md` Statement and Conventions.

### 10. `GE-X-morse-TightMetric` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.tightMetricBounds` in `GrassmannianYangyang.Frozen.Hyperbolic.TightMetric`
- **Elaborated print (complete, zero elisions):**
  On `[MetricSpace X] [Nonempty X]`, letting `D u v := ⨆ x : X, |u x - v x|`:
  1. `∀ x : X, IsTightFunction (dist x)`
  2. `∀ f, IsTightFunction f → ∀ x, D f (dist x) = f x`
  3. For tight `f, g`: `BddAbove (Set.range (fun x => |f x - g x|))`, `∀ r : ℝ, D f g ≤ r ↔ ∀ x, |f x - g x| ≤ r`, and `∀ r : ℝ, D f g ≤ r ↔ ∀ x y, dist x y - f x - g y ≤ r`.
- **Source and mathematical check:**
  - Every conjunct is mathematically true, including edge cases for `r < 0`: because `X` is nonempty and `f, g` are tight, `∀ x y, dist x y - f x - g y ≤ r` implies `∀ x, |f x - g x| ≤ r` (by taking suprema over `x` and `y` separately), so both sides of both equivalences are false when `r < 0`.
  - Supplies the isometric embedding `x ↦ dist x` and cross-coordinate sup formula needed for `TightFourPoint` and the AFP extension replacement.
  - Matches `blueprint/nodes/GE-X-morse-TightMetric.md` Statement and Conventions.

### 11. `GE-X-morse-TightGeodesic` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.tightGeodesic` in `GrassmannianYangyang.Frozen.Hyperbolic.TightGeodesic`
- **Elaborated print (complete, zero elisions):**
  On `[MetricSpace X] [Nonempty X]`, for tight `f, g`, letting `D u v := ⨆ x : X, |u x - v x|`, there exists `c : ℝ → X → ℝ` with `c 0 = f`, `c (D f g) = g`, `∀ t : ℝ, IsTightFunction (c t)`, and `∀ s t ∈ Set.Icc 0 (D f g), D (c s) (c t) = |s - t|`.
- **Source and mathematical check:**
  - Mathematically sound: for `D f g = 0`, `f = g` and the constant curve works; for `D f g > 0`, retracting the clamped convex interpolation `(1 - u) f + u g` via `existsTightRetraction` yields a total tight-valued curve that is isometric on `[0, D f g]`.
  - Matches `blueprint/nodes/GE-X-morse-TightGeodesic.md` Statement and Conventions.

### 12. `GE-X-morse-TightFourPoint` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.tightFourPoint` in `GrassmannianYangyang.Frozen.Hyperbolic.TightFourPoint`
- **Elaborated print (complete, zero elisions):**
  On `[MetricSpace X] [Nonempty X]`, if `∀ x y z w : X, dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + K`, then for tight `f, g, h, j`, letting `D u v := ⨆ x : X, |u x - v x|`:
  `D f h + D g j ≤ max (D f g + D h j) (D f j + D g h) + K`.
- **Source and mathematical check:**
  - Mathematically sound: applying `hX` to `(x, z, y, w)` and using the cross-coordinate characterization `D u v ≤ r ↔ ∀ a b, dist a b - u a - v b ≤ r` from `tightMetricBounds` transfers the four-point inequality with the exact additive constant `K` unchanged.
  - Ordering matches `GE-X-morse-FourPoint` (`K = 2 * δ`).
  - Matches `blueprint/nodes/GE-X-morse-TightFourPoint.md` Statement and Conventions.

## What Was Not Checked

- Proof bodies (`by sorry` in theorem stubs) and full project builds/axiom audits (`--lean`, `--deep`), which are outside pre-freeze statement review scope.
- Direct download/inspection of the external PDF of Lang's paper (`arXiv:1107.5971v2`); the four tight-span statements (`variant: project`, not `external: true`) were verified mathematically from first principles against the frozen `IsTightFunction` definition and the AFP Bonk_Schramm_Extension.thy roles they supply.
- Downstream consumers beyond the existing `consumer-uses` blocks elaborated by `--review`.
