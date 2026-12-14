# Measures Preparation Report: Orientation Double Cover Group (`GE-D2-cover`, `GE-S2-sheet`, `GE-L2.2`, `GE-S2-liouville`)

## Provenance and Input Hashes

- **Worker:** Antigravity / Gemini 4 Neon (Medium) / `default` (`worker_hard`, stage `prepare`, pool index 1 of 2)
- **Orca Task / Dispatch:** `task_a2b278241341` / `ctx_dfccc5590430`
- **Source Lead Provenance:** Task `task_4458ab425f65`, Dispatch `ctx_842d321192f9`, lead Run `run_31f10e353a83`, paper Run `run_cef001381d97`
- **Repository HEAD at inspection:** `8c20bffcc34686de4883be34d3b50c6245ab8c88` (brief generated at `532da4a18817ef40cb6ab7106a2899a637f255e2`)
- **Scope:** Report-only preparation; no Lean, blueprint, or Git edits performed; no Lean proof or tactic blocks included.

| File | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-D2-cover.md` | `65f96be0b93db13178d56c0d9e2da26581a22936835e31c2336a211de05fd3dc` |
| `blueprint/nodes/GE-S2-sheet.md` | `0e3b5fe2fc9b0efd7349e138cb9b3f3028d5b2ae0980f9ab8efed7b48e5f238f` |
| `blueprint/nodes/GE-L2.2.md` | `cfb15a41a332a632b2be7ce7a672ab63c1130d2621656edda7b675e66e001e7e` |
| `blueprint/nodes/GE-S2-liouville.md` | `2c0c405d28a212047a78a4fa2382e51b461b3bdceb7323936179bee9786ba752` |
| `blueprint/nodes/GE-X-liouville.md` | `b28159b1182d7edc0a3e6f8a1ec4af38af72d3fe40db27ba29ba9efd8108aee4` |
| `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean` | `4f9fcd3c2f471228f38c9e3416e28fb33a328c69a64ea2e2e0a3f223cf4a1fd2` |
| `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean` | `22a97a9950173cea24ff0f62d4707fb7740fff247dbe9a1c76934727da54737e` |
| `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean` | `0a2a451808add8dc779d26475d080ad2381c967dafe7824438c56dd667f6da87` |
| `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean` | `8986f29bfd2846a27dd9bd76f76a2c69131afb0b8af233976b821acd687c3daf` |
| `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean` | `6668343c11999290363581d56925223df6fd9c663e0b785fb210945c0ea1f1c5` |
| `formalization/ExternalInputs/SupportApplications.lean` | `146760acedce2bb8d318f640e4e917be4385e3278782658ba6d677fb798c96b7` |
| `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean` | `2ec258029082e3a730d008a0a17fc800d7eb86e376030ead05e23f9535857dfc` |
| `formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean` | `ade325dfa65d6d699563a20300b8d9e1f97c5ae4c53987e01b3248b55851063d` |
| `overleaf/sections/02-preliminaries.tex` | `b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376` |
| `paper/sections/02-preliminaries.tex` | `d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99` |

---

## 1. Existing `GrassmannianEquidistribution` Signatures, Binders, Universes, and Imports

### 1.1 Universe and Typeclass Conventions

Across the strict library, `B : Type u` and `M : Type v` are independent universe-polymorphic variables (written `{B : Type*}` and `{M : Type*}`).
In `TauCeti/Geometry/Manifold/Orientation/Cover/Basic.lean:70-71`:
- `TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M` is an `abbrev` for `VectorBundleOrientationCover B (TangentSpace 𝓘(ℝ, B) : M → Type u) (Fin (Module.finrank ℝ B))`, which lives in **`Type (max u v)`**.
- `TauCeti.Manifold.OrientationCover` automatically supplies `ChartedSpace B`, `IsManifold 𝓘(ℝ, B) n`, `T2Space`, `SigmaCompactSpace`, `CompactSpace`, and `BoundarylessManifold` instances from the corresponding instances on `M`.
- **Critical scoped instances** in `GrassmannianEquidistribution.OrientationLift` (`OrientationLift.lean:58,64`):
  - `OrientationLift.measurable : MeasurableSpace (OrientationCover 𝓘(ℝ, B) M)` (`borel _`)
  - `OrientationLift.borelSpace : BorelSpace (OrientationCover 𝓘(ℝ, B) M)`
  - `OrientationLift.secondCountable : [CompactSpace M] → SecondCountableTopology (OrientationCover 𝓘(ℝ, B) M)`
  These are **`scoped instance`s** inside `GrassmannianEquidistribution.OrientationLift`. Any module stating `area`, `areaProbability`, `admissible`, or `liouville` on `OrientationLift.metric g` must `open scoped GrassmannianEquidistribution.OrientationLift` (and `open scoped GrassmannianEquidistribution.SmoothMetric` for `sphereMeasurable`, `sphereBorel`, `sphere_compact`, `sphereSecondCountable`, `sphereMetrizable`).
- **Nonemptiness gap:** `[Nonempty M]` does **not** automatically synthesize `[Nonempty (OrientationCover 𝓘(ℝ, B) M)]`. Both `Area.lean:61` and `Proof.lean:50` take `[Nonempty (OrientationCover 𝓘(ℝ, B) M)]` as an explicit typeclass binder (whereas `Invariance.lean:43` obtains it via `ConnectedSpace.toNonempty` from `OrientationLift.connected ho`).

### 1.2 `Paper/Definitions/Geometry/OrientationLift.lean`

- **Public imports:**
  - `GrassmannianEquidistribution.Paper.Definitions.Measures.Borel`
  - `GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.LocalIsometry`
  - `GrassmannianEquidistribution.MeasureTheory.Measure.TwoSheeted`
  - `TauCeti.Geometry.Manifold.Orientation.Cover.Smooth`
  - `TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback`
  - `TauCeti.Topology.VectorBundle.Orientation.Cover.Quotient`
- **Common section binders** (`u v` implicit via `Type*`):
  `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]`
  `{M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]`
  (Notation: `IB := 𝓘(ℝ, B)`, `Mc := OrientationCover IB M`, `gu := metric g`.)
- **Declarations in `GrassmannianEquidistribution.OrientationLift`:**
  - `projection (B M) : C(Mc, M)` (`:27`)
  - `deck (B M) : C(Mc, Mc)` (`:31`)
  - `quotient (B M) : IsQuotientCoveringMap (projection B M) ℤˣ` (`:35`)
  - `twoSheeted (B M) : TwoSheeted (projection B M) (deck B M)` (`:39`)
  - `connected [ConnectedSpace M] (h : ¬Orientable IB M) : ConnectedSpace Mc` (`:47`)
  - `secondCountable (B M) [CompactSpace M] : SecondCountableTopology Mc` (`:52`, `scoped instance`)
  - `measurable (B M) : MeasurableSpace Mc` (`:56`, `@[instance_reducible]`, `scoped instance`)
  - `borelSpace (B M) : BorelSpace Mc` (`:62`, omits `[FiniteDimensional ℝ B]`, `scoped instance`)
  - `canonical (B M) [Fact (finrank ℝ B = 2)] : TauCeti.Manifold.Orientation IB Mc (Fin 2)` (`:67`)
  - `invertible (B M) (x : Mc) : (mfderiv IB IB (projection B M) x).IsInvertible` (`:73`, omits `[FiniteDimensional ℝ B]`)
  - `metric (g : SmoothMetric B M) : SmoothMetric B Mc` (`:79`)
  - `projection_isometry (g : SmoothMetric B M) : IsLocalRiemannianIsometry IB IB (projection B M)` (with local `RiemannianBundle` lets for `gu` and `g`) (`:85`)
  - `deck_isometry (g : SmoothMetric B M) : IsLocalRiemannianIsometry IB IB (deck B M)` (`:92`)
  - `sphereProjection (g : SmoothMetric B M) : C((metric g).Sphere, g.Sphere)` (`:103`)
  - `sphereDeck (g : SmoothMetric B M) : C((metric g).Sphere, (metric g).Sphere)` (`:108`)

### 1.3 `MeasureTheory/Measure/TwoSheeted.lean`

- **Public imports:** `GrassmannianEquidistribution.MeasureTheory.Measure.Mixture`, `GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability`, `Mathlib.MeasureTheory.Measure.DiracProba`.
- **Key declarations in `GrassmannianEquidistribution`:**
  - `structure TwoSheeted {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (p : C(X, Y)) (d : C(X, X)) : Prop` (`:22`)
  - `TwoSheeted.lift [MeasurableSpace X] [BorelSpace X] [T2Space X] [CompactSpace X] [T2Space Y] [MeasurableSpace Y] [BorelSpace Y] [HasOuterApproxClosed X] (h : TwoSheeted p d) (μ : ProbabilityMeasure Y) : ProbabilityMeasure X` (`:68`)
  - `TwoSheeted.integral_lift`, `TwoSheeted.map_lift`, `TwoSheeted.deck_lift`, `TwoSheeted.lift_map`, `TwoSheeted.lift_unique`, `TwoSheeted.lift_natural` (`:71–145`).

### 1.4 `Paper/Section02/Lemma_2_2/Area.lean`

- **Public import:** `GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift` (private imports: `TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Covering`, `Mathlib.Algebra.GroupWithZero.Units.Fintype`).
- **Additional section binders:** `[CompactSpace M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] (g : SmoothMetric B M)`.
- **Declarations in `GrassmannianEquidistribution.OrientationLift`:**
  - `map_area : ((metric g).area : Measure Mc).map (projection B M) = (2 : ℝ≥0∞) • (g.area : Measure M)` (`:30`)
  - `area_mass : (metric g).area.mass = 2 * g.area.mass` (`:40`)
  - `deck_area : ((metric g).area : Measure Mc).map (deck B M) = (metric g).area` (`:48`)
  - With `[Nonempty M] [Nonempty (OrientationCover 𝓘(ℝ, B) M)]`:
    - `map_areaProbability : (metric g).areaProbability.map (projection B M) = g.areaProbability` (`:63`)
  - With additionally `[T2Space M]`:
    - `area_lift : (twoSheeted B M).lift g.areaProbability = (metric g).areaProbability` (`:79`)

### 1.5 `Paper/Section02/Lemma_2_2/Directions.lean`

- **Public import:** `GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift`.
- **Declarations in `GrassmannianEquidistribution.OrientationLift`** (base binders + `(g : SmoothMetric B M)`):
  - `sphereProjection_deck (z : (metric g).Sphere) : sphereProjection g (sphereDeck g z) = sphereProjection g z` (`:27`)
  - `sphereTwoSheeted : TwoSheeted (sphereProjection g) (sphereDeck g)` (`:39`)
  - `sphereProjection_reverse (z : (metric g).Sphere) : sphereProjection g ((metric g).reverse z) = g.reverse (sphereProjection g z)` (`:60`)
  - `sphereDeck_reverse (z : (metric g).Sphere) : sphereDeck g ((metric g).reverse z) = (metric g).reverse (sphereDeck g z)` (`:66`)
  - With `[CompactSpace M] [T2Space M]`:
    - `sphereProjection_flow (t : ℝ) (z : (metric g).Sphere) : sphereProjection g ((metric g).flow t z) = g.flow t (sphereProjection g z)` (`:73`)
    - `sphereDeck_flow (t : ℝ) (z : (metric g).Sphere) : sphereDeck g ((metric g).flow t z) = (metric g).flow t (sphereDeck g z)` (`:79`)

### 1.6 `Paper/Section02/Lemma_2_2/Proof.lean`

- **Public imports:** `GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Area`, `GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Directions`, `GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville` (private import: `...UnitTangent.AngularIsometry`).
- **Declarations in `GrassmannianEquidistribution.OrientationLift`** (base binders + `(g : SmoothMetric B M)`):
  - `map_angular [Fact (finrank ℝ B = 2)] (x : Mc) : ((metric g).angular x).map (sphereProjection g) = g.angular (projection B M x)` (`:29`)
  - With `[CompactSpace M] [T2Space M]`:
    - `lift_integral (μ : ProbabilityMeasure g.Sphere) (f : C((metric g).Sphere, ℝ)) (s : g.Sphere → (metric g).Sphere) (hs : Function.RightInverse s (sphereProjection g)) : ∫ z, f z ∂((sphereTwoSheeted g).lift μ : Measure (metric g).Sphere) = ∫ z, (f (s z) + f (sphereDeck g (s z))) / 2 ∂(μ : Measure g.Sphere)` (`:43`)
  - With additionally `[SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] [Nonempty (OrientationCover 𝓘(ℝ, B) M)]`:
    - `lift_admissible {μ : ProbabilityMeasure g.Sphere} (h : μ ∈ g.admissible) : (sphereTwoSheeted g).lift μ ∈ (metric g).admissible` (`:52`)
    - `map_admissible {ν : ProbabilityMeasure (metric g).Sphere} (h : ν ∈ (metric g).admissible) : ν.map (sphereProjection g) ∈ g.admissible` (`:66`)
  - With additionally `[Fact (finrank ℝ B = 2)]`:
    - `map_liouville : (metric g).liouville.map (sphereProjection g) = g.liouville` (`:86`)
    - `uniqueness_descends (hu : (metric g).admissible = {(metric g).liouville}) : g.admissible = {g.liouville}` (`:95`)

### 1.7 `Paper/Section02/Lemma_2_1/Invariance.lean`, `Paper/External/Liouville.lean`, and `ExternalInputs/`

- **`Paper/External/Liouville.lean`** (public imports: `...Measures.Liouville`, `...Surface.Oriented`):
  - `External.liouvilleIntegral (g : SmoothMetric B M) (F : C(g.Sphere, ℝ)) : ℝ` (`:35`)
  - `External.Liouville (B M) : Prop` (`:41`):
    `Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) → ∀ (g : SmoothMetric B M) (t : ℝ) (F : C(g.Sphere, ℝ)), liouvilleIntegral g (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) = liouvilleIntegral g F`
  - `SmoothMetric.liouville_admissible_oriented (hl : External.Liouville B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)) : g.liouville ∈ g.admissible` (`:70`)
- **`Paper/Section02/Lemma_2_1/Invariance.lean`** (public imports: `...Lemma_2_2.Proof`, `...External.Liouville`):
  - Binders: `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (g : SmoothMetric B M)`.
  - `SmoothMetric.orientation_of_orientable (h : TauCeti.Orientable IB M) : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2))` (`:32`)
  - `SmoothMetric.liouville_admissible (hl : External.Liouville B M) (hu : ∀ [ConnectedSpace Mc], External.Liouville B Mc) : g.liouville ∈ g.admissible` (`:37`)
- **`ExternalInputs/Liouville.lean:29`:** `ExternalInputs.liouville (B M) : External.Liouville B M` (`by sorry` stub).
- **`ExternalInputs/SupportApplications.lean:29`:** `ExternalInputs.liouville_mem (g : SmoothMetric B M) : g.liouville ∈ g.admissible` (discharges `hl` and `hu` via `ExternalInputs.liouville B M` and `ExternalInputs.liouville B Mc`).

---

## 2. Recommended Frozen Declarations in `GrassmannianYangyang`

### 2.1 `GE-D2-cover`: Single Frozen Declaration and `consumer-uses` Probes

#### Design Choice

`GE-D2-cover` defines five coupled objects ($p : \widehat M \to M$, deck involution $\tau$, pullback metric $\widehat g = p^* g$, induced unit-bundle projection $\Pi : S_{\widehat g}\widehat M \to S_g M$, and equal-weight probability lift $\widehat\mu$). Because `check_blueprint.py` fingerprints a single `lean_target`, there are two options:

1. **Recommended — Bundled transparent `abbrev` returning a `structure` (`GrassmannianYangyang.orientationCover`):**
   Define a data structure `OrientationCoverData` (in the same frozen module) whose fields are `projection`, `deck`, `metric`, `sphereProjection`, `sphereDeck`, and `measureLift`, and freeze the single `abbrev GrassmannianYangyang.orientationCover` returning the concrete `OrientationLift` values.
   - *Why recommended:* `lean_fingerprint` hashes **all** components mentioned in `GE-D2-cover.md` (`p`, `τ`, `ĝ`, `Π`, `τ_S`, and `μ̂`) as a single contract; because `orientationCover` is a transparent `abbrev`, `(orientationCover g).metric` is definitionally equal to `OrientationLift.metric g`, `(orientationCover g).sphereProjection` is defeq to `OrientationLift.sphereProjection g`, and `(orientationCover g).measureLift μ` is defeq to `(OrientationLift.sphereTwoSheeted g).lift μ`.
   - Putting `[CompactSpace M] [T2Space M] [SecondCountableTopology M]` only on the `measureLift` field keeps `orientationCover g` usable even in contexts without compactness (e.g., `AnalyticMetric.lean`).
   - Also export `scoped instance` (or keep `open scoped GrassmannianEquidistribution.OrientationLift`) and a `scoped instance` deriving `Nonempty (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)` from `[Nonempty M]` (via `(OrientationLift.twoSheeted B M).surjective`), so downstream statements over `(orientationCover g).metric` do not need a redundant `[Nonempty (OrientationCover 𝓘(ℝ, B) M)]` binder!
2. **Simpler alternative (if lead prefers no wrapper structure):**
   Freeze `abbrev GrassmannianYangyang.orientationLiftMetric` pointing directly to `OrientationLift.metric`, and rely on `public import` of `OrientationLift` + `Lemma_2_2.Directions` for `projection`, `deck`, `sphereProjection`, `sphereDeck`, and `(sphereTwoSheeted g).lift`. *Downside:* `projection`, `deck`, `sphereProjection`, and `measureLift` would not appear in `GE-D2-cover`'s `lean_fingerprint`.

#### Recommended Frozen Module: `GrassmannianYangyang.Frozen.Measures.OrientationCover`

- **Target:** `lean_target: GrassmannianYangyang.orientationCover`, `lean_module: GrassmannianYangyang.Frozen.Measures.OrientationCover`
- **Public imports:**
  - `GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift`
  - `GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Directions`
  - `GrassmannianYangyang.Frozen.Geometry.SmoothMetric`
  - `GrassmannianYangyang.Frozen.Geometry.UnitSphere`

```lean
open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang

