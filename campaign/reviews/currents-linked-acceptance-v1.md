# Currents · `GE-S4-linked` acceptance review v1

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_aad09e4f6f85`, Dispatch `ctx_f31ad5c159d5`, session `orca_session_id:a57d9598-9371-4177-b4ad-a95d9d9095d9`, terminal `structworker_485044be-205f-4fbf-96ba-80d8b183c44c`. Assigning Lead 6 Run `run:run_458a0e90ef7b` (provenance Task `task_0ea9d6c105ee`, Dispatch `ctx_e7f43c5d0ffd`). Independent immutable report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback paper coordinator Run `run:run_cef001381d97`).

## Per-node verdict

- `GE-S4-linked` (`GrassmannianYangyang.linkedCrossingCriterion`): **PASS (conditional on external stub `GE-X-morseTracking` via accepted `GE-S4-diverge`; not unconditional / not complete)**.

## Candidate, chronology, and mechanical receipts

- Candidate commit: `bd4e3eb1fa5e2af1d76fc789f55f8a0806f67ae0` (`Record scoped integration for GE-S4-linked`). Working-tree diff against `bd4e3eb1fa5e2af1d76fc789f55f8a0806f67ae0` was empty for the target node, frozen module, provider module, and integration manifest prior to appending the acceptance verdict line.
- Frozen-link commit: `5aafe4d17f10e3ac43be0ea91cdb4a479ec22d8e` (`a152: link GE-S4-linked to Provider.linkedCrossingCriterion; sketched, formalized (conditional on GE-X-morseTracking)`).
- Scoped integration manifest: `campaign/reviews/currents-GE-S4-linked-integration-v1.json` (PASS at `a3c367ad32455a158882eed6fa8abdfcac1544d9`, with identical node and module blobs at `bd4e3eb1fa5e2af1d76fc789f55f8a0806f67ae0`).
- Recorded fingerprint: `n1:000000009235c8d9` (matches live fingerprint in scoped integration manifest).

Exact file hashes at candidate `bd4e3eb1fa5e2af1d76fc789f55f8a0806f67ae0` (computed by `campaign_ops.py receipt-hashes --commit bd4e3eb1fa5e2af1d76fc789f55f8a0806f67ae0 ...`):

```text
commit bd4e3eb1fa5e2af1d76fc789f55f8a0806f67ae0
sha256 21ba4d3dd7823aee23709e9e25c1c58794aa57a92e1c56d6409c44d5007e85ec  blueprint/nodes/GE-S4-linked.md
sha256 cb140ece9db6751c174c943b0481d0751f5057820cfffd63a7d8c0d7acb118f2  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean
sha256 d93b7156f342a424ce41295fdc69dd65e25b5fbe87db98d948af96f6842cdc65  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LinkedCrossingCriterion.lean
sha256 1202c4b5a60e6ffd399b27e3e598160a2803e5b34b94e7f1cc573dd3933caac7  campaign/reviews/currents-GE-S4-linked-integration-v1.json
sha256 8e5880ef6a480e9f4e231e360007eaf6b23fc419f98f2b827a6fbe36e13713ba  campaign/reviews/currents-crossings-and-lifts-statement-v1.md
sha256 846dcaf0b63caa99bdda14a5f8ce6c16a19c042c5cebcc9e0306d9a2b7de0243  campaign/reviews/currents-cutoff-and-crossing-count-expansion.md
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
```

Chronology check (`git log --stat bd4e3eb1fa5e2af1d76fc789f55f8a0806f67ae0 -- ...`):
- Statement prepared: `123645299b13` (2026-12-13 22:08:45 -0500)
- Statement review published (`ctx_1fb1504e6d65`, PASS): `c15ae6dfbe90` (2026-12-13 22:49:50 -0500)
- Node frozen: `63b1a3f2fd01` (2026-12-13 22:55:40 -0500)
- Proof expanded: `dc7b67bfbf1a` (2026-12-13 23:09:39 -0500)
- Expansion review published (`ctx_373ec3301142`, PASS): `ce307b233b71` (2026-12-13 23:34:43 -0500)
- Provider first committed (`Provider/Paper/LinkedCrossingCriterion.lean`, 881 lines): `951ecf8741cd` (2026-12-14 01:25:15 -0500) — strictly after freeze and expansion review.
- Frozen linked to provider: `5aafe4d17f10` (2026-12-14 01:42:41 -0500) — permitted change only (import provider, replace `by sorry` with `Provider.linkedCrossingCriterion o g h hg`).

Name check rerun (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --no-build --check-names ../blueprint/nodes/GE-S4-linked.md ../campaign/reviews/currents-GE-S4-linked-integration-v1.json`):
- Exit `0`: `OK check-names: 2 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`.

