# Currents · `GE-S4-lift` acceptance review v1

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_db5642f93124`, Dispatch `ctx_40019ccc9e2c`, session `orca_session_id:605ba8a4-15e2-4b7f-9b19-51b784cfeef8`, terminal `structworker_968c3207-adfb-4ef8-b4b9-9ae2f48f9972`, assigning lead Run `run:run_9f77944b8d22` (source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdict

- `GE-S4-lift` (`GrassmannianYangyang.transverseDisintegration`): **PASS**
- Conditional on external stubs: none (`conditional_on: {}`).

## Candidate, chronology, and evidence receipts

- **Reviewed candidate commit:** `c13db881cfc9b707a96ff4cdcdc505f3e88446dd` (`currents(Lead 1): record GE-S4-lift integration PASS`, branch `formalize-thm11`). Working-tree diff against `c13db881cfc9b707a96ff4cdcdc505f3e88446dd` was empty for all reviewed files prior to appending the verdict line.
- **Committed blob hashes** (computed by `campaign_ops.py receipt-hashes --commit c13db881cfc9b707a96ff4cdcdc505f3e88446dd ...`):

```
commit c13db881cfc9b707a96ff4cdcdc505f3e88446dd
sha256 9862383b975e7fd3794ca0d106bbf9090d474a36f03fec2a2455f71f93c91c53  blueprint/nodes/GE-S4-lift.md
sha256 e7bebe65d631c0795c641af18e5f539b927539916eb2c05d21c6dc670990e321  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean
sha256 ba4a8999842fe3a8efe5e885d9cf7106125aa46ddf4d9aceeb11bb4b7f4cfebc  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransverseDisintegration.lean
sha256 2737e70ae3552cd76f61eece70db48e43a60fd8be7ed5b4f6a6d05c2ceb519e0  formalization_Yangyang/GrassmannianYangyang/Library/Measures/CoveringFlowDisintegration.lean
sha256 4c94b474ce91836dfef9f90651dfa28a7dfb660addc04b5427ee70fe87be4a4a  campaign/reviews/currents-transverse-disintegration-integration.json
sha256 dbffc53da19803e093eec7053d3a612eaef3b5dae5033e3a624fed7c4e52137d  campaign/reviews/currents-transverse-disintegration-link-v1.md
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
```

- **Chronology (`git log --oneline --stat`):**
  - `657613d2e8`: statement prepared (`GE-S4-lift.md`, `Frozen/Paper/TransverseDisintegration.lean`).
  - `c15ae6dfbe`: independent statement review PASS (`ctx_1fb1504e6d65`).
  - `aad1119422` (`aad1119422887caf413d19fb01a45b827a8712b8`): node frozen.
  - `e877d1d083`: independent v2 expansion review PASS (`ctx_2e8edb3cee52`).
  - `84e97fdc24`: first commit introducing `Provider/Paper/TransverseDisintegration.lean` (844 lines) and `Library/Measures/CoveringFlowDisintegration.lean` (813 lines) — strictly after freeze and expansion pass.
  - `bc5a556828`: frozen module linked to `Provider.transverseDisintegration g hg o` and node marked `formalized`.
  - `c13db881cf`: scoped integration manifest recorded.
- **Frozen-to-candidate diff:** `git diff aad1119422887caf413d19fb01a45b827a8712b8 c13db881cfc9b707a96ff4cdcdc505f3e88446dd -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean` adds only `import GrassmannianYangyang.Provider.Paper.TransverseDisintegration` and replaces `by sorry` with `Provider.transverseDisintegration g hg o`.
- **Saved mechanical checks and re-verified receipts:**
  - `campaign/reviews/currents-transverse-disintegration-integration.json`: raw `PASS` on all checks (`status`, `node-gates`, `lean: proved`, `fingerprints: n1:000000005f1cbd01`, all 4 `importers` `GE-P4.3`, `GE-S4-first`, `GE-S4-short`, `GE-S5-limit` unchanged, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`).
  - `formalization_Yangyang/.lake/logs/currents-transverse-linked-axioms.log`: `'GrassmannianYangyang.transverseDisintegration' depends on axioms: [propext, Classical.choice, Quot.sound]` (standard axioms only).
  - `campaign_ops.py check-receipt campaign/reviews/currents-transverse-disintegration-link-v1.md`: `check-receipt: 3 hash claims, 0 mismatches, 0 unchecked`.
  - `check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/currents-transverse-disintegration-link-v1.md ../campaign/reviews/currents-transverse-disintegration-integration.json`: `OK check-names: 2 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`.
  - Quality logs (`quality.out` and `currents-transverse-quality.json`): `failing_files: 0`, 0 warnings/errors.

## Finding-by-finding review

### 1. Source fidelity and frozen statement (`paper/sections/04-currents.tex:104-113`)

