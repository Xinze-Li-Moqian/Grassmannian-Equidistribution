# Preparation Report: `GE-S3-select` / `GE-S3-selectJets` Step 4 (Transverse Intersections Bridge)

## Provenance
- **Worker**: `antigravity` / `Gemini 4 Neon (Low)` / `default` (`worker_routine`, stage `prepare`, pool index 1)
- **Task / Dispatch**: `task_d7e4c9a33941` / `ctx_27c593eaa844`
- **Target**: `GE-S3-select` (via child `GE-S3-selectJets`, primary proof worker `ctx_23bc222f5bb9`)
- **Lead / Run**: `task_80c9e7134526` / `ctx_f4d29d705b5e` · `run:run_6736d41a99ff`
- **Main HEAD**: `1ee9b110792807301d736ea939aea3442bbf7952`
- **Node / Frozen Fingerprints**:
  - `blueprint/nodes/GE-S3-select.md` (`sha256:7c82c608fac62bb0...`, `n1:0000000030ecbc6e`)
  - `blueprint/nodes/GE-S3-selectJets.md` (`GrassmannianYangyang.selectGenericJets`, `n1:000000005c656553`)
  - `blueprint/nodes/GE-T2.11.md` (`GrassmannianYangyang.externalGenericJets`, `n1:000000001e0d5ad7`)
  - `blueprint/nodes/GE-D2-KS.md` (`GrassmannianYangyang.KupkaSmale`, `n1:0000000046e56692:00000000a525503e`)

---

## Executive Summary

**No new local stable-graph argument is needed.** The existing `GrassmannianEquidistribution.Dynamics.StableManifold` library (zero `sorry`s, already imported by `GrassmannianYangyang`) provides the complete local defining function (`BranchCoordinates.normal`), stable-branch annihilation (`BranchCoordinates.annihilates`), and finite-time branch transport (`BranchCoordinates.transport`) needed for Step 4 of `GE-S3-selectJets`.

There is **one genuine proof edge** to watch for:
- `SectionFamily.Periodic.coordinates` (`BranchExistence.lean:35`) requires `ho : q ∉ (φ 0).orbit (D.slice 0 0)`.
- `TransverseIntersections` allows `q ∈ g.flow.orbit γ.point` (including `γ = δ` and `q` on the periodic orbit itself).
- **Bypass**: split on `q ∈ g.flow.orbit γ.point`. Off-orbit uses `Periodic.coordinates`; on-orbit uses `(D.local_branch w h0 hc hgerm).self_of_nhds` at `γ.point = D.slice 0 0` followed by `BranchCoordinates.transport`.

---

## 1. Exact Registered Contreras Data (`GE-T2.11`)

File: `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGenericJets.lean`

- `GrassmannianYangyang.externalGenericJets` (lines 30–108), specialized to `n = 1`, `r = ∞`, `finrank ℝ E = 2`:
  - `weak c d l` (lines 81–82): `Tendsto (lifted d) l (𝓝ˢ (range (lifted c)))`, where `lifted c t : TangentBundle IE M := ⟨c t, mfderiv 𝓘(ℝ) IE c t 1⟩` (lines 47–48).
  - `tangentBranch g c d l v` (lines 83–90):
    `∃ a : ℝ → ℝ → M`, `a 0 = d`, `ContDiffAt ℝ 1 (vel (d 0) ∘ a) 0`, `deriv (vel (d 0) ∘ a) 0 = v`, `∀ᶠ s in 𝓝 0, unitLine g (a s) ∧ weak c (a s) l ∧ a s 0 ∈ (chartAt E (d 0)).source`, and the uniform-diagonal half-orbit condition:
    `∀ U : Set (TangentBundle IE M × TangentBundle IE M), IsOpen U → (∀ z, (z, z) ∈ U) → ∀ᶠ s in 𝓝 0, ∀ t : ℝ, (l = atTop ∧ 0 ≤ t ∨ l = atBot ∧ t ≤ 0) → (lifted (a s) t, lifted d t) ∈ U`.
  - `transverse g 1` (lines 91–96):
    For **all** `c b d : ℝ → M` (no distinctness assumption on `c, b` or `d ∉ range c`) with `hyper g 1 c`, `hyper g 1 b`, `unitLine g d`, `weak c d atTop`, `weak b d atBot`, and every `v : E × E` in `ker (fderiv ℝ (fun w ↦ components g (d 0) w.1 w.2 w.2) (vel (d 0) d))`, there exist `u w : E × E` with `tangentBranch g c d atTop u`, `tangentBranch g b d atBot w`, and `v = u + w`.

