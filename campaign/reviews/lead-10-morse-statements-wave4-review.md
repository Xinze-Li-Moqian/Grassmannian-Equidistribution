# Lead 10 Morse Statement Review (Wave 4)

## Provenance and Scope

- **Reviewer configuration:** antigravity / Gemini 4 Neon (Medium) / effort default, role reviewer, stage statement
- **Session / Task / Dispatch / Terminal:** `orca_session_id:ec3152a6-0d59-4384-b682-bd91a82cfe63` / `task_0c3218539d68` / `ctx_d33e312eda1e` / `structworker_1e3eb480-8140-40e5-8802-6afbe2220f37`
- **Independence:** Fresh review session; authored nothing in package literature or the candidate commit.
- **Package / Scope:** literature / pre-freeze statement review of the final 7 Morse tracking statement candidates (`GE-X-morse-QuasiconvexThickening`, `GE-X-morse-ProjectionBounds`, `GE-X-morse-ProjectionFirstCrossing`, `GE-X-morse-QuasiconvexExpContraction`, `GE-X-morse-FrameExists`, `GE-X-morse-NearCase`, `GE-X-morse-PotentialGain`).
- **Assigning lead:** Run `run:run_e27c9cc4c701` (continuation Task `task_005c2ad35f93`, Dispatch `ctx_92c4adedebae`)
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`
- **Reviewed candidate commit:** `7a456c7a693d84f274becd6431204e025124daf9` (Prepare the final seven Morse statement candidates; verified zero diff to HEAD `60f18a762a0b70e279d4e2e6e0128f306221ac9a` and the working tree on all 7 node files and 7 Lean files before appending review log lines).

## Summary Verdicts

| # | Node ID | Lean Declaration | Module | Verdict |
| --- | --- | --- | --- | --- |
| 1 | `GE-X-morse-QuasiconvexThickening` | `GrassmannianYangyang.Hyperbolic.quasiconvexThickening` | `GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening` | **PASS** |
| 2 | `GE-X-morse-ProjectionBounds` | `GrassmannianYangyang.Hyperbolic.projectionBounds` | `GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds` | **PASS** |
| 3 | `GE-X-morse-ProjectionFirstCrossing` | `GrassmannianYangyang.Hyperbolic.projectionFirstCrossing` | `GrassmannianYangyang.Frozen.Hyperbolic.ProjectionFirstCrossing` | **PASS** |
| 4 | `GE-X-morse-QuasiconvexExpContraction` | `GrassmannianYangyang.Hyperbolic.quasiconvexExpContraction` | `GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexExpContraction` | **PASS** |
| 5 | `GE-X-morse-FrameExists` | `GrassmannianYangyang.Hyperbolic.existsMorseFrame` | `GrassmannianYangyang.Frozen.Hyperbolic.FrameExists` | **PASS** |
| 6 | `GE-X-morse-NearCase` | `GrassmannianYangyang.Hyperbolic.morseNearCase` | `GrassmannianYangyang.Frozen.Hyperbolic.NearCase` | **PASS** |
| 7 | `GE-X-morse-PotentialGain` | `GrassmannianYangyang.Hyperbolic.morsePotentialGain` | `GrassmannianYangyang.Frozen.Hyperbolic.PotentialGain` | **PASS** |

All 7 statement candidates **PASS** independent pre-freeze statement review.

## Reviewed Candidate Hashes

Computed by `campaign_ops.py receipt-hashes --commit 7a456c7a693d84f274becd6431204e025124daf9 ...`:

```text
commit 7a456c7a693d84f274becd6431204e025124daf9
sha256 97cec06a827233452d09792257b192f7f92ef8d3e7870c862394c5494bb764ed  blueprint/nodes/GE-X-morse-QuasiconvexThickening.md
sha256 63e9c7beb82376012005adbd27e75cc20ee1977489474ad5f11f785160716c8f  blueprint/nodes/GE-X-morse-ProjectionBounds.md
sha256 97f95b2c9934f80c6e67c6146921fcb1e2106a9005fa5a7f11ac059bdb88b1de  blueprint/nodes/GE-X-morse-ProjectionFirstCrossing.md
sha256 f891322aecac696f07a58d9f6c42fc0fce3bf957f0630775f2e7b972f6c51b46  blueprint/nodes/GE-X-morse-QuasiconvexExpContraction.md
sha256 19978f7a78f86ede812991b51ede255f23b089a12e2b68851c4086b9f4eb77e4  blueprint/nodes/GE-X-morse-FrameExists.md
sha256 25e7d70a0d761c24b89059d5ff0d62d185be7726c5d511bd1bd015d8a7c2167b  blueprint/nodes/GE-X-morse-NearCase.md
sha256 3cd66dbd75da470afeeeba29eab7cfab46c8ffd2d1945ad5fef7704a445a7dc4  blueprint/nodes/GE-X-morse-PotentialGain.md
sha256 cb8ddc20cbd170c8528b6fb15d5e98fd5b181e696331c9822e39a10c9abd0920  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/QuasiconvexThickening.lean
sha256 80a957527d899c3850ca8e356c117f6493f8ada858f714ee18b76159d0cc3cde  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionBounds.lean
sha256 3000547bb71d626458db5e5da755d8661ce824521ff20afb0ab50b9991b98d6f  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionFirstCrossing.lean
sha256 29457cc395c9be16b35755c84d5e2fda51f0c723c922ef053cac66ed4f2343d5  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/QuasiconvexExpContraction.lean
sha256 d513d8654100ea9a8d74d2fc79fc600bbb4f16d5eab2ff1dc87a2d7cd17b3cd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FrameExists.lean
sha256 329b357d5e4d9763ec417afa7888d090bd7012fa1c28e24fa4f5c7ffd375be97  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/NearCase.lean
sha256 3bb118bf36a31f1acfb972b6a33a75471fca7ff5f64e313266c20ec1e6eb9206  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/PotentialGain.lean
```

Local AFP source snapshots (`shasum -a 256 .lake/logs/lead8-*.thy`):

```text
1a0baf6a0a30fd5436e24e2134634c6ca11375ef6a2e7fee4d839a04977c2ea0  .lake/logs/lead8-Bonk_Schramm_Extension.thy
a8474fd1d3b2cd82163203bccb252b5b623c20b6b9582f6c931a428602d9dbd2  .lake/logs/lead8-Gromov_Hyperbolicity.thy
f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952  .lake/logs/lead8-Isometries.thy
318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975  .lake/logs/lead8-Morse_Gromov_Theorem.thy
```

## Mechanical Verification Receipts

Ran `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review <ID>` sequentially one at a time from `formalization_Yangyang/` (checking active Lean process count with `pgrep -x lean` before each invocation; at most 1 shared active Lean process observed):

- All 7 nodes exited with code 0, printed statement checked, and displayed complete elaborated types with **zero elisions** and no printer fallbacks.
- All recorded statement inputs for every target are already `statement-frozen`.
- Checker semantic-caveat flags inspected across all 7 outputs:
  - divByZero (x / 0 = 0) appeared on `GE-X-morse-QuasiconvexExpContraction` and `GE-X-morse-PotentialGain`. Every denominator is strictly positive under the stated hypotheses: literal 2 and 5 * η (with 0 ≤ δ < η from `ProductBound X δ` and `δ < η`) in `GE-X-morse-QuasiconvexExpContraction`, and 4 * L (with 1 ≤ L from `QuasiGeodesicOn u v L C f`) in `GE-X-morse-PotentialGain`.
  - `Real.log` (log 0 = 0, log x = log |x|) appeared on `GE-X-morse-QuasiconvexExpContraction`. `Real.log` is applied exclusively to `(2 : ℝ) > 0`.

## Per-Node Review

### 1. `GE-X-morse-QuasiconvexThickening` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.quasiconvexThickening` in `GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening`
- **Elaborated statement (complete, zero elisions):**
  ```lean
  ∀ {X : Type u_1} [inst : MetricSpace.{u_1} X] {δ : ℝ},
    GrassmannianYangyang.Hyperbolic.ProductBound.{u_1} X δ →
      GrassmannianYangyang.Hyperbolic.HasSegments.{u_1} X →
        (∀ (x y : X) (G : Set.{u_1} X),
            GrassmannianYangyang.Hyperbolic.SegmentBetween.{u_1} G x y →
              GrassmannianYangyang.Hyperbolic.IsQuasiconvex.{u_1} (0 : ℝ) G) ∧
          ∀ (K r : ℝ) (G : Set.{u_1} X),
            GrassmannianYangyang.Hyperbolic.IsQuasiconvex.{u_1} K G →
              LE.le.{0} (0 : ℝ) r →
                GrassmannianYangyang.Hyperbolic.IsQuasiconvex.{u_1}
                  (HAdd.hAdd.{0, 0, 0} K (HMul.hMul.{0, 0, 0} (8 : ℝ) δ))
                  (⋃ (g : X), ⋃ (_ : Membership.mem.{u_1, u_1} G g), Metric.closedBall.{u_1} g r)
  ```
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 41–52 (quasiconvex_of_geodesic) and lines 68–133 (quasiconvex_thickening in Gromov_hyperbolic_space_geodesic).
  - First conjunct gives 0-quasiconvexity for any geodesic segment with endpoints `x, y`.
  - Second conjunct gives `(K + 8 * δ)`-quasiconvexity for the closed `r`-thickening `⋃ g ∈ G, Metric.closedBall g r` whenever `0 ≤ r` and `IsQuasiconvex K G`, using `ProductBound X δ` and `HasSegments X` (for thin quadrilaterals).
  - Valid in all boundary cases: `G = ∅` (vacuously quasiconvex since `0 ≤ K + 8 * δ`), `r = 0` (exact set `G`), and `δ = 0`.
  - Exact match with `blueprint/nodes/GE-X-morse-QuasiconvexThickening.md`.

