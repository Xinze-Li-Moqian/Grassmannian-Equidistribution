# Density Whitney port preparation

Author preparation only. codex / gpt-6.3-astra / low, worker_routine prepare 0, task_ca1082776636 / ctx_aa78f581f3b1. Brief 694bb984187f, observed HEAD fbd99af5cfe791ce278b745df34699d9a779775b. Static reading only. The campaign root is formalization_Yangyang, with Lean v4.37.0-rc2 and local dependency ../formalization. Its dependency pins in formalization/lakefile.toml are mathlib a7bad5ae42e320dcf36ebf887120108d5239c727 and TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909 (checkout matches). The four frozen files exist there.

## Decision before expansion

The v1 model is directly obtainable. The v1 approximation has a missing mathematical input. In Frozen/Paper/AnalyticApproximation.lean lines 17–33 the charted space is fixed before the analytic instance. ExternalWhitneyApproximation.lean lines 23–27 needs an analytic embedding with injective differential for that very atlas. AnalyticModel.lean lines 26–30 gives one on a possibly different N connected by a smooth diffeomorphism. Composing with that diffeomorphism preserves smoothness but supplies no analyticity on the given M. This is a gap in the proposed derivation, not a counterexample to analytic density.

Preferred repair for lead review is to quantify approximation over n, ι and the three embedding hypotheses on the given M, copied from the model conclusion. Keep arbitrary n. Move the model dependency to GE-P3.5 alongside approximation (blueprint/nodes/GE-P3.5.md line 8 currently omits model). Remove the unnecessary approximation stub edge from GE-S3-model line 8 and replace the GE-S3-approx line 8 model edge by explicit data. If keeping v1 unchanged, supply an independent analytic embedding theorem for the preassigned analytic atlas or a direct intrinsic approximation result. Neither registered Whitney statement gives this. Both external inputs remain conditional.

## Port order and ownership

Paths below relative to formalization/GrassmannianEquidistribution. Paper source paper/sections/03-conjugate-points.tex lines 306–322.

1. Model owns lines 309–311. Paper/Section03/Proposition_3_5/AnalyticModel.lean lines 26–38 originally returned density on Y, consuming the embedding internally. Split at line 34. Specialize externalWhitneyEmbedding to ∞ and retain all witnesses with n equal to twice finrank plus one. No metric transport or approximation occurs in the frozen conclusion. Original Paper/External/Whitney.lean lines 33–37 fixed dimension five.
2. Approximation needs a new coefficient approximation child on an embedded compact analytic source. Deliver the hypothesis of dense_analytic_of_finite_order below for E equal to symmetricBilinearMaps ℝ (EuclideanSpace ℝ (Fin n)) ℝ. Paper/External/Whitney.lean lines 43–48 assumed this neighborhood result for every finite-dimensional target already. The registered stub only estimates basis partials. Use a linear coordinate equivalence to a Euclidean target with identity embedding, a finite recentered analytic source ball subcover with closed balls in chart targets, and a locally finite translated ball cover of the whole target. A single bounded target ball fails hcB. Translations cancel even in order-zero differences. Need a uniform basis-to-operator bound at each of finitely many orders, passage to compact chart jet tests including changes of source coordinates, and continuity of return through the linear equivalence. An alternative is to choose source balls directly refining the finitely many tested compact chart sets by translations and add a finite cover for remaining points. Check maximal atlas membership and common tolerances. These are project obligations. The wrapper ExternalInputs/WhitneyApplications.lean lines 26–31 presupposes the old input.
3. Geometry/Manifold/FiniteOrder.lean lines 25–29,56–65 handles smooth map neighborhoods by selecting finite order after the open set. Paper/External/Whitney.lean lines 54–59 combines it with Geometry/Manifold/Riemannian/AnalyticDensity.lean lines 39–61. Use the generic latter API for arbitrary n. The immersion gives surjectivity of symmetric pullback via symmetric_pullback_surjective and analytic_symmetric_pullback, implementing the role of lines 312–317 without requiring the explicit projection formula. The symmetric coefficient space enforces symmetry. The open embedding isOpenEmbedding_toSymmetricSection_chartCInfty and dense_analytic_sections give an actual positive metric in the prescribed open image. Topological embedding belongs to the external call. Positivity belongs to this metric step.
4. Smooth density meets every finite-r metric neighborhood by ContMDiffRiemannianMetric.antitone_chartCkTopology below, comparing r to ∞. No use of the lower bound 2 is needed here. SmoothMetric.IsAnalytic.lift in Paper/Definitions/Geometry/AnalyticMetric.lean lines 38–52 gives exactly the prescribed pullback after unfolding Frozen/Paper/OrientationCover.lean. No second approximation upstairs.
5. GE-P3.5 owns choosing the model and transferring density back. Paper/Section03/Proposition_3_5/Density.lean lines 46–53 transfers compactness, Hausdorffness, second countability, connectedness and Borel structure, then uses ChangeAtlas.density. To recover its smooth density hypothesis from finite-r approximation alone, add a metric neighborhood child returning some r ≥ 2 and a chartCkTopology r neighborhood contained in a given smooth neighborhood (finite derivative tests, TauCeti Topology.lean lines 112–127). Antitonicity alone gives only the reverse use. Alternatively expose the smooth density intermediate in step 3 directly to this consumer.

