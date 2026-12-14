# Preparation Report: `measures-weak-disint-prepare`

- **Worker**: `antigravity` / Gemini 4 Neon (Low) / `default`, role `worker_routine`, stage `prepare`, pool index 1
- **Task / Dispatch**: `task_5aab18756269` / `ctx_423f07c4fb06` (source lead `task_4458ab425f65`, `ctx_842d321192f9`, lead Run `run_31f10e353a83`)
- **Main HEAD**: `532da4a18817ef40cb6ab7106a2899a637f255e2`
- **Targets**: `GE-S2-cont`, `GE-S2-weak`, `GE-S2-graph`, `GE-S2-generator`, `GE-S2-disint`, `GE-L2.1`
- **Input hashes (main HEAD `532da4a18817`)**:
  - `blueprint/nodes/GE-S2-cont.md`: `e887b0b816632b59`
  - `blueprint/nodes/GE-S2-weak.md`: `b375c736ef004f42`
  - `blueprint/nodes/GE-S2-graph.md`: `74d7c5252cdd9d14`
  - `blueprint/nodes/GE-S2-generator.md`: `2b2432d22d5fbfd1` (updated in commit `59d0375b9`)
  - `blueprint/nodes/GE-S2-disint.md`: `cf86ce73edd6dd7f`
  - `blueprint/nodes/GE-L2.1.md`: `23f2d8eb00c96fca`
  - `paper/main.pdf`: `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`

---

## 1. Exact Signatures, Binders, Universes, and Imports in `GrassmannianEquidistribution`

All `GrassmannianEquidistribution` files use implicit `Type*` universe polymorphism (`u_1, u_2` for `B, M`, plus `u_3` for `E` or `Y` where applicable) and `open scoped ContDiff Manifold TauCeti.MetricCInfty Topology`.

### 1.1 `GE-S2-cont`

- **`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean`**
  - Public imports: `GrassmannianEquidistribution.Paper.Definitions.Measures.Borel`
  - Namespace: `GrassmannianEquidistribution.SmoothMetric`
  - Section binders: `{B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]`
  - `continuous_area` (L47):
    ```lean
    theorem continuous_area (B M) (k : ℕ∞) :
        letI := chartCkTopology (I := 𝓘(ℝ, B)) (M := M) k
        Continuous (fun g : SmoothMetric B M ↦ g.area)
    ```
  - `continuous_areaProbability` (L57):
    ```lean
    theorem continuous_areaProbability (B M) [Nonempty M] :
        Continuous (fun g : SmoothMetric B M ↦ g.areaProbability)
    ```
    (Uses the scoped `TauCeti.MetricCInfty` topology on `SmoothMetric B M`, i.e., `chartCkTopology ⊤`.)

- **`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Liouville.lean`**
  - Public imports: `GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.AngularFrame`, `GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Area`
  - Namespace: `GrassmannianEquidistribution.SmoothMetric`
  - Section binders: `{B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [Fact (finrank ℝ B = 2)] (r : SmoothMetric B M) [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]`
  - `continuous_liouville_reference` (L88):
    ```lean
    theorem continuous_liouville_reference :
        Continuous (fun g : SmoothMetric B M ↦ g.liouville.map (g.radial r))
    ```

### 1.2 `GE-S2-weak`

- **`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean`**
  - Public imports: `GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial`, `TauCeti.Dynamics.Flow.Conjugacy`
  - Namespace: `GrassmannianEquidistribution.SmoothMetric`
  - Section binders: `{B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] (r : SmoothMetric B M)`
  - `radialFlow` (L31): `def radialFlow (g : SmoothMetric B M) : Flow ℝ r.Sphere := (g.radial r).conjFlow g.flow`
  - `continuous_radialFlow` (L53):
    ```lean
    theorem continuous_radialFlow (k : ℕ∞) (hk : 1 ≤ k) :
        letI := chartCkTopology (I := 𝓘(ℝ, B)) (M := M) k
        Continuous (fun p : SmoothMetric B M × ℝ × r.Sphere ↦ r.radialFlow p.1 p.2.1 p.2.2)
    ```
  - `continuous_radial_time` (L67):
    ```lean
    theorem continuous_radial_time (t : ℝ) :
        Continuous (fun p : SmoothMetric B M × r.Sphere ↦ r.radialFlow p.1 t p.2)
    ```

