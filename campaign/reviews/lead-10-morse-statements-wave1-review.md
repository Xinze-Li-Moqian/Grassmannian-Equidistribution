# Lead 10 Morse Foundations Statement Review (Wave 1)

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / effort `default`, role `reviewer`, stage `statement`
- **Session / Task / Dispatch / Terminal:** `orca_session_id:8e96af9e-4ff3-4f04-9d3f-11add37f766e` / `task_718f1389c44f` / `ctx_d7389f80c139` / `structworker_306f7e1a-0f44-4d4f-859a-d078776793da`
- **Independence:** Fresh review session; authored nothing in package `literature` or the candidate commit.
- **Package / Scope:** `literature` / pre-freeze `statement` review of 6 foundational definitions for `GE-X-morseTracking` (the frozen parent `GE-X-morseTracking` is outside this review).
- **Assigning lead:** Run `run:run_e27c9cc4c701` (source Task `task_246afa2aa004`, Dispatch `ctx_ba3e352a9d6f`)
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`
- **Reviewed candidate commit:** `ebb8955980f41f2486f0f976974e47a1354fd2b4` (`Draft Morse tracking proof plan and foundational statement candidates`)

## Summary Verdicts

| Node ID | Lean Declaration | Module | Verdict |
| --- | --- | --- | --- |
| `GE-X-morse-Hyperbolic` | `GrassmannianYangyang.Hyperbolic.ProductBound` | `GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic` | **PASS** |
| `GE-X-morse-SegmentMap` | `GrassmannianYangyang.Hyperbolic.SegmentMap` | `GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap` | **PASS** |
| `GE-X-morse-Quasi` | `GrassmannianYangyang.Hyperbolic.QuasiGeodesicOn` | `GrassmannianYangyang.Frozen.Hyperbolic.Quasi` | **PASS** |
| `GE-X-morse-Projection` | `GrassmannianYangyang.Hyperbolic.IsProjection` | `GrassmannianYangyang.Frozen.Hyperbolic.Projection` | **PASS** |
| `GE-X-morse-TightFunction` | `GrassmannianYangyang.Hyperbolic.IsTightFunction` | `GrassmannianYangyang.Frozen.Hyperbolic.TightFunction` | **PASS** |
| `GE-X-morse-Potential` | `GrassmannianYangyang.Hyperbolic.morsePotential` | `GrassmannianYangyang.Frozen.Hyperbolic.Potential` | **PASS** |

All 6 foundational statement candidates **PASS** independent pre-freeze statement review.

## Reviewed Candidate Hashes

Computed via `campaign_ops.py receipt-hashes --commit ebb8955980f41f2486f0f976974e47a1354fd2b4 ...`:

```text
commit ebb8955980f41f2486f0f976974e47a1354fd2b4
sha256 b40d46b0eaa8899589cc594b008721b7c0365014ef6c44989c8e9a939b86f4ce  blueprint/nodes/GE-X-morse-Hyperbolic.md
sha256 bede28da28bcb446bb953099667e5a1437c3e35606d52c2a50331d431a5bbe97  blueprint/nodes/GE-X-morse-SegmentMap.md
sha256 266ecb640f66f004131752f6a73c757bd077a5141091b7a295cb11fa2386b391  blueprint/nodes/GE-X-morse-Quasi.md
sha256 826262b9411af12e53cfc7914e768948f3e719d4582c9e9e9d1a87ddf0daff37  blueprint/nodes/GE-X-morse-Projection.md
sha256 8a16c6e85eb7d33d57ebd0bd3f9d5904e99d209ab426544a77c8b192340f8819  blueprint/nodes/GE-X-morse-TightFunction.md
sha256 14c552e987232db3fd55e3e2ae8573fed3637ba67b616f620266f44c14dbaf3f  blueprint/nodes/GE-X-morse-Potential.md
sha256 558265c8ba9623eb513b272a11d73aede63a91385aa9cc4fde16b45806191743  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Hyperbolic.lean
sha256 705e42b8bb62debc1886717ee7a27c09e96950723369cd57e7780d27c980f9e2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentMap.lean
sha256 edb42153136320f98c4822856d55015ee66cc89e76dfa38f3e6a0a5d9c756007  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Quasi.lean
sha256 adb735d5bb334c47419a7e4ab34a3497f9acdc48d0ae9788b463600ab36a2d7c  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Projection.lean
sha256 72808953360cf52ad1dedf8f87d0478201fa53f594a18709faa84649ca2cb583  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightFunction.lean
sha256 ee36b899bde7b9730c51b604ee1b76cf8e03b666821d22425d16cadebb9e5f2a  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Potential.lean
sha256 eafb1436a58533d2660c4db184896819572fb93c21f81862b12d97686fc5ec6b  campaign/worker-reports/ge-x-morse-tracking-child-plan.md
```

Shared local AFP source snapshots (`shasum -a 256`):

```text
a8474fd1d3b2cd82163203bccb252b5b623c20b6b9582f6c931a428602d9dbd2  .lake/logs/lead8-Gromov_Hyperbolicity.thy
f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952  .lake/logs/lead8-Isometries.thy
318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975  .lake/logs/lead8-Morse_Gromov_Theorem.thy
1a0baf6a0a30fd5436e24e2134634c6ca11375ef6a2e7fee4d839a04977c2ea0  .lake/logs/lead8-Bonk_Schramm_Extension.thy
```

## Mechanical Verification Receipts

1. Cited plan name check (`check_blueprint.py --root blueprint --check-names campaign/worker-reports/ge-x-morse-tracking-child-plan.md`):
   - `OK campaign/worker-reports/ge-x-morse-tracking-child-plan.md: 0 name(s) resolved, 0 unresolved`
   - `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`
2. Individual statement reviews (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --no-build --review <ID>`, run sequentially with active Lean process checks):
   - All 6 exited with code `0`, printed `[statement checked]`, showed complete elaborated types and definition bodies with **zero elisions (`⋯`)** and no printer fallbacks, and elaborated `1 consumer-use block(s)` downstream for each node.