### 2. `GE-X-morse-ProjectionBounds` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.projectionBounds` in `GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds`
- **Elaborated statement (complete, zero elisions):**
  ```lean
  ∀ {X : Type u_1} [inst : MetricSpace.{u_1} X] {δ K : ℝ},
    GrassmannianYangyang.Hyperbolic.ProductBound.{u_1} X δ →
      ∀ {G : Set.{u_1} X},
        GrassmannianYangyang.Hyperbolic.IsQuasiconvex.{u_1} K G →
          ∀ {x y px py : X},
            GrassmannianYangyang.Hyperbolic.IsProjection.{u_1} G x px →
              GrassmannianYangyang.Hyperbolic.IsProjection.{u_1} G y py →
                (∀ (q : X),
                    Membership.mem.{u_1, u_1} G q →
                      LE.le.{0} (HAdd.hAdd.{0, 0, 0} (Dist.dist.{u_1} x px) (Dist.dist.{u_1} px q))
                        (HAdd.hAdd.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (Dist.dist.{u_1} x q) (HMul.hMul.{0, 0, 0} (4 : ℝ) δ))
                          (HMul.hMul.{0, 0, 0} (2 : ℝ) K))) ∧
                  LE.le.{0} (Dist.dist.{u_1} px py)
                      (HAdd.hAdd.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (Dist.dist.{u_1} x y) (HMul.hMul.{0, 0, 0} (4 : ℝ) δ))
                        (HMul.hMul.{0, 0, 0} (2 : ℝ) K)) ∧
                    LE.le.{0} (Dist.dist.{u_1} px py)
                      (Max.max.{0} (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (5 : ℝ) δ) (HMul.hMul.{0, 0, 0} (2 : ℝ) K))
                        (HAdd.hAdd.{0, 0, 0}
                          (HAdd.hAdd.{0, 0, 0}
                            (HSub.hSub.{0, 0, 0} (HSub.hSub.{0, 0, 0} (Dist.dist.{u_1} x y) (Dist.dist.{u_1} x px))
                              (Dist.dist.{u_1} y py))
                            (HMul.hMul.{0, 0, 0} (10 : ℝ) δ))
                          (HMul.hMul.{0, 0, 0} (4 : ℝ) K)))
  ```
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 139–170 (dist_along_quasiconvex), lines 209–227 (proj_along_quasiconvex_contraction'), and lines 177–205 (proj_along_quasiconvex_contraction).
  - Ambient geodesicity (`HasSegments X`) is rightly omitted: `IsQuasiconvex K G` already supplies the witness segment between `px` and `q`, and `GE-X-morse-TriangleSide` requires only `ProductBound X δ` and `SegmentMap`.
  - `IsProjection G x px` ensures `px ∈ G` (so `G` is nonempty). Valid at `δ = 0`, `K = 0`, and `x = y`.
  - Exact match with `blueprint/nodes/GE-X-morse-ProjectionBounds.md`.

### 3. `GE-X-morse-ProjectionFirstCrossing` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.projectionFirstCrossing` in `GrassmannianYangyang.Frozen.Hyperbolic.ProjectionFirstCrossing`
- **Elaborated statement (complete, zero elisions):**
  ```lean
  ∀ {X : Type u_1} [inst : MetricSpace.{u_1} X] {δ η K a b d : ℝ},
    GrassmannianYangyang.Hyperbolic.ProductBound.{u_1} X δ →
      LT.lt.{0} δ η →
        ∀ {G : Set.{u_1} X},
          GrassmannianYangyang.Hyperbolic.IsQuasiconvex.{u_1} K G →
            ∀ {f p : ℝ → X},
              LE.le.{0} a b →
                ContinuousOn.{0, u_1} f (Set.Icc.{0} a b) →
                  (∀ (t : ℝ),
                      Membership.mem.{0, 0} (Set.Icc.{0} a b) t →
                        GrassmannianYangyang.Hyperbolic.IsProjection.{u_1} G (f t) (p t)) →
                    Membership.mem.{0, 0}
                        (Set.Icc.{0} (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (4 : ℝ) η) (HMul.hMul.{0, 0, 0} (2 : ℝ) K))
                          (Dist.dist.{u_1} (p a) (p b)))
                        d →
                      ∃ (t : ℝ),
                        Membership.mem.{0, 0} (Set.Icc.{0} a b) t ∧
                          Membership.mem.{0, 0}
                              (Set.Icc.{0}
                                (HSub.hSub.{0, 0, 0} (HSub.hSub.{0, 0, 0} d (HMul.hMul.{0, 0, 0} (4 : ℝ) η))
                                  (HMul.hMul.{0, 0, 0} (2 : ℝ) K))
                                d)
                              (Dist.dist.{u_1} (p a) (p t)) ∧
                            ∀ (s : ℝ),
                              Membership.mem.{0, 0} (Set.Icc.{0} a t) s → LE.le.{0} (Dist.dist.{u_1} (p a) (p s)) d
  ```
- **Source and mathematical check:**
  - Exact 1-to-1 match with `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 256–265 (quasi_convex_projection_small_gaps). As noted in the node Conventions, the reversed suffix form (quasi_convex_projection_small_gaps') follows directly by parameter reflection.
  - Only `ProductBound X δ`, `δ < η`, `IsQuasiconvex K G`, `a ≤ b`, `ContinuousOn f (Icc a b)`, and pointwise `IsProjection` on `Icc a b` are needed (no `HasSegments X` and no continuity of `p`).
  - Handles `δ = 0` (since `0 < η`), `K = 0`, and `a = b` (vacuously, since `4 * η + 2 * K > 0 = dist (p a) (p b)`).
  - Exact match with `blueprint/nodes/GE-X-morse-ProjectionFirstCrossing.md`.

### 4. `GE-X-morse-QuasiconvexExpContraction` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.quasiconvexExpContraction` in `GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexExpContraction`
- **Elaborated statement (complete, zero elisions):**
  ```lean
  ∀ {X : Type u_1} [inst : MetricSpace.{u_1} X] {δ η K a b L C D : ℝ},
    GrassmannianYangyang.Hyperbolic.ProductBound.{u_1} X δ →
      GrassmannianYangyang.Hyperbolic.HasSegments.{u_1} X →
        LT.lt.{0} δ η →
          LE.le.{0} a b →
            LE.le.{0} (0 : ℝ) L →
              LE.le.{0} (0 : ℝ) C →
                LE.le.{0}
                    (HAdd.hAdd.{0, 0, 0}
                      (HAdd.hAdd.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (15 : ℝ) η) (2 : ℝ)) K)
                      (HDiv.hDiv.{0, 0, 0} C (2 : ℝ)))
                    D →
                  ∀ {G : Set.{u_1} X},
                    GrassmannianYangyang.Hyperbolic.IsQuasiconvex.{u_1} K G →
                      ∀ {pa pb : X} {f : ℝ → X},
                        GrassmannianYangyang.Hyperbolic.IsProjection.{u_1} G (f a) pa →
                          GrassmannianYangyang.Hyperbolic.IsProjection.{u_1} G (f b) pb →
                            (∀ (s t : ℝ),
                                Membership.mem.{0, 0} (Set.Icc.{0} a b) s →
                                  Membership.mem.{0, 0} (Set.Icc.{0} a b) t →
                                    LE.le.{0} (Dist.dist.{u_1} (f s) (f t))
                                      (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} L (abs.{0} (HSub.hSub.{0, 0, 0} s t)))
                                        C)) →
                              (∀ (t : ℝ),
                                  Membership.mem.{0, 0} (Set.Icc.{0} a b) t →
                                    LE.le.{0} D (Metric.infDist.{u_1} (f t) G)) →
                                LE.le.{0} (Dist.dist.{u_1} pa pb)
                                  (HAdd.hAdd.{0, 0, 0}
                                    (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (2 : ℝ) K) (HMul.hMul.{0, 0, 0} (8 : ℝ) η))
                                    (Max.max.{0} (HMul.hMul.{0, 0, 0} (5 : ℝ) δ)
                                      (HMul.hMul.{0, 0, 0}
                                        (HMul.hMul.{0, 0, 0}
                                          (HMul.hMul.{0, 0, 0}
                                            (HMul.hMul.{0, 0, 0} (4 : ℝ)
                                              (Real.exp (HDiv.hDiv.{0, 0, 0} (Real.log (2 : ℝ)) (2 : ℝ))))
                                            L)
                                          (HSub.hSub.{0, 0, 0} b a))
                                        (Real.exp
                                          (HDiv.hDiv.{0, 0, 0}
                                            (HMul.hMul.{0, 0, 0}
                                              (Neg.neg.{0}
                                                (HSub.hSub.{0, 0, 0} (HSub.hSub.{0, 0, 0} D K)
                                                  (HDiv.hDiv.{0, 0, 0} C (2 : ℝ))))
                                              (Real.log (2 : ℝ)))
                                            (HMul.hMul.{0, 0, 0} (5 : ℝ) η))))))
  ```
- **Source and mathematical check:**
  - Exact 1-to-1 match with `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 960–973 (quasiconvex_projection_exp_contracting).
  - Every hypothesis (`ProductBound X δ`, `HasSegments X`, `δ < η`, `a ≤ b`, `0 ≤ L`, `0 ≤ C`, `15 * η / 2 + K + C / 2 ≤ D`, `IsQuasiconvex K G`, endpoint projections `hpa`, `hpb`, interval-local upper distance bound `hf`, and lower distance bound `hfar`) matches AFP exactly.
  - `G` is nonempty (since `pa ∈ G`), `5 * η > 0` (since `0 ≤ δ < η`), and `Real.log` is applied only to `(2 : ℝ) > 0`.
  - Exact match with `blueprint/nodes/GE-X-morse-QuasiconvexExpContraction.md`.

### 5. `GE-X-morse-FrameExists` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.existsMorseFrame` in `GrassmannianYangyang.Frozen.Hyperbolic.FrameExists`
- **Elaborated statement (complete, zero elisions):**
  ```lean
  ∀ {X : Type u_1} [inst : MetricSpace.{u_1} X] {δ η u z v : ℝ},
    GrassmannianYangyang.Hyperbolic.ProductBound.{u_1} X δ →
      GrassmannianYangyang.Hyperbolic.HasSegments.{u_1} X →
        LT.lt.{0} δ η →
          ∀ {f : ℝ → X},
            Membership.mem.{0, 0} (Set.Icc.{0} u v) z →
              ContinuousOn.{0, u_1} f (Set.Icc.{0} u v) →
                LT.lt.{0} (HMul.hMul.{0, 0, 0} (18 : ℝ) η) (Metric.gromovProduct.{u_1} (f z) (f u) (f v)) →
                  ∃ (l : ℝ) (r : ℝ) (p : ℝ → X) (H : Set.{u_1} X) (m : X),
                    GrassmannianYangyang.Hyperbolic.MorseFrame.{u_1} η u l z r v f p H m
  ```
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 1268–1539 (Morse_Gromov_theorem_aux1 geometric construction through Rec with L = 18 * η).
  - Verified that every conjunct of frozen `MorseFrame` (`l ∈ Icc u z`, `r ∈ Icc z v`, `SegmentBetween H (f z) m`, pointwise `IsProjection H (f t) (p t)` on `Icc u v`, `14 * η ≤ dist (p u) (p l)`, `14 * η ≤ dist (p v) (p r)`, `dist (p s) (p t) ≤ 20 * η`, and `gromovProduct (f z) (f u) (f v) ≤ gromovProduct (f z) (f s) (f t) + 22 * η` for `s ∈ Icc u l, t ∈ Icc r v`) follows solely from `ProductBound X δ`, `HasSegments X`, `δ < η`, `z ∈ Icc u v`, `ContinuousOn f (Icc u v)`, and `18 * η < Metric.gromovProduct (f z) (f u) (f v)` without any quasi-geodesic hypothesis.
  - Uses Mathlib's basepoint-first `Metric.gromovProduct (f z) (f u) (f v)` convention consistently with `GE-X-morse-Frame`.
  - Exact match with `blueprint/nodes/GE-X-morse-FrameExists.md`.

### 6. `GE-X-morse-NearCase` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.morseNearCase` in `GrassmannianYangyang.Frozen.Hyperbolic.NearCase`
- **Elaborated statement (complete, zero elisions):**
  ```lean
  ∀ {X : Type u_1} [inst : MetricSpace.{u_1} X] {η L C u l z r v s t : ℝ},
    LT.lt.{0} (0 : ℝ) η →
      ∀ {f p : ℝ → X} {H : Set.{u_1} X} {m : X},
        GrassmannianYangyang.Hyperbolic.QuasiGeodesicOn.{u_1} u v L C f →
          GrassmannianYangyang.Hyperbolic.MorseFrame.{u_1} η u l z r v f p H m →
            Membership.mem.{0, 0} (Set.Icc.{0} u l) s →
              Membership.mem.{0, 0} (Set.Icc.{0} r v) t →
                LE.le.{0} (Metric.infDist.{u_1} (f s) H)
                    (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (55 : ℝ) η) (HMul.hMul.{0, 0, 0} (4 : ℝ) C)) →
                  LE.le.{0} (Metric.infDist.{u_1} (f t) H)
                      (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (55 : ℝ) η) (HMul.hMul.{0, 0, 0} (4 : ℝ) C)) →
                    LE.le.{0} (Metric.gromovProduct.{u_1} (f z) (f u) (f v))
                      (GrassmannianYangyang.Hyperbolic.morsePotential η L C (HSub.hSub.{0, 0, 0} v u))
  ```
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 1544–1612 (Morse_Gromov_theorem_aux1, case 2.1 with D = 55 * η and L = 18 * η).
  - Verified the arithmetic directly from `0 < η`, `QuasiGeodesicOn u v L C f`, `MorseFrame η u l z r v f p H m`, `s ∈ Icc u l`, `t ∈ Icc r v`, and the `55 * η + 4 * C` bounds: both branches (`dist (f s) (f t) ≤ 12 * η` and `12 * η < dist (f s) (f t)`) yield `gromovProduct (f z) (f s) (f t) ≤ L ^ 2 * (65 * η + 11 * C / 2) - 6 * η`; adding `22 * η` via `MorseFrame`'s Rec conjunct and bounding `18 * η ≤ L ^ 2 * 18 * η` yields `L ^ 2 * (83 * η + 11 * C / 2) - 2 * η ≤ morsePotential η L C (v - u)` (since the exponential term in `morsePotential` is nonnegative for `0 < η`, `1 ≤ L`, `0 ≤ v - u`).
  - Exact match with `blueprint/nodes/GE-X-morse-NearCase.md`.

### 7. `GE-X-morse-PotentialGain` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.morsePotentialGain` in `GrassmannianYangyang.Frozen.Hyperbolic.PotentialGain`
- **Elaborated statement (complete, zero elisions):**
  ```lean
  ∀ {X : Type u_1} [inst : MetricSpace.{u_1} X] {δ η L C u l z r v : ℝ},
    GrassmannianYangyang.Hyperbolic.ProductBound.{u_1} X δ →
      GrassmannianYangyang.Hyperbolic.HasSegments.{u_1} X →
        LT.lt.{0} δ η →
          ∀ {f p : ℝ → X} {H : Set.{u_1} X} {m : X},
            GrassmannianYangyang.Hyperbolic.QuasiGeodesicOn.{u_1} u v L C f →
              ContinuousOn.{0, u_1} f (Set.Icc.{0} u v) →
                GrassmannianYangyang.Hyperbolic.MorseFrame.{u_1} η u l z r v f p H m →
                  LE.le.{0} (Metric.gromovProduct.{u_1} (f z) (f u) (f v))
                      (GrassmannianYangyang.Hyperbolic.morsePotential η L C (HSub.hSub.{0, 0, 0} v u)) ∨
                    ∃ (s : ℝ) (t : ℝ),
                      Membership.mem.{0, 0} (Set.Icc.{0} u z) s ∧
                        Membership.mem.{0, 0} (Set.Icc.{0} z v) t ∧
                          LE.le.{0}
                              (HAdd.hAdd.{0, 0, 0} (HSub.hSub.{0, 0, 0} t s)
                                (HDiv.hDiv.{0, 0, 0} η (HMul.hMul.{0, 0, 0} (4 : ℝ) L)))
                              (HSub.hSub.{0, 0, 0} v u) ∧
                            LE.le.{0} (Metric.gromovProduct.{u_1} (f z) (f u) (f v))
                                (HAdd.hAdd.{0, 0, 0} (Metric.gromovProduct.{u_1} (f z) (f s) (f t))
                                  (HMul.hMul.{0, 0, 0} (22 : ℝ) η)) ∧
                              LE.le.{0}
                                (HAdd.hAdd.{0, 0, 0}
                                  (GrassmannianYangyang.Hyperbolic.morsePotential η L C (HSub.hSub.{0, 0, 0} t s))
                                  (HMul.hMul.{0, 0, 0} (22 : ℝ) η))
                                (GrassmannianYangyang.Hyperbolic.morsePotential η L C (HSub.hSub.{0, 0, 0} v u))
  ```
- **Source and mathematical check:**
  - Matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 1543–1980 (Morse_Gromov_theorem_aux1, case 2.1 and case 2.2 local A/B/C, plus symmetric right-dominant reflection).
  - Verified exact algebraic agreement between AFP's constants (alpha = 12/100, L = 18 * η, D = 55 * η) and frozen `morsePotential`:
    - Decay rate `K = (3 / 25) * ln 2 / (5 * (4 + 20 / 55) * η * L) = 11 * Real.log 2 / (2000 * η * L)`;
    - Amplitude `Kmult = (22 / 5) * 4 * L * exp((1 / 2 - (22 / 25) * 55 / 5) * ln 2) / K = 3200 * L ^ 2 * η * Real.exp (-(459 / 50 : ℝ) * Real.log 2) / Real.log 2`;
    - Potential drop `morsePotential η L C (v - u) - morsePotential η L C (t - s) = Kmult * (exp (-K * (t - s)) - exp (-K * (v - u))) ≥ 22 * η` matches AFP local C (line 1913).
  - Step-size reduction `t - s + η / (4 * L) ≤ v - u` matches AFP lines 1893–1898, with denominator `4 * L ≥ 4 > 0` from `QuasiGeodesicOn u v L C f`.
  - Exact match with `blueprint/nodes/GE-X-morse-PotentialGain.md`.

## What Was Not Checked

- No proof bodies, `--lean` proof checks, or `--deep` axiom audits were run (all 7 nodes are pre-freeze `statement-specified` stubs with `sorry` proofs).
- No full Lake builds, toolchain updates, or cache changes were run (`--no-build` used with existing local oleans).
- The Gouëzel–Shchur arXiv:1810.04579 PDF was not downloaded locally; all 7 statements were checked directly against the local AFP snapshot `.lake/logs/lead8-Morse_Gromov_Theorem.thy` (Sébastien Gouëzel's formalization of the same proof) and the frozen input nodes.