- **`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean`**
  - Public imports: `GrassmannianEquidistribution.MeasureTheory.Measure.Parametric`, `GrassmannianEquidistribution.Paper.Admissible`
  - Namespace: `GrassmannianEquidistribution`
  - `weak_limits_invariant` (L27):
    ```lean
    theorem weak_limits_invariant
        {G M Y : Type*} [TopologicalSpace G] [TopologicalSpace M] [TopologicalSpace Y]
        [MeasurableSpace M] [BorelSpace M] [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
        {φ : G → Flow ℝ Y} {R : C(Y, Y)} {g : G} {a : ℕ → G}
        [T2Space (FiniteMeasure Y)]
        (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2)
        {ν : FiniteMeasure Y} {μ : ℕ → FiniteMeasure Y} (ha : Tendsto a atTop (𝓝 g))
        (hμ : Tendsto μ atTop (𝓝 ν)) (π : C(Y, M))
        (hf : ∀ t j, (μ j).map (φ (a j) t) = μ j) (hr : ∀ j, (μ j).map R = μ j) :
        Tendsto (fun j ↦ (μ j).map π) atTop (𝓝 (ν.map π)) ∧
          (∀ t, ν.map (φ g t) = ν) ∧ ν.map R = ν
    ```

- **`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean`**
  - Public imports: `GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville`, `...Lemma_2_1.RadialFlow`, `...Lemma_2_1.Area`, `...Lemma_2_1.Proof`
  - Namespace: `GrassmannianEquidistribution.SmoothMetric`
  - Section binders: `{B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]` (with `omit [Nonempty M]` on `weak_limit_varying_metric`), `(r g : SmoothMetric B M)`
  - `weak_limit_varying_metric` (L106):
    ```lean
    theorem weak_limit_varying_metric {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g))
        {μ : ℕ → FiniteMeasure r.Sphere} {ν : FiniteMeasure r.Sphere}
        (hμ : Tendsto μ atTop (𝓝 ν)) (h : ∀ t j, (μ j).map (r.radialFlow (a j) t) = μ j)
        (hr : ∀ j, (μ j).map r.reverse = μ j) :
        Tendsto (fun j ↦ (μ j).map r.base) atTop (𝓝 (ν.map r.base)) ∧
          (∀ t, ν.map (r.radialFlow g t) = ν) ∧ ν.map r.reverse = ν
    ```

### 1.3 `GE-S2-graph`

- **`Paper/Section02/Lemma_2_1/Proof.lean`**
  - `admissible_closed_graph` (L43):
    ```lean
    theorem admissible_closed_graph
        {G M Y : Type*} [TopologicalSpace G] [TopologicalSpace M] [TopologicalSpace Y]
        [MeasurableSpace M] [BorelSpace M] [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
        {φ : G → Flow ℝ Y} {area : G → ProbabilityMeasure M}
        [T2Space (ProbabilityMeasure Y)] [T2Space (ProbabilityMeasure M)]
        (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2)
        (ha : Continuous area) (R : C(Y, Y)) (π : C(Y, M)) :
        IsClosed {p : G × ProbabilityMeasure Y |
          p.2 ∈ admissibleProbabilities (φ p.1) R π (area p.1)}
    ```
  - `isCompact_admissible` (L63):
    ```lean
    theorem isCompact_admissible [T2Space Y] (ψ : Flow ℝ Y)
        (R : C(Y, Y)) (π : C(Y, M)) (b : ProbabilityMeasure M) :
        IsCompact (admissibleProbabilities ψ R π b)
    ```