## Per-Node Review

### 1. `GE-X-morse-Hyperbolic` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.ProductBound` in `GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic`
- **Elaborated print (complete, no elisions):**
  ```lean
  (X : Type u_1) → [MetricSpace.{u_1} X] → ℝ → Prop
  -- definition body (proof subterms elided) --
  fun (X : Type u_1) [MetricSpace.{u_1} X] (δ : ℝ) =>
    LE.le.{0} (0 : ℝ) δ ∧
      ∀ (x y z w : X),
        LE.le.{0}
          (HSub.hSub.{0, 0, 0} (Min.min.{0} (Metric.gromovProduct.{u_1} w x y) (Metric.gromovProduct.{u_1} w y z)) δ)
          (Metric.gromovProduct.{u_1} w x z)
  ```
- **Source comparison:**
  - `.lake/logs/lead8-Gromov_Hyperbolicity.thy`: `Gromov_product_at e x y = (dist e x + dist e y - dist x y) / 2` (line 74), `Gromov_hyperbolic_subsetI2` (lines 76–79), `delta_nonneg` (lines 218–223), and `hyperb_ineq` (lines 225–228).
  - Checked Mathlib `Mathlib/Topology/MetricSpace/GromovProduct.lean` (line 42): `Metric.gromovProduct x y z = (dist x y + dist x z - dist y z) / 2`. Thus the first argument `w` is the basepoint, matching `Gromov_product_at w x y` and the frozen parent `externalMorseTracking` (up to `dist_comm`).
  - Explicit `0 ≤ δ` matches `delta_nonneg` and `externalMorseTracking`'s `hδ : 0 ≤ δ` (avoiding vacuous negative `δ` on empty spaces).
  - All arithmetic is in `ℝ`; universe polymorphic in `u_1`.
