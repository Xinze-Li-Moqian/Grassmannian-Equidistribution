# Expansion Review: `GE-X-morse-RadialContraction`, `GE-X-morse-SegmentExpContraction`, and `GE-X-morse-CylinderSearch`

## Provenance

- **Reviewer configuration:** `antigravity` / `Gemini 4 Neon (Medium)` (`gemini-4-neon-medium`, effort `default`), role `reviewer`, stage `expansion`
- **Review Task / Dispatch:** `task_5a230a3fa714` / `ctx_2d89ce08c118`
- **Orca session / terminal handle:** `orca_session_id:4f759d3a-e3bf-466b-bed6-5907687199a3` / `structworker_59ffcb55-2ef4-48b7-bdd0-229b3b1ccab2`
- **Assigning lead:** Lead 10, Run `run:run_e27c9cc4c701` (continuation Task `task_005c2ad35f93`, Dispatch `ctx_92c4adedebae`)
- **Independent copy recipient:** paper coordinator Run `run:run_cef001381d97`
- **Independence:** Authored nothing in package `literature` or any of the three target nodes.
- **Review date:** 2026-12-14

## Summary of Verdicts

| Node | Scope | Verdict | Candidate Commit |
| --- | --- | --- | --- |
| `GE-X-morse-RadialContraction` | `expansion` | **PASS** | `8fb4209f102a3656b4a3795e7ea57c077c815902` |
| `GE-X-morse-SegmentExpContraction` | `expansion` | **PASS** | `8fb4209f102a3656b4a3795e7ea57c077c815902` |
| `GE-X-morse-CylinderSearch` | `expansion` | **PASS** | `8fb4209f102a3656b4a3795e7ea57c077c815902` |

## Reviewed Candidate and Input Hashes

Candidate commit `8fb4209f102a3656b4a3795e7ea57c077c815902` ("Expand the frozen hyperbolic projection geometry proofs", verified byte-identical to the working tree via `shasum -a 256` prior to appending review log lines):

```text
commit 8fb4209f102a3656b4a3795e7ea57c077c815902
sha256 209a3bc67b042c536361dc46230477f8cc7ec45869eaae56209b1123f3176a4f  blueprint/nodes/GE-X-morse-RadialContraction.md
sha256 c2a9f50cd3a1c2499229f0355ca976ee1927e47265277e1eac7e79dc960002fb  blueprint/nodes/GE-X-morse-SegmentExpContraction.md
sha256 0e8b27ab4c9fdf141e05f6d2b0cd17a23e3124f4a3de97544c158316115064d1  blueprint/nodes/GE-X-morse-CylinderSearch.md
(computed by: campaign_ops.py receipt-hashes --commit 8fb4209f102a3656b4a3795e7ea57c077c815902 blueprint/nodes/GE-X-morse-RadialContraction.md blueprint/nodes/GE-X-morse-SegmentExpContraction.md blueprint/nodes/GE-X-morse-CylinderSearch.md)
```

Inspected local AFP source, cited preparation report, and frozen Lean files (computed by `shasum -a 256`):