- **`Paper/Section02/Lemma_2_1/Reference.lean`**
  - `referenceAdmissible` (L34): `def referenceAdmissible (r g : SmoothMetric B M) : Set (ProbabilityMeasure r.Sphere) := admissibleProbabilities (r.radialFlow g) r.reverse r.base g.areaProbability`
  - `reference_closed_graph` (L87):
    ```lean
    theorem reference_closed_graph :
        IsClosed {p : SmoothMetric B M × ProbabilityMeasure r.Sphere |
          p.2 ∈ r.referenceAdmissible p.1}
    ```
  - `compact_admissible` (L93): `theorem compact_admissible : IsCompact g.admissible`
  - `compact_referenceAdmissible` (L96): `theorem compact_referenceAdmissible : IsCompact (r.referenceAdmissible g)`
  - `reference_weak_limit` (L99):
    ```lean
    theorem reference_weak_limit {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g))
        {μ : ℕ → ProbabilityMeasure r.Sphere} {ν : ProbabilityMeasure r.Sphere}
        (hμ : Tendsto μ atTop (𝓝 ν)) (h : ∀ j, μ j ∈ r.referenceAdmissible (a j)) :
        ν ∈ r.referenceAdmissible g
    ```

### 1.4 `GE-S2-generator`

- **`formalization/GrassmannianEquidistribution/Dynamics/Flow/Generator.lean`**
  - Public imports: `Mathlib.Dynamics.Flow`, `Mathlib.Analysis.Calculus.ParametricIntegral`, `Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap`
  - `integral_generator_eq_zero` (L25):
    ```lean
    theorem integral_generator_eq_zero
        {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
        {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SecondCountableTopology E]
        {μ : Measure Y} [IsFiniteMeasure μ] {φ : Flow ℝ Y} {f g : Y → E}
        (hi : ∀ t, μ.map (φ t) = μ) (hf : Continuous f) (hg : Continuous g)
        (hd : ∀ y, HasDerivAt (fun t ↦ f (φ t y)) (g y) 0) :
        ∫ y, g y ∂μ = 0
    ```
- **`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean`**
  - Public imports: `...Paper.Definitions.Fourier.Transport`, `...Paper.Section02.Lemma_2_5.FirstIntegral`, `...Dynamics.Flow.Generator`
  - Namespace: `GrassmannianEquidistribution.Surface`
  - `integral_flowDerivative_zero` (L72):
    ```lean
    theorem integral_flowDerivative_zero
        {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
        {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
        [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
        [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
        {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
        {f : UnitTangent 𝓘(ℝ, B) M → ℂ}
        [CompactSpace M] [T2Space M]
        [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
        {μ : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure μ]
        (hi : ∀ t, μ.map (UnitTangent.flow 𝓘(ℝ, B) M t) = μ) (h : SmoothTest o f) :
        ∫ z, flowDerivative f z ∂μ = 0
    ```
- **`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean`**
  - Public imports: `...Geometry.Manifold.Riemannian.UnitTangent`, `TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology`, `TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Nondegenerate.Christoffel`
  - `metricSpray` (L60): `def metricSpray (g : G) (z : TangentBundle IE M) : TangentSpace (IE).tangent z`
  - `continuous_metricSpray` (L91):
    ```lean
    theorem continuous_metricSpray (k : ℕ∞) (hk : 1 ≤ k) :
        letI := chartCkTopology (I := IE) (M := M) k
        Continuous (fun p : G × TangentBundle IE M ↦
          (⟨p.2, metricSpray p.1 p.2⟩ : TangentBundle (IE).tangent (TangentBundle IE M)))
    ```
  - `continuous_metricSprayFlow` (L125): joint continuity of `metricSprayFlow` on `G × ℝ × TangentBundle IE M` in `chartCkTopology k` ($1 \le k$).

### 1.5 `GE-S2-disint`

- **`formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Disintegration.lean`**
  - Public imports: `Mathlib.MeasureTheory.Measure.ProbabilityMeasure`, `Mathlib.Probability.Kernel.CondDistrib`
  - `fiberKernel` (L24): `def fiberKernel {Y X : Type*} [MeasurableSpace Y] [StandardBorelSpace Y] [MeasurableSpace X] (π : Y → X) (μ : ProbabilityMeasure Y) : Kernel X Y`
  - `fiberKernel_markov` (L28), `fiberKernel_comp` (L33), `ae_fiberKernel` (L39), `fiberKernel_concentrated` (L44), `fiberKernel_map` (L57), `bind_fiberKernel` (L72), `integral_fiberKernel` (L76).
