# Preparation Report: `dynamics-return-ks-jet-prepare`

## Provenance & Configuration

- **Worker:** `antigravity` / `gemini-4-neon-medium` / `default` (`worker_hard`, stage `prepare`, pool index 1 of 2)
- **Worker Orca IDs:** Task `task_ad32e62de00c` · Dispatch `ctx_e3b7872dbbc4` · Session `orca_session_id:0b70f445-c22a-4d3e-8d23-9b10c0655479`
- **Parent / Lead:** `dynamics` lead Task `task_a6897fe1dc43` · Dispatch `ctx_dad8d2deef0d` · Run `run_cef001381d97`
- **Repository HEAD:** `e98f2498a8c6c356b2ccc13a716c01edbabca2e5` (`formalize-thm11`)
- **Convention commit inspected:** `021e731b68f90429d1579332e5ea2ac1b328e195` (*Fix the marked return germ, weak branches and symplectic jet conventions*)
- **Assigned targets:** `GE-D2-KS`, `GE-D2-jet`, `GE-S2-spectrum`, `GE-L2.12` (plus upstream inputs `GE-D2-return`, `GE-X-symplecticReturn`, `GE-D1-flow`, `GE-D1-orbit`)
- **Scope:** Report-only author preparation. No Lean edits, no proof/tactic blocks, no compiler experiments, no canonical node/git writes.

## Input Hashes (SHA-256)