universe u v

/-- Bundled orientation double cover data for a smooth metric `g`:
base projection `p`, base deck involution `τ`, pullback metric `ĝ = p* g`,
induced unit-sphere covering `Π` and sphere deck involution `τ_S`,
and equal-weight probability lift `μ ↦ μ̂`. -/
structure OrientationCoverData
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) where
  projection : C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M, M)
  deck : C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M,
    TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
  metric : SmoothMetric B (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)
  sphereProjection : C(UnitSphere metric, UnitSphere g)
  sphereDeck : C(UnitSphere metric, UnitSphere metric)
  measureLift :
    [CompactSpace M] → [T2Space M] → [SecondCountableTopology M] →
    ProbabilityMeasure (UnitSphere g) → ProbabilityMeasure (UnitSphere metric)

abbrev orientationCover
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) : OrientationCoverData g where
  projection := GrassmannianEquidistribution.OrientationLift.projection B M
  deck := GrassmannianEquidistribution.OrientationLift.deck B M
  metric := GrassmannianEquidistribution.OrientationLift.metric g
  sphereProjection := GrassmannianEquidistribution.OrientationLift.sphereProjection g
  sphereDeck := GrassmannianEquidistribution.OrientationLift.sphereDeck g
  measureLift := fun μ ↦ (GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted g).lift μ
