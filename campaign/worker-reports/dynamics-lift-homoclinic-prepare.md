# Preparation Report: `dynamics-lift-homoclinic-prepare`

## Provenance & Context

- **Lead / Source Task:** `task_a6897fe1dc43` / Dispatch `ctx_dad8d2deef0d` (Run `run_cef001381d97`)
- **Worker Task / Dispatch:** `task_0c3e583d68dd` / Dispatch `ctx_0aab5ab10b7c`
- **Actual Configuration:** `antigravity` / Gemini 4 Neon (Low) / `default`, role `worker_routine`, stage `prepare`, pool index 1 of 2
- **Main HEAD:** `e98f2498a8c6c356b2ccc13a716c01edbabca2e5`
- **Targets:** `GE-S2-period`, `GE-S2-lift`, `GE-L2.13`, `GE-T2.14`, `GE-S2-cross`
- **Target node hashes (at `e98f2498a8c6`):**
  - `blueprint/nodes/GE-S2-period.md`: `5b17d4084eb3e16d…`
  - `blueprint/nodes/GE-S2-lift.md`: `5945e8bb416b8a1f…`
  - `blueprint/nodes/GE-L2.13.md`: `40b6c501e3f023ee…`
  - `blueprint/nodes/GE-T2.14.md`: `b8b3c80f878299fd…`
  - `blueprint/nodes/GE-S2-cross.md`: `5cf1138357ae418e…`
- **Frozen inputs:**
  - `GE-D1-orbit` (`accepted`, v1): `GrassmannianYangyang.MarkedOrbit` (`n1:00000000e12297ac:000000008f2acb68`)
  - `GE-D2-cover` (`accepted`, v1): `GrassmannianYangyang.orientationCover` (`n1:000000000a7ace4a:0000000044ffb96a`)
- **Unfrozen inputs:** `GE-D2-return`, `GE-D2-KS`, `GE-X-symplecticReturn`, `GE-X-contrerasOliveira`
- **Primary sources inspected:**
  - `overleaf/sections/02-preliminaries.tex:338-358` (`lem:lifted-kupka-smale`, `thm:homoclinic`)
  - `paper/sections/02-preliminaries.tex:161-166`
  - `paper/sections/03-conjugate-points.tex:245-265`
- **Strict library files inspected (upstream `GrassmannianEquidistribution`):**
  - `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/{Local,Periods,Returns,Iteration,Branches,Proof}.lean`
  - `formalization/GrassmannianEquidistribution/Paper/Section02/Theorem_2_14/Proof.lean`
  - `formalization/GrassmannianEquidistribution/Paper/External/ContrerasOliveira.lean`
  - `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/{Multipliers,Homoclinic,KupkaSmale}.lean`
  - `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Homoclinic.lean` (consumer `GE-S3-mark`)

---

## 1. `GE-S2-period`: Exact Statement Signature & `statement_inputs` Audit

### Import-rule audit (`modules/blueprint/README.md:179-183`)
The blueprint import rule for a frozen module states:
> "It imports only Mathlib/upstream modules and the frozen modules of its `statement_inputs`, plus its provider once linked. Everything the statement mentions from the project must itself be frozen."

In `formalization_Yangyang`, `GrassmannianEquidistribution` and `TauCeti` are **upstream** libraries (as confirmed by accepted frozen modules `OrientationCover.lean` and `ExternalLiouville.lean`, which directly `public import GrassmannianEquidistribution.*`).

- **Can `GE-S2-period` be frozen with only `statement_inputs: [GE-D2-cover, GE-D1-orbit]`?**
  - **Yes, mechanically.** Both `GE-D2-cover` (`OrientationCover.lean`) and `GE-D1-orbit` (`MarkedOrbit.lean`) are `accepted`. Importing `GrassmannianEquidistribution.Paper.Definitions.Dynamics.Multipliers` (for `SmoothMetric.ReturnChart`) and `TauCeti.Dynamics.Flow.ClosedOrbit` / `FlowCoordinates` as upstream imports satisfies `blueprint/README.md:179-183` without adding `GE-D2-return` to `statement_inputs`.
  - **Blueprint-hygiene trade-off:** `GE-S2-period`'s statement mentions return germs (`ReturnChart`), which is the subject of `GE-D2-return`. If `GE-D2-return` is frozen as a `GrassmannianYangyang` alias (e.g. `GrassmannianYangyang.ReturnChart`), then adding `GE-D2-return` to `GE-S2-period`'s `statement_inputs` makes the blueprint graph match the mathematical dependency. Note that `GE-D2-return` only depends on accepted `GE-D1-flow` and `GE-D1-orbit`, so `GE-D2-return` is already freezable, and all four remaining targets (`GE-S2-lift`, `GE-L2.13`, `GE-T2.14`, `GE-S2-cross`) are blocked on `GE-D2-KS` (which itself depends on `GE-D2-return`) anyway.
  - **Recommendation:** Either freeze `GE-S2-period` immediately with `statement_inputs: [GE-D2-cover, GE-D1-orbit]` using upstream `SmoothMetric.ReturnChart`, **or** add `GE-D2-return` to `statement_inputs` if `GE-D2-return` is frozen first in the same batch as `GE-D2-KS`.