- **`formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean`**
  - Public imports: `GrassmannianEquidistribution.MeasureTheory.Measure.Disintegration`, `GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville`
  - Namespace: `GrassmannianEquidistribution.SmoothMetric`
  - Section binders: `{B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] (g : SmoothMetric B M) {μ : ProbabilityMeasure g.Sphere}`
  - `disintegrate_admissible` (L46):
    ```lean
    theorem disintegrate_admissible (h : μ ∈ g.admissible) :
        (g.areaProbability : Measure M).bind (fiberKernel g.base μ) = (μ : Measure g.Sphere)
    ```
  - `integral_disintegrate_admissible` (L52):
    ```lean
    theorem integral_disintegrate_admissible (h : μ ∈ g.admissible) {E : Type*}
        [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
        {f : g.Sphere → E} (hf : Integrable f (μ : Measure g.Sphere)) :
        ∫ z, f z ∂(μ : Measure g.Sphere) =
          ∫ x, ∫ z, f z ∂fiberKernel g.base μ x ∂(g.areaProbability : Measure M)
    ```
  - `conditional_admissible` (L61):
    ```lean
    theorem conditional_admissible (h : μ ∈ g.admissible) :
        ∀ᵐ x ∂(g.area : Measure M),
          IsProbabilityMeasure (fiberKernel g.base μ x) ∧
          (fiberKernel g.base μ x).map g.reverse = fiberKernel g.base μ x ∧
          ∀ᵐ z ∂fiberKernel g.base μ x, g.base z = x ∧ z ∈ (μ : Measure g.Sphere).support
    ```

### 1.6 `GE-L2.1`

Combines `weak_limits_invariant` / `weak_limit_varying_metric`, `continuous_liouville_reference`, `admissible_closed_graph` / `reference_closed_graph`, `isCompact_admissible` / `compact_referenceAdmissible`, and:
- **`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean`**
  - Public imports: `...Paper.Section02.Lemma_2_2.Proof`, `...Paper.External.Liouville`
  - `liouville_admissible` (L37):
    ```lean
    theorem liouville_admissible
        {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
        [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
        [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
        (g : SmoothMetric B M) (hl : External.Liouville B M)
        (hu : ∀ [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)],
          External.Liouville B (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)) :
        g.liouville ∈ g.admissible
    ```

---

## 2. Recommended Frozen Theorem Signatures in `GrassmannianYangyang`

All frozen declarations below live in `namespace GrassmannianYangyang` with `universe u v`, using only the frozen geometry inputs (`SmoothMetric`, `UnitSphere`, `geodesicFlow`, `reversal`, `baseProjection`, `area`, `areaProbability`, `liouville`, `admissible`, `radial`) and Mathlib/TauCeti types (`Flow`, `FiniteMeasure`, `ProbabilityMeasure`, `ProbabilityTheory.Kernel`, `Continuous`, `Tendsto`, `IsClosed`, `IsCompact`).

Common surface binder block (abbreviated `[Surface B M]` below for readability; write out explicitly in frozen files):
```lean
{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]
```
(Drop `[Fact (finrank ℝ B = 2)]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[Nonempty M]` where not needed; add `[ConnectedSpace M]` only for `GE-L2.1`.)

### 2.1 `GE-S2-cont` (`GrassmannianYangyang.Frozen.Paper.WeakContinuity`)

Direct wrappers around `continuous_area`, `continuous_areaProbability`, and `continuous_liouville_reference`:
```lean
theorem continuous_area
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [MeasurableSpace M] [BorelSpace M] :
    Continuous (fun g : SmoothMetric B M ↦ area g)

theorem continuous_areaProbability
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] :
    Continuous (fun g : SmoothMetric B M ↦ areaProbability g)

theorem continuous_liouville_reference
    [Surface B M] (r : SmoothMetric B M) :
    Continuous (fun g : SmoothMetric B M ↦ (liouville g).map (radial g r))
```
*Note*: Consumers (`GE-S3-Gdelta`, `GE-S5-residual`, `GE-T1.4`, `GE-L4.1`, `GE-S2-graph`) need `continuous_areaProbability` and `continuous_liouville_reference` (and `continuous_area` for `GE-L4.1` via $L_g = A_g \cdot m_g$).