- **Node match:** Exact match with `blueprint/nodes/GE-X-morse-Hyperbolic.md` Statement and Conventions.

### 2. `GE-X-morse-SegmentMap` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.SegmentMap` in `GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap`
- **Elaborated print (complete, no elisions):**
  ```lean
  {X : Type u_1} → [MetricSpace.{u_1} X] → (ℝ → X) → X → X → Prop
  -- definition body (proof subterms elided) --
  fun {X : Type u_1} [MetricSpace.{u_1} X] (c : ℝ → X) (x y : X) =>
    Eq.{u_1 + 1} (c (0 : ℝ)) x ∧
      Eq.{u_1 + 1} (c (Dist.dist.{u_1} x y)) y ∧
        ∀ (s t : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} (0 : ℝ) (Dist.dist.{u_1} x y)) s →
            Membership.mem.{0, 0} (Set.Icc.{0} (0 : ℝ) (Dist.dist.{u_1} x y)) t →
              Eq.{1} (Dist.dist.{u_1} (c s) (c t)) (abs.{0} (HSub.hSub.{0, 0, 0} s t))
  ```
- **Source comparison:**
  - `.lake/logs/lead8-Isometries.thy` (lines 252–253): `geodesic_segment_between G x y = (∃ g::(real ⇒ 'a). g 0 = x ∧ g (dist x y) = y ∧ isometry_on {0..dist x y} g ∧ G = g`{0..dist x y})`.
  - `SegmentMap c x y` isolates the unit-speed parametrization witness `c : ℝ → X` with both endpoint identities and the isometry condition on `Set.Icc 0 (dist x y)` (using `|s - t|` on `ℝ`).
  - Handles the degenerate case `x = y` cleanly (`dist x y = 0`, `c 0 = x ∧ c 0 = y`, `Icc 0 0 = {0}`).
  - Matches `externalMorseTracking` hypotheses `h₀`, `h₁`, `hc` directly.
- **Node match:** Exact match with `blueprint/nodes/GE-X-morse-SegmentMap.md` Statement and Conventions.

### 3. `GE-X-morse-Quasi` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.QuasiGeodesicOn` in `GrassmannianYangyang.Frozen.Hyperbolic.Quasi`
- **Elaborated print (complete, no elisions):**
  ```lean
  {X : Type u_1} → [MetricSpace.{u_1} X] → ℝ → ℝ → ℝ → ℝ → (ℝ → X) → Prop
  -- definition body (proof subterms elided) --
  fun {X : Type u_1} [MetricSpace.{u_1} X] (a b L C : ℝ) (f : ℝ → X) =>
    LE.le.{0} a b ∧
      LE.le.{0} (1 : ℝ) L ∧
        LE.le.{0} (0 : ℝ) C ∧
          ∀ (s t : ℝ),
            Membership.mem.{0, 0} (Set.Icc.{0} a b) s →
              Membership.mem.{0, 0} (Set.Icc.{0} a b) t →
                LE.le.{0} (HSub.hSub.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (abs.{0} (HSub.hSub.{0, 0, 0} s t)) L) C)
                    (Dist.dist.{u_1} (f s) (f t)) ∧
                  LE.le.{0} (Dist.dist.{u_1} (f s) (f t))
                    (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} L (abs.{0} (HSub.hSub.{0, 0, 0} s t))) C)
  ```
- **Source comparison:**
  - `.lake/logs/lead8-Isometries.thy` (lines 1570–1586, `quasi_isometry_on` / `quasi_isometry_onD`, and lines 2324–2331, `quasi_geodesic_made_lipschitz`): `lambda ≥ 1`, `C ≥ 0`, and for `s, t ∈ {a..b}`, `(1/lambda) * dist s t - C ≤ dist (f s) (f t) ≤ lambda * dist s t + C`.
  - Requiring `a ≤ b`, `1 ≤ L`, `0 ≤ C` matches `externalMorseTracking` (`hab`, `hL`, `hC`, `hf`) and `Morse_Gromov_theorem_aux1`, and ensures `L ≠ 0` so `|s - t| / L` never triggers division-by-zero junk values in `ℝ`.
  - No continuity assumption is baked in, matching the node Conventions.