### Recommended frozen declaration for `GE-S2-period`
- **Module:** `GrassmannianYangyang.Frozen.Paper.PrimePeriodsUpstairs`
- **Declaration:** `GrassmannianYangyang.primePeriodsUpstairs`
- **Exact signature** (explicit types on all binders, `∀`, and `∃`, per `blueprint/README.md:197-204`):

```lean
theorem primePeriodsUpstairs
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (∀ (γ : MarkedOrbit c.2.2.1),
      ∃ (δ : MarkedOrbit g), δ.point = c.2.2.2.1 γ.point ∧ δ.period = γ.period) ∧
    (∀ (w : UnitSphere c.2.2.1),
      (geodesicFlow c.2.2.1).minimalPeriod (c.2.2.2.2.1 w) =
        (geodesicFlow c.2.2.1).minimalPeriod w) ∧
    (∀ (w : UnitSphere c.2.2.1) (T : ℝ), 0 < T →
      (geodesicFlow g).minimalPeriod (c.2.2.2.1 w) = T →
      ((geodesicFlow c.2.2.1 T w = w ∧
          (geodesicFlow c.2.2.1).minimalPeriod w = T ∧
          ∀ (s : ℝ), geodesicFlow c.2.2.1 s w ≠ c.2.2.2.2.1 w) ∨
       (geodesicFlow c.2.2.1 T w = c.2.2.2.2.1 w ∧
          geodesicFlow c.2.2.1 T (c.2.2.2.2.1 w) = w ∧
          (geodesicFlow c.2.2.1).minimalPeriod w = 2 * T))) ∧
    (∀ (p : UnitSphere c.2.2.1)
        (d : TauCeti.FlowCoordinates (geodesicFlow g) (c.2.2.2.1 p) (ℝ × ℝ))
        (T : ℝ),
      g.ReturnChart T d →
      ∃ (D : TauCeti.FlowCoordinates (geodesicFlow c.2.2.1) p (ℝ × ℝ)),
        c.2.2.1.ReturnChart T D ∧
        D.poincare T =ᶠ[𝓝 0] d.poincare T ∧
        (geodesicFlow g T (c.2.2.2.1 p) = c.2.2.2.1 p →
          D.poincare (2 * T) =ᶠ[𝓝 0] d.poincare T ∘ d.poincare T))
```

---

## 2. Recommended Frozen Declarations, Binders & Edge Audits

### 2.1 `GE-X-contrerasOliveira` (external stub, package `literature`)
- **Module:** `GrassmannianYangyang.Frozen.Paper.ExternalContrerasOliveira`
- **Declaration:** `GrassmannianYangyang.externalContrerasOliveira`
- **Pattern:** Matches `ExternalLiouville.lean` and `formalization/ExternalInputs/ContrerasOliveira.lean:35`.
- **Signature:**
  ```lean
  theorem externalContrerasOliveira
      (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)]
      (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
      [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] :
      GrassmannianEquidistribution.External.ContrerasOliveira B M
  ```
- **Edges:** `statement_inputs: [GE-D2-KS, GE-D1-orbit]`, `proof_inputs: []` — complete.
- **Companion note (`GE-X-symplecticReturn`):** Needs an analogous external stub `GrassmannianYangyang.externalSymplecticReturn` in `GrassmannianYangyang.Frozen.Paper.ExternalSymplecticReturn` with binders `(B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]` returning `GrassmannianEquidistribution.External.SymplecticReturn B M`.

### 2.2 `GE-S2-lift` (step, package `dynamics`)
- **Module:** `GrassmannianYangyang.Frozen.Paper.LiftedSpectraTransversality`
- **Declaration:** `GrassmannianYangyang.liftedSpectraTransversality`
- **Binders:**
  `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]`
  `{M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]`
  `(g : SmoothMetric B M)`
  *(Note: `[Fact (finrank ℝ B = 2)]` is required because the provider invokes `externalSymplecticReturn B M`; `External.SymplecticReturn` is a `proof_input`, not a `statement_input`, so it must not appear as a hypothesis in the frozen statement.)*