Canonical axiom log (`formalization_Yangyang/.lake/logs/lead6-linked-canonical-axioms.log`):
- `'GrassmannianYangyang.linkedCrossingCriterion' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`.

## Finding-by-finding review of `GE-S4-linked`

### 1. Source fidelity and exact frozen interface
- **Source (`paper/sections/04-currents.tex:91–102`):** Two distinct lifted $g$-lines (for $g \in \mathcal{N}$, no conjugate points) meet at most once, transversely, have no common ideal endpoint if they meet, extend to simple arcs in the closed disk, and cross precisely when their ideal endpoints alternate (i.e., their unordered endpoint pairs are linked).
- **Frozen interface (`Frozen/Paper/LinkedCrossingCriterion.lean:25–60`):** Takes a 2-dimensional closed connected smooth manifold `M`, basepoint `o`, `g h : SmoothMetric B M`, `hg : NoConjugatePoints g`, universal cover disk homeomorphism `e : UniversalCover o ≃ₜ disk` pulling back `Manifold.riemannianEDist` of `h.universalCover o` to the curvature `-1` Poincaré disk distance (`2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))`, where `1 - ‖z‖ ^ 2 > 0` and `1 - ‖w‖ ^ 2 > 0` strictly on `Metric.ball 0 1`, so `Real.sqrt` and division are non-degenerate), `action : FundamentalGroup M o →* (E ≃ₜ E)`, and two distinct (`range c ≠ range d`) lifted `g`-geodesics `c, d : C(ℝ, disk)` with ideal endpoint pairs `a, b : E`. Concludes all three conjuncts:
  1. `(∃ s t : ℝ, c s = d t) ↔ (a, b) ∈ (currentIntersection action).1` (crossing iff linked),
  2. `{q : ℝ × ℝ | c q.1 = d q.2}.Subsingleton` (at most one crossing point and parameter pair),
  3. `∀ s t : ℝ, c s = d t → geodesicFlow g s v ≠ geodesicFlow g t w ∧ geodesicFlow g s v ≠ reversal g (geodesicFlow g t w)` (exact transversality on a 2-manifold).
- **Provider binding:** `Frozen/Paper/LinkedCrossingCriterion.lean:60` delegates directly to `Provider.linkedCrossingCriterion o g h hg` with an identical signature (`Provider/Paper/LinkedCrossingCriterion.lean:788–822`). No package-internal unreviewed frozen children exist; all helpers in the provider are `private`.