- **Node match:** Exact match with `blueprint/nodes/GE-X-morse-Quasi.md` Statement and Conventions.

### 4. `GE-X-morse-Projection` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.IsProjection` in `GrassmannianYangyang.Frozen.Hyperbolic.Projection`
- **Elaborated print (complete, no elisions):**
  ```lean
  {X : Type u_1} → [MetricSpace.{u_1} X] → Set.{u_1} X → X → X → Prop
  -- definition body (proof subterms elided) --
  fun {X : Type u_1} [MetricSpace.{u_1} X] (G : Set.{u_1} X) (x p : X) =>
    Membership.mem.{u_1, u_1} G p ∧ Eq.{1} (Dist.dist.{u_1} x p) (Metric.infDist.{u_1} x G)
  ```
- **Source comparison:**
  - `.lake/logs/lead8-Isometries.thy` (lines 796–817, `proj_set_geodesic_same_basepoint`, applying `proj_setI`/`proj_setD`): membership `p ∈ A` together with `dist x p = infdist x A` (equivalently `dist x p ≤ infdist x A`).
  - Checked Mathlib `Mathlib/Topology/MetricSpace/HausdorffDistance.lean` (lines 466–478): `Metric.infDist x G = ⨅ y : G, dist x y` for nonempty `G`. Because `p ∈ G` is required, `G` is guaranteed nonempty whenever `IsProjection G x p` holds, so `Metric.infDist x ∅ = 0` cannot produce a spurious projection onto `∅`.
- **Node match:** Exact match with `blueprint/nodes/GE-X-morse-Projection.md` Statement and Conventions.

### 5. `GE-X-morse-TightFunction` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.IsTightFunction` in `GrassmannianYangyang.Frozen.Hyperbolic.TightFunction`
- **Elaborated print (complete, no elisions):**
  ```lean
  {X : Type u_1} → [MetricSpace.{u_1} X] → (X → ℝ) → Prop
  -- definition body (proof subterms elided) --
  fun {X : Type u_1} [MetricSpace.{u_1} X] (f : X → ℝ) =>
    (∀ (x y : X), LE.le.{0} (Dist.dist.{u_1} x y) (HAdd.hAdd.{0, 0, 0} (f x) (f y))) ∧
      ∀ (x : X), Eq.{1} (⨆ (y : X), HSub.hSub.{0, 0, 0} (Dist.dist.{u_1} x y) (f y)) (f x)
  ```
- **Source comparison:**
  - Lang, *Injective hulls of certain discrete metric spaces and groups*, arXiv:1107.5971v2, §3 (3.1): admissibility (`∀ x y, dist x y ≤ f x + f y`) and the fixed-dual characterization of extremal/tight functions (`∀ x, sup_y (dist x y - f y) = f x`).
  - **Lean-specific `iSup` safety check:** In Lean's `ConditionallyCompleteLattice ℝ`, `⨆ y : X, dist x y - f y` evaluates to `0` if the range is unbounded above or if `X` is empty. Retaining the first conjunct `∀ x y, dist x y ≤ f x + f y` guarantees `dist x y - f y ≤ f x` for all `y`, so `BddAbove (Set.range (fun y => dist x y - f y))` holds for every `x`. Thus on any nonempty `MetricSpace X`, `⨆` is a genuine finite real supremum (matching the node Conventions).
- **Node match:** Exact match with `blueprint/nodes/GE-X-morse-TightFunction.md` Statement and Conventions.