| File | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-D1-flow.md` | `1c6a1f700c554ee21dffc31dce58c023c363b93ab15f2174cb4aa71f044d8e4d` |
| `blueprint/nodes/GE-D1-orbit.md` | `c773d1a041f742df783e786fe53028042d407ae1a336e5e4e2efd8fac6ff6564` |
| `blueprint/nodes/GE-D2-return.md` | `fb349dd1caddacae4155bc995b88506e1dfe4c44258efa95e8d54c260f3fc0c6` |
| `blueprint/nodes/GE-D2-KS.md` | `23a8e59a5e48672954ba1369fe7dd21930e67cebd5042230bfbf725f6773a29c` |
| `blueprint/nodes/GE-D2-jet.md` | `da27deb7e61b13d2150296b6ee55b0a6550d4d9865ebdc5403950dcf65de7506` |
| `blueprint/nodes/GE-S2-spectrum.md` | `ae7761c0103c290ff5a7eab7e7a29a4c1ec6f82f62e918ef554d966a8eaf1924` |
| `blueprint/nodes/GE-L2.12.md` | `f4fb116862542fa6ff078a86421c8f0512af13860c19214d56b4db52dbbbd4b3` |
| `blueprint/nodes/GE-X-symplecticReturn.md` | `c98435b728ea9e15f694daa81304984f3818de38e20dcea7f597203f3fef4bcf` |
| `overleaf/sections/02-preliminaries.tex` | `b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376` |
| `paper/sections/02-preliminaries.tex` | `d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99` |
| `formalization/.../Paper/Definitions/Dynamics/Saddle.lean` | `f67543988b1836a162e7c81b944b3bff0b91011d72387afc7d451fd59a53568f` |
| `formalization/.../Paper/Definitions/Dynamics/Multipliers.lean` | `00ac1217fa82b33ae19a156a2f1e22d8fafce2f1e140d2e1b5547b4249018948` |
| `formalization/.../Paper/Definitions/Dynamics/Homoclinic.lean` | `424ba5766a1536090e3bea83fef319aafba6bece64dfc7556492ff966ffa62a9` |
| `formalization/.../Paper/Definitions/Dynamics/KupkaSmale.lean` | `603fc54ae1508364c73c3c60cb06011dc3b879d038d24b4fc09d3dc9446542e3` |
| `formalization/.../Paper/Definitions/Dynamics/Twist.lean` | `e1eed847fb7ec7170fa83c3f9f4da93d031d01b01827ab144a5104c75597922e` |
| `formalization/.../Paper/Definitions/Dynamics/Iteration.lean` | `3f2d1c8cdb51c009c0d760153fba4fc815e59d494718a81292d106b43a2f89b5` |
| `formalization/.../Paper/Section02/Lemma_2_12/Proof.lean` | `a1b7eb7ca95a863426703bac097f0a76addc7a4a92470dbf8edd0322deea8827` |
| `formalization/.../Paper/External/SymplecticReturn.lean` | `25030b40107bf4625ab9d51768165652f03db39029dc14e3b2bf991e39110dac` |
| `formalization/ExternalInputs/SymplecticReturn.lean` | `6713ae319f9d56e878d69563b24271dc3ae47ebd7b67905ac40fe9ba54bb2cba` |

---

## (1) Alignment and Discrepancies: Commit `021e731b6` vs `formalization/` Declarations

Source passages checked:
- `overleaf/sections/02-preliminaries.tex:297-336` (`\subsection{Generic dynamics and homoclinic orbits}`, `thm:generic-dynamics`, `lem:kupka-smale`)
- `paper/sections/02-preliminaries.tex:140-197` (`\subsection{Dynamical and analytic inputs}`, local lemma setup and Birkhoff normal form)

### 1.1 `GE-D2-return` vs `Multipliers.lean`, `Saddle.lean`, `TransverseSection.lean`, `DifferentiableSection.lean`, `ReturnGerm.lean`

- **Aligned:**
  - **Flow box & return germ:** `FlowCoordinates g.flow p (ℝ × ℝ)` (`Dynamics/Flow/TransverseSection.lean:20-24`) is an `OpenPartialHomeomorph g.Sphere (ℝ × (ℝ × ℝ))` with `mem`, `center`, and `time : ∀ᶠ w in 𝓝 0, invFun w = φ w.1 (invFun (0, w.2))`. Derived `e.poincare T` and `e.returnTime T` satisfy `P(0) = 0`, `τ(0) = T`, `e.slice (e.poincare T y) = φ (e.returnTime T y) (e.slice y)` on `𝓝 0` (`TransverseSection.lean:74-104`), and `returnTime T y → T` as `y → 0` (positive on a small neighborhood when `T > 0`). Any other continuous germ `(G, δ)` with `G → 0`, `δ → T`, and `e.slice (G y) = φ (δ y) (e.slice y)` near `0` satisfies `G =ᶠ[𝓝 0] e.poincare T` (`Dynamics/Flow/ReturnGerm.lean:23-27`).
  - **Regularity & transversality:** `e.Regular (IB).tangent (fun w ↦ (w.val : TM))` (`Dynamics/Flow/DifferentiableSection.lean:27-29`) requires `MDifferentiableAt` of `j ∘ e.slice` at `0` and a locally differentiable ambient extension `F : TM → ℝ × ℝ` of `e.project` near `p`. Together with `e.project (e.slice y) = y` and `e.project (φ t p) = 0`, this gives rank 2 and transversality to the flow without constructing a separate manifold atlas on `S_gM`.
  - **Multipliers & chart independence:** `Planar.Multiplier A z := End.HasEigenvalue (A.baseChange ℂ) z` (`LinearAlgebra/Planar/Multipliers.lean:26-27`), and `SmoothMetric.HasMultiplier` (`Multipliers.lean:38-40`) existentially quantifies over `ReturnChart T e`. Conjugacy invariance across regular charts is proved in `SmoothMetric.hasMultiplier_iff` (`Multipliers.lean:52-63`).
  - **Iteration:** `FlowCoordinates.return_power` (`Dynamics/Flow/IteratedReturn.lean:19-23`) and `SmoothMetric.multiplier_power` (`Paper/Definitions/Dynamics/Iteration.lean:27-29`) establish `P_{nT} =ᶠ P_T^[n]` and `D(P_{nT})(0) = (DP_T(0))^n`.

- **Discrepancies / Subtleties to flag:**
  1. **No standalone `EllipticReturn` predicate & universal-vs-existential vacuity:** `021e731b6` states *"ellipticity requires two nonreal unit multipliers"*, whereas `Multipliers.lean:42-48` defines `HyperbolicReturn`, `NondegenerateReturn`, and `IrrationalElliptic` only — there is **no** `EllipticReturn` definition (in `Twist.lean:57`, ellipticity is written inline as `∀ z, g.HasMultiplier γ.point γ.period z → z.im ≠ 0 ∧ ‖z‖ = 1`). Furthermore, `HyperbolicReturn`, `IrrationalElliptic`, and the inline ellipticity clause are **universally quantified** over `z` satisfying `HasMultiplier`. Without a `ReturnChart` witness, all three would be vacuously true; in `formalization/`, vacuity is excluded whenever `External.SymplecticReturn B M` is available (`exists_area_return` produces a `ReturnChart`, `Planar.exists_multiplier` produces a complex root, and `Multiplier.conj` produces the distinct conjugate when `z.im ≠ 0`). Statement reviewers should explicitly verify that this universal encoding is acceptable under `External.SymplecticReturn`.
  2. **Unbundled `(p : g.Sphere) (T : ℝ)` parameters:** `ReturnChart`, `HasMultiplier`, `HyperbolicReturn`, `NondegenerateReturn`, `IrrationalElliptic`, and `SaddleReturn` do not bundle `T > 0` or `g.flow T p = p`; those come from `γ : g.flow.PeriodicTrajectory` (`GE-D1-orbit`) at call sites.
  3. **Incomplete Lean correspondence in `GE-D2-return.md`:** `GE-D2-return.md` lists `NondegenerateReturn`, `HasMultiplier`, `ReturnChart`, `HyperbolicReturn`, omitting `IrrationalElliptic` (`Multipliers.lean:47`) and `SaddleReturn` (`Saddle.lean:30`, used by `GE-S3-stable`).

### 1.2 `GE-D2-KS` vs `Homoclinic.lean`, `KupkaSmale.lean`, `Asymptotic.lean`, `WeakTransversality.lean`

- **Aligned (exact match with `021e731b6`):**
  - **Orbit-set approach:** `Approaches φ p q l := Tendsto (fun t ↦ φ t q) l (𝓝ˢ (φ.orbit p))` (`Dynamics/Flow/Asymptotic.lean:18-19`), with `atTop` for $W^s$ and `atBot` for $W^u$ — no common asymptotic phase required.
  - **Immersed-branch transversality via differentiable scalar probe:** `StableGerm`, `StableBranch` (`Asymptotic.lean:72-78`), `BranchCurve`, `TransverseBranches` (`Dynamics/Flow/WeakTransversality.lean:32-43`), specialized in `SmoothMetric.transverse` (`Homoclinic.lean:30-31`) via the ambient inclusion `j : g.Sphere → TM`.
  - **Homoclinic witness off the orbit:** `HasTransverseHomoclinic g p` (`Homoclinic.lean:33-35`) requires `q ∉ g.flow.orbit p`, `Approaches ... atTop`, `Approaches ... atBot`, and `g.transverse p p q`.
  - **Kupka–Smale & diagonal transversality:** `Nonresonant` (`KupkaSmale.lean:37-39`), `TransverseIntersections` (`KupkaSmale.lean:42-46`, quantifying over all ordered pairs `γ δ : g.flow.PeriodicTrajectory` including `γ = δ` and all positive multiples), and `KupkaSmale := g.Nonresonant ∧ g.TransverseIntersections` (`KupkaSmale.lean:48`).

- **Organizational discrepancy to note:**
  - `SimpleReturns` (`KupkaSmale.lean:33-35`) is defined in `KupkaSmale.lean` even though mathematically it belongs to `GE-D2-jet` (used by `GenericJets` in `Twist.lean` and by `GE-S2-spectrum` / `GE-L2.12`). `Twist.lean` publicly imports `KupkaSmale.lean` solely for `SimpleReturns`.

### 1.3 `GE-D2-jet` vs `Twist.lean` and `FlatJet.lean`

- **Aligned (exact match with `021e731b6`):**
  - **Symplectic disk return on a neighborhood:** `SymplecticDiskReturn` (`Twist.lean:37-43`) requires `e.RegularDisk` (regularity on `𝓝 0`, enabling `e.recenter` in `GE-S3-disk`), `F 0 = 0`, `δ 0 = γ.period`, `ContDiffAt ℝ ∞` of `F` and `δ` on `𝓝 0`, the hitting identity `e.slice (L (F x)) = g.flow (δ x) (e.slice (L x))`, and neighborhood area preservation in Contreras's `dy ∧ dx` sign convention (`(fderiv ℝ F x u).im * (fderiv ℝ F x v).re - (fderiv ℝ F x u).re * (fderiv ℝ F x v).im = u.im * v.re - u.re * v.im`), which is invariant under sign flip (`Cycles.lean:36-42` proves `SymplecticDiskReturn.area` for `dx ∧ dy`).
  - **Cubic Birkhoff twist jet:** `TwistJet` (`Twist.lean:47-52`) uses Contreras (4) turns `2 * Real.pi * (a + β 0 0 * ‖z‖^2)` with `β : Matrix (Fin 1) (Fin 1) ℝ`, `β.det ≠ 0`, and `FlatJetThree` (`Analysis/Calculus/FlatJet.lean:20-22`).
  - **Generic jets:** `GenericJets` (`Twist.lean:55-59`) combines `SimpleReturns` with order-4 nonresonance (`1 ≤ k ≤ 4 → z ^ k ≠ 1`) and `TwistJet γ` for every elliptic `γ`.

- **Subtleties / Discrepancies to note:**
  1. **Factor-of-2 twist parameter convention:** `paper/sections/02-preliminaries.tex:186` and `021e731b6` write `Φ(z) = exp(i(α + b|z|²/2))z + E(z)` with `α = 2πa`, `b = 4πβ`, so `b/2 = 2πβ`. In `formalization/.../Section03/Proposition_3_5/Hyperbolic.lean:39-44`, the internal helper `Elliptic.twist ζ b` uses `exp(i b |z|²) ζ z` (no `/2`), so `Hyperbolic.lean` sets `b := 2 * Real.pi * β 0 0`. Both agree identically with `Twist.lean:51-52`, `exp(2πi(a + β 0 0 ‖z‖²)) z`; downstream `GE-L3-local` / `cycles` authors should be aware of the factor-of-2 naming difference.
  2. **Taylor rates:** `FlatJetThree.estimates` (`FlatJet.lean:35-38`) proves `o(‖z‖³)` and `o(‖z‖²)` from `ContDiffAt ℝ 3`; `ContDiffAt ℝ ∞` in `SymplecticDiskReturn` supplies the `O(|z|⁴)` and `O(|z|³)` bounds displayed in the paper, matching `021e731b6`.

### 1.4 `GE-X-symplecticReturn` vs `Paper/External/SymplecticReturn.lean` and `ExternalInputs/SymplecticReturn.lean`

- **Aligned:** `External.SymplecticReturn B M` (`Paper/External/SymplecticReturn.lean:34-41`) matches the blueprint predicate body verbatim: for every `g : SmoothMetric B M` and `γ : g.flow.PeriodicTrajectory`, there exist `e : FlowCoordinates g.flow γ.point (ℝ × ℝ)`, `G : P → P`, `δ : P → ℝ` with `e.Regular`, `G 0 = 0`, `DifferentiableAt ℝ G 0`, `δ 0 = γ.period`, `DifferentiableAt ℝ δ 0`, eventual hitting `e.slice (G y) = g.flow (δ y) (e.slice y)`, and a nonzero alternating 2-form `Ω` preserved by `fderiv ℝ G 0`.
- `Paper/External/SymplecticReturn.lean` already provides `exists_area_return` (line 47) and `det_return` (line 59) without `sorry`, deriving `det (fderiv ℝ (e.poincare γ.period) 0) = 1` on any regular `ReturnChart`.
- `ExternalInputs.symplecticReturn` (`ExternalInputs/SymplecticReturn.lean:30`) requires only `[Fact (Module.finrank ℝ B = 2)]` in addition to the base `SmoothMetric` binders — **no** `[ConnectedSpace M]`, `[SecondCountableTopology M]`, `[MeasurableSpace M]`, or `[BorelSpace M]`. Preserving these minimal binders is essential so `GE-X-symplecticReturn` applies directly on the orientation double cover `Mc` in `GE-S2-lift`, `GE-S3-stable`, and `GE-P3.5`.

---

## (2) Recommended `GrassmannianYangyang` Frozen Declarations, Binders, `consumer-uses`, and Edge Audit

**Repository structural invariant observed:** Every existing file in `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/*.lean` and `Frozen/Paper/*.lean` contains **exactly one** frozen declaration (the node's `lean_target`). Transparent `abbrev`s wrapping `GrassmannianEquidistribution` definitions expose all publicly imported companion definitions with full definitional equality (`defeq`), matching `GE-D1-flow`, `GE-D1-orbit`, and `GE-D2-index`.

Common base binders (universe polymorphic `universe u v`):
```lean
{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
{M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
[CompactSpace M] [T2Space M]
```
Note: None of the six nodes below require `[SecondCountableTopology M]`, `[ConnectedSpace M]`, `[MeasurableSpace M]`, or `[BorelSpace M]`. Only `GE-X-symplecticReturn`, `GE-S2-spectrum`, and `GE-L2.12` add `[Fact (finrank ℝ B = 2)]`.

### 2.1 `GE-D2-return`
- **Recommended target / module:** `GrassmannianYangyang.HasMultiplier` in `GrassmannianYangyang.Frozen.Paper.HasMultiplier`
- **Public imports:** `GrassmannianEquidistribution.Paper.Definitions.Dynamics.Multipliers`, `GrassmannianYangyang.Frozen.Geometry.GeodesicFlow`, `GrassmannianYangyang.Frozen.Geometry.MarkedOrbit`
- **Declaration (transparent `abbrev`):**
```lean
abbrev HasMultiplier
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (p : UnitSphere g) (T : ℝ) (z : ℂ) : Prop :=
  g.HasMultiplier p T z
```
- **Why single `abbrev HasMultiplier` (recommended over tuple bundling):** `g.HyperbolicReturn`, `g.NondegenerateReturn`, `g.IrrationalElliptic` are 1-line expressions in `HasMultiplier`, and `Multipliers.lean` publicly re-exports `ReturnChart`, `HyperbolicReturn`, `NondegenerateReturn`, `IrrationalElliptic`, `SaddleReturn`, and `hasMultiplier_iff` — all `defeq` to the frozen `HasMultiplier`. (Alternative: a bundled tuple like `GE-D2-cover` if the lead prefers explicit projection slots for `ReturnChart`/`SaddleReturn`, though tuple projections are less ergonomic for downstream `GE-D2-KS`, `GE-D2-jet`, `GE-S5-*`, `GE-L5.2`.)
- **Recommended `consumer-uses`:**
```lean consumer-uses
noncomputable section
open GrassmannianYangyang
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (γ : MarkedOrbit g) : Prop :=
  ¬ HasMultiplier g γ.point γ.period 1

example (g : SmoothMetric B M) (γ : MarkedOrbit g) : Prop :=
  ∀ z : ℂ, HasMultiplier g γ.point γ.period z → ‖z‖ ≠ 1

example (g : SmoothMetric B M) (γ : MarkedOrbit g) : Prop :=
  ∀ z : ℂ, HasMultiplier g γ.point γ.period z → z.im ≠ 0 ∧ ‖z‖ = 1 ∧ ∀ n : ℕ, 0 < n → z ^ n ≠ 1

example (g : SmoothMetric B M) (γ : MarkedOrbit g) : Prop :=
  g.SaddleReturn γ.point γ.period
end
```
- **Edges:** `statement_inputs: [GE-D1-flow, GE-D1-orbit]`, `proof_inputs: []` — **complete** (both inputs are `accepted`). Update Lean correspondence bullet list to also mention `IrrationalElliptic` (`Multipliers.lean:47`) and `SaddleReturn` (`Saddle.lean:30`).

### 2.2 `GE-D2-KS`
- **Recommended target / module:** `GrassmannianYangyang.KupkaSmale` in `GrassmannianYangyang.Frozen.Paper.KupkaSmale`
- **Public imports:** `GrassmannianEquidistribution.Paper.Definitions.Dynamics.KupkaSmale`, `GrassmannianYangyang.Frozen.Paper.HasMultiplier`, `GrassmannianYangyang.Frozen.Geometry.GeodesicFlow`, `GrassmannianYangyang.Frozen.Geometry.MarkedOrbit`
- **Declaration (transparent `abbrev`):**
```lean
abbrev KupkaSmale
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Prop :=
  g.KupkaSmale
```
- **Recommended `consumer-uses`:**
```lean consumer-uses
noncomputable section
open GrassmannianYangyang
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (h : KupkaSmale g) (γ : MarkedOrbit g) (z : ℂ)
    (hz : HasMultiplier g γ.point γ.period z) (n : ℕ) (hn : 0 < n) : z ^ n ≠ 1 :=
  h.1 γ z hz n hn

example (g : SmoothMetric B M) (h : KupkaSmale g) : g.TransverseIntersections :=
  h.2

example (g : SmoothMetric B M) (p : UnitSphere g) : Prop :=
  g.HasTransverseHomoclinic p
end
```
- **Edges:** Current `statement_inputs: [GE-D2-return, GE-D1-flow]`. Because `Nonresonant` and `TransverseIntersections` quantify over `MarkedOrbit g`, consider adding `GE-D1-orbit` (already `accepted`, also transitively present via `GE-D2-return`) for explicitness.

### 2.3 `GE-D2-jet`
- **Recommended target / module:** `GrassmannianYangyang.GenericJets` in `GrassmannianYangyang.Frozen.Paper.GenericJets`
- **Public imports:** `GrassmannianEquidistribution.Paper.Definitions.Dynamics.Twist`, `GrassmannianYangyang.Frozen.Paper.HasMultiplier`, `GrassmannianYangyang.Frozen.Geometry.MarkedOrbit`
- **Declaration (transparent `abbrev`):**
```lean
abbrev GenericJets
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Prop :=
  g.GenericJets
```
- **Recommended `consumer-uses`:**
```lean consumer-uses
noncomputable section
open GrassmannianYangyang
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (h : GenericJets g) (γ : MarkedOrbit g) :
    ∃ a b : ℂ, HasMultiplier g γ.point γ.period a ∧
      HasMultiplier g γ.point γ.period b ∧ a ≠ b :=
  h.1 γ

example (g : SmoothMetric B M) (h : GenericJets g) (γ : MarkedOrbit g)
    (he : ∀ z : ℂ, HasMultiplier g γ.point γ.period z → z.im ≠ 0 ∧ ‖z‖ = 1) :
    (∀ z : ℂ, HasMultiplier g γ.point γ.period z → ∀ k : ℕ, 1 ≤ k → k ≤ 4 → z ^ k ≠ 1) ∧
      g.TwistJet γ :=
  h.2 γ he
end
```
- **Edges:** Current `statement_inputs: [GE-D2-return]`. Does **NOT** need `GE-D2-KS` (even though `Twist.lean` imports `KupkaSmale.lean` for `SimpleReturns`, `GenericJets` mathematically depends only on `HasMultiplier` and `MarkedOrbit`). Optionally add `GE-D1-orbit` (already `accepted`, transitive via `GE-D2-return`).

### 2.4 `GE-X-symplecticReturn` (external stub, package `literature`)
- **Recommended target / module:** `GrassmannianYangyang.externalSymplecticReturn` in `GrassmannianYangyang.Frozen.Paper.ExternalSymplecticReturn` (exact parallel to `Frozen.Paper.ExternalLiouville`)
- **Public imports:** `GrassmannianEquidistribution.Paper.External.SymplecticReturn`, `GrassmannianYangyang.Frozen.Paper.HasMultiplier`, `GrassmannianYangyang.Frozen.Geometry.MarkedOrbit`
- **Declaration (external stub):**
```lean
theorem externalSymplecticReturn
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] :
    GrassmannianEquidistribution.External.SymplecticReturn B M := by sorry
```
- **Recommended `consumer-uses`:**
```lean consumer-uses
noncomputable section
open GrassmannianYangyang Module
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    ∃ e : GrassmannianEquidistribution.FlowCoordinates (geodesicFlow g) γ.point (ℝ × ℝ),
      g.ReturnChart γ.period e ∧
      LinearMap.det (fderiv ℝ (e.poincare γ.period) 0).toLinearMap = 1 :=
  g.exists_area_return (externalSymplecticReturn B M) γ
end
```
- **Edges:** `statement_inputs: [GE-D2-return]`, `proof_inputs: []` — **complete** (optionally add `GE-D1-orbit`, already `accepted`). Note: `GE-X-symplecticReturn` belongs to package `literature`, so freezing it requires literature-package / coordinator coordination before `GE-S2-spectrum` can be proved.

### 2.5 `GE-S2-spectrum`
- **Recommended target / module:** `GrassmannianYangyang.simpleReturns_spectrum` in `GrassmannianYangyang.Frozen.Paper.SimpleSpectrum`
- **Public imports:** `GrassmannianYangyang.Frozen.Paper.HasMultiplier`, `GrassmannianYangyang.Frozen.Geometry.MarkedOrbit` (plus private `import GrassmannianYangyang.Provider.Paper.SimpleSpectrum` once proved; must **not** `public import` `ExternalSymplecticReturn`)
- **Recommended signature:**
```lean
theorem simpleReturns_spectrum
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M)
    (hsim : ∀ γ : MarkedOrbit g, ∃ a b : ℂ,
      HasMultiplier g γ.point γ.period a ∧ HasMultiplier g γ.point γ.period b ∧ a ≠ b) :
    (∀ (γ : MarkedOrbit g) (z : ℂ), HasMultiplier g γ.point γ.period z →
      ∀ n : ℕ, 0 < n → z ^ n ≠ 1) ∧
    (∀ γ : MarkedOrbit g,
      ((∀ z : ℂ, HasMultiplier g γ.point γ.period z → ‖z‖ ≠ 1) ∨
        (∀ z : ℂ, HasMultiplier g γ.point γ.period z →
          z.im ≠ 0 ∧ ‖z‖ = 1 ∧ ∀ n : ℕ, 0 < n → z ^ n ≠ 1)) ∧
      ¬ HasMultiplier g γ.point γ.period 1)
```
- **Why this signature:**
  - Defeq to `g.SimpleReturns → g.Nonresonant ∧ ∀ γ, (g.HyperbolicReturn ∨ g.IrrationalElliptic) ∧ g.NondegenerateReturn`, so it uses **only** `HasMultiplier` and `MarkedOrbit` (preserving `statement_inputs: [GE-D2-return]` without adding `GE-D2-KS` or `GE-D2-jet`).
  - Bundles `NondegenerateReturn` alongside `Nonresonant` and the dichotomy, matching `GE-S2-spectrum`'s statement (*"no power has eigenvalue one. The original map is hyperbolic or irrationally elliptic"*) and allowing `GE-L2.12` to close from `GE-S2-spectrum` alone without a direct `GE-X-symplecticReturn` edge.
  - Consumes `externalSymplecticReturn B M` internally inside `Provider.Paper.SimpleSpectrum` (matching `Provider.Paper.LiouvilleAdmissible`), rather than taking `External.SymplecticReturn B M` as an explicit theorem parameter.
- **Recommended `consumer-uses`:**
```lean consumer-uses
noncomputable section
open GrassmannianYangyang Module
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (hsim : g.SimpleReturns) : g.Nonresonant :=
  (simpleReturns_spectrum g hsim).1

example (g : SmoothMetric B M) (hsim : g.SimpleReturns) (γ : MarkedOrbit g) :
    (g.HyperbolicReturn γ.point γ.period ∨ g.IrrationalElliptic γ.point γ.period) ∧
      g.NondegenerateReturn γ.point γ.period :=
  (simpleReturns_spectrum g hsim).2 γ
end
```
- **Edges:** `statement_inputs: [GE-D2-return]`, `proof_inputs: [GE-X-symplecticReturn]` — **exact and complete**.

### 2.6 `GE-L2.12`
- **Recommended target / module:** `GrassmannianYangyang.lemma212` in `GrassmannianYangyang.Frozen.Paper.Lemma212`
- **Public imports:** `GrassmannianYangyang.Frozen.Paper.KupkaSmale`, `GrassmannianYangyang.Frozen.Paper.GenericJets`, `GrassmannianYangyang.Frozen.Paper.HasMultiplier`, `GrassmannianYangyang.Frozen.Geometry.MarkedOrbit` (plus private `import GrassmannianYangyang.Provider.Paper.Lemma212` once proved)
- **Recommended signature:**
```lean
theorem lemma212
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M)
    (hjet : GenericJets g) (ht : g.TransverseIntersections) :
    KupkaSmale g ∧
    ∀ γ : MarkedOrbit g,
      (g.HyperbolicReturn γ.point γ.period ∨ g.IrrationalElliptic γ.point γ.period) ∧
      g.NondegenerateReturn γ.point γ.period
```
- **Design note on hypothesis `(hjet : GenericJets g)` vs `(hsim : g.SimpleReturns)`:**
  - `GE-L2.12` states *"The metrics in the residual set of Theorem `thm:generic-dynamics` are Kupka–Smale..."*, and `GE-T2.11` (`External.Contreras`) produces `g.GenericJets ∧ g.TransverseIntersections`. Taking `hjet : GenericJets g` makes `GE-L2.12` directly consume `GE-D2-jet` (`statement_inputs: [GE-D2-KS, GE-D2-jet]`) and plug directly into `GE-T2.11` and `GE-S3-select` (`Marked.lean:53`).
  - **Downstream consumer edge flag (`GE-S3-disk`):** `GE-S3-disk` currently lists `statement_inputs: [GE-D2-jet, GE-D2-return]` and `proof_inputs: [GE-L2.12]` (with **no** `GE-D2-KS` input). If `GE-S3-disk` is proved only from `GenericJets g` (without `TransverseIntersections`, as in `Hyperbolic.lean:64-79`), then `GE-S3-disk` actually uses `GE-S2-spectrum` (`simpleReturns_spectrum g hjet.1`) rather than needing `TransverseIntersections`. Either (a) keep `(hjet : GenericJets g) (ht : g.TransverseIntersections)` on `GE-L2.12` and add `GE-S2-spectrum` to `GE-S3-disk.proof_inputs` (or pass `ht` from `GE-S3-select`), or (b) have `GE-L2.12` expose `SimpleReturns → ...` (less aligned with `GE-D2-jet`). Option (a) is cleaner and faithful to the paper.
- **Recommended `consumer-uses`:**
```lean consumer-uses
noncomputable section
open GrassmannianYangyang Module
open scoped ContDiff Manifold
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

example (g : SmoothMetric B M) (hjet : GenericJets g) (ht : g.TransverseIntersections) :
    KupkaSmale g :=
  (lemma212 g hjet ht).1

example (g : SmoothMetric B M) (hjet : GenericJets g) (ht : g.TransverseIntersections)
    (γ : MarkedOrbit g) : g.NondegenerateReturn γ.point γ.period :=
  ((lemma212 g hjet ht).2 γ).2
end
```
- **Edges:** `statement_inputs: [GE-D2-KS, GE-D2-jet]` (optionally add `GE-D2-return` for explicitness, though transitive via both), `proof_inputs: [GE-S2-spectrum]` — **complete** (no direct `GE-X-symplecticReturn` edge needed).

### 2.7 Downstream Consumer Compatibility Check

- **`GE-T2.11` (`External.Contreras`):** Consumes `GenericJets g` (`GE-D2-jet`) and `g.TransverseIntersections` (`GE-D2-KS`). Fully compatible.
- **`GE-L2.13` / `GE-S2-lift`:** Consumes `KupkaSmale`, `HasMultiplier`, `HyperbolicReturn`, `transverse`, and `externalSymplecticReturn B Mc` on the orientation cover `Mc`. Minimal binders on `externalSymplecticReturn` ensure direct applicability on `Mc`.
- **`GE-T2.14` / `GE-X-contrerasOliveira`:** Consumes `KupkaSmale`, `HyperbolicReturn`, `HasTransverseHomoclinic`, `MarkedOrbit`. Fully compatible.
- **`GE-L3-local` / `GE-S3-action` / `GE-S3-disk` / `GE-S3-select` / `GE-S3-stable`:**
  - `GE-L3-local` and `GE-S3-action` unpack `TwistJet` / `SymplecticDiskReturn` from `GenericJets` (watch the `b = 4πβ` vs `2πβ` factor-of-2 convention).
  - `GE-S3-disk` uses `SymplecticDiskReturn.area`, `SymplecticDiskReturn.flow_cycles`, and nondegeneracy of all closing iterates (see edge flag in §2.6 above).
  - `GE-S3-stable` uses `SaddleReturn` (publicly imported via `Multipliers.lean`) and `externalSymplecticReturn`.
- **`GE-L5.2` / `GE-S5-prime` / `GE-S5-iterate` / `GE-S5-continue`:**
  - `GE-S5-prime` and `GE-S5-iterate` use `HasMultiplier`, `HyperbolicReturn`, `NondegenerateReturn`, `det_return`, `exists_area_return`, and `multiplier_product` (from `Lemma_2_12/Proof.lean:28`). All are available directly from `GE-D2-return` + `GE-X-symplecticReturn`.
  - `GE-S5-continue` uses `NondegenerateReturn` at arbitrary marked periods (`MarkedOrbit`). Fully compatible.

---

## (3) Proof Route, Declaration Signatures, Step Ordering, and Expected Obstacles for `GE-S2-spectrum` and `GE-L2.12`

*(No Lean proof or tactic blocks; route and signatures only.)*

### 3.1 `GE-S2-spectrum` (`GrassmannianYangyang.simpleReturns_spectrum`)

- **Frozen target:** `GrassmannianYangyang.simpleReturns_spectrum` in `GrassmannianYangyang.Frozen.Paper.SimpleSpectrum` (delegating to `GrassmannianYangyang.Provider.simpleReturns_spectrum` in `GrassmannianYangyang.Provider.Paper.SimpleSpectrum`).
- **Exact signature:** See §2.5 above.
- **Step ordering (reusing proved strict-library lemmas from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean` and `Paper/Definitions/Dynamics/Iteration.lean`):**
  1. **Acquire symplectic return witness:** Instantiate `externalSymplecticReturn B M : GrassmannianEquidistribution.External.SymplecticReturn B M` using `[Fact (finrank ℝ B = 2)]`.
  2. **Reciprocal multiplier product (`SmoothMetric.multiplier_product`, `Lemma_2_12/Proof.lean:28`):** For any `γ : MarkedOrbit g`, apply `exists_area_return` (`Paper/External/SymplecticReturn.lean:47`) to obtain a regular `ReturnChart γ.period e` with `det (fderiv ℝ (e.poincare γ.period) 0) = 1`. Transfer multipliers to `e` via `hasMultiplier_iff` (`Multipliers.lean:52`) and apply `Planar.Multiplier.product` (`Planar/Multipliers.lean:79`) to get `z * w = 1` for any distinct multipliers `z ≠ w`.
  3. **Nondegeneracy from simplicity (`SmoothMetric.nondegenerate_of_simple`, `Lemma_2_12/Proof.lean:38`):** For any `γ`, unpack distinct multipliers `a ≠ b` from `hsim γ`. If `1` were a multiplier, Step 2 forces every multiplier to equal `1`, contradicting `a ≠ b`. Hence `g.NondegenerateReturn γ.point γ.period`.
  4. **Nonresonance via iterated trajectories (`SmoothMetric.multiplier_power` at `Iteration.lean:27` + `SmoothMetric.nonresonant_of_simple` at `Lemma_2_12/Proof.lean:51`):** Given a multiplier `z` of `γ` and `n > 0` with `z ^ n = 1`, `multiplier_power γ hz ⟨n, hn⟩` produces the multiplier `z ^ n = 1` for the iterated trajectory `γ.iterate ⟨n, hn⟩`, contradicting Step 3 applied to `γ.iterate ⟨n, hn⟩`. Hence `g.Nonresonant`.
  5. **Hyperbolic vs irrationally elliptic dichotomy (`SmoothMetric.return_dichotomy`, `Lemma_2_12/Proof.lean:59`):** For each `γ`, case-split on `g.HyperbolicReturn γ.point γ.period`. In the non-hyperbolic branch, extract a unit-modulus multiplier `z` (`‖z‖ = 1`). For every multiplier `w` of `γ`, Step 2 forces `‖w‖ = 1` (trivially if `w = z`, via `‖z * w‖ = 1` otherwise). Moreover `w.im ≠ 0`, since a real unit complex number satisfies `w ^ 2 = 1`, contradicting Step 4 with `n = 2`. Together with Step 4 this gives `g.IrrationalElliptic γ.point γ.period`.
  6. **Assemble conjunction:** Return `⟨hn, fun γ ↦ ⟨return_dichotomy ..., nondegenerate_of_simple ...⟩⟩` (note `nondegenerate_of_simple` also follows immediately from `hn` at `n = 1`).
- **Expected obstacles:**
  - **Low mathematical risk:** All five steps are already proved without `sorry` in `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean` (lines 28–80) and `Iteration.lean` (lines 27–35), with universe-polymorphic `{B : Type*} {M : Type*}` matching `universe u v`.
  - **Definitional unfolding:** `Provider.simpleReturns_spectrum` must ensure the expanded `HasMultiplier` / `MarkedOrbit` terms in the frozen signature unify cleanly with `g.SimpleReturns`, `g.Nonresonant`, `g.HyperbolicReturn`, `g.IrrationalElliptic`, and `g.NondegenerateReturn`; since all are transparent `abbrev`s, this is purely definitional (`defeq`).
  - **Import hygiene & conditional audit:** `Frozen.Paper.SimpleSpectrum` must keep `Provider.Paper.SimpleSpectrum` as a private `import` (never `public import`), and `Provider.Paper.SimpleSpectrum` imports `Frozen.Paper.ExternalSymplecticReturn`. The resulting axiom audit will show `sorryAx` solely through `GE-X-symplecticReturn` (expected conditional status).

### 3.2 `GE-L2.12` (`GrassmannianYangyang.lemma212`)

- **Frozen target:** `GrassmannianYangyang.lemma212` in `GrassmannianYangyang.Frozen.Paper.Lemma212` (delegating to `GrassmannianYangyang.Provider.lemma212` in `GrassmannianYangyang.Provider.Paper.Lemma212`).
- **Exact signature:** See §2.6 above.
- **Step ordering:**
  1. Extract `hsim : g.SimpleReturns` from `hjet.1` (`GenericJets g`).
  2. Apply `simpleReturns_spectrum g hsim` (`GE-S2-spectrum`) to obtain `hn : g.Nonresonant` and `hret : ∀ γ : MarkedOrbit g, (HyperbolicReturn ∨ IrrationalElliptic) ∧ NondegenerateReturn`.
  3. Combine `⟨hn, ht⟩ : KupkaSmale g` with `hret`.
- **Expected obstacles:**
  - **None mathematically** (pure 3-line assembly from frozen `GE-S2-spectrum`).
  - **Interface confirmation:** Confirm `(hjet : GenericJets g) (ht : g.TransverseIntersections)` vs `(hsim : g.SimpleReturns) (ht : g.TransverseIntersections)` before freezing `GE-L2.12` (see §2.6).

---

## Exact Remaining Blockers & Next Obligation

1. **Freezing order required before any proof launch:**
   - Freeze `GE-D2-return` (statement inputs `GE-D1-flow`, `GE-D1-orbit` are already `accepted`; requires independent statement review).
   - Freeze `GE-X-symplecticReturn` (package `literature`, statement input `GE-D2-return`; requires independent statement review).
   - In parallel once `GE-D2-return` is frozen: freeze `GE-D2-KS`, `GE-D2-jet`, and `GE-S2-spectrum` (all require independent statement review; expansion review not required since difficulty is `standard`).
   - Once `GE-D2-KS` and `GE-D2-jet` are frozen: freeze `GE-L2.12` (independent statement review required; expansion review not required).
2. **Named next obligation:** Stand by for bounded proof work on `GE-S2-spectrum` and `GE-L2.12` once their statements (and `GE-X-symplecticReturn`) are frozen and sketched, via a fresh gated launch.