## Exact source signatures

Source excerpts omit bodies. Local notation and section contexts are included where needed. The two external declarations are in GrassmannianYangyang. Original project theorems are in GrassmannianEquidistribution.


`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyEmbedding.lean:13–26`

    universe u v
    variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
      {M : Type v} [TopologicalSpace M] [ChartedSpace E M] [T2Space M] [SecondCountableTopology M]
    local notation "IE" => 𝓘(ℝ,E)
    local notation "Space" => fun m : ℕ ↦ EuclideanSpace ℝ (Fin m)
    
    /-- GE-X-whitneyEmbedding. Analytic realization in dimension twice the dimension plus one. -/
    theorem externalWhitneyEmbedding
        (r : WithTop ℕ∞) (hr : 1 ≤ r) (h : r ≤ ∞) [IsManifold IE r M] :
        ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace E N)
          (_ : IsManifold IE ω N) (_ : M ≃ₘ^r⟮IE,IE⟯ N)
          (ι : N → Space (2 * finrank ℝ E + 1)), Topology.IsEmbedding ι ∧
            ContMDiff IE 𝓘(ℝ,Space (2 * finrank ℝ E + 1)) ω ι ∧
            ∀ x : N, Function.Injective (mfderiv IE 𝓘(ℝ,Space (2 * finrank ℝ E + 1)) ι x)