- The source passage asserts that for a finite flow- and reversal-invariant measure $\nu$ on $S_gM$, there is a local lift to $S_g\widetilde M$ with the same mass on each lift of an evenly covered set; the lifted flow acts freely and properly by minimization; in flow boxes the lifted measure disintegrates uniquely into a transverse measure on actual oriented lines times arclength $dt$; and the transverse measure is preserved under deck transport.
- `GrassmannianYangyang.transverseDisintegration` matches every clause against the audited `endpointCurrent` predicates (`GE-D4-push`, `EndpointCurrent.lean`): freeness (`c t = c 0 → t = 0`), properness (uniform bound on `|t|` for compact `K ⊆ disk`), unique local lift `(endpointCurrent g p hp).1 ν lift`, unique oriented transverse measure `(endpointCurrent g p hp).2.1 ν τ` (with earliest closest approach to `0` as time origin), and for every `δ : FundamentalGroup M o` a measurable `τ`-preserving recentering transport `transport : paths → paths` satisfying `transport c t = deck δ (c (t + s))` and the earliest-minimum centering condition `τ`-a.e.
- Reversal invariance is retained in the frozen hypothesis matching `paper/sections/04-currents.tex:104-105`; as noted in `GE-S4-lift.md`, the oriented transverse construction itself uses only flow invariance.

### 2. Open-sheet construction and invariance (`CoveringFlowDisintegration.lean:200-606`)

- `sheetEquiv` constructs an `OpenPartialHomeomorph X Y` on each open injective sheet `W` of the covering map `p`; `liftOnSheet` and `sheetMeasure` transport `ν.restrict (b ⁻¹' e.target)` measurably along the local inverse.
- `local_injective_cover` extracts a countable open injective cover `W : ℕ → Set X` using local injectivity of the covering map and `TopologicalSpace.countable_cover_nhds` (`[SecondCountableTopology X]`).
- `liftedMeasureOnSubset` sums `sheetMeasure` restricted to the disjoint Borel pieces `disjointed W n ×ˢ univ`, proving incidence a.e. and `μ S = ν (Prod.snd '' S)` on every measurable incidence set projecting injectively to `V`. `sheetLift_of_incidence` and `existsUniqueSheetLift` establish existence and uniqueness of `SheetLift p b ν` via `restrict_eq_sheetMeasure` on each sheet `W n`.
- `existsPhaseLift` pulls `μ` back to the closed Borel incidence subspace `Phase p b = {z : X × V // p z.1 = b z.2}` (`measurable_incidence` via `isClosed_eq` and `[T2Space Y]`).
- `phaseLift_invariant` proves `ρ.map F = ρ` for any compatible measurable equivalence pair `(F, f)` with `ν.map f = ν`, using `phaseVector_image` (measurability of `phaseVector '' S` via countable sheets) and disjointed sheets. This cleanly supplies both lifted-flow invariance and deck invariance.

### 3. Dimension-free minimization, fallback section point, and Borel centering (`Provider:30-285`, `CoveringFlowDisintegration.lean:28-198`)

- `isGeodesic_lift_unitFlow` lifts the base unit-tangent flow along a `IsLocalRiemannianIsometry` to a unit-speed geodesic (`IsGeodesicCurve` + `‖curveVelocity γ t‖ = 1`).
- `liftedDistance` equips `UniversalCover o` with `g.universalCover o`, lifts completeness from compact `M`, and invokes the pinned dimension-free lemmas `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate` (`Nonconjugate.lean:62`), `GrassmannianEquidistribution.bijective_exp_on_cover` (`MinimizeLift.lean:32`), and `GrassmannianEquidistribution.dist_exp_of_injective` (`MinimizeLift.lean:51`) — verified to carry no `[Fact (finrank ℝ B = 2)]` binder — to obtain `dist (γ s) (γ t) = |t - s|` and hence freeness and properness (`liftedFreenessProperness`).
- **Unused `GE-S4-min` edge:** Retaining `GE-S4-min` in `proof_inputs` reflects the paper-level minimization dependency while avoiding its 2D binder in Lean; the detached check's `unused proof_inputs ['GE-S4-min']` is expected and accurately documented.
- **Fallback section point (`liftedDistance:116-137`, `transverseDisintegration:832-835`):** Using two distinct points `0` and `1/2` in `Disk` and surjectivity of `riemannianExp I U (e.symm 0)` yields two distinct tangent vectors `v ≠ w`, hence a nonzero tangent vector `u`, which normalizes at `o` to give `Nonempty (UnitSphere g)`. Surjectivity of `UniversalCover.proj` on connected `M` then gives `Nonempty (Phase p b)` and `Nonempty (Section center)` for `hj.invFun`. Sound and dimension-free.
- **Lifted flow and Borel centering:** `existsLiftedFlow` lifts `φ` continuously to `Φ : Flow ℝ (Phase p b)` via `hp.liftHomotopy` and proves the flow laws by `hp.eq_of_comp_eq`. `measurable_first_minimum` proves measurability of the first minimizing time via upper semicontinuity of `⨅ t : ℝ, f · t` and `⨅ t : Iic q, f · t.val` (`measurable_inf_of_continuous`) together with attainment on compact sublevels (`minimum_on_closed`, `first_minimum`). `phaseCenters` applies this to `t ↦ ‖(phasePaths p b Φ z t).val‖` using `compact_disk_sublevel` and `hproper`, and proves `center (Φ t z) = center z - t`.