### 2.2 `GE-S2-weak` (`GrassmannianYangyang.Frozen.Paper.WeakLimits`)

Use the radial-conjugated flow `(radial g r).conjFlow (geodesicFlow g)` (which requires only frozen `radial` and `geodesicFlow`, plus `TauCeti.Dynamics.Flow.Conjugacy`):
```lean
theorem weak_limit_varying_metric
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M]
    (r g : SmoothMetric B M)
    {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g))
    {μ : ℕ → FiniteMeasure (UnitSphere r)} {ν : FiniteMeasure (UnitSphere r)}
    (hμ : Tendsto μ atTop (𝓝 ν))
    (hf : ∀ t j, (μ j).map ((radial (a j) r).conjFlow (geodesicFlow (a j)) t) = μ j)
    (hr : ∀ j, (μ j).map (reversal r) = μ j) :
    Tendsto (fun j ↦ (μ j).map (baseProjection r)) atTop (𝓝 (ν.map (baseProjection r))) ∧
      (∀ t, ν.map ((radial g r).conjFlow (geodesicFlow g) t) = ν) ∧
      ν.map (reversal r) = ν
```
*Consumer note*: `GE-S3-cluster`, `GE-L4.1`, and `GE-S5-limit` all need the `FiniteMeasure` (unnormalized) version, and `GE-S2-graph` specializes it to `ProbabilityMeasure`.

### 2.3 `GE-S2-graph` (`GrassmannianYangyang.Frozen.Paper.ClosedGraph`)

Express reference admissible membership via `(radial r g)` (the inverse homeomorphism `UnitSphere r ≃ₜ UnitSphere g`) so no new `referenceAdmissible` definition needs to be frozen:
```lean
theorem admissible_closed_graph [Surface B M] (r : SmoothMetric B M) :
    IsClosed {p : SmoothMetric B M × ProbabilityMeasure (UnitSphere r) |
      p.2.map (radial r p.1) ∈ admissible p.1}

theorem isCompact_admissible [Surface B M] (g : SmoothMetric B M) :
    IsCompact (admissible g)

theorem isCompact_referenceAdmissible [Surface B M] (r g : SmoothMetric B M) :
    IsCompact {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g}
```
*Equivalence*: `μ.map (radial r g) ∈ admissible g` is definitionally/provably equivalent to `μ ∈ r.referenceAdmissible g` by `reference_to_admissible` / `admissible_to_reference` in `Reference.lean:45-67`.

### 2.4 `GE-S2-generator` (`GrassmannianYangyang.Frozen.Paper.GeneratorInvariance`)

**Special attention (commit `59d0375b9` + both directions + gap analysis):**

1. **What exists in `GrassmannianEquidistribution`**:
   - `Dynamics/Flow/Generator.lean:25` (`integral_generator_eq_zero`) proves **only the forward direction**: if `∀ t, μ.map (φ t) = μ` for a finite measure `μ` on compact `Y`, and `f, g : Y → E` are continuous with `HasDerivAt (fun t ↦ f (φ t y)) (g y) 0` for all `y`, then `∫ y, g y ∂μ = 0`.
   - `Paper/Section02/Lemma_2_6/Generator.lean:72` (`Surface.integral_flowDerivative_zero`) specializes this to oriented surfaces (`o : Orientation`), `SmoothTest o f`, and `flowDerivative f`.
   - `Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean:91` (`continuous_metricSpray`) proves joint continuity of `metricSpray` on `G × TangentBundle IE M` in `chartCkTopology k` ($1 \le k$), which is used to prove `continuous_metricSprayFlow` (L125).
