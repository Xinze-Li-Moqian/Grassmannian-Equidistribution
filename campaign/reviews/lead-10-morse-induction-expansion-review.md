# Expansion Review: `GE-X-morse-PotentialGain` and `GE-X-morse-ForwardTracking`

## Provenance

- **Reviewer configuration:** `antigravity` / `Gemini 4 Neon (Medium)` (`gemini-4-neon-medium`, effort `default`), role `reviewer`, stage `expansion`
- **Review Task / Dispatch:** `task_95dc9c3736cb` / `ctx_fa5506dea4e3`
- **Orca session / terminal handle:** `orca_session_id:707104cc-4c71-402e-b735-8054fd568e72` / `structworker_99d758c6-25cc-48ef-b47f-8799f594ffb3`
- **Assigning lead:** Lead 10, Run `run:run_e27c9cc4c701` (continuation Task `task_005c2ad35f93`, Dispatch `ctx_92c4adedebae`)
- **Independent copy recipient:** paper coordinator Run `run:run_cef001381d97`
- **Independence:** Authored nothing in package `literature` or either target node.
- **Review date:** 2026-12-14

## Summary of Verdicts

| Node | Scope | Verdict | Candidate Commit |
| --- | --- | --- | --- |
| `GE-X-morse-PotentialGain` | `expansion` | **PASS** | `09fc58501eab0564688877543fbd0909b2d443d9` |
| `GE-X-morse-ForwardTracking` | `expansion` | **PASS** | `09fc58501eab0564688877543fbd0909b2d443d9` |

## Reviewed Candidate and Input Hashes

Candidate commit `09fc58501eab0564688877543fbd0909b2d443d9` ("Expand the quantitative Morse potential and forward induction proofs", verified identical to working tree prior to appending review log lines):

```text
commit 09fc58501eab0564688877543fbd0909b2d443d9
sha256 ea1a55594a254f63d899c56212d44b7f727e5a766dd38bd47da8aaea78b3c392  blueprint/nodes/GE-X-morse-PotentialGain.md
sha256 e05e7a4b260cf8352cccd900110574e539a5acdb54aadd4b6ac68f2601e8d6e7  blueprint/nodes/GE-X-morse-ForwardTracking.md
(computed by: campaign_ops.py receipt-hashes --commit 09fc58501eab0564688877543fbd0909b2d443d9 blueprint/nodes/GE-X-morse-PotentialGain.md blueprint/nodes/GE-X-morse-ForwardTracking.md)
```

Inspected local AFP source, cited preparation report, and frozen Lean files (computed by `shasum -a 256`):

```text
318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975  .lake/logs/lead8-Morse_Gromov_Theorem.thy
33d6b5e4c74b3c84873f018e225be4e2bf2510392ee5f85e43119e70f81ceb40  campaign/worker-reports/ge-x-morse-tracking-potential-pinned.md
3bb118bf36a31f1acfb972b6a33a75471fca7ff5f64e313266c20ec1e6eb9206  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/PotentialGain.lean
8110d778578a790d234ef069d79b7dfacf4c32b2fabc4ac6600e6cd5c61e1c57  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ForwardTracking.lean
ee36b899bde7b9730c51b604ee1b76cf8e03b666821d22425d16cadebb9e5f2a  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Potential.lean
ae1b08b29e9fdf3fa01223bd9894d6fface062d392d6d00f772f5729ee1f58d8  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Frame.lean
329b357d5e4d9763ec417afa7888d090bd7012fa1c28e24fa4f5c7ffd375be97  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/NearCase.lean
1208457031b434b6d0998752c29e8e425f2af31abf33d365561161ee5bb7d989  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/CylinderSearch.lean
d513d8654100ea9a8d74d2fc79fc600bbb4f16d5eab2ff1dc87a2d7cd17b3cd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FrameExists.lean
72c44e817f90e15fbf1bf711c2826f8f5936a1322f313ea5238ec62b23b3aeff  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TriangleSide.lean
```

## Mechanical Checks

1. **Proof layout gate:**
   `python3 .../check_blueprint.py --proof-layout GE-X-morse-PotentialGain GE-X-morse-ForwardTracking`
   - `ok GE-X-morse-PotentialGain: Proof layout as the sketch gate requires`
   - `ok GE-X-morse-ForwardTracking: Proof layout as the sketch gate requires`
2. **Cited preparation report name check:**
   `python3 .../check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/worker-reports/ge-x-morse-tracking-potential-pinned.md`
   - `OK ../campaign/worker-reports/ge-x-morse-tracking-potential-pinned.md: 0 name(s) resolved, 0 unresolved`
   - `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`