`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyApproximation.lean:13–48`

    universe u v
    variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
      {M : Type v} [TopologicalSpace M] [ChartedSpace E M] [T2Space M] [SecondCountableTopology M]
    local notation "IE" => 𝓘(ℝ,E)
    local notation "Space" => fun m : ℕ ↦ EuclideanSpace ℝ (Fin m)
    
    /-- GE-X-whitneyApproximation. All partial derivatives through order r including order zero. -/
    theorem externalWhitneyApproximation
        {m n a b : ℕ} [IsManifold IE ω M] (hm : finrank ℝ E = m)
        {N : Type*} [TopologicalSpace N] [ChartedSpace (Space n) N] [IsManifold 𝓘(ℝ,Space n) ω N]
        [T2Space N] [SecondCountableTopology N] (i : M → Space a) (j : N → Space b)
        (hi : Topology.IsEmbedding i ∧ ContMDiff IE 𝓘(ℝ,Space a) ω i ∧
          ∀ x : M, Function.Injective (mfderiv IE 𝓘(ℝ,Space a) i x))
        (hj : Topology.IsEmbedding j ∧ ContMDiff 𝓘(ℝ,Space n) 𝓘(ℝ,Space b) ω j ∧
          ∀ x : N, Function.Injective (mfderiv 𝓘(ℝ,Space n) 𝓘(ℝ,Space b) j x))
        {I J : Type}
        (A : I → OpenPartialHomeomorph M E) (rA : I → ℝ)
        (hA : ∀ i : I, 0 < rA i ∧ A i ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ω M ∧
          Metric.closedBall 0 (rA i) ⊆ (A i).target)
        (hcA : ∀ p : M, ∃ i : I, p ∈ (A i).source ∧ ‖A i p‖ < rA i)
        (hfA : ∀ K : Set M, IsCompact K →
          {i | ∃ p : M, p ∈ K ∧ p ∈ (A i).source ∧ ‖A i p‖ < rA i}.Finite)
        (B : J → OpenPartialHomeomorph N (Space n)) (rB : J → ℝ)
        (hB : ∀ i : J, 0 < rB i ∧ B i ∈ IsManifold.maximalAtlas 𝓘(ℝ,(Space n)) ω N ∧
          Metric.closedBall 0 (rB i) ⊆ (B i).target)
        (hcB : ∀ p : N, ∃ i : J, p ∈ (B i).source ∧ ‖B i p‖ < rB i)
        (hfB : ∀ K : Set N, IsCompact K →
          {i | ∃ p : N, p ∈ K ∧ p ∈ (B i).source ∧ ‖B i p‖ < rB i}.Finite) (r : ℕ)
        (f : M → N) (hf : ContMDiff IE 𝓘(ℝ,Space n) r f) (η : C(M,ℝ)) (hp : ∀ p : M, 0 < η p) :
        ∃ F : M → N, ContMDiff IE 𝓘(ℝ,Space n) ω F ∧ ∀ l : I, ∀ x : E, x ∈ Metric.ball 0 (rA l) →
          let p := (A l).symm x
          ∃ k : J, (∀ y : N, y ∈ ({f p,F p} : Set N) → y ∈ (B k).source ∧ ‖B k y‖ < rB k) ∧
            ∀ d : ℕ, d ≤ r → ∀ v : Fin d → Fin (finrank ℝ E),
              ‖iteratedFDeriv ℝ d (B k ∘ F ∘ (A l).symm) x (fun z ↦ stdOrthonormalBasis ℝ E (v z)) -
               iteratedFDeriv ℝ d (B k ∘ f ∘ (A l).symm) x (fun z ↦ stdOrthonormalBasis ℝ E (v z))‖ <
                 η p

