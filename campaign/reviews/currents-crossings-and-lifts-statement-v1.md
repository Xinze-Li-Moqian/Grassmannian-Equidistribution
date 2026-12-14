# Currents · Crossings and lifts statement review v1

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_fbfc77dfa931`, Dispatch `ctx_1fb1504e6d65`, session `orca_session_id:965784be-0afd-4e69-b3b0-ab63cc44e4f1`, terminal `structworker_452b2eb7-2503-49d4-aa43-44a599f279f7`, assigning lead Run `run:run_9f77944b8d22` (source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdicts

- `GE-S4-lift` (`GrassmannianYangyang.transverseDisintegration`): **PASS**
- `GE-S4-domain` (`GrassmannianYangyang.intersectionFundamentalDomain`): **PASS**
- `GE-S4-actual` (`GrassmannianYangyang.actualCrossingIntersection`): **PASS**
- `GE-S4-densityAngle` (`GrassmannianYangyang.liouvilleCrossingDensity`): **PASS**
- `GE-S4-linked` (`GrassmannianYangyang.linkedCrossingCriterion`): **PASS**
- `GE-S4-radon` (`GrassmannianYangyang.endpointCurrentRadon`): **PASS**
- `GE-S4-test` (`GrassmannianYangyang.currentTestRepresentation`): **PASS**
- `GE-S4-count` (`GrassmannianYangyang.mixedIntersectionBound`): **PASS**
- `GE-S4-local` (`GrassmannianYangyang.localLiftConvergence`): **PASS**

## Candidate and print-log receipts

Candidate commit: `7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3`.

Node files (computed by `campaign_ops.py receipt-hashes --commit 7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3 ...`; working-tree diff vs candidate was empty for all 9 before appending verdict lines):

```
commit 7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3
sha256 186fa5b3d35e8d5fad273b833dc08e38609438e9ea9d9ec666d85b4bd528c02d  blueprint/nodes/GE-S4-lift.md
sha256 97da1483adf33d62cd9f04803306fe6c4bf07851c1baa0c1c1aa47e539507c3c  blueprint/nodes/GE-S4-domain.md
sha256 00e2cc45bcc0f45d712ded11abdc8fae993611b91d3442c5972192ba56e1b59e  blueprint/nodes/GE-S4-actual.md
sha256 e4e6ccc55b97977960ba3a508ededd355b427e4ece456123e44cbd2923d0c040  blueprint/nodes/GE-S4-densityAngle.md
sha256 ce609bb979facb31dbdb467d68cec8def1f8b0c64c9cf9699482a38941c19acb  blueprint/nodes/GE-S4-linked.md
sha256 df425378fe2b0b70671a305273f410b506147e5220a77a74eadbcd653a9a7bc4  blueprint/nodes/GE-S4-radon.md
sha256 00eaf6f32dae502c056fceb5cda4f40b12f04df70942953a29ca74d8714540b3  blueprint/nodes/GE-S4-test.md
sha256 1814dc22dcf6f91bd3f70d58c0bf2347e067a4749a29c84a0b293bfe16f3cb07  blueprint/nodes/GE-S4-count.md
sha256 30a8d295b43f164a2db6156af3fbc917f928b237427a79b679e6cfbc3ca37d22  blueprint/nodes/GE-S4-local.md
```

Lean files (computed by `campaign_ops.py receipt-hashes --commit 7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3 ...`; working-tree diff vs candidate was empty for all 9):

```
commit 7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3
sha256 4da03cc3d7c3d5dc8ee2f51ff11688daf9eb7b64de30b51ae703df0e785c1f85  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean
sha256 b3fd1eb5f1d3e8a49a36aa91e4bf65b3a352ed5da36700d130a49118aa8a92fc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean
sha256 e1a786646d95940fca041174dff873d48e573618ec60c3e253c5a4d311e30be9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ActualCrossingIntersection.lean
sha256 73281f0874ac80e392fa9e020bd97fbcdfb501a63d5328ae6692269a4e75b412  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean
sha256 c55a75b36a52ef9f7ce305e6293dc269a1cc36e88cd13cddb6e035de2f2fe831  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean
sha256 6a0c45789ef5947d6fa6343360ec66b64ef4ed6b5b00c3765312a3fda5209a58  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentRadon.lean
sha256 f0bcf9639d8075a878bb9a90589740a94527185b03cc2d2c575448618a9d4c6b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentTestRepresentation.lean
sha256 073ef4b69b4359265b2ebedbf4601c0993d2fce4cc66e49cdae1f88e38c21d74  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedIntersectionBound.lean
sha256 2c48190dd75a367143eda6fb8a231320152a8f79e0a3ef311d1f9eb08bc33387  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalLiftConvergence.lean
```

Saved `--review` print logs and `--check-print` logs (all verified by `shasum -a 256` against each `-print-check.log`; all report `0 elisions, 0 printer failures/fallbacks, 0 Lean errors`):

- `formalization_Yangyang/.lake/logs/currents-GE-S4-lift-review.log`: `sha256 bdce172ee2064d20dfcc3f8648131422d7df0a7f22f33c0f99583b76f7f96dd3` (7127 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-domain-review.log`: `sha256 90b653105283702fe4a208c9e359405fac659d686d5d8caa004b02fd2e0cff74` (7603 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-actual-review.log`: `sha256 991f7e6a017ee06a48a90e90570c08946e075dc5547d8a44556ddc543543e21b` (15153 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-densityAngle-review.log`: `sha256 10042f2f5a500117c19f316430abfaf23409bcf23b10b279f216279c09733cd2` (19864 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-linked-review.log`: `sha256 216fe3ac52be000e67db5ee9f69fed03e2bfa546883d763f5096d7c6b990d1d5` (5969 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-radon-review.log`: `sha256 12a1d3f3dab3096244b28e266f882cbce9363627396ab46cb74363fa38811060` (11802 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-test-review.log`: `sha256 3cb40760c0cc619e0db139afdb2929a4e4a852738d31f9398c7df19f7a11640c` (9788 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-count-review.log`: `sha256 c3711d731af93660dbc86455c33298a46c5c783a3fe9bae3f4c55be4a84a4884` (13555 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-local-review.log`: `sha256 9dd222922e0e5758973b5bf74ab396c0e48731a8b7ec0b64a7d45eb1490d0029` (4141 bytes)

## Node-by-node comparison

### 1. `GE-S4-lift` (`GrassmannianYangyang.transverseDisintegration`) — PASS

- **Source:** `paper/sections/04-currents.tex:104-113`, `blueprint/nodes/GE-S4-lift.md`.
- **Statement check:** Under `NoConjugatePoints g` on a closed connected smooth manifold with universal disk covering `e : UniversalCover o ≃ₜ disk`, `p : C(disk, M)`, `hp : IsCoveringMap p`, and compatible deck action `deck`, the theorem asserts:
  1. Freeness of the lifted flow (`c t = c 0 → t = 0` for lifted `g`-geodesics `c`).
  2. Properness (`∀ K` compact in `disk`, uniform `bound` on `|t|` when `c 0 ∈ K` and `c t ∈ K`).
  3. For every finite reversal- and flow-invariant measure `ν` on `UnitSphere g`: unique local lift `lift` satisfying `(endpointCurrent g p hp).1 ν lift`; unique oriented transverse measure `τ` on `C(ℝ, disk)` (with `borel` σ-algebra) satisfying `(endpointCurrent g p hp).2.1 ν τ`; and deck-invariance via a measurable recentering transport `transport` with `τ.map transport = τ` that translates by `deck δ` and recenters to the earliest closest approach to `0`.
- **Verification:** Uniqueness of `lift` follows from countable open injective sheets of `p`; uniqueness of `τ` follows from the earliest-closest-approach recentering baked into `(endpointCurrent g p hp).2.1` together with freeness/properness. No divByZero or `Real.sqrt` flags. Faithful to source and `GE-D4-push`.

### 2. `GE-S4-domain` (`GrassmannianYangyang.intersectionFundamentalDomain`) — PASS

- **Source:** `paper/sections/04-currents.tex:13-22`, `blueprint/nodes/GE-S4-domain.md`.
- **Statement check:** Given a closed connected smooth 2-manifold (`Fact (finrank ℝ B = 2)`), auxiliary hyperbolic metric `h` whose lifted `riemannianEDist` equals the curvature `-1` Poincaré disk distance via `e : UniversalCover o ≃ₜ disk`, and compatible `deck`, `boundary`, `action` on `closedDisk`, `circle`, and `E`, the theorem asserts `Nonempty Domain` (existence of a Borel transversal `S ⊆ (currentIntersection action).1` meeting each linked `action`-orbit uniquely) and for all `α, β ∈ (geodesicCurrents action).1` and `D₁, D₂ : Domain`, `(currentIntersection action).2 D₁ α β ≠ ⊤` and `(currentIntersection action).2 D₁ α β = (currentIntersection action).2 D₂ α β`.
- **Checked Lean edge-case flags:** divByZero and `Real.sqrt` occur only in the Poincaré disk distance formula `‖z - w‖ / √((1 - ‖z‖^2) * (1 - ‖w‖^2))` for `z, w ∈ Metric.ball 0 1`, where `1 - ‖z‖^2 > 0` and `1 - ‖w‖^2 > 0` strictly. Faithful to source and `GE-D4-intersection`.

### 3. `GE-S4-actual` (`GrassmannianYangyang.actualCrossingIntersection`) — PASS

- **Source:** `paper/sections/04-currents.tex:119-125`, `blueprint/nodes/GE-S4-actual.md`, and corrected Crofton child contract (`campaign/reviews/currents-crofton-expansion-v1.md`).
- **Statement check:** Under the same disk model (`g, h`, `NoConjugatePoints g`, `h`-Poincaré disk distance, compatible `deck, boundary, action`), for any Borel linked-pair transversal `D : Domain`, any Borel covering transversal `W ⊆ disk` (`∀ x : M, ∃! z ∈ W, p z = x`), any currents `α, β ∈ (geodesicCurrents action).1`, and any representing invariant measures and oriented transverse/endpoint witnesses `(ν₁, τ₁, ends₁)` and `(ν₂, τ₂, ends₂)` satisfying `represents` (matching the unpacked witness of `(endpointCurrent g p hp).2.2`), the actual crossing set `crossings = {q : paths × paths | isLine q.1 ∧ isLine q.2 ∧ hasEnds q.1 (ends₁ q.1) ∧ hasEnds q.2 (ends₂ q.2) ∧ (ends₁ q.1, ends₂ q.2) ∈ linked ∧ ∃ s t : ℝ, q.1 s = q.2 t ∧ q.1 s ∈ W}` satisfies `MeasurableSet crossings` and `(currentIntersection action).2 D α β = (τ₁.prod τ₂) crossings` in `ℝ≥0∞`.
- **Verification:** `MeasurableSet crossings` holds in the Polish product `C(ℝ, disk) × C(ℝ, disk)` because the lifted-geodesic predicate is closed/Borel, the endpoint-matching predicate compares continuous actual endpoints against measurable `endsᵢ`, `linked` is open, and the unique crossing point is continuous on linked actual line pairs. Exactly satisfies the Crofton child contract (joint measurability + `ℝ≥0∞` equality) and aligns with `GE-S4-densityAngle`. The divByZero and `Real.sqrt` flags are only in the Poincaré disk distance formula on `Metric.ball 0 1`.

### 4. `GE-S4-densityAngle` (`GrassmannianYangyang.liouvilleCrossingDensity`) — PASS

- **Source:** `paper/sections/04-currents.tex:135-143`, `blueprint/nodes/GE-S4-densityAngle.md`, and corrected Crofton child contract (`campaign/reviews/currents-crofton-expansion-v1.md`).
- **Statement check:** Under the same disk model (`g, h`, `NoConjugatePoints g`, `h`-Poincaré disk distance) and any unpacked Liouville current/transverse witness `(C, τ, ends, initial)` for `liouvilleCurrent g p hp C` and `(endpointCurrent g p hp).2.1 (unnormalizedLiouville g) τ`:
  1. **Arc crossing density (`law`):** For any smooth unit-speed lifted arc `p ∘ arc` on `(a, b)` with continuous orthonormal frame `(tangent, normal)` along `(a, b)` and any Borel `S ⊆ ℝ × ℝ`, the parameter-pair transverse crossing count `line ↦ Measure.count (visits line)` is measurable and integrates against `τ` to `∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 upper), ENNReal.ofReal (|sin z.2| / upper)` for both the oriented angle (`angle = id`, `upper = 2π`, density `|sin θ| / (2π)`) and the folded unoriented angle (`angle θ = if θ < π then θ else θ - π`, `upper = π`, density `sin θ / π` on `(0, π)`). Counting parameter pairs `(s, t)` handles multiplicity on general smooth arcs; folding `θ` and `θ + π` doubles `1 / (2π)` to `1 / π`.
  2. **Restricted marginal on a complete lifted `g`-geodesic:** For every complete lifted `g`-geodesic `c` (`isLift c v`, `hasEnds c x`) and every Borel `S ⊆ ℝ`, `τ {line | isLift line (initial line) ∧ hasEnds line (ends line) ∧ (x, ends line) ∈ linked ∧ ∃ s ∈ S, ∃ t : ℝ, c s = line t} = ENNReal.ofReal (2 / π) * volume S`.
- **Verification:** Both clauses are mathematically sound, resolve the oriented/unoriented factor and countable-arc gluing, and match the exact `ℝ≥0∞` Crofton child contract (note `(currentIntersection action).1` is independent of `action`, so no compatibility hypothesis on `action` is needed). The divByZero and `Real.sqrt` flags are only in the Poincaré disk distance formula and `/ upper` with `upper ∈ {2π, π} > 0`.

### 5. `GE-S4-linked` (`GrassmannianYangyang.linkedCrossingCriterion`) — PASS

- **Source:** `paper/sections/04-currents.tex:91-102`, `blueprint/nodes/GE-S4-linked.md`.
- **Statement check:** For two distinct lifted `g`-geodesics `c, d : C(ℝ, disk)` (`range c ≠ range d`) with `NoConjugatePoints g` and ideal endpoints `a, b : E` in the auxiliary hyperbolic disk model, asserts: (1) `(∃ s t, c s = d t) ↔ (a, b) ∈ (currentIntersection action).1`, (2) `{q : ℝ × ℝ | c q.1 = d q.2}.Subsingleton`, and (3) at any meeting `c s = d t`, `geodesicFlow g s v ≠ geodesicFlow g t w` and `geodesicFlow g s v ≠ reversal g (geodesicFlow g t w)` (exact transversality on a 2-manifold).
- **Checked Lean edge-case flags:** divByZero and `Real.sqrt` occur only in the Poincaré disk distance formula on `Metric.ball 0 1`. Faithful to source.

### 6. `GE-S4-radon` (`GrassmannianYangyang.endpointCurrentRadon`) — PASS

- **Source:** `paper/sections/04-currents.tex:110-117, 174-189`, `blueprint/nodes/GE-S4-radon.md`.
- **Statement check:** Under the disk model with `NoConjugatePoints g` and compatible `deck, boundary, action`, asserts: (1) for every compact `K ⊆ E`, there exist `0 < r < R < 1` and `δ > 0` such that every lifted `g`-geodesic `c` with `hasEnds c x`, `x ∈ K` hits `closedBall 0 r` at some `t₀` and stays in `closedBall 0 R` for `|t - t₀| ≤ δ`; and (2) for every finite reversal- and flow-invariant `ν`, there exists `α` with `(endpointCurrent g p hp).2.2 ν α`, and every such `α` lies in `(geodesicCurrents action).1`.
- **Checked Lean edge-case flags:** divByZero and `Real.sqrt` occur only in the Poincaré disk distance formula on `Metric.ball 0 1`. Faithful to source.

### 7. `GE-S4-test` (`GrassmannianYangyang.currentTestRepresentation`) — PASS

- **Source:** `paper/sections/04-currents.tex:174-201`, `blueprint/nodes/GE-S4-test.md`.
- **Statement check:** For `gSeq → g` smoothly in `NoConjugatePoints` (using the frozen smooth metric topology matching `GE-L4.1`), auxiliary hyperbolic disk model `h`, and `ψ : E →C_c ℝ`, produces a single `χ : ℂ → ℝ` (`ContDiff ℝ ∞`, compact support inside `disk`, `χ ≥ 0`, `χ = 1` on `closedBall 0 r` with `0 < r < 1`), `δ > 0`, compact `K ⊆ disk × UnitSphere g`, and continuous functions `FSeq j, F : disk × UnitSphere g → ℝ` with `tsupport ⊆ K` and `TendstoUniformly FSeq F atTop`, satisfying for `k = gSeq j` (all `j`) and `k = g`: integrability of `t ↦ χ (c t)`, uniform lower bound `δ ≤ ∫ t, χ (c t)` when `ψ x ≠ 0`, pointwise formula `f (c 0, radial k g v) = (χ (c 0) * ψ x) / (∫ t, χ (c t))`, and integral identity `∫ x, ψ x ∂α = ∫ z, f (z.1, radial k g z.2) ∂lift` for any local-lift/endpoint-current pair `(lift, α)`.
- **Verification:** Since `{gSeq j} ∪ {g}` is compact in the smooth topology, one cutoff `χ` and uniform lower bound `δ` hold for all `j : ℕ` and `g`. Continuous extension from the closed incidence submanifold to `disk × UnitSphere g` preserving compact support `K` and uniform convergence is valid (e.g., via Tietze on `K × (ℕ ∪ {∞})`). Lean's division-by-zero convention (`0 / 0 = 0`) matches the paper's zero-extension convention when `T_h = 0`. `Real.sqrt` is only in the Poincaré disk distance formula on `Metric.ball 0 1`. Aligns directly with `GE-L4.1`.

### 8. `GE-S4-count` (`GrassmannianYangyang.mixedIntersectionBound`) — PASS

- **Source:** `paper/sections/04-currents.tex:227-238`, `blueprint/nodes/GE-S4-count.md`.
- **Statement check:** For two metrics `g, h` with `NoConjugatePoints g` and `NoConjugatePoints h`, auxiliary hyperbolic metric `k` (verified in `MixedIntersectionBound.lean` that `RiemannianBundle` uses `k.universalCover o`), compatible disk model `(e, p, hp, deck, boundary, action)`, Borel transversal `D`, and Liouville currents `C` (for `g`) and `K` (for `h`), asserts `(currentIntersection action).2 D C K ≤ ENNReal.ofReal ((2 / Real.pi) * ∫ z : UnitSphere g, √(h.inner z.val.proj z.val.snd z.val.snd) ∂(unnormalizedLiouville g))`.
- **Checked Lean edge-case flags:** `Real.sqrt` is applied to `h.inner z.val.proj z.val.snd z.val.snd ≥ 0` (positive definite Riemannian metric `h`) and to `(1 - ‖z‖^2)(1 - ‖w‖^2) > 0` in the Poincaré disk distance formula; divByZero is only in `2 / π` and the Poincaré disk distance formula. Exact match with `i(C_g, C_h) ≤ (2/π) ∫_{S_g M} |v|_h dL_g(v)`.

### 9. `GE-S4-local` (`GrassmannianYangyang.localLiftConvergence`) — PASS

- **Source:** `paper/sections/04-currents.tex:202-204`, `blueprint/nodes/GE-S4-local.md`.
- **Statement check:** For radially weakly converging finite measures `(μ j).map (radial (gSeq j) g) → ν` and full local lifts `lift j` and limit lift satisfying `(endpointCurrent _ p hp).1`, defines `transport j := (lift j).map (fun z ↦ (z.1, radial (gSeq j) g z.2))` and asserts: (1) convergence on every fixed compactly supported continuous `f : disk × UnitSphere g → ℝ`, (2) uniform finite mass bound `bound : NNReal` on every compact `K ⊆ disk × UnitSphere g`, and (3) convergence `∫ fSeq j ∂transport j → ∫ f ∂limitLift` for continuous functions with `tsupport ⊆ K` converging uniformly on `K`.
- **Verification:** All three clauses follow from a finite open injective sheet cover of `Prod.fst '' K` and partition of unity, and directly supply Step 3 of `GE-L4.1`. No divByZero or `Real.sqrt` flags.

## Evidence and limits

- Inspected all 9 validated `--review` print logs and `-print-check.log` receipts (matching exact SHA256 hashes, 0 elisions, 0 printer failures/fallbacks, 0 Lean errors), all 9 committed `.lean` files and `blueprint/nodes/GE-S4-*.md` files at `7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3`, frozen input definitions (`EndpointCurrent.lean`, `CurrentIntersection.lean`, `GE-D4-push`, `GE-D4-intersection`, `GE-D4-current`, `GE-D1-metric`), consumer nodes (`GE-S4-crofton`, `GE-L4.1`), `campaign/reviews/currents-crofton-expansion-v1.md`, and source text `paper/sections/04-currents.tex:1-371` and `overleaf/sections/04-currents.tex:1-83`.
- Per task instructions, ran no Lake builds or Lean compilation. Statement review only: no proof review, status change, freeze, or Git commit was performed.