```text
318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975  .lake/logs/lead8-Morse_Gromov_Theorem.thy
af87aa91abb1cd5581a802828ca1a4337be58be73f1f573065830148175b0f25  campaign/worker-reports/ge-x-morse-tracking-dyadic-pinned.md
152e8d57c4792a70dee332dd6d0a2596ae3468f63f6560cea618109c7ad8ecd6  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/RadialContraction.lean
912f4e4e418e35924da76f78abf6ce1fb74df201cffca0c59187d49659034074  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentExpContraction.lean
1208457031b434b6d0998752c29e8e425f2af31abf33d365561161ee5bb7d989  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/CylinderSearch.lean
558265c8ba9623eb513b272a11d73aede63a91385aa9cc4fde16b45806191743  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Hyperbolic.lean
99bf329a9ce16c1edbcfe5fd6db05a4d7509fb37a4504b6f23c785d8fbcbbed2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Geodesic.lean
ec118084ecc65515da06d47c6f030c51c418681c3f627c0ca5cfc4facfb742b2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentBetween.lean
adb735d5bb334c47419a7e4ab34a3497f9acdc48d0ae9788b463600ab36a2d7c  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Projection.lean
705e42b8bb62debc1886717ee7a27c09e96950723369cd57e7780d27c980f9e2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentMap.lean
110ddba082a94df7163ecadda4c79907fe91383c0330e5d44c6928acfb634f9c  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Quasiconvex.lean
80a957527d899c3850ca8e356c117f6493f8ada858f714ee18b76159d0cc3cde  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionBounds.lean
b5094623b2b56d82f044aa2e61f7553d2bd0b5d704d0f596fb416d15117ed647  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FourPoint.lean
cb8ddc20cbd170c8528b6fb15d5e98fd5b181e696331c9822e39a10c9abd0920  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/QuasiconvexThickening.lean
3723759068cb03db81c33b1acb694842b910ce4acccc581d6deaa53d27aac6fd  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentGeometry.lean
ebfe00b68c2dbeb6373ce970a42793c958427958d426c0269ceb2ee01b625406  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ThickProjection.lean
3a4a75e968f09d4ac197e5bce88870a7b6d9a079399387fccca81d70eddea604  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/DyadicContraction.lean
3000547bb71d626458db5e5da755d8661ce824521ff20afb0ab50b9991b98d6f  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionFirstCrossing.lean
29457cc395c9be16b35755c84d5e2fda51f0c723c922ef053cac66ed4f2343d5  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/QuasiconvexExpContraction.lean
```

## Mechanical Checks

1. **Proof layout gate:**
   `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-X-morse-RadialContraction GE-X-morse-SegmentExpContraction GE-X-morse-CylinderSearch`
   - `ok GE-X-morse-RadialContraction: Proof layout as the sketch gate requires`
   - `ok GE-X-morse-SegmentExpContraction: Proof layout as the sketch gate requires`
   - `ok GE-X-morse-CylinderSearch: Proof layout as the sketch gate requires`
2. **Cited preparation report name check:**
   `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/worker-reports/ge-x-morse-tracking-dyadic-pinned.md`
   - `OK ../campaign/worker-reports/ge-x-morse-tracking-dyadic-pinned.md: 0 name(s) resolved, 0 unresolved`
   - `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`

---

## Node 1: `GE-X-morse-RadialContraction` — **PASS**

### Frozen Statement and Input Verification

The displayed statement in `blueprint/nodes/GE-X-morse-RadialContraction.md` matches `GrassmannianYangyang.Hyperbolic.radialContraction` in `Frozen/Hyperbolic/RadialContraction.lean` verbatim. Every frozen input and planned dependency (`ProductBound`, `HasSegments`, `SegmentBetween`, `IsProjection`, `SegmentMap`, `quasiconvexThickening`, `projectionBounds`, `thickProjection`, `productBound_iff_fourPoint`) matches the exact types, side conditions, and constants used across Steps 1–3.

### Step-by-Step Verification (AFP `geodesic_projection_exp_contracting_aux`, lines 488–615)

- **Step 1 (Bound the separation of the two projections):**
  - `quasiconvexThickening` (`QuasiconvexThickening.lean:27`) applied to `hδ`, `hX`, and `hG : SegmentBetween G g₀ g₁` yields `IsQuasiconvex 0 G`.
  - `projectionBounds` (`ProjectionBounds.lean:28-29`) at `K = 0` yields `dist px py ≤ max (5 * δ) (dist x y - dist x px - dist y py + 10 * δ)`.
  - From `hMx`, `hMy`, and `hxy`, `dist px x + dist py y ≥ 2M + 10η + C` and `dist x y ≤ 10η + C`, so the second branch is at most `10δ - 2M`.
  - From `0 ≤ δ` (`ProductBound`), `δ ≤ η`, and `15η/2 ≤ M`, both `5δ ≤ 5η` and `10δ - 2M ≤ 10η - 15η = -5η ≤ 5η`; also `5η ≤ 15η - 10η ≤ 2M - 10η`. Hence `dist px py ≤ 5η ≤ 2M - 10η`. Exact match with AFP lines 518–523 and 598–599.