```

*(Note: If the lead adopts the `scoped instance` for `Nonempty (OrientationCover 𝓘(ℝ, B) M)` from `[Nonempty M]`, verify via `check_blueprint.py --review GE-D2-cover` that `consumer-uses` elaborates cleanly.)*

#### Required `consumer-uses` Probes for `GE-D2-cover`

Downstream consumers of `GE-D2-cover` (`GE-S2-sheet`, `GE-L2.2`, `GE-L2.13`, `GE-S2-period`, `GE-S2-lift`, `GE-S3-cover`, `GE-S3-descend`, `GE-S3-C2`, `GE-S3-approx`, `GE-S3-mark`, `GE-S3-open`, `GE-S4-axes`, `GE-S4-density`, `GE-S4-pair`, `GE-S6-Hopf`) require the following operations to elaborate directly from `GrassmannianYangyang.Frozen.Measures.OrientationCover`:

1. **Base covering projection & deck involution** (`GE-S2-sheet`, `GE-L2.2`, `GE-S4-axes`, `GE-S4-density`, `GE-S4-pair`):
   - `(orientationCover g).projection : C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M, M)`
   - `(orientationCover g).deck : C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M, TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)`
2. **Pullback smooth metric & manifold/measure instances upstairs** (`GE-S2-sheet`, `GE-L2.2`, `GE-L2.13`, `GE-S3-C2`, `GE-S3-approx`, `GE-S3-mark`, `GE-S3-open`, `GE-S3-descend`, `GE-S6-Hopf`):
   - `(orientationCover g).metric : SmoothMetric B (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)`
   - `CompactSpace`, `T2Space`, `SecondCountableTopology`, `MeasurableSpace`, `BorelSpace` on `TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M` (via `open scoped GrassmannianEquidistribution.OrientationLift`)
   - Connectedness when nonorientable: `GrassmannianEquidistribution.OrientationLift.connected` (`[ConnectedSpace M] → ¬ TauCeti.Orientable 𝓘(ℝ, B) M → ConnectedSpace (OrientationCover 𝓘(ℝ, B) M)`)
   - Canonical orientation upstairs: `GrassmannianEquidistribution.OrientationLift.canonical B M : TauCeti.Manifold.Orientation 𝓘(ℝ, B) (OrientationCover 𝓘(ℝ, B) M) (Fin 2)`
3. **Induced unit-bundle projection & sphere deck involution** (`GE-S2-sheet`, `GE-L2.2`, `GE-L2.13`, `GE-S2-period`, `GE-S2-lift`, `GE-S3-cover`):
   - `(orientationCover g).sphereProjection : C(UnitSphere (orientationCover g).metric, UnitSphere g)`
   - `(orientationCover g).sphereDeck : C(UnitSphere (orientationCover g).metric, UnitSphere (orientationCover g).metric)`
4. **Equal-weight measure lift & integration against continuous tests** (`GE-S2-sheet`, `GE-L2.2`, `GE-S3-cover`, `GE-S3-descend`):
   - `(orientationCover g).measureLift μ : ProbabilityMeasure (UnitSphere (orientationCover g).metric)`
   - `∫ z, F z ∂((orientationCover g).measureLift μ : Measure (UnitSphere (orientationCover g).metric))` for `F : C(UnitSphere (orientationCover g).metric, ℝ)`
   - `((orientationCover g).measureLift μ).map (orientationCover g).sphereProjection : ProbabilityMeasure (UnitSphere g)`

### 2.2 `GE-S2-sheet`: Frozen Theorem Signature

- **Module:** `GrassmannianYangyang.Frozen.Measures.SheetLift`
- **Target:** `GrassmannianYangyang.orientationSheetLift`
- **Public imports:**
  - `GrassmannianYangyang.Frozen.Measures.OrientationCover`
  - `GrassmannianYangyang.Frozen.Geometry.Area`
  - `GrassmannianYangyang.Frozen.Geometry.GeodesicFlow`
  - `GrassmannianYangyang.Frozen.Geometry.Reversal`
  - `GrassmannianYangyang.Frozen.Geometry.Admissible`
  - `GrassmannianYangyang.Frozen.Geometry.Liouville`
- **Exact signature** (using `open scoped GrassmannianEquidistribution.SmoothMetric GrassmannianEquidistribution.OrientationLift`):

```lean
theorem orientationSheetLift
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [Nonempty M] [Nonempty (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (∀ (μ : ProbabilityMeasure (UnitSphere g)) (f : C(UnitSphere c.metric, ℝ))
        (s : UnitSphere g → UnitSphere c.metric),
        Function.RightInverse s c.sphereProjection →
        ∫ z, f z ∂(c.measureLift μ : Measure (UnitSphere c.metric)) =
          ∫ z, (f (s z) + f (c.sphereDeck (s z))) / 2 ∂(μ : Measure (UnitSphere g))) ∧
    (∀ μ : ProbabilityMeasure (UnitSphere g),
        (c.measureLift μ).map c.sphereProjection = μ) ∧
    ((area c.metric).mass = 2 * (area g).mass) ∧
    (∀ (t : ℝ) (z : UnitSphere c.metric),
        c.sphereProjection (geodesicFlow c.metric t z) =
          geodesicFlow g t (c.sphereProjection z)) ∧
    (∀ z : UnitSphere c.metric,
        c.sphereProjection (reversal c.metric z) = reversal g (c.sphereProjection z)) ∧
    (∀ {μ : ProbabilityMeasure (UnitSphere g)},
        μ ∈ admissible g → c.measureLift μ ∈ admissible c.metric) ∧
    ((liouville c.metric).map c.sphereProjection = liouville g)
```

*(Note: If `[Nonempty (OrientationCover 𝓘(ℝ, B) M)]` is provided as a `scoped instance` in `OrientationCover.lean`, that explicit binder can be dropped from both `orientationSheetLift` and `orientationDoubleCover`.)*

### 2.3 `GE-L2.2`: Frozen Theorem Signature

- **Module:** `GrassmannianYangyang.Frozen.Measures.OrientationDoubleCover`
- **Target:** `GrassmannianYangyang.orientationDoubleCover`
- **Public imports:**
  - `GrassmannianYangyang.Frozen.Measures.OrientationCover`
  - `GrassmannianYangyang.Frozen.Geometry.Admissible`
  - `GrassmannianYangyang.Frozen.Geometry.Area`
  - `GrassmannianYangyang.Frozen.Geometry.AreaProbability`
  - `GrassmannianYangyang.Frozen.Geometry.BaseProjection`
  - `GrassmannianYangyang.Frozen.Geometry.Liouville`
- **Exact signature:**

```lean
theorem orientationDoubleCover
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [Nonempty M] [Nonempty (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (∀ {μ : ProbabilityMeasure (UnitSphere g)},
        μ ∈ admissible g →
        c.measureLift μ ∈ admissible c.metric ∧
        (c.measureLift μ).map (baseProjection c.metric) = areaProbability c.metric ∧
        (c.measureLift μ).map c.sphereProjection = μ) ∧
    ((area c.metric).mass = 2 * (area g).mass) ∧
    (∀ {ν : ProbabilityMeasure (UnitSphere c.metric)},
        ν ∈ admissible c.metric → ν.map c.sphereProjection ∈ admissible g) ∧
    ((liouville c.metric).map c.sphereProjection = liouville g) ∧
    (admissible c.metric = {liouville c.metric} → admissible g = {liouville g})
```

### 2.4 `GE-S2-liouville`: Frozen Theorem Signature

- **Module:** `GrassmannianYangyang.Frozen.Measures.LiouvilleAdmissible`
- **Target:** `GrassmannianYangyang.liouville_mem_admissible`
- **Public imports:**
  - `GrassmannianYangyang.Frozen.Geometry.Admissible`
  - `GrassmannianYangyang.Frozen.Geometry.Liouville`
- **Exact signature:**

```lean
theorem liouville_mem_admissible
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M]
    (g : SmoothMetric B M) :
    liouville g ∈ admissible g
```

*(Note: `[ConnectedSpace M]` already provides `[Nonempty M]` via `ConnectedSpace.toNonempty`, and is required in the proof to obtain `ConnectedSpace (OrientationCover 𝓘(ℝ, B) M)` via `OrientationLift.connected` when `M` is nonorientable.)*

---

## 3. Statement/Input Discrepancies, Gaps, and `GE-X-liouville` Connection

### 3.1 Discrepancies vs. `overleaf/sections/02-preliminaries.tex:36-59` and `paper/sections/02-preliminaries.tex:26-38`

1. **Nonorientability hypothesis omitted in Lean:**
   Both TeX passages begin with *"Suppose $M$ is nonorientable"* / *"If $M$ is nonorientable"*, whereas `OrientationLift` works for arbitrary smooth $M$ (without `¬ TauCeti.Orientable 𝓘(ℝ, B) M`). Only `OrientationLift.connected` requires `¬ TauCeti.Orientable 𝓘(ℝ, B) M` (and `[ConnectedSpace M]`). This is a strict generalization at the statement level of `GE-D2-cover`, `GE-S2-sheet`, and `GE-L2.2`.
2. **Sum over two preimages vs. right-inverse + deck formula:**
   Both TeX passages write $\frac{1}{2}\sum_{\Pi(\widehat x,\widehat v)=(x,v)} \psi(\widehat x,\widehat v)$, whereas `OrientationLift.lift_integral` (`Proof.lean:43`) expresses this as `(f (s z) + f (sphereDeck g (s z))) / 2` for any `Function.RightInverse s (sphereProjection g)`. By `TwoSheeted.fiber` and `TwoSheeted.free`, `{s z, sphereDeck g (s z)}` is the exact 2-element fiber over `z`, so the formulas are mathematically identical without requiring a measurable global section or `Fintype` fiber instance.
3. **Converse pushforward `map_admissible` absent from TeX statement of Lemma 2.2:**
   Neither `overleaf:36-59` nor `paper:26-38` explicitly states $\nu \in \mathcal P_{\widehat g} \implies \Pi_*\nu \in \mathcal P_g$ in Lemma 2.2, though `Proof.lean:66` proves `map_admissible` and both `uniqueness_descends` (`Proof.lean:106`) and `GE-S2-liouville` (`Invariance.lean:45`) depend on it. Including it as a conjunct in `GE-L2.2` keeps `GE-S2-liouville` cleanly modular on `GE-L2.2`.
4. **Missing `statement_inputs` in `blueprint/nodes/GE-L2.2.md`:**
   `GE-L2.2.md` lists `statement_inputs: [GE-D2-cover, GE-D1-admissible, GE-D1-normal, GE-D1-liouville]`, omitting `GE-D1-base` (`baseProjection`, needed for $\widehat\pi_*\widehat\mu$) and `GE-D1-area` (`area`, needed for $A_{\widehat g} = 2 A_g$ in `dA_{\widehat g}/(2A_g) = dA_{\widehat g}/A_{\widehat g}`). Both `GE-D1-base` (accepted) and `GE-D1-area` (statement-frozen) are already frozen in `geometry`.
5. **Incomplete Lean correspondence in `blueprint/nodes/GE-D2-cover.md`:**
   `GE-D2-cover.md` omits `OrientationLift.projection` (`OrientationLift.lean:27`), `OrientationLift.sphereDeck` (`OrientationLift.lean:108`), `OrientationLift.sphereTwoSheeted` (`Lemma_2_2/Directions.lean:39`), and `TwoSheeted.lift` (`TwoSheeted.lean:68`), all of which are needed to represent the full statement of `GE-D2-cover`.
6. **Overlap between `GE-S2-sheet` and `GE-L2.2`:**
   `GE-S2-sheet.md` already includes $\mu \in \mathcal P_g \implies \widehat\mu \in \mathcal P_{\widehat g}$ and $\Pi_* m_{\widehat g} = m_g$ alongside the sheet-averaging, flow/reversal intertwining, and area-factor claims; `GE-L2.2` adds the explicit base-projection identity, `map_admissible`, and `uniqueness_descends`.
7. **Scoped instances and `Nonempty (OrientationCover 𝓘(ℝ, B) M)`:**
   Any consumer writing `area`, `areaProbability`, `admissible`, or `liouville` on `(orientationCover g).metric` must open `scoped GrassmannianEquidistribution.OrientationLift` (and `scoped GrassmannianEquidistribution.SmoothMetric`) and have `Nonempty (OrientationCover 𝓘(ℝ, B) M)` available.

### 3.2 Connection Between `GE-S2-liouville` and `GE-X-liouville`

- **Status and conditional dependency:** `GE-X-liouville` (`blueprint/nodes/GE-X-liouville.md`, package `literature`, `external: true`, currently `statement-specified`) is the external stub for PSU §3.6 (pp. 85–87, invariance of unnormalized $dA_g\,d\theta$ on closed connected oriented surfaces). In `GrassmannianEquidistribution`, `SmoothMetric.liouville_admissible` (`Invariance.lean:37`) parameterizes over `hl : External.Liouville B M` and `hu : ∀ [ConnectedSpace Mc], External.Liouville B Mc`, while `ExternalInputs.liouville_mem` (`SupportApplications.lean:29`) instantiates both with `ExternalInputs.liouville`.
- **In `GrassmannianYangyang`:** `GE-S2-liouville` (`liouville_mem_admissible`) should **not** take `External.Liouville` as a hypothesis; it takes `GE-X-liouville` as a `proof_input`, matching `ExternalInputs.liouville_mem` and marking `GE-S2-liouville` as conditional on `GE-X-liouville`.
- **Critical universe-polymorphism requirement on `GE-X-liouville`:**
  In the nonorientable branch of `GE-S2-liouville`, `OrientationLift.connected ho` supplies `ConnectedSpace (OrientationCover 𝓘(ℝ, B) M)` and `OrientationLift.canonical B M` supplies `Orientation 𝓘(ℝ, B) (OrientationCover 𝓘(ℝ, B) M) (Fin 2)`. Because `OrientationCover 𝓘(ℝ, B) M : Type (max u v)` when `B : Type u` and `M : Type v`, **`GE-X-liouville` MUST be frozen with two independent universe parameters `u v`** (`{B : Type u}` and `{M : Type v}`) so `GE-S2-liouville` can instantiate it at `(u, v)` on `M` and at `(u, max u v)` on `OrientationCover 𝓘(ℝ, B) M`.
- **Proof route for `GE-S2-liouville` once `GE-X-liouville` and `GE-L2.2` are frozen:**
  1. Case split on `TauCeti.Orientable 𝓘(ℝ, B) M`.
  2. If orientable: obtain an orientation via `SmoothMetric.orientation_of_orientable`, and apply `SmoothMetric.liouville_admissible_oriented` to `GE-X-liouville` at `(B, M)`.
  3. If nonorientable: obtain `ConnectedSpace (OrientationCover 𝓘(ℝ, B) M)` via `OrientationLift.connected`, apply `SmoothMetric.liouville_admissible_oriented` to `GE-X-liouville` at `(B, OrientationCover 𝓘(ℝ, B) M)` with `OrientationLift.canonical B M` to get `liouville ĝ ∈ admissible ĝ`, and push down via `GE-L2.2`'s `map_liouville` and `map_admissible` conjuncts.

---

## 4. Recommended Order, Blockers, and Next Obligation

1. **Ready to freeze now:**
   - `GE-D2-cover` (all `statement_inputs` `[GE-D1-metric, GE-D1-sphere]` are `accepted`; needs independent statement review before freeze).
   - `GE-S2-liouville` (all `statement_inputs` `[GE-D1-admissible, GE-D1-liouville]` are `accepted`; can be frozen in parallel with `GE-D2-cover`, though its proof waits on `GE-X-liouville` and `GE-L2.2`).
2. **Blocked until `GE-D2-cover` freezes:**
   - `GE-S2-sheet` (also check `statement_inputs` for `GE-D1-normal` if `area_lift` is included) and `GE-L2.2` (recommend adding `GE-D1-base` and `GE-D1-area` to `statement_inputs`).
3. **Cross-package blocker for proving `GE-S2-liouville`:**
   - `GE-X-liouville` (`literature` package) must be frozen as a `u, v`-universe-polymorphic external theorem stub before `GE-S2-liouville` can be sketched/proved.
4. **Next named obligation:** Stand by for bounded proof or follow-up preparation on orientation-cover nodes once `GE-D2-cover` freezes.