3. **Exact rational certificate check (Python `fractions.Fraction`):**
   With `r = 693/1000`, `x₀ = (9/50) * r = 6237/50000`, `q = 1 + x₀ + x₀²/2 = 5662600169/5000000000`:
   `512 * r * q = 3924181917117/9765625000`, `512 * r * q - 400 = 17931917117/9765625000 > 0`. Exact match.
4. **Pinned Mathlib API verification:**
   Confirmed `Real.log_two_gt_d9 : 0.6931471803 < log 2` in `Mathlib/Analysis/Complex/ExponentialBounds.lean:85` and `Real.quadratic_le_exp_of_nonneg {x : ℝ} (hx : 0 ≤ x) : 1 + x + x ^ 2 / 2 ≤ exp x` in `Mathlib/Analysis/Complex/Exponential.lean:292`.

---

## Node 1: `GE-X-morse-PotentialGain` — **PASS**

### Frozen Statement and Input Verification

The displayed statement in `blueprint/nodes/GE-X-morse-PotentialGain.md` matches `GrassmannianYangyang.Hyperbolic.morsePotentialGain` in `Frozen/Hyperbolic/PotentialGain.lean` verbatim. All referenced frozen inputs (`ProductBound`, `HasSegments`, `QuasiGeodesicOn`, `MorseFrame`, `morsePotential`, `morseNearCase`, `morseCylinderSearch`) match the exact types, hypotheses, and constants used across Steps 1–4.

### Step-by-Step Verification

- **Step 1 (Outer minima and reflection):**
  - `Metric.infDist · H` is continuous (1-Lipschitz), so `t ↦ Metric.infDist (f t) H` is `ContinuousOn` `[u, v]` and hence on the nonempty compact subintervals `[u, l]` and `[r, v]` (`u ≤ l ≤ z ≤ r ≤ v` from `MorseFrame`). Minima `dm` and `dM` are attained.
  - When both `dm, dM ≤ 55η + 4C`, `morseNearCase` applies directly (`0 < η` from `0 ≤ δ` in `ProductBound` and `δ < η`, plus `hf`, `hF`, and the minimizing witnesses in `Icc u l` and `Icc r v`) to yield the first disjunct.
  - When `max(dm, dM) > 55η + 4C`, orienting the deeper minimum on the left via parameter reflection `t ↦ -t` maps `(u, l, z, r, v) ↦ (-v, -r, -z, -l, -u)`, `f'(t) = f(-t)`, `p'(t) = p(-t)` with the same `H` and `m`:
    - `QuasiGeodesicOn (-v) (-u) L C f'` holds since `|-s - (-t)| = |s - t|`.
    - `ContinuousOn f' (Icc (-v) (-u))` holds by composition.
    - Every field of `MorseFrame η (-v) (-r) (-z) (-l) (-u) f' p' H m` holds: `f'(-z) = f(z)` preserves `SegmentBetween H (f z) m`, `IsProjection` is preserved pointwise, the two `14η` projection gaps swap roles, `dist (p (-s)) (p (-t)) ≤ 20η` holds by `dist_comm`, and the `22η` Gromov product comparison holds by symmetry of `Metric.gromovProduct` in its last two arguments.
    - Converting a reflected witness pair `(s', t') ∈ Icc (-v) (-z) × Icc (-z) (-u)` back to `(s, t) = (-t', -s')` preserves membership `s ∈ Icc u z`, `t ∈ Icc z v`, the span `t - s = t' - s'`, the total span `(-u) - (-v) = v - u`, and the Gromov product comparison.
  - Matches AFP `Morse_Gromov_theorem_aux1` case 2.1 (lines 1550–1612) and the symmetry between case 2.2 left (lines 1622–1988) and right (lines 1990–2308), replacing AFP's copy-paste right branch with a clean reflection.

- **Step 2 (Span control and decay exponent):**
  - Every hypothesis of `morseCylinderSearch` (`CylinderSearch.lean:25-38`) is satisfied on `[u, l]` with `G = H`, `g₀ = f z`, `g₁ = m`, `d = dm ≥ 55η + 4C`, `1 ≤ L`, `0 ≤ C` from `QuasiGeodesicOn`, continuity and upper quasi-geodesic bound restricted to `[u, l] ⊆ [u, v]`, `IsProjection`, lower bound `d ≤ infDist (f t) H`, and `14η ≤ dist (p u) (p l)`.
  - With witnesses `k, s, t` (`u ≤ s ≤ t ≤ l ≤ z ≤ r ≤ y ≤ v`), `B = 2^k d`, `h = t - s`, `w = y - s`, `T = v - u`, we have `0 ≤ h ≤ w ≤ T`, and the new pair `(t, y)` has span `y - t = w - h`.
  - Triangle inequality via `p s, p y` with `dist (f s) (p s) = infDist (f s) H ≤ (2^(k+2) - 1) d = 4B - d`, `dist (p s) (p y) ≤ 20η`, `dist (p y) (f y) ≤ d`, and the lower quasi-geodesic inequality gives `w / L - C ≤ 4B + 20η`, hence `w ≤ L(4B + 20η + C)`.
  - Since `B ≥ d ≥ 55η + 4C` and `C ≥ 0`, `(20/55) B ≥ 20η + (16/11) C ≥ 20η + C`, so `w ≤ (48/11) L B`.
  - With `K = 11 log 2 / (2000 η L)` (matching `Potential.lean:22`) and `α = 3/25` (AFP `12/100`), `K w ≤ (48/2000) B log 2 / η = (3/125) B log 2 / η = α B log 2 / (5η)`. Exact match with AFP lines 1762–1785.