### 4. Haar slice argument (`CoveringFlowDisintegration.lean:610-653, 701-810`, `Provider:351-434`)

- `centeredCoordinates` builds `Phase p b ≃ᵐ Section center × ℝ` conjugating `Φ t` to `shift t (a, s) = (a, t + s)` (`coords_flow`).
- `time_product` exhausts `Section center` by `E n = Subtype.val ⁻¹' compactCovering (Phase p b) n` (using `phase_sigmaCompact`), proves finiteness of `(ρ.map coords) (E n ×ˢ Icc r s)` via `sheetLift_finite_on_compact` on the compact disk image, and invokes `product_of_shift_invariant`.
- `product_of_shift_invariant` defines `transverseMarginal μ = (μ.restrict (univ ×ˢ Ico 0 1)).map Prod.fst`, shows `SigmaFinite`, applies additive Haar uniqueness (`timeSlice_rectangles`) on each `timeSlice μ (S ∩ disjointed E n)` (`IsAddLeftInvariant` + `IsFiniteMeasureOnCompacts`), and sums with `ENNReal.tsum_mul_right` to get `τ.prod volume = μ` by `Measure.prod_eq`.

### 5. Identification and uniqueness on paths (`Provider:293-350, 517-616, 687-786`)

- `initial_eq_of_base_paths` recovers `v : UnitSphere g` from the base geodesic via `velocity_lift` at `t = 0`, making `phasePaths p (baseProjection g) Φ` continuous and injective (`lifted_phasePath_injective`).
- `continuous_measurableEmbedding_of_sigmaCompact` upgrades this on σ-compact `T2` `Phase p b` into `T2` `C(ℝ, Disk)` to a `MeasurableEmbedding`, so `j : Section center → C(ℝ, Disk)` is a `MeasurableEmbedding`.
- Pushing `κ` along `j` gives `SigmaFinite` `τ = κ.map j` with measurable `init c = (hj.invFun c).val.val.2`, satisfying `(endpointCurrent g p hp).2.1 ν τ`.
- Uniqueness (`unique_path_product` + `centered_path_mem`): any `σ` satisfying `(endpointCurrent g p hp).2.1 ν σ` is concentrated on `range j` with `ini = init` `σ`-a.e.; pulling back `γ = σ.comap j` satisfies `(γ.prod volume).map timed = (κ.prod volume).map timed` by uniqueness of the local lift, and `MeasurableEmbedding.map_injective` on `timed = Subtype.val ∘ coords.symm` plus evaluation on `S ×ˢ Ico 0 1` yields `γ = κ`, hence `σ = τ`.

### 6. Shifted time sections of deck transport (`CoveringFlowDisintegration.lean:654-698`, `Provider:442-515, 628-686`)

- `phaseDeck` lifts each deck homeomorphism `d : Disk ≃ₜ Disk` (`p ∘ d = p`) to `D : Phase p b ≃ₜ Phase p b`, which commutes with `Φ` (`phaseDeck_flow` via `phaseDeck_path` and `phasePaths_unique`) and preserves `ρ` (`phaseLift_invariant`).
- `recentering_invariant` conjugates `D` through `coords` to `F (a, t) = (R a, r a + t)` preserving `κ.prod volume`.
- `centered_transport_invariant` evaluates `(κ.prod volume).map F = κ.prod volume` on `S ×ˢ Ico 0 1` via `Measure.prod_apply`: the `x`-section is `(r x + ·) ⁻¹' Ico 0 1` (Lebesgue measure `1` by left-translation invariance of `volume`) when `R x ∈ S` and `∅` otherwise, giving `κ.map R = κ`.
- `centered_path_transport` conjugates `R` to `transform = j ∘ R ∘ hj.invFun`, proving measurability, `τ.map transform = τ`, and `τ`-a.e. `transform c t = d (c (t + center (D a.val)))` with earliest-minimum centering.

### 7. Decomposition and API quality

- Separation between the reusable covering-flow disintegration library (`GrassmannianYangyang.Library.Measures.CoveringFlowDisintegration`) and the geodesic-specific provider (`GrassmannianYangyang.Provider.Paper.TransverseDisintegration`) is clean, well-factored, and free of global unnamed instances or sorry/axiom leaks.

## What was not checked

- Per task instructions, no Lake builds or Lean compilations were run in this review session; compilation, linter, joint-import, fingerprint, and axiom results were verified from the saved integration manifest (`currents-transverse-disintegration-integration.json`), link packet (`currents-transverse-disintegration-link-v1.md`), quality logs, and linked axioms log (`currents-transverse-linked-axioms.log`).
- No remote milestone verification (`remote_verify.py`) was run.