### 2. Centered exponential coordinates at a meeting and crossing uniqueness
- `linked_lift_geodesic` (lines 25–60) lifts the `C^2` unit-speed base geodesics along the local Riemannian isometry `UniversalCover.proj` to unit-speed geodesics `γ = e.symm ∘ c` and `η = e.symm ∘ d` in `g.universalCover o`.
- `linked_geometry` (lines 468–520) invokes audited `GrassmannianYangyang.universalCoverMinimization` (`GE-S4-min`) to obtain global bijectivity of `riemannianExp` and `dist (l s) (l t) = |t - s|`, immediately yielding `Injective c` and `Injective d`.
- `exp_homeomorph` (lines 128–166) upgrades bijectivity of `riemannianExp` at any `p : UniversalCover o` to a global homeomorphism `E : TangentSpace 𝓘(ℝ, B) p ≃ₜ UniversalCover o` by lifting geodesic completeness from compact `M`, transferring `isLocalDiffeomorph_exp_of_no_conjugate` via `q ∘ riemannianExp_p = riemannianExp_{q p} ∘ d` (`d = mfderiv q p` invertible), and applying `toHomeomorphOfBijective`.
- `centered_exp` (lines 64–74), `exists_transverse_coordinate` (lines 170–204), and `linked_coordinate_at_meeting` (lines 389–464) construct, at any meeting `c s = d t` (`p = γ s = η t`), a continuous coordinate `F : C(disk, ℝ)` via the second basis coordinate of `{γ'(s), η'(t)}` in the 2-dimensional tangent space `TangentSpace 𝓘(ℝ, B) p`. Linear independence (`∀ a, a • v' ≠ u`) is proved cleanly: `a = 0` contradicts `Injective c`, and `a ≠ 0` gives `γ r = η ((r - s) * a + t)` with surjective reparametrization, contradicting `range c ≠ range d`. Thus `F z = 0 ↔ z ∈ range c` and `F (d r) = r - t`.
- In the main theorem (lines 862–867), if `c s = d t` and `c s' = d t'`, then `F (d t') = 0` forces `t' = t`, and `Injective c` forces `s' = s`, proving conjunct 2 (`Subsingleton`) cleanly without gaps.

### 3. Unit-circle roots and arc signs
- `chordDet u v := u.re * v.im - u.im * v.re` (line 206) matches `det` in `CurrentIntersection.lean:28` definitionally.
- `same_quadratic_roots` (lines 209–224) and `linked_endpoint_conditions` (lines 757–762) recover the unordered unit-circle endpoint pairs and distinctness `‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b` from `(a + b, a * b) = A.val`.
- `chordDet_swap` (lines 227–230) and `linked_mem_of_endpoints` (lines 765–783) show `(A, B) ∈ (currentIntersection action).1 ↔ chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0` for any ordering of `{a, b}` and `{x, y}`.
- `chordDet_ne_zero` (lines 233–269) proves `chordDet (b - a) (z - a) ≠ 0` on the unit circle off `{a, b}` using `conj w * w = 1`.
- `chordDet_opposite_witnesses` (lines 272–319) exhibits explicit antipodal perpendicular unit-circle points `p = ‖b - a‖⁻¹ • (I * (b - a))` and `-p` with strictly negative determinant product `-(‖b - a‖ ^ 2 / 2) ^ 2 < 0`.
- `arc_chord_sign` (lines 523–549) and `arc_linking` (lines 565–607) combine connectedness of `Ioo (0 : unitInterval) 1` (`mapsTo_Ioi_or_Iio`) with `chordDet_opposite_witnesses` to prove that for two injective boundary arcs `α, β : Path a b` covering `Metric.sphere 0 1`, points `x, y ∈ sphere 0 1 \ {a, b}` have negative determinant product iff they lie on different arcs.