2. **What does NOT exist in `GrassmannianEquidistribution` and must be proved in `GrassmannianYangyang`**:
   - **Non-oriented smooth test class on `UnitSphere g`** (or `Y = UnitSphere r`): `SmoothTest o f` in `Lemma_2_6/Generator.lean` depends on an orientation `o`. Since `GE-S2-generator` is non-oriented (Conventions: "Allow nonorientability unless explicitly excluded"), `GrassmannianYangyang` needs a manifold-smoothness predicate on `UnitSphere g` (e.g., `ContMDiff` on the smooth manifold `UnitSphere g`, or `C^∞` functions on `TangentBundle` restricted to `UnitSphere g`).
   - **Converse direction** (`(∀ smooth φ, ∫ X_g φ dν = 0) → ∀ t, ν.map (φ_t^g) = ν`): completely absent from `GrassmannianEquidistribution`. Proof route:
     1. Show `φ ∘ φ_t^g` is smooth when `φ` is smooth, and `X_g(φ ∘ φ_t^g) = (X_g φ) ∘ φ_t^g` by the flow group law.
     2. Differentiate `t ↦ ∫ (φ ∘ φ_t^g) dν` under the integral sign on compact time intervals (dominated by `sup_Y |X_g φ|` since `Y` is compact and `ν` is finite) to get derivative `∫ X_g(φ ∘ φ_t^g) dν = 0`, hence `∫ (φ ∘ φ_t^g) dν = ∫ φ dν` for all smooth `φ`.
     3. Use density of smooth functions in `C(Y, ℝ)` (Stone–Weierstrass on compact manifold `Y`) and `FiniteMeasure` extensionality on `C(Y, ℝ)` to deduce `ν.map (φ_t^g) = ν`.
   - **Limit clause (commit `59d0375b9` Conventions)**: completely absent from `GrassmannianEquidistribution`. Statement: fix `Y = UnitSphere r`, take `ν_n ⇀ ν` in `FiniteMeasure Y`, a sequence of generators/flows with `∫ X_n φ dν_n = 0` and uniform convergence `X_n φ → X φ` on `Y` for each smooth `φ`; deduce `∫ X φ dν = 0` (masses converge by testing `1`, bound `|∫ (X_n φ - X φ) dν_n| ≤ ν_n(Y) * ‖X_n φ - X φ‖_∞ → 0`, then apply weak convergence to `X φ`), and apply the converse direction to conclude flow invariance of `ν`.
3. **Recommended frozen signatures** (keeping the interface clean and orientation-free, phrased via `deriv (fun t ↦ φ (geodesicFlow g t z)) 0` so no new `flowDerivative` definition is required in the frozen signature):
   ```lean
   /-- Infinitesimal invariance equivalence on the unit tangent bundle. -/
   theorem flowInvariant_iff_integral_generator_eq_zero
       {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
       {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
       [CompactSpace M] [T2Space M] [SecondCountableTopology M]
       [MeasurableSpace M] [BorelSpace M]
       (g : SmoothMetric B M) (ν : FiniteMeasure (UnitSphere g)) :
       (∀ t : ℝ, ν.map (geodesicFlow g t) = ν) ↔
         ∀ (φ : UnitSphere g → ℝ) (Xφ : UnitSphere g → ℝ),
           Continuous φ → Continuous Xφ →
           (∀ t, Continuous fun z ↦ φ (geodesicFlow g t z)) →
           (∀ z, HasDerivAt (fun t ↦ φ (geodesicFlow g t z)) (Xφ z) 0) →
           ∫ z, Xφ z ∂(ν : Measure (UnitSphere g)) = 0
   ```
   *(Design note for lead)*: Using `C^1`-along-flow tests `(φ, Xφ)` above makes the forward direction immediate from `integral_generator_eq_zero`, and if we instead quantify over `SmoothTest` (smooth `φ : UnitSphere g → ℝ` with `Xφ z := deriv (fun t ↦ φ (geodesicFlow g t z)) 0`), the converse is *stronger* (requires vanishing only on $C^\infty$ tests, matching `GE-S2-generator` Statement: "vanishing on $X\phi$ for every smooth $\phi$"). Recommend quantifying over smooth `φ` (`ContMDiff` on `UnitSphere g` or `TangentBundle`) for the exact paper statement, and adding the limit clause from `59d0375b9`:
   ```lean
   theorem flowInvariant_of_generator_limit
       {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
       {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
       [CompactSpace M] [T2Space M] [SecondCountableTopology M]
       [MeasurableSpace M] [BorelSpace M]
       (r : SmoothMetric B M) (Φ : Flow ℝ (UnitSphere r))
       {ν : ℕ → FiniteMeasure (UnitSphere r)} {ν₀ : FiniteMeasure (UnitSphere r)}
       (hν : Tendsto ν atTop (𝓝 ν₀))
       (X : ℕ → (UnitSphere r → ℝ) → (UnitSphere r → ℝ))
       (hzero : ∀ n φ, SmoothOnSphere r φ → ∫ z, X n φ z ∂(ν n : Measure (UnitSphere r)) = 0)
       (hunif : ∀ φ, SmoothOnSphere r φ →
         TendstoUniformly (fun n ↦ X n φ) (fun z ↦ deriv (fun t ↦ φ (Φ t z)) 0) atTop) :
       ∀ t : ℝ, ν₀.map (Φ t) = ν₀
   ```
   *Consumer note*: `GE-S2-low` only uses the **forward** direction (and on oriented surfaces), which is already covered by `Surface.integral_flowDerivative_zero`.