- **Signature:**
  ```lean
  theorem liftedSpectraTransversality
      {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)]
      {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
      [CompactSpace M] [T2Space M]
      (g : SmoothMetric B M) :
      let c := orientationCover g
      (∀ (γ : MarkedOrbit c.2.2.1) (z : ℂ),
        c.2.2.1.HasMultiplier γ.point γ.period z ↔
          g.HasMultiplier (c.2.2.2.1 γ.point) γ.period z) ∧
      (∀ (γ : MarkedOrbit c.2.2.1),
        c.2.2.1.HyperbolicReturn γ.point γ.period ↔
          g.HyperbolicReturn (c.2.2.2.1 γ.point) γ.period) ∧
      (∀ (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period)
          (p : UnitSphere c.2.2.1),
        c.2.2.2.1 p = γ.point →
        ∃ (δ : MarkedOrbit c.2.2.1),
          δ.point = p ∧ δ.period = 2 * γ.period ∧
          c.2.2.1.HyperbolicReturn δ.point δ.period) ∧
      (∀ (p z : UnitSphere c.2.2.1) (δ : MarkedOrbit c.2.2.1),
        GrassmannianEquidistribution.Approaches (geodesicFlow c.2.2.1) δ.point z Filter.atBot →
        g.transverse (c.2.2.2.1 p) (c.2.2.2.1 δ.point) (c.2.2.2.1 z) →
        c.2.2.1.transverse p δ.point z)
  ```
- **Missing edges audit:**
  - `statement_inputs`: currently `[GE-D2-cover, GE-D2-KS]`. **Add `GE-D1-orbit`** (already `accepted`), since the statement quantifies over `MarkedOrbit`.
  - `proof_inputs`: `[GE-S2-period, GE-X-symplecticReturn]`. Note that `Iteration.lean` uses `exists_area_return`, `multiplier_power`, and `multiplier_product` from upstream `GrassmannianEquidistribution.Paper.Section02.Lemma_2_12.Proof`; the provider can import those directly from upstream (no extra blueprint `proof_input` required unless the lead wants an explicit edge to `GE-L2.12`).