- **Step 3 (Exponential separation and span shortening):**
  - With `Q = 0` (`k = 0`) or `Q = 8η` (`k > 0`) and `1 - α = 22/25`:
    - For `k = 0`: `(22/25)(d - 55η) ≥ (88/25) C ≥ C/2 = C/2 + Q`.
    - For `k > 0`: `B ≥ 2d ≥ 110η + 8C`, so `(22/25)(B - 55η) ≥ (242/5)η + (176/25) C ≥ 8η + C/2 = C/2 + Q`.
  - Rearranging gives `B - C/2 - Q ≥ (1 - α) 55η + α B` (AFP `aux3`, lines 1689–1702).
  - Combining the prefactor `exp((log 2)/2)` from `CylinderSearch` with `exp(-(1 - α) * 11 * log 2)` yields exponent `1/2 - (22/25)*11 = -459/50`, giving `E = exp(-(459/50) log 2)`. Together with Step 2 (`-α B log 2 / (5η) ≤ -K w`), this gives `5η ≤ 4 L E h exp(-K w)`.
  - Since `E ≤ 1` and `exp(-K w) ≤ 1`, we immediately obtain `5η ≤ 4 L h`, hence `h ≥ (5/4) η / L ≥ η / (4 L)` without needing AFP's numerical `approximation 10` step (`4 exp(1/2 ln 2) ≤ 20` at line 1891). Thus `w - h + η / (4 L) ≤ w ≤ T`.

- **Step 4 (Potential drop and product comparison):**
  - `K h ≤ exp(K h) - 1` (`add_one_le_exp`) multiplied by `exp(-K w) > 0` and monotonicity (`w ≤ T` ⇒ `exp(-K T) ≤ exp(-K w)`) gives `K h exp(-K w) ≤ exp(-K(w - h)) - exp(-K T)` (AFP lines 1787–1799).
  - With `M = 3200 L² η E / log 2` (matching `Potential.lean:21`), `M K = (3200 * 11 / 2000) L E = (88/5) L E = (22/5) * 4 L E`.
  - Multiplying `5η ≤ 4 L E h exp(-K w)` by `22/5` and the exponential inequality by `M > 0` yields `22η ≤ M (exp(-K(w - h)) - exp(-K T))`, which is identically `morsePotential η L C (w - h) + 22η ≤ morsePotential η L C T` (AFP lines 1907–1914).
  - The `MorseFrame` comparison at `t ∈ Icc u l`, `y ∈ Icc r v` gives `gromovProduct (f z) (f u) (f v) ≤ gromovProduct (f z) (f t) (f y) + 22η`.

### Non-blocking Editorial Note
- `## Lean correspondence` still contains pre-freeze boilerplate ("The displayed Lean statement is a draft pending freeze eligibility and elaboration"), even though `status: statement-frozen` and `## Open issues` notes the freeze. Non-blocking; can be cleaned up at sketch/formalization time.

---

## Node 2: `GE-X-morse-ForwardTracking` — **PASS**

### Frozen Statement and Input Verification

The displayed statement in `blueprint/nodes/GE-X-morse-ForwardTracking.md` matches `GrassmannianYangyang.Hyperbolic.continuousForwardTracking` in `Frozen/Hyperbolic/ForwardTracking.lean` verbatim. All referenced frozen inputs (`ProductBound`, `HasSegments`, `SegmentMap`, `QuasiGeodesicOn`, `morsePotential`, `existsMorseFrame`, `morsePotentialGain`, `triangleSideBounds`) match the exact types, hypotheses, and constants used across Steps 1–4.

### Step-by-Step Verification