- **Step 2 (Bound products at each of the two basepoints):**
  - Since `0 ≤ δ ≤ η` and `0 ≤ C`, `0 ≤ 15η/2 ≤ M ≤ M + 5η + C/2 ≤ dist px x` (and similarly `≤ dist py y`). Putting `x' = c M`, `y' = d M`, `SegmentMap` gives `dist px x' = M`, `dist x' x = dist px x - M`, `dist py y' = M`, `dist y' y = dist py y - M`.
  - `thickProjection` (`ThickProjection.lean:22-26`) at `D = 0`, `E = M` applies to `(hx, hc)` and `(hy, hd)`; since `⋃ g ∈ G, Metric.closedBall g 0 = G` in a `MetricSpace` and `c 0 = px`, `d 0 = py`, it yields `IsProjection G x' px` and `IsProjection G y' py`.
  - Segment additivity gives `(x', x)_{px} = M` and `(y, y')_{py} = M`.
  - Nearest-point minimality (`px, py ∈ G`) gives `dist px x' ≤ dist py x'`, `dist px x ≤ dist py x`, `dist py y' ≤ dist px y'`, `dist py y ≤ dist px y`. Substituting into the Gromov product yields `(x', x)_{py} ≥ M` and `(y, y')_{px} ≥ M`.
  - From `dist px x + dist py y - dist x y ≥ 2M` and the same nearest-point inequalities, `(x, y)_{px} ≥ M` and `(x, y)_{py} ≥ M`. Exact match with AFP lines 526–581.

- **Step 3 (Two-basepoint Gromov product chain and four-point inequality):**
  - Applying `ProductBound X δ` twice along `x', x, y, y'` at base `px` (and at base `py`) gives `(x', y')_{px} ≥ M - 2δ ≥ M - 2η` and `(x', y')_{py} ≥ M - 2δ ≥ M - 2η`.
  - Expanding with `dist px x' = dist py y' = M` yields `dist px y' ≥ M - 4η + R` and `dist py x' ≥ M - 4η + R` where `R = dist x' y'`.
  - `productBound_iff_fourPoint` (`FourPoint.lean:21-24`, with `0 ≤ δ` from `ProductBound`) applied to `(px, py, y', x')` gives `dist px y' + dist py x' ≤ max (dist px py + R) (2M) + 2δ ≤ max (dist px py + R) (2M) + 2η`.
  - Combining and subtracting `2η` yields `2M - 10η + 2R ≤ max (dist px py + R) (2M)`. In the first branch Step 1 (`dist px py ≤ 2M - 10η`) forces `R ≤ 0 ≤ 5η`; in the second branch `2R ≤ 10η`, so `R ≤ 5η`. Exact match with AFP lines 584–614.

### Non-blocking Editorial Notes
- `## Lean correspondence` lists `SegmentGeometry` among planned dependencies (not strictly needed since `SegmentMap` already provides isometric distance along the segment) and retains pre-freeze boilerplate ("The displayed Lean statement is a draft pending freeze eligibility and elaboration"). Both are non-blocking.

---

## Node 2: `GE-X-morse-SegmentExpContraction` — **PASS**

### Frozen Statement and Input Verification

The displayed statement in `blueprint/nodes/GE-X-morse-SegmentExpContraction.md` matches `GrassmannianYangyang.Hyperbolic.segmentExpContraction` in `Frozen/Hyperbolic/SegmentExpContraction.lean` verbatim. All frozen inputs and planned dependencies (`ProductBound`, `HasSegments`, `SegmentBetween`, `IsProjection`, `dyadicContraction`, `segmentGeometry`) match the exact types, hypotheses, and constants used across Steps 1–4.

### Step-by-Step Verification (AFP `geodesic_projection_exp_contracting`, lines 629–952)