### 2.3 `GE-L2.13` (lemma, package `dynamics`)
- **Module:** `GrassmannianYangyang.Frozen.Paper.LiftingPeriodicOrbits`
- **Declaration:** `GrassmannianYangyang.liftingPeriodicOrbits`
- **Binders:** Same as `GE-S2-lift` (including `[Fact (finrank ℝ B = 2)]`).
- **Signature:** Conjunction of:
  1. `g.KupkaSmale → c.2.2.1.KupkaSmale` (`OrientationLift.lemma213`),
  2. `hyperbolic_lift` (needed directly by downstream consumer `GE-S3-mark`, cf. `Proposition_3_5/Homoclinic.lean:51-53`),
  3. `prime_period` and `lifted_return` (stated in Lemma 2.13's text, delegated directly to `GE-S2-period`).
- **Missing edges audit:**
  - `statement_inputs`: currently `[GE-D2-cover, GE-D2-KS]`. **Add `GE-D1-orbit`** (already `accepted`) for `MarkedOrbit` in `hyperbolic_lift`.
  - `proof_inputs`: `[GE-S2-period, GE-S2-lift]` — complete.

### 2.4 `GE-T2.14` (theorem, package `dynamics`)
- **Module:** `GrassmannianYangyang.Frozen.Paper.HomoclinicPoint`
- **Declaration:** `GrassmannianYangyang.homoclinicPoint`
- **Binders:**
  `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]`
  `{M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]`
  `(o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (g : SmoothMetric B M)`
  *(Note: `[SecondCountableTopology M] [ConnectedSpace M]` are required by `External.ContrerasOliveira B M`.)*
- **Signature:**
  ```lean
  theorem homoclinicPoint
      {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)]
      {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
      [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
      (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (g : SmoothMetric B M) (hk : g.KupkaSmale)
      (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period) :
      ∃ (q : UnitSphere g),
        q ∉ (geodesicFlow g).orbit γ.point ∧
        GrassmannianEquidistribution.Approaches (geodesicFlow g) γ.point q Filter.atTop ∧
        GrassmannianEquidistribution.Approaches (geodesicFlow g) γ.point q Filter.atBot
  ```
- **Missing edges audit:** `statement_inputs: [GE-D2-KS, GE-D1-orbit]`, `proof_inputs: [GE-X-contrerasOliveira]` — complete.

### 2.5 `GE-S2-cross` (step, package `dynamics`)
- **Module:** `GrassmannianYangyang.Frozen.Paper.HomoclinicTransversality`
- **Declaration:** `GrassmannianYangyang.homoclinicTransversality`
- **Binders:** Same as `GE-T2.14` (matches consumer `GE-S3-mark` in `Proposition_3_5/Homoclinic.lean:49,57`, which applies it both to `M` and to `OrientationCover IB M` with `OrientationLift.connected ho`).
- **Signature:**
  ```lean
  theorem homoclinicTransversality
      {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)]
      {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
      [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
      (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (g : SmoothMetric B M) (hk : g.KupkaSmale)
      (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period) :
      g.HasTransverseHomoclinic γ.point
  ```
- **Missing edges audit:**
  - `statement_inputs`: currently `[GE-D2-KS]`. **Missing `GE-D1-orbit`** (already `accepted`), since the statement quantifies over `γ : MarkedOrbit g`.
  - `proof_inputs`: `[GE-T2.14]` — complete.

---

## 3. Proof Route, Step Ordering & Expected Obstacles

### Step Ordering
1. **Unblock definitions & external stubs:** Freeze `GE-D2-return`, `GE-D2-KS`, `GE-X-symplecticReturn`, and `GE-X-contrerasOliveira`. (Optionally freeze `GE-S2-period` immediately if using Option A above.)
2. **`GE-S2-period` (`Provider.primePeriodsUpstairs`):**
   - Assemble directly from upstream `OrientationLift.projected_trajectory`, `OrientationLift.period_deck`, `OrientationLift.prime_period`, and `OrientationLift.lifted_return`.
   - Zero external stubs; pure covering-space + flow-box arithmetic.
3. **`GE-S2-lift` (`Provider.liftedSpectraTransversality`):**
   - Apply `externalSymplecticReturn B M` to upstream `OrientationLift.multiplier_iff`, `OrientationLift.hyperbolic_iff`, `OrientationLift.hyperbolic_lift`, and `OrientationLift.transverse_lift`.
   - Conditional only on `GE-X-symplecticReturn`.
4. **`GE-L2.13` (`Provider.liftingPeriodicOrbits`):**
   - Combine `GE-S2-period` and `GE-S2-lift` via upstream `OrientationLift.lemma213` (using `externalSymplecticReturn B M` or directly from the components of `GE-S2-period` and `GE-S2-lift`).
   - Conditional only on `GE-X-symplecticReturn`.
5. **`GE-T2.14` (`Provider.homoclinicPoint`):**
   - Apply `externalContrerasOliveira B M o g hk γ hh` to obtain `q ∉ orbit`, forward/backward `AsymptoticPhase`, then convert both to `Approaches` using `(compact_periodic_orbit γ).isClosed` and `AsymptoticPhase.approaches`.
   - Conditional only on `GE-X-contrerasOliveira`.
6. **`GE-S2-cross` (`Provider.homoclinicTransversality`):**
   - Apply `homoclinicPoint o g hk γ hh` to get `⟨q, hq, hs, hu⟩`, then close transversality with `hk.2 γ γ hh hh q hs hu` (the diagonal `γ = δ` case of `KupkaSmale.2`).
   - Conditional only on `GE-X-contrerasOliveira`.

### Expected Obstacles
- **Upstream alignment:** All five proofs are already present in the strict `GrassmannianEquidistribution` library (`Lemma_2_13/*`, `Theorem_2_14/Proof.lean`), so the mathematical risk is very low.
- **Main technical friction:**
  1. **Defeq / unfolding between `orientationCover g` projections and `OrientationLift.*`:** `orientationCover g` is a transparent `abbrev` tuple; `c.2.2.1` unfolds to `OrientationLift.metric g`, `c.2.2.2.1` to `OrientationLift.sphereProjection g`, and `c.2.2.2.2.1` to `OrientationLift.sphereDeck g`. Providers should verify definitional equality cleanly without leaking tuple projections.
  2. **Missing `GE-D1-orbit` edges:** `GE-S2-lift`, `GE-L2.13`, and `GE-S2-cross` should add `GE-D1-orbit` to `statement_inputs` before freezing so `MarkedOrbit` is a declared statement input.
  3. **Typeclass completeness on `OrientationCover`:** Consumer `GE-S3-mark` applies `GE-S2-cross` to `OrientationCover 𝓘(ℝ, B) M`; the lead should verify that `SecondCountableTopology (OrientationCover 𝓘(ℝ, B) M)` is synthesized automatically from `[SecondCountableTopology M]` (just as `ConnectedSpace` is supplied by `OrientationLift.connected ho`).
- **Remaining blockers:** Freezing `GE-D2-return`, `GE-D2-KS`, `GE-X-symplecticReturn`, and `GE-X-contrerasOliveira` (required before freezing `GE-S2-lift`, `GE-L2.13`, `GE-T2.14`, `GE-S2-cross`, and before sketching proofs).
- **Next obligation:** Standing by for bounded proof work on `GE-S2-period`, `GE-S2-lift`, `GE-L2.13`, `GE-T2.14`, and `GE-S2-cross` once frozen and sketched.