### 2.5 `GE-S2-disint` (`GrassmannianYangyang.Frozen.Paper.Disintegration`)

Since `fiberKernel` is not frozen in `GrassmannianYangyang`, expose an existential `ProbabilityTheory.Kernel M (UnitSphere g)` (which is strictly stronger/more modular than naming `condDistrib`, and directly usable by `GE-S2-abel`, `GE-S2-low`, `GE-S4-diff`, `GE-S4-max`):
```lean
theorem exists_disintegration_admissible
    [Surface B M] (g : SmoothMetric B M) {μ : ProbabilityMeasure (UnitSphere g)}
    (hμ : μ ∈ admissible g) :
    ∃ κ : ProbabilityTheory.Kernel M (UnitSphere g),
      ProbabilityTheory.IsMarkovKernel κ ∧
      (areaProbability g : Measure M).bind κ = (μ : Measure (UnitSphere g)) ∧
      (∀ᵐ x ∂(area g : Measure M),
        (κ x).map (reversal g) = κ x ∧
        ∀ᵐ z ∂(κ x), baseProjection g z = x ∧ z ∈ (μ : Measure (UnitSphere g)).support)
```
*(Optional companion)*: `integral_disintegrate` follows immediately from `Measure.integral_bind` once `bind κ = μ` is given.

### 2.6 `GE-L2.1` (`GrassmannianYangyang.Frozen.Paper.Lemma21`)

Combines `GE-S2-weak`, `GE-S2-cont`, `GE-S2-graph`, and `GE-S2-liouville`. Note that `GE-L2.1` is **conditional on `GE-X-liouville`** (via `GE-S2-liouville`) solely for `liouville g ∈ admissible g`. Once `GE-S2-liouville` is frozen (modulo `GE-X-liouville`), `GE-L2.1` can be frozen as a single bundled theorem (or conjunction) matching `overleaf/sections/02-preliminaries.tex:23-33`:
```lean
theorem lemma21
    [Surface B M] [ConnectedSpace M] (r : SmoothMetric B M) :
    (∀ (g : SmoothMetric B M) {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g))
        {μ : ℕ → FiniteMeasure (UnitSphere r)} {ν : FiniteMeasure (UnitSphere r)}
        (hμ : Tendsto μ atTop (𝓝 ν))
        (hf : ∀ t j, (μ j).map ((radial (a j) r).conjFlow (geodesicFlow (a j)) t) = μ j)
        (hr : ∀ j, (μ j).map (reversal r) = μ j),
        Tendsto (fun j ↦ (μ j).map (baseProjection r)) atTop (𝓝 (ν.map (baseProjection r))) ∧
          (∀ t, ν.map ((radial g r).conjFlow (geodesicFlow g) t) = ν) ∧
          ν.map (reversal r) = ν) ∧
    Continuous (fun g : SmoothMetric B M ↦ (liouville g).map (radial g r)) ∧
    (∀ g : SmoothMetric B M,
        IsCompact {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g} ∧
        liouville g ∈ admissible g) ∧
    IsClosed {p : SmoothMetric B M × ProbabilityMeasure (UnitSphere r) |
        p.2.map (radial r p.1) ∈ admissible p.1}
```