- **Step 1 (Floor choice for dyadic depth):**
  - `0 ≤ δ` (`ProductBound`) and `δ < η` give `0 < η`. From `15η/2 + C/2 ≤ D`, `R = (D - C/2)/(5η) ≥ 3/2`.
  - Setting `k = ⌊R - 3/2⌋₊` and `m = 2^k` gives `(k : ℝ) ≤ R - 3/2 < (k : ℝ) + 1`, i.e., `5ηk + 15η/2 + C/2 ≤ D` and `R - 5/2 < k`. This meets the exact depth threshold of `dyadicContraction` (`DyadicContraction.lean:29`). Exact match with AFP lines 732–738.

- **Step 2 (Uniform sampling and endpoint-preserving projection selector):**
  - For any `H : ℕ` with `0 < H` and `A = L(b - a)/(10η) ≤ H`, the parameters `t_j = a + (b - a) j / H` (`0 ≤ j ≤ H`) satisfy `t_0 = a`, `t_H = b`, `t_j ∈ Icc a b`, and `|t_j - t_{j+1}| = (b - a)/H`, giving `dist (f t_j) (f t_{j+1}) ≤ L(b - a)/H + C ≤ 10η + C`.
  - `segmentGeometry` (`SegmentGeometry.lean:24`) supplies `IsCompact G` and `g₀ ∈ G` (nonemptiness), so `IsCompact.exists_infDist_eq_dist` yields a projection onto `G` for each `f t_j`. Overriding index `0` with `pa` and index `H` with `pb` is well-defined even when `a = b` because `H > 0` ensures `0 ≠ H`. By `IsProjection` and `hfar`, `dist (p j) (f t_j) = Metric.infDist (f t_j) G ≥ D` for all `j ≤ H`. Exact match with AFP lines 762–805 and 847–891.

- **Step 3 (Short and long cases and dyadic block sum):**
  - Short case (`A ≤ m`): `H = m = 2^k > 0` satisfies `A ≤ H`, and one call to `dyadicContraction` gives `dist pa pb ≤ 5δ`, establishing the sharp `5δ` max branch.
  - Long case (`m < A`): since `1 ≤ m < A`, `exists_nat_pow_near` yields `n : ℕ` with `2^n ≤ A < 2^(n+1)`. Setting `N = n + 1` and `H = 2^N` gives `k < N` (otherwise `H ≤ m < A < H`) and `A ≤ H ≤ 2A`.
  - With `B = 2^(N - k)`, `m * B = 2^k * 2^(N - k) = 2^N = H`. Reindexing each block `i ↦ (g (m * j + i), p (m * j + i))` for `j < B` satisfies `m * j + i ≤ m * (j + 1) ≤ H` (strict for `i < m`), so `dyadicContraction` gives `dist (p (m * j)) (p (m * (j + 1))) ≤ 5δ`.
  - Triangle inequality across the `B` blocks (`dist_le_range_sum_of_dist_le`) yields `dist pa pb ≤ 5δ B ≤ 5η B`; since `m * (5η B) = 5η H ≤ 10η A = T` and `m > 0`, `5η B ≤ T / m`. Exact match with AFP lines 813–945 and the cited report `campaign/worker-reports/ge-x-morse-tracking-dyadic-pinned.md`.

- **Step 4 (Exponential rewrite of the long-case factor):**
  - From `R - 5/2 < k` and `0 < log 2`, `-k log 2 ≤ (5/2 - R) log 2`. Exponentiating gives `1 / 2^k ≤ 4 exp((log 2)/2) exp(-(D - C/2) log 2 / (5η))`. Multiplying by `T = L(b - a) ≥ 0` produces the exact second branch of `max`. Exact match with AFP lines 739–748 and 945–950.

### Non-blocking Editorial Notes
- Step 1 writes `T = λ(b - a)` using AFP's `lambda` for the Lean parameter `L`; unambiguous in context.
- `## Lean correspondence` retains pre-freeze boilerplate ("The displayed Lean statement is a draft pending freeze eligibility and elaboration"). Non-blocking.

---

## Node 3: `GE-X-morse-CylinderSearch` — **PASS**