---

## 2. Exact Frozen `TransverseIntersections` Witness (`GE-D2-KS`)

- `GrassmannianYangyang.Frozen.Paper.KupkaSmale` re-exports `GrassmannianEquidistribution.SmoothMetric.TransverseIntersections` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:42–46`):
  ```
  ∀ γ δ : g.flow.PeriodicTrajectory,
    g.HyperbolicReturn γ.point γ.period → g.HyperbolicReturn δ.point δ.period →
    ∀ q : g.Sphere, Approaches g.flow γ.point q atTop → Approaches g.flow δ.point q atBot →
      g.transverse γ.point δ.point q
  ```
- `g.transverse p q z` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:30–31`) unfolds to `TransverseBranches (IB).tangent (fun w : g.Sphere ↦ (w.val : TM)) g.flow p q z`.
- `TransverseBranches I j φ p q z` (`formalization/GrassmannianEquidistribution/Dynamics/Flow/WeakTransversality.lean:38–43`):
  ```
  ∃ F : Z → ℝ, MDifferentiableAt I 𝓘(ℝ) F (j z) ∧
    (∀ c, BranchCurve I j φ p z c → HasDerivAt (F ∘ j ∘ c) 0 0) ∧
    ∃ c, BranchCurve I j φ.reverse q z c ∧
      ∃ d : ℝ, d ≠ 0 ∧ HasDerivAt (F ∘ j ∘ c) d 0
  ```
- `BranchCurve I j φ p z c` (`WeakTransversality.lean:32–34`): `c 0 = z ∧ ContinuousAt c 0 ∧ MDifferentiableAt 𝓘(ℝ) I (j ∘ c) 0 ∧ StableBranch φ p c`, where `StableBranch φ p c` (`Asymptotic.lean:77–78`) is `(∀ᶠ a in 𝓝 0, Approaches φ p (c a) atTop) ∧ StableGerm φ p c`, and `StableGerm φ p c` (`Asymptotic.lean:72–73`) is `∀ U ∈ 𝓝ˢ (φ.orbit p), ∃ T : ℝ, ∀ᶠ a in 𝓝 0, ∀ t ≥ T, φ t (c a) ∈ U`.

---

## 3. Weak Leaf vs. Chosen Local Branch & Existing Bypass API