- **Step 1 (Positivity and small-product floor):**
  - `0 ≤ δ` (`ProductBound`) and `δ < η` give `0 < η`; `1 ≤ L`, `0 ≤ C` (`QuasiGeodesicOn`) and `log 2 > 0` give `q = η / (4 L) > 0`, `K > 0`, `M > 0`.
  - For `t ≥ 0`, `exp(-K t) ≤ 1`, so `morsePotential η L C t ≥ L² (83η + 11 C / 2) - 2η ≥ 81η ≥ 18η`, covering both the base case `0` and the `≤ 18η` branch (AFP lines 1237–1258).

- **Step 2 (Induction on length quanta `q = η / (4 L)`):**
  - Induction over `n : ℕ` for all `u ∈ Icc a z`, `v ∈ Icc z b` with `v - u ≤ n q` matches AFP `Main` (lines 1231–1235).
  - Base `n = 0`: `u ≤ z ≤ v` and `v - u ≤ 0` force `u = z = v`, so `gromovProduct (f z) (f z) (f z) = 0 ≤ morsePotential η L C 0`.
  - Step `n + 1`: if `gromovProduct (f z) (f u) (f v) ≤ 18η`, Step 1 closes the goal. Otherwise `18η < gromovProduct (f z) (f u) (f v)`, and restricting `hf` and `hcont` to `[u, v] ⊆ [a, b]` satisfies all hypotheses of `existsMorseFrame` (`FrameExists.lean:23-27`) and then `morsePotentialGain` (`PotentialGain.lean:25-33`).
  - The first disjunct of `morsePotentialGain` closes the goal directly; the second disjunct supplies `s ∈ Icc u z ⊆ Icc a z`, `t ∈ Icc z v ⊆ Icc z b` with `t - s + q ≤ v - u ≤ (n + 1) q`, so `t - s ≤ n q`. Applying IH to `(s, t)` and adding the two `22η` inequalities closes the inductive step cleanly.

- **Step 3 (Numerical certificate `M ≤ 8 L² η`):**
  - Equivalent to `3200 exp(-(459/50) ℓ) / ℓ ≤ 8`, i.e., `ℓ exp((459/50) ℓ) ≥ 400` for `ℓ = log 2 > 0`.
  - Splitting `459/50 = 9 + 9/50` gives `exp(9 ℓ) = 2^9 = 512`.
  - From `Real.log_two_gt_d9`, `r = 693/1000 ≤ ℓ`, and with `x₀ = (9/50) r = 6237/50000 ≥ 0`, `Real.quadratic_le_exp_of_nonneg` and monotonicity of `exp` give `exp((9/50) ℓ) ≥ 1 + x₀ + x₀²/2`.
  - Exact rational arithmetic independently verified: `512 r (1 + x₀ + x₀²/2) - 400 = 17931917117/9765625000 > 0`.
  - Multiplying by `L² η ≥ 0` yields `M ≤ 8 L² η`. Cleanly replaces AFP's `approximation 14` (line 2328) with a self-contained rational certificate using pinned Mathlib lemmas.

- **Step 4 (Final `91η` tracking bound):**
  - Archimedean property gives `n : ℕ` with `b - a ≤ n q` since `q > 0`.
  - Step 2 at `u = a, v = b` (valid since `z ∈ Icc a b`) and `exp(-K(b - a)) > 0` yield `gromovProduct (f z) (f a) (f b) ≤ L² (83η + 11 C / 2) - 2η + M`.
  - `triangleSideBounds` (`TriangleSide.lean:23-29`) instantiated with `hδ` and `hc : SegmentMap c (f a) (f b)` gives `Metric.infDist (f z) (c '' Icc 0 (dist (f a) (f b))) ≤ gromovProduct (f z) (f a) (f b) + 2 δ`.
  - Using `2 δ ≤ 2 η` (from `δ < η`) cancels `-2η`, and Step 3 (`M ≤ 8 L² η`) yields `L² (83η + 11 C / 2) + 8 L² η = L² (11 C / 2 + 91η)`. Exact match with AFP lines 2313–2331.

### Non-blocking Editorial Note
- Same stale pre-freeze sentence in `## Lean correspondence` ("The displayed Lean statement is a draft pending freeze eligibility and elaboration"). Non-blocking.

---

## What Was Not Checked

- **Lean compilation and elaboration:** Outside scope of this expansion review; no `lake build` or Lean compiler elaboration was run.
- **Upstream AFP mirror fetch:** Source verification used the local project copy `.lake/logs/lead8-Morse_Gromov_Theorem.thy` (sha256 `318c5255…`); upstream GitHub commit hash was not queried over the network.
- **Proofs of frozen dependencies:** `morseNearCase`, `morseCylinderSearch`, and `existsMorseFrame` are frozen stubs (`sorry`) and their proofs are outside the scope of this expansion review.