---

## 3. Statement and `statement_inputs` Mismatches vs. Source `.tex`

Checked against `overleaf/sections/02-preliminaries.tex:5-33,141-144` and `paper/sections/02-preliminaries.tex:4-24,106-117`:

1. **`GE-S2-cont`**:
   - *Statement vs. Lean*: Statement includes "the pulled-back generators $X_{g_j}$ converge smoothly to $X_g$" (from `paper:6-7`), which is **not** in `Area.lean` or `Liouville.lean` (only $C^0$ continuity of `metricSpray` on `TangentBundle` is in `MetricDependence.lean:91`). Either split generator continuity into `GE-S2-generator` or drop it from `GE-S2-cont`'s frozen theorem if no consumer uses smooth generator convergence from `GE-S2-cont`.
   - *Minor blueprint typo*: `GE-S2-cont.md:30` has `[GE-D2-radial, GE-D1-flow](GE-D2-radial.md)` (two IDs in one link).
2. **`GE-S2-weak`**:
   - `statement_inputs` `[GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D2-radial]` matches `overleaf:23-27` and `paper:14-24` cleanly.
3. **`GE-S2-graph`**:
   - `statement_inputs` `[GE-D1-admissible, GE-D2-radial]` matches `overleaf:29-33` and `paper:11-13` cleanly.
4. **`GE-S2-generator`**:
   - *Source scope*: `overleaf:141-144` assumes $M$ is oriented, whereas `paper:14-24` (and `GE-S2-generator.md` Conventions + commit `59d0375b9`) is non-oriented and includes the limit clause `eq:invariance-limit`.
   - *Missing Lean proof*: Both the converse direction and the `59d0375b9` limit clause are unimplemented in `GrassmannianEquidistribution` (only the forward direction exists).
   - *Minor blueprint note*: `GE-S2-generator.md:51` mentions `GE-S2-closed`, which is not a node ID (should be `GE-S2-graph` / `GE-S2-weak`).
5. **`GE-S2-disint`**:
   - *`statement_inputs` mismatch*: Currently `[GE-D1-admissible, GE-D1-angle, GE-D1-normal]`.
     - **Missing**: `GE-D1-base` (`baseProjection`, needed for fibre concentration $\pi z = x$), `GE-D1-reverse` (`reversal`, needed for $\iota_* \mu_x = \mu_x$ in `overleaf:15`), and `GE-D1-area` (`area`, if the a.e. quantifier is stated w.r.t. $dA_g$ as in `overleaf:13`, though `areaProbability` has identical null sets).
     - **Unused in intrinsic statement**: `GE-D1-angle` (`angularLaw`) is only needed when writing $d\mu_y(\theta)$ in a local orthonormal frame (`overleaf:13-14`, `paper:107-110`), not for the intrinsic disintegration on $S_gM$.
6. **`GE-L2.1`**:
   - `statement_inputs` `[GE-D1-admissible, GE-D1-liouville, GE-D2-radial, GE-D1-flow, GE-D1-base, GE-D1-reverse]` matches `overleaf:23-33` cleanly.
   - Conditional on `GE-X-liouville` (via `GE-S2-liouville`) only for `liouville g ∈ admissible g`; all other clauses are unconditional.

---

## 4. Remaining Blocker / Next Obligation

- **Remaining blocker**: None for preparation; for freezing `GE-S2-generator`, the lead must decide whether to freeze a `SmoothOnSphere` predicate (manifold $C^\infty$ tests) or $C^1$-along-flow tests, and note that the converse direction + `59d0375b9` limit clause require new proof work in `GrassmannianYangyang`. For `GE-S2-disint`, `statement_inputs` should be updated to include `GE-D1-base` and `GE-D1-reverse` (and `GE-D1-area` if using `area` for the a.e. quantifier).
- **Next named package obligation**: Stand by for bounded proof or follow-up preparation on `measures` weak-limit/disintegration/generator nodes once their statements freeze.