- **Distinction**: The global weak leaf `W^s(Γ) = {q | Approaches g.flow γ.point q atTop}` is only immersed and may accumulate on itself. `TransverseBranches` therefore tests curves in the *chosen* local stable branch (`StableBranch`, carrying the uniform-tail condition `StableGerm`), not arbitrary curves in `W^s(Γ)`.
- **Existing API that bypasses any new local graph construction** (all sorry-free under `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/`):
  1. `EmbeddedFlow` (`EmbeddedFlow.lean:24–29`): instantiate with the constant family `φ := fun _ ↦ g.flow`, `j := fun w : g.Sphere ↦ (w.val : TM)`.
  2. `SectionFamily.diagonalize` (`Diagonalize.lean:41–45`): puts a constant regular `SectionFamily F` at `γ.point` into `DiagonalSaddle` coordinates using `g.SaddleReturn` (from `HyperbolicReturn` + `GE-X-symplecticReturn`).
  3. `SectionFamily.Periodic.branch_graph` (`BranchGraph.lean:34–41`): yields the `C^1` local stable graph `w` characterizing `trappedStable` and `StableBranch`.
  4. `SectionFamily.Periodic.coordinates` (`BranchExistence.lean:35–38`): for `q ∉ g.flow.orbit γ.point`, directly returns `Nonempty (BranchCoordinates F (fun _ ↦ γ.point) q)`.
  5. `SectionFamily.local_branch` (`LocalBranch.lean:62–68`) + `BranchCoordinates.transport` (`Transport.lean:33–34`): for `q ∈ g.flow.orbit γ.point` (with `g.flow t q = γ.point`), `.self_of_nhds` at `γ.point` plus `.transport` gives `Nonempty (BranchCoordinates F (fun _ ↦ γ.point) q)`.
  6. `BranchCoordinates.normal` & `BranchCoordinates.annihilates` (`BranchCoordinates.lean:47, 66–68`): `F := D.normal 0 : TM → ℝ` is `MDifferentiableAt (IB).tangent 𝓘(ℝ) F (j q)` and satisfies `∀ c, BranchCurve ... c → HasDerivAt (F ∘ j ∘ c) 0 0`.
  7. `BranchCoordinates.arc` (`Arc.lean:33–38`) + `D.encode` (`BranchCoordinates.lean:37`): taking `v := (0, (0, 1)) : ℝ × (ℝ × ℝ)` gives a `C^1` curve `α := D.arc v 0` in `g.Sphere` with `HasDerivAt (F ∘ j ∘ α) 1 0`. Its velocity `v_0 : E × E` lies in the unit-sphere tangent kernel required by `externalGenericJets`'s `transverse g 1`.

---

## 4. Equal-Orbit Case & Remaining Proof Edges

- **Equal-orbit case (`γ = δ`)**:
  - `externalGenericJets`'s `transverse g 1` has no distinctness restriction on `c, b` or `d ∉ range c`.
  - The only place where `q ∈ g.flow.orbit γ.point` matters is `Periodic.coordinates`'s `ho` hypothesis, handled by the on-orbit branch in §3.5 above.
- **Smallest remaining bridge steps for `ctx_23bc222f5bb9`**:
  1. **Constant `EmbeddedFlow` + `SectionFamily`**: package `g.flow` and a regular `FlowCoordinates` at `γ.point` into `EmbeddedFlow` and `SectionFamily.Periodic (fun _ ↦ γ.period)` with `DiagonalSaddle` (via `HyperbolicReturn` + `GE-X-symplecticReturn` + `SectionFamily.diagonalize`).
  2. **`tangentBranch` → `BranchCurve` lift**: for both `atTop` (`g.flow`) and `atBot` (`g.flow.reverse`), convert `a : ℝ → ℝ → M` from `tangentBranch` into `c : ℝ → g.Sphere`. The uniform-diagonal clause implies `StableGerm` by taking an open neighborhood `W` of the compact orbit `range (lifted c)` with `closure W ⊆ V` (where `U = j ⁻¹' V`) and applying the diagonal clause to the open set `U_diag := (V ×ˢ V) ∪ ((closure W)ᶜ ×ˢ (closure W)ᶜ)`.
  3. **Linearity of `d(D.normal 0)` on `v_0 = u + w`**: `D.annihilates` kills `u` (`HasDerivAt = 0`), while `α` gives `HasDerivAt = 1` on `v_0`, so the lifted `w`-curve `c_w` satisfies `BranchCurve ... g.flow.reverse δ.point q c_w` and `HasDerivAt (F ∘ j ∘ c_w) 1 0`.

---

## Status & Next Obligation
- **Blockers**: None. All required stable-branch defining-function and transport interfaces are already proved and sorry-free.
- **Named wait endpoint**: Integration of the proposed bridge or the `GE-S3-selectJets` proof handoff.