### Frozen Statement and Input Verification

The displayed statement in `blueprint/nodes/GE-X-morse-CylinderSearch.md` matches `GrassmannianYangyang.Hyperbolic.morseCylinderSearch` in `Frozen/Hyperbolic/CylinderSearch.lean` verbatim. All frozen inputs and planned dependencies (`ProductBound`, `HasSegments`, `SegmentBetween`, `IsProjection`, `IsQuasiconvex`, `quasiconvexThickening`, `thickProjection`, `projectionFirstCrossing`, `segmentExpContraction`, `quasiconvexExpContraction`, `projectionBounds`) match the exact types, side conditions, and constants used across Steps 1–4.

### Step-by-Step Verification (AFP `Morse_Gromov_theorem_aux1`, local `Ind_k`, lines 1622–1988)

- **Step 1 (Thickening radii, radial projections, and prefix invariant):**
  - `0 ≤ δ < η`, `0 ≤ C`, and `55η + 4C ≤ d` give `0 < η` and `0 < d`.
  - With `B_k = 2^k d`, `r_k = B_k - d = (2^k - 1) d ≥ 0`, `V_k = ⋃ p ∈ G, Metric.closedBall p r_k`, and `K_k = if k = 0 then 0 else 8η`:
    - At `k = 0`, `V_0 = G`, and `quasiconvexThickening` (`QuasiconvexThickening.lean:27`) gives `IsQuasiconvex 0 V_0`.
    - At `k > 0`, `quasiconvexThickening` (`QuasiconvexThickening.lean:28-29`) gives `IsQuasiconvex (0 + 8δ) V_k`, which immediately weakens to `IsQuasiconvex (8η) V_k` from the definition of `IsQuasiconvex` (`Quasiconvex.lean:22-24`) and `δ < η`.
  - Using `hX : HasSegments X` to pick a segment map `c_s` from `p s` to `f s` and setting `q_k s = c_s r_k`, whenever `r_k ≤ dist (p s) (f s) = Metric.infDist (f s) G`, `thickProjection` (`ThickProjection.lean:22-26`, with `D = r_k`, `E = dist (p s) (f s)`) gives `IsProjection V_k (f s) (q_k s)` and `Metric.infDist (f s) V_k = Metric.infDist (f s) G - r_k`.
  - The prefix invariant at level `k` (`∃ t ∈ Icc u l, (∀ r ∈ Icc u t, 2 B_k - d ≤ Metric.infDist (f r) G) ∧ 14η + 7 K_k ≤ dist (q_k u) (q_k t)`) ensures `r_k ≤ 2 B_k - d` throughout `[u, t]`, and holds at `k = 0` with `t = l` by `hul`, `hfar`, `hgap`, and `q_0 = p`. Exact match with AFP lines 1624–1653.

- **Step 2 (First crossing inside the prefix):**
  - `0 < η` and `0 ≤ K_k` imply `4η + 2 K_k ≤ 9η + 4 K_k ≤ 14η + 7 K_k ≤ dist (q_k u) (q_k t)`.
  - Every hypothesis of `projectionFirstCrossing` (`ProjectionFirstCrossing.lean:23-29`) holds on `[u, t] ⊆ [u, l]` for `(V_k, K_k, f, q_k)` with threshold `9η + 4 K_k`, returning `w ∈ Icc u t` such that `5η + 2 K_k ≤ dist (q_k u) (q_k w) ≤ 9η + 4 K_k` and `∀ r ∈ Icc u w, dist (q_k u) (q_k r) ≤ 9η + 4 K_k`. Exact match with AFP lines 1707–1725.