### 4. Boundary approach into the Jordan cells
- `exists_disk_crosscut` (lines 323–385) compactifies `c : C(ℝ, ball 0 1)` to `EReal → ℂ` and pulls back via `unitInterval ≃o EReal` to obtain a disk crosscut `τ : Path a b` with `range τ ∩ Metric.ball 0 1 = range (fun t ↦ (c t).val)`.
- `disk_crossing_iff_det` (lines 656–751) applies Tau Ceti's crosscut decomposition (`exists_filledHull_union_filledHull_eq_closedBall`, `disjoint_and_union_filledHull_sdiff`, `filledHull_range_union_range_inter_sphere`) to obtain boundary arcs `α, β : Path a b`, closed Jordan hulls `Kα, Kβ`, and disjoint open connected cells `Wα, Wβ` with `Wα ∪ Wβ = ball 0 1 \ range τ`.
- `hleft`/`hright` and `eventually_in_crosscut_cell` (lines 611–619, 682–703) show that a tail of `d` tending to an interior point of `α` avoids closed `Kβ` and hence eventually lies in `Wα` (and symmetrically for `β` and `Wβ`).
- `no_hit_same_cell` (lines 623–651) uses the transverse coordinate `F` from `linked_coordinate_at_meeting`: if `d` hit `c` at `c s = d t` while both tails entered the same connected cell `W`, then `F` would be nonzero on preconnected `Subtype.val ⁻¹' W` yet take both negative (`u - t < 0`) and positive (`v - t > 0`) values on it, contradiction.
- The opposite-cell crossing helper (lines 717–729) uses connectedness of `range d` (`IsPreconnected.subset_or_subset`) to force a crossing whenever `d` enters both disjoint open cells `Wα` and `Wβ`.
- In `linkedCrossingCriterion` (lines 832–861), shared endpoints are excluded in the forward direction by `GE-S4-diverge` (`intersectingLinesDisjointEndpoints`) and in the backward direction directly by `chordDet ... < 0` (lines 846–849), completing conjunct 1.

### 5. Projected flow directions under reversal
- `linked_transverse` (lines 78–124) handles conjunct 3 at any meeting `γ s = η t`:
  - Equality `geodesicFlow g s v = geodesicFlow g t w` makes `r ↦ γ (r + s)` and `r ↦ η (r + t)` continuous lifts of the same base curve agreeing at `0`; covering lift uniqueness (`IsCoveringMap.eq_of_comp_eq`) forces `range γ = range η`, contradiction.
  - Equality `geodesicFlow g s v = reversal g (geodesicFlow g t w)` uses `g.flow_reverse` and `g.base_reverse` to make `r ↦ γ (r + s)` and `r ↦ η (-r + t)` continuous lifts of the same base curve agreeing at `0`; covering lift uniqueness and surjectivity of `r ↦ -r + t` again force `range γ = range η`, contradiction.

### 6. Conditional dependency check (`GE-X-morseTracking`)
- `GE-S4-linked` depends on `GE-S4-min` (audited, unconditional) and `GE-S4-diverge` (accepted, conditional on `GE-X-morseTracking` via `GE-S4-track`).
- `GE-X-morseTracking` (`blueprint/nodes/GE-X-morseTracking.md`, `Frozen/Paper/ExternalMorseTracking.lean`, fingerprint `n1:000000001f8b6c83`) is registered with `external: true` and faithfully states Theorem 1.1 of Gouëzel–Shchur (arXiv:1810.04579) with its exact hypotheses and constant `92 * L ^ 2 * (C + δ)`.
- The scoped integration manifest reports `conditional_on: {"GE-S4-linked": ["GE-X-morseTracking"]}` and `holes: PASS` (`hits: []`). The canonical axiom log records `[propext, sorryAx, Classical.choice, Quot.sound]`, with `sorryAx` entering solely through `GE-X-morseTracking` via `GE-S4-diverge`.
- Accordingly, `GE-S4-linked` is accepted **strictly as conditional on `GE-X-morseTracking`**, never as unconditional or complete while `GE-X-morseTracking` remains an external stub.

## What was not checked

- Per task instructions, no Lake build or Lean compilation was executed; mechanical compilation, linter, fingerprint, joint-import, hole-scan, and axiom evidence were reused from `campaign/reviews/currents-GE-S4-linked-integration-v1.json` and `formalization_Yangyang/.lake/logs/lead6-linked-canonical-axioms.log`.
- No status change, fingerprint update, or Git commit was performed (owned by the coordinator / intake).