### 6. `GE-X-morse-Potential` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.morsePotential` in `GrassmannianYangyang.Frozen.Hyperbolic.Potential`
- **Elaborated print (complete, no elisions):**
  ```lean
  ℝ → ℝ → ℝ → ℝ → ℝ
  -- definition body (proof subterms elided) --
  fun (η L C t : ℝ) =>
    HAdd.hAdd.{0, 0, 0}
      (HSub.hSub.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} L (2 : ℕ))
          (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (83 : ℝ) η)
            (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (11 : ℝ) C) (2 : ℝ))))
        (HMul.hMul.{0, 0, 0} (2 : ℝ) η))
      (HMul.hMul.{0, 0, 0}
        (HDiv.hDiv.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (3200 : ℝ) (HPow.hPow.{0, 0, 0} L (2 : ℕ))) η)
            (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} (459 / 50 : ℝ)) (Real.log (2 : ℝ)))))
          (Real.log (2 : ℝ)))
        (HSub.hSub.{0, 0, 0} (1 : ℝ)
          (Real.exp
            (HMul.hMul.{0, 0, 0}
              (Neg.neg.{0}
                (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (11 : ℝ) (Real.log (2 : ℝ)))
                  (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (2000 : ℝ) η) L)))
              t))))
  ```
- **Source comparison:**
  - `.lake/logs/lead8-Morse_Gromov_Theorem.thy`, `Morse_Gromov_theorem_aux1`, lines 1209–1234 (`alpha = 12/100`, `L = 18 * delta`, `D = 55 * delta`, `K`, `Kmult`, and `Main`) and lines 2325–2326:
    - Constant term: `D + (3/2) * L + delta = (55 + 27 + 1) * delta = 83 * delta`, giving `λ^2 * (83 * η + 11 * C / 2) - 2 * η`.
    - Decay rate `K`: `(12/100) * ln 2 / (5 * (4 + (18 + 2)/55) * η * λ) = (3/25) * ln 2 / ((240/11) * η * λ) = 11 * ln 2 / (2000 * η * λ)`.
    - Coefficient `Kmult`: `((18 + 4)/(18 - 13)) * (4 * exp((1/2) * ln 2)) * λ * exp(-(22/25) * 55 * ln 2 / 5) / K = (22/5) * 4 * (2000/11) * λ^2 * η * exp((25/50 - 484/50) * ln 2) / ln 2 = 3200 * λ^2 * η * exp(-(459/50) * ln 2) / ln 2`.
    - Confirmed directly against AFP line 2325 (`lambda^2 * (11/2 * C + (3200*exp(-459/50*ln 2)/ln 2 + 83) * delta)`).
  - **Lean elaboration check:** `L ^ 2` uses `HPow` with `(2 : ℕ)`; `(459 / 50 : ℝ)` is real division (not `ℕ` floor division); parenthesization of `(11 * Real.log 2) / (2000 * η * L)` and `-(459/50) * Real.log 2` matches the formula exactly.
- **Node match:** Exact match with `blueprint/nodes/GE-X-morse-Potential.md` Statement and Conventions.

## What Was Not Checked

- **No proof verdicts or full builds:** Per scope `statement`, no proofs, `--lean`, `--deep`, or full `lake build` audits were run.
- **Frozen parent `GE-X-morseTracking`:** Already frozen (`n1:000000001f8b6c83`) and outside this review; read only to verify convention alignment (`Metric.gromovProduct`, `QuasiGeodesicOn`, `SegmentMap`).
- **Lang arXiv:1107.5971v2 PDF:** No local PDF copy was present in the repository and it was not downloaded; `IsTightFunction` was checked against the standard mathematical formulation of Lang's tight-span equation (3.1) and the project's extension contract (`campaign/worker-reports/ge-x-morse-tracking-extension-contracts.md`).
- **Upstream AFP `proj_setI` definition:** The raw definition of `proj_set` lives in an upstream AFP theory outside `.lake/logs/lead8-*.thy`; its exact semantics were verified from its usage and proof in `.lake/logs/lead8-Isometries.thy` (`proj_set_geodesic_same_basepoint`, lines 796–817).