`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticModel.lean:13–30`

    universe u v
    variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
      [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
      [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    
    open Bundle
    variable (g : SmoothMetric B M)
    local notation "G" => SmoothMetric B M
    local notation "IB" => 𝓘(ℝ,B)
    
    /-- GE-S3-model. Compatible real analytic structure in an embedded model. -/
    theorem analyticModel
        : ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace B N)
          (_ : IsManifold IB ω N) (_ : M ≃ₘ^∞⟮IB,IB⟯ N)
          (n : ℕ) (ι : N → EuclideanSpace ℝ (Fin n)), Topology.IsEmbedding ι ∧
          ContMDiff IB 𝓘(ℝ,EuclideanSpace ℝ (Fin n)) ω ι ∧ ∀ x : N, Function.Injective (mfderiv IB
            𝓘(ℝ,EuclideanSpace ℝ (Fin n)) ι x)

`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticApproximation.lean:16–33`

    universe u v
    variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
      [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
      [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    
    open Bundle
    variable (g : SmoothMetric B M)
    local notation "G" => SmoothMetric B M
    local notation "IB" => 𝓘(ℝ,B)
    open TauCeti ContMDiffRiemannianMetric
    open scoped GrassmannianEquidistribution.OrientationLift
    
    /-- GE-S3-approx. Analytic approximation on the fixed analytic model. -/
    theorem analyticApproximation
        [IsManifold IB ω M] (r : ℕ) (hr : 2 ≤ r)
        (U : Set G) (hu : U ∈ @nhds (SmoothMetric B M) (chartCkTopology r) g) :
        ∃ k : G, k ∈ U ∧ k.IsAnalytic ∧ (orientationCover k).2.2.1.IsAnalytic

`formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean:22–48`

    
    variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
      [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    
    local notation "IB" => 𝓘(ℝ,B)
    local notation "H₅" => EuclideanSpace ℝ (Fin 5)
    local notation "I₅" => 𝓘(ℝ,H₅)
    
    variable (B M) in
    /-- The model of the surface may have a different type and different
    chosen charts, even when the underlying points can be identified. -/
    def External.WhitneyEmbedding [IsManifold 𝓘(ℝ,B) ∞ M] : Prop :=
      finrank ℝ B = 2 →
      ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace B N)
        (_ : IsManifold IB ω N) (_ : M ≃ₘ^∞⟮IB,IB⟯ N) (ι : N → H₅),
        Topology.IsEmbedding ι ∧ ContMDiff IB I₅ ω ι ∧ ∀ x, Injective (mfderiv IB I₅ ι x)
    
    variable (B M) in
    /-- Finite differentiability order and finite-dimensional vector target.
    The neighborhood topology on the compact source tests derivatives
    through that order, in source coordinates. -/
    def External.WhitneyApproximation [IsManifold 𝓘(ℝ,B) ω M] : Prop :=
      ∀ ι : M → H₅, Topology.IsEmbedding ι → ContMDiff IB I₅ ω ι →
        (∀ x, Injective (mfderiv IB I₅ ι x)) →
        ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
          (r : ℕ) (f : C^r⟮IB,M; 𝓘(ℝ,E),E⟯) (U : Set C^r⟮IB,M; 𝓘(ℝ,E),E⟯),
          IsOpen U → f ∈ U → ∃ g ∈ U, ContMDiff IB 𝓘(ℝ,E) ω (g : C^r⟮IB,M; 𝓘(ℝ,E),E⟯)

`formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean:50–57`

    variable [IsManifold 𝓘(ℝ,B) ω M] [CompactSpace M] [T2Space M]
    
    /-- Approximate the finite-dimensional field of coefficients and use
    openness of the cone of positive symmetric sections. -/
    theorem analytic_metric_density (hw : External.WhitneyApproximation B M)
        {ι : M → H₅} (he : Topology.IsEmbedding ι) (ha : ContMDiff IB I₅ ω ι)
        (hi : ∀ x, Injective (mfderiv IB I₅ ι x)) :
        Dense {g : SmoothMetric B M | g.IsAnalytic}

`formalization/GrassmannianEquidistribution/Geometry/Manifold/FiniteOrder.lean:17–23`

    
    variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
      {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ω M]
      {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    
    local notation "IB" => 𝓘(ℝ,B)
    local notation "IE" => 𝓘(ℝ,E)

`formalization/GrassmannianEquidistribution/Geometry/Manifold/FiniteOrder.lean:56–59`

    theorem dense_analytic_of_finite_order
        (h : ∀ (n : ℕ) (f : C^n⟮IB,M; IE,E⟯) (W : Set C^n⟮IB,M; IE,E⟯), IsOpen W → f ∈ W →
          ∃ g ∈ W, ContMDiff IB IE ω (g : C^n⟮IB,M; IE,E⟯)) :
        Dense {f : C^∞⟮IB,M; IE,E⟯ | ContMDiff IB IE ω f}

`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/AnalyticDensity.lean:21–43`

    variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
      {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ω M]
      {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    
    local notation "IB" => 𝓘(ℝ,B)
    local notation "IE" => 𝓘(ℝ,E)
    local notation "S" => symmetricBilinearMaps ℝ B ℝ
    local notation "SV" => fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace 𝓘(ℝ,B) x) ℝ
    
    open scoped TauCeti.MetricCInfty
    open ContMDiffRiemannianMetric ContMDiffSection
    
    variable [FiniteDimensional ℝ B] [FiniteDimensional ℝ E] [T2Space M] [CompactSpace M]
    
    local notation "A" => symmetricBilinearMaps ℝ E ℝ
    local notation "GM" => ContMDiffRiemannianMetric IB ∞ B (fun x : M ↦ TangentSpace IB x)
    
    set_option maxHeartbeats 1200000 in
    theorem dense_analytic_metrics {ι : M → E} (hι : ContMDiff IB IE ω ι)
        (hinj : ∀ x, Injective (mfderiv IB IE ι x))
        (hd : Dense {f : C^∞⟮IB,M; 𝓘(ℝ,A),A⟯ | ContMDiff IB 𝓘(ℝ,A) ω f}) :
        Dense {g : GM | ContMDiff IB ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ω
          (fun x ↦ TotalSpace.mk' (B →L[ℝ] B →L[ℝ] ℝ) x (g.inner x))}

`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/AnalyticMetric.lean:14–29`

    variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
      [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
      [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
    
    local notation "IB" => 𝓘(ℝ, B)
    local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
    open OrientationLift
    
    namespace SmoothMetric
    
    /-- Analyticity in the specified analytic atlas, with no choice of local frame. -/
    def IsAnalytic (g : SmoothMetric B M) : Prop :=
      ContMDiff IB ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ω
        (fun x ↦ TotalSpace.mk' (B →L[ℝ] B →L[ℝ] ℝ) x (g.inner x))
    
    variable {g : SmoothMetric B M}

`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/AnalyticMetric.lean:38–38`

    theorem IsAnalytic.lift (h : g.IsAnalytic) : (metric g).IsAnalytic

`formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean:141–142`

    theorem antitone_chartCkTopology :
        Antitone (chartCkTopology (I := I) (M := M))

## Input SHA-256

- `2769fb0ab43f2b22769f8db99c8f2cd5e68eda1981bc8cd2520f5ccc1145afb9` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyEmbedding.lean`
- `2b802daed3c84aaf6bc90b79d115e2ff1595fa2b3ba6483eec883065ec1ceaf7` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyApproximation.lean`
- `bc6a54285c1879e52ca90bae55102709ab391e0f8762d61b0afe93e1cd8268fc` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticModel.lean`
- `0f06237675fc0d89f500a18fcee4af1bd764665b6ba96253c70caefef115e396` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticApproximation.lean`
- `3e3e741d329300a9d49249ae8ddc8c9d492768630f9a557d048a5421dc177f21` `formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean`
- `6ba0d53f74b37adc35f7542df3d0648752cb0bdbd33a3c2c743445be65b0745a` `formalization/GrassmannianEquidistribution/Geometry/Manifold/FiniteOrder.lean`
- `ec9a8d014f4ec224e43aed6a93f28d693762fd8869a4db57503a559af38aa3d9` `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/AnalyticDensity.lean`
- `69102fc1e3e2dbe005e5cda7b28573298edbe8f3cfbd3526efd20a01cd9f5340` `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/AnalyticMetric.lean`
- `2dac9402a0b24145f18e01329e00f4f9430cb7fba77f8c314a44dd8180e6202f` `formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean`
- `89d0036122e76794984c22611b6e8cc29cea9b1815abf4dd6291db978d590247` `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/AnalyticModel.lean`
- `0c4b294efb2531a5455382b25d53b390c044f52843f636f51e69fd884207e0dd` `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Density.lean`
- `7acf5bd0e66dfe73b812457230828b1572dc055a582cce8bcc847613dcfd0960` `formalization.json`
- `01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8` `paper/sections/03-conjugate-points.tex`
- `56e915a9588913d737157d9e99bf1b682910b89fbd1bd4ae405f83743a141838` `blueprint/nodes/GE-S3-model.md`
- `469ebbc1d0b4cbff6b0c36c7375b9dcd2df4447388cd3460c8cd1a2e2c5517ea` `blueprint/nodes/GE-S3-approx.md`
- `8630d9c8ddf8d56ff08b2146e27c78029d004eb15541cf4e67ef408671be8559` `blueprint/nodes/GE-D1-metric.md`
- `caa7e0afa374b11472f60b2224dbfcfbbd76c499fccd73ec99e3af9791bce492` `blueprint/nodes/GE-D1-sphere.md`
- `8993a98e0656957b051dd99ce7d077ccc782f28179d99e443bda8c0f690d77a4` `blueprint/nodes/GE-D2-cover.md`
- `08f6efebeefb9e953cd1fc1feb29673f3024e731866d27f874a598871f2e083a` `blueprint/nodes/GE-X-whitneyEmbedding.md`
- `77e5d5f1610ce3aba92350aa434353fca8726102717a8a38a14fd230e9a42aa5` `blueprint/nodes/GE-X-whitneyApproximation.md`
- `9769e55299a4bb7940b5f0b96110c3b492af99b034296b02f7ddc5aea941e1ea` `blueprint/nodes/GE-P3.5.md`