- **Step 3 (Exit estimate when `[u, w]` contains a point at depth `≤ 4 B_k - d`):**
  - Given `s ∈ Icc u w` with `Metric.infDist (f s) G ≤ 4 B_k - d = (2^(k+2) - 1) d`, we have `s ∈ Icc u t` and `t ∈ Icc u l`.
  - Triangle inequality with the invariant gap and Step 2's upper bound at `s` gives `5η + 3 K_k ≤ dist (q_k s) (q_k t)`.
  - On `[s, t] ⊆ [u, t]`, Step 1 gives `Metric.infDist (f r) V_k ≥ (2 B_k - d) - (B_k - d) = B_k`.
  - For `k = 0`: `V_0 = G`, `K_0 = 0`, `B_0 = d ≥ 55η + 4C ≥ 15η/2 + C/2`, and `segmentExpContraction` (`SegmentExpContraction.lean:25-34`) applies directly on `[s, t]`.
  - For `k > 0`: `K_k = 8η`, `B_k ≥ d ≥ 55η + 4C ≥ 15η/2 + 8η + C/2`, and `quasiconvexExpContraction` (`QuasiconvexExpContraction.lean:25-34`) applies on `[s, t]` with additive loss `2 K_k + 8η = 3 K_k`.
  - Canceling `3 K_k` leaves `5η ≤ max (5δ) (4 exp((log 2)/2) L (t - s) exp(-(B_k - C/2 - K_k) log 2 / (5η)))`. Since `δ < η`, `5δ < 5η` strictly excludes the small branch, yielding the exact conclusion of `morseCylinderSearch`. Exact match with AFP lines 1731–1756 and 1808–1870.

- **Step 4 (Advancing to radius `k + 1` and contradiction if no exit occurs):**
  - If no `s ∈ Icc u w` has depth `≤ 4 B_k - d`, then every `r ∈ Icc u w` has depth `> 4 B_k - d = 2 B_{k+1} - d ≥ r_{k+1}`.
  - Since `0 ≤ r_k ≤ r_{k+1} = r_k + B_k ≤ dist (p r) (f r)` for `r ∈ {u, w}`, `SegmentMap` gives `dist (q_k u) (q_{k+1} u) = B_k` and `dist (q_k w) (q_{k+1} w) = B_k`, and `thickProjection` (`ThickProjection.lean:22-26`, with `D = r_k`, `E = r_{k+1}`) yields `IsProjection V_k (q_{k+1} u) (q_k u)` and `IsProjection V_k (q_{k+1} w) (q_k w)`.
  - Applying `projectionBounds` (`ProjectionBounds.lean:28-29`) to `(V_k, K_k)` at `(q_{k+1} u, q_{k+1} w)` and combining with `5η + 2 K_k ≤ dist (q_k u) (q_k w)` excludes the small branch `5δ + 2 K_k` because `δ < η`.
  - The remaining branch gives `dist (q_{k+1} u) (q_{k+1} w) ≥ 2 B_k + 5η - 10δ - 2 K_k ≥ 2 B_k - 5η - 2 K_k`. Since `B_k ≥ 55η` and `K_k ≤ 8η`, `2 B_k - 5η - 2 K_k ≥ 110η - 5η - 16η = 89η ≥ 70η = 14η + 7 K_{k+1}`.
  - Thus `w ∈ Icc u l` witnesses the invariant at `k + 1`. If no exit ever occurs, induction gives `(2^(k+1) - 1) d ≤ Metric.infDist (f u) G` for every `k : ℕ`, contradicting `d > 0` and unboundedness of `2^(k+1)`. Exact match with AFP lines 1926–1987.

### Non-blocking Editorial Note
- `## Lean correspondence` retains pre-freeze boilerplate ("The displayed Lean statement is a draft pending freeze eligibility and elaboration"). Non-blocking.

---

## What Was Not Checked

- **Lean compilation and elaboration:** Outside the scope of this expansion review; no `lake build` or Lean compiler elaboration was run.
- **Upstream AFP mirror fetch:** Source verification used the local project copy `.lake/logs/lead8-Morse_Gromov_Theorem.thy` (sha256 `318c5255…`); upstream GitHub commit hash was not queried over the network.
- **Proofs of frozen dependencies:** `projectionBounds`, `quasiconvexThickening`, `dyadicContraction`, `projectionFirstCrossing`, and `quasiconvexExpContraction` are frozen stubs (`sorry`) and their proofs are outside the scope of this expansion review.
