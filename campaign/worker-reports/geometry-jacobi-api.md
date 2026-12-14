# Geometry preparation • full-line Jacobi fields and metric regions

Task task_202b3facde5d, dispatch ctx_d0537564b62e, session 3dfffc4a-3a32-48cf-bd4b-2680893b8478. Lead task task_2e3949f3de5f, dispatch ctx_aa1c6a9af310. Codex / gpt-6.3-astra / medium, worker_hard, prepare. Read-only author inventory at a26bbb15a540c3d4dcb9fc02166fd58c46d551f0. No compilation, review verdict or proof claim.

## Recommendation

Keep GE-D1-jacobi v1 at the curve level with explicit metric and arbitrary real-line curve. Under the implicit parameters of the frozen NoConjugatePoints declaration below, omit CompactSpace for this definition. The proposed signature is `GrassmannianYangyang.HasConjugatePoints (g : SmoothMetric B M) (γ : ℝ → M) : Prop`. Use the RiemannianBundle induced by g locally and transparently reuse `GrassmannianEquidistribution.HasConjugatePoints 𝓘(ℝ, B) γ`. This uses only GE-D1-metric. The fully general upstream model-with-corners signature also works if the bundle instances are supplied by the caller. Neither definition requires a chosen orientation, an ordered pair of roots, distinct base points, a root at zero, periodic field data or a global normal on M.

For the unit-speed paper statement specialize γ to `fun t ↦ baseProjection g (geodesicFlow g t z)` for `z : UnitSphere g`. The existing equivalent direction interface is `g.conjugateDirection z`. If this becomes the Jacobi target itself, add GE-D1-sphere, GE-D1-base and GE-D1-flow as statement dependencies and retain compactness. The curve version also works directly with arbitrary γ in GE-X-morseIndex. A direction-only target would need a separate specialization link there.

**Dependency issue.** GE-D1-region v1 lists flow, base and metric only. Its upstream body already uses the exact curve predicate, but its statement graph lacks GE-D1-jacobi. This is a semantic edge gap, with no missing Lean implementation. Recommend recording region → jacobi through the canonical writer's dependency process, keeping the reviewed region abbreviation unchanged. If frozen dependencies cannot be amended in place, use the existing direction equivalence in a downstream bridge depending on both. GE-C3.2 also states direction conjugacy without listing Jacobi directly (see upstream corollary32). GE-S3-hit and GE-S3-cover have an indirect route via GE-D2-index. Check these if naming the new abbreviation directly. No evidence that a new metric region definition is needed.

## Source and upstream contracts

Primary paper/main.pdf pp. 2, 4 and paper/sections/01-introduction.tex:131–140, 02-preliminaries.tex:40–55 give the three regions and compact negative-test criterion. The explicit two-zero definition is in overleaf/sections/02-preliminaries.tex:64–80, with regions in 01-introduction.tex:66–73. The normal scalar equation applies in a parallel frame over ℝ, including one-sided orbits. Keep that equation distinct from the covariant definition. Unlabelled-O2-78 needs a scalar equation interface in the index/square or L2.4 work if separate coverage is intended.

Lake root formalization_Yangyang, Lean v4.37.0-rc2, path dependency ../formalization, TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909 (checkout HEAD checked), mathlib a7bad5ae42e320dcf36ebf887120108d5239c727 (manifest). The brief's missing-file warning comes from resolving at repo root. GE-D1-region is present in GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean:18–24 under the Lake root. Reviews A:88,110 and B:146 agree on the full line. The four strict-library files below under Jacobi and Definitions/Geometry have no diff from 836d63c.

Within TauCeti.Manifold and GrassmannianEquidistribution use the following common context from Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean:19–23 (strict library). In TauCeti the model is explicit on the predicates and implicit on the iff lemmas.

    variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
      [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
      [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

TauCeti Geometry/Manifold/Riemannian/Jacobi/Basic.lean:47–70, explicit arguments (I γ V s) with γ : ℝ → M, V : ∀ t, TangentSpace I (γ t), s : Set ℝ. The curvature slots and regularity are significant.

    structure IsJacobiFieldOn : Prop where
      /-- The base curve is a geodesic on the parameter set. -/
      isGeodesicCurveOn : IsGeodesicCurveOn I γ s
      /-- The section is `C²` as a map to the tangent bundle. -/
      contMDiffOn : ContMDiffOn 𝓘(ℝ, ℝ) I.tangent 2
        (fun r ↦ TotalSpace.mk' E (γ r) (V r)) s
      /-- The Jacobi equation, with the convention `R(X,Y)Z = [∇_X,∇_Y]Z - ∇_[X,Y]Z`. -/
      equation : ∀ r ∈ s,
        alongCurveWithin (leviCivitaConnection I M) γ
            (alongCurveWithin (leviCivitaConnection I M) γ V s) s r +
          (leviCivitaConnection I M).curvatureTensor (γ r) (V r)
            (curveVelocityWithin I γ s r) (curveVelocityWithin I γ s r) = 0

TauCeti Jacobi/Conjugate/Basic.lean:78–89, explicit (I γ s a b), a b : ℝ. The corresponding iff is isConjugateOn_iff.

    def IsConjugateOn : Prop :=
      a ∈ s ∧ b ∈ s ∧ a ≠ b ∧
        ∃ V : ∀ t, TangentSpace I (γ t), IsJacobiFieldOn I γ V s ∧
          V a = 0 ∧ V b = 0 ∧ ∃ t ∈ s, V t ≠ 0

Strict library Jacobi/ConjugatePoints.lean:27–28. Unit speed comes from the consumer.

    def HasConjugatePoints (γ : ℝ → M) : Prop :=
      ∃ a b : ℝ, TauCeti.Manifold.IsConjugateOn I γ Set.univ a b

Frozen GrassmannianYangyang.NoConjugatePoints, followed by the strict GrassmannianEquidistribution.SmoothMetric body in Paper/Definitions/Geometry/SmoothMetric.lean:118–120 (I = 𝓘(ℝ, B)).

    abbrev NoConjugatePoints
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        (g : SmoothMetric B M) : Prop :=
      g.noConjugatePoints

    def noConjugatePoints : Prop :=
      letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
      ∀ z : g.Sphere, ¬ HasConjugatePoints I (fun t ↦ g.base (g.flow t z))

Strict SmoothMetric API in Paper/Definitions/Geometry/Index.lean:20–40. The direction equivalence is definitional.

    variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    
    local notation "IB" => 𝓘(ℝ, B)
    
    open MeasureTheory ContMDiffRiemannianMetric
    
    variable [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

    def normalIndex (z : g.Sphere) (b : ℝ → ℝ) : ℝ :=
      ∫ t : ℝ, (deriv b t) ^ 2 - g.scalarCurvature (g.base (g.flow t z)) / 2 * b t ^ 2

    def negativeIndex (z : g.Sphere) : Prop :=
      ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ g.normalIndex z b < 0

    def conjugateDirection (z : g.Sphere) : Prop :=
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      HasConjugatePoints IB (fun t ↦ g.base (g.flow t z))

    theorem noConjugatePoints_iff : g.noConjugatePoints ↔ ∀ z : g.Sphere, ¬g.conjugateDirection z

## Route to consumers

1. Use the unit flow geodesic as in Paper/Section02/Lemma_2_3/Proof.lean:36–41. The strict Jacobi/Segment.lean:21–29,50–51 contracts below handle extension, restriction and order. They require a boundaryless model and a geodesic on the line.

    variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
      {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H} [I.Boundaryless]
      {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
      [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
      [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
      {γ : ℝ → M}

    theorem conjugate_segment_iff {a b : ℝ} (hab : a < b) (hγ : IsGeodesicCurve I γ) :
        IsConjugateOn I γ (Icc a b) a b ↔ IsConjugateOn I γ univ a b

    theorem hasConjugatePoints_iff_segment (hγ : IsGeodesicCurve I γ) :
        HasConjugatePoints I γ ↔ ∃ a b : ℝ, a < b ∧ IsConjugateOn I γ (Icc a b) a b

2. GE-X-morseIndex's proposed External.MorseIndex (Paper/External/MorseIndex.lean:44–58) takes a unit-speed γ, a < b, a parallel orthonormal pair and bounded continuous curvature coefficients on the interval. Its left side uses ∃ t ∈ Ioo a b, IsConjugateOn IB γ (Icc a t) a t. Its right side is strict negativity on two Dirichlet Sobolev components. GE-S2-segment must extend past the second zero and handle normal reduction and approximation, with support strictly inside for the converse. The proposed sign criterion does not supply the multiplicity counts in the source. External.MorseIndex remains an input to the strict library.
3. With the metric context above and Fact (Module.finrank ℝ B = 2), the relevant strict SmoothMetric contracts are in Paper/Section02/Lemma_2_3/Proof.lean:34–35,59–76 and Lemma_2_4/Proof.lean:28–32. Keep the external input visible. Fixed-test C² persistence in GE-L2.3 is separate from these smooth topology consequences.

    theorem conjugateDirection_iff_negativeIndex (hm : External.MorseIndex B M) (z : g.Sphere) :
        g.conjugateDirection z ↔ g.negativeIndex z

    theorem isOpen_conjugateDirection (hm : External.MorseIndex B M) :
        IsOpen {z : g.Sphere | g.conjugateDirection z}

    theorem conjugateDirection_flow (hm : External.MorseIndex B M) (t : ℝ) (z : g.Sphere) :
        g.conjugateDirection (g.flow t z) ↔ g.conjugateDirection z

    theorem conjugateDirection_reverse (hm : External.MorseIndex B M) (z : g.Sphere) :
        g.conjugateDirection (g.reverse z) ↔ g.conjugateDirection z

    theorem noConjugatePoints_iff_no_negative (hm : External.MorseIndex B M) :
        g.noConjugatePoints ↔ ∀ z : g.Sphere, ¬g.negativeIndex z

    theorem isClosed_noConjugatePoints (hm : External.MorseIndex B M) :
        IsClosed {h : SmoothMetric B M | h.noConjugatePoints}

    theorem no_positive_jacobi [Fact (Module.finrank ℝ B = 2)] (hm : External.MorseIndex B M)
        {z : g.Sphere} (hz : g.conjugateDirection z) {j : ℝ → ℝ}
        (hj : ContDiff ℝ 2 j)
        (he : ∀ t, deriv (deriv j) t = -(g.scalarCurvature (g.base (g.flow t z)) / 2) * j t) :
        ¬ ∀ t, 0 < j t

4. Paper/External/BLP.lean:88 excludes conjugate directions on singular support. Paper/Section03/Lemma_3_1/Proof.lean:46–48 concludes membership in measure support for each such direction of an admissible measure. Corollary_3_2/Proof.lean:59–71 uses ¬g.noConjugatePoints and concludes ∃ j, g.conjugateDirection (γ j).point. This is pointwise along the full orbit. For regions use N = {g | NoConjugatePoints g}, C = Nᶜ, O = interior N under TauCeti.MetricCInfty. Closedness is a theorem obligation. Residual and dense quantifiers use the indicated subtypes.

## Direct consumer inventory

Each link points to the exact statement. Frozen signatures follow below. J and N identify the two declared inputs.

- N [GE-C3.2](../../blueprint/nodes/GE-C3.2.md#statement) Corollary 3.2 · A conjugate closed orbit
- J [GE-D2-index](../../blueprint/nodes/GE-D2-index.md#statement) Compact index variation
- N [GE-D4-push](../../blueprint/nodes/GE-D4-push.md#statement) Endpoint current of an invariant measure
- J,N [GE-L2.3](../../blueprint/nodes/GE-L2.3.md#statement) Lemma 2.3 · Index criterion
- J [GE-L2.4](../../blueprint/nodes/GE-L2.4.md#statement) Lemma 2.4 · Positive Jacobi solutions
- J [GE-L3.1](../../blueprint/nodes/GE-L3.1.md#statement) Lemma 3.1 · Support on conjugate directions
- N [GE-L4.1](../../blueprint/nodes/GE-L4.1.md#statement) Lemma 4.1 · Continuity of the endpoint current
- N [GE-L4.2](../../blueprint/nodes/GE-L4.2.md#statement) Lemma 4.2 · Length comparison
- N [GE-L5.1](../../blueprint/nodes/GE-L5.1.md#statement) Lemma 5.1 · Marked minimization
- N [GE-L5.2](../../blueprint/nodes/GE-L5.2.md#statement) Lemma 5.2 · Unique classes and nondegenerate returns
- N [GE-P3.5](../../blueprint/nodes/GE-P3.5.md#statement) Proposition 3.5 · Density of rigidity
- N [GE-P5.3](../../blueprint/nodes/GE-P5.3.md#statement) Proposition 5.3 · Nearby metric selection
- N [GE-S2-closed](../../blueprint/nodes/GE-S2-closed.md#statement) Closedness of N
- J [GE-S2-segment](../../blueprint/nodes/GE-S2-segment.md#statement) From segment index to a compact test
- N [GE-S3-select](../../blueprint/nodes/GE-S3-select.md#statement) Smooth generic selection with a fixed test
- N [GE-S4-bigon](../../blueprint/nodes/GE-S4-bigon.md#statement) Uniqueness of a short crossing
- N [GE-S4-diverge](../../blueprint/nodes/GE-S4-diverge.md#statement) Intersecting lifts have disjoint endpoints
- N [GE-S4-end](../../blueprint/nodes/GE-S4-end.md#statement) Joint endpoint continuity
- N [GE-S4-linked](../../blueprint/nodes/GE-S4-linked.md#statement) Linked endpoints characterize crossings
- N [GE-S4-min](../../blueprint/nodes/GE-S4-min.md#statement) Global minimization on the universal cover
- N [GE-S4-track](../../blueprint/nodes/GE-S4-track.md#statement) Uniform tracking and ideal endpoints
- N [GE-S5-Fermi](../../blueprint/nodes/GE-S5-Fermi.md#statement) Curvature bump along one embedded arc
- N [GE-S5-axis](../../blueprint/nodes/GE-S5-axis.md#statement) Lift to a marked axis
- N [GE-S5-continue](../../blueprint/nodes/GE-S5-continue.md#statement) Continuation at a prescribed period
- N [GE-S5-displacement](../../blueprint/nodes/GE-S5-displacement.md#statement) Asymptotic displacement lower bound
- N [GE-S5-iterate](../../blueprint/nodes/GE-S5-iterate.md#statement) Nondegeneracy at every marked period
- N [GE-S5-move](../../blueprint/nodes/GE-S5-move.md#statement) Persistence in weak orbital neighborhoods
- N [GE-S5-periodic](../../blueprint/nodes/GE-S5-periodic.md#statement) Periodic normal-field contradiction
- N [GE-S5-prime](../../blueprint/nodes/GE-S5-prime.md#statement) Robust real spectrum implies prime hyperbolicity
- N [GE-S5-residual](../../blueprint/nodes/GE-S5-residual.md#statement) Open dense weak approximation sets for χ<0
- N [GE-S5-shrink](../../blueprint/nodes/GE-S5-shrink.md#statement) Coincidence of traces
- N [GE-S6-C](../../blueprint/nodes/GE-S6-C.md#statement) Residual line equidistribution on C
- N [GE-S6-Hopf](../../blueprint/nodes/GE-S6-Hopf.md#statement) Hopf inequality and equality case
- N [GE-S6-O](../../blueprint/nodes/GE-S6-O.md#statement) Residual line equidistribution on O
- N [GE-S6-empty](../../blueprint/nodes/GE-S6-empty.md#statement) No interior in nonnegative Euler characteristic
- N [GE-T1.3](../../blueprint/nodes/GE-T1.3.md#statement) Theorem 1.3 · Generic rigidity on C
- N [GE-T1.4](../../blueprint/nodes/GE-T1.4.md#statement) Theorem 1.4 · Individual orbits on O
- J [GE-T2.8](../../blueprint/nodes/GE-T2.8.md#statement) Theorem 2.8 · BLP Cor. 4.2, arXiv 2301.07391v3 p. 17
- N [GE-X-greenLine](../../blueprint/nodes/GE-X-greenLine.md#statement) Contreras–Mazzucchelli App. A.1 pp. 15–16 before Thm. A.2
- J [GE-X-morseIndex](../../blueprint/nodes/GE-X-morseIndex.md#statement) PSU Def. 3.7.14 and Thm. 3.7.18 pp. 97–100

### Frozen region consumers under GrassmannianYangyang/Frozen/Paper

ClosedNoConjugate.lean (GrassmannianYangyang, universes u v)

    theorem closedNoConjugate
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
        IsClosed {g : SmoothMetric B M | NoConjugatePoints g}

EmptyInteriorOfNonnegativeEuler.lean (GrassmannianYangyang, universes u v)

    theorem emptyInteriorOfNonnegativeEuler
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
        (hχ : 0 ≤ surfaceEuler B M) :
        interior {g : SmoothMetric B M | NoConjugatePoints g} = ∅

OrbitPersistence.lean (GrassmannianYangyang, universes u v)

    theorem orbitPersistence
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
        (r : SmoothMetric B M) :
        ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
          ∀ a : MarkedOrbit g.val, ∀ U : Set (ProbabilityMeasure (UnitSphere r)),
            U ∈ 𝓝 (referenceOrbit r g.val a) →
              ∀ᶠ h : interior {k : SmoothMetric B M | NoConjugatePoints k} in 𝓝 g,
                ∃ b : MarkedOrbit h.val, referenceOrbit r h.val b ∈ U

Proposition35.lean (GrassmannianYangyang, universes u v)

    theorem proposition35
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
        Dense {g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ |
          admissible g.val = {liouville g.val}}

Proposition53.lean (GrassmannianYangyang, universes u v)

    theorem proposition53
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
        (hχ : surfaceEuler B M < 0) (r : SmoothMetric B M) :
        ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
          ∃ (h : ℕ → interior {g : SmoothMetric B M | NoConjugatePoints g})
            (a : ∀ n : ℕ, MarkedOrbit (h n).val),
            Tendsto h atTop (𝓝 g) ∧
            Tendsto (fun n : ℕ ↦ referenceOrbit r (h n).val (a n)) atTop
              (𝓝 ((liouville g.val).map (radial g.val r)))

Theorem13.lean (GrassmannianYangyang, universes u v)

    theorem theorem13
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
        ∀ᶠ g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ in
          residual (↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ),
          admissible g.val = {liouville g.val} ∧
            ∀ γ : ℕ → MarkedOrbit g.val,
              ProjectedEquidistributed γ (baseProjection g.val) (areaProbability g.val) →
              ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val)

Theorem14.lean (GrassmannianYangyang, universes u v)

    theorem theorem14
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
        ∀ᶠ g : interior {g : SmoothMetric B M | NoConjugatePoints g} in
          residual (interior {g : SmoothMetric B M | NoConjugatePoints g}),
          ∃ γ : ℕ → MarkedOrbit g.val,
            Function.Injective
              (fun j : ℕ ↦ baseProjection g.val '' (geodesicFlow g.val).orbit (γ j).point) ∧
            Tendsto (fun j : ℕ ↦ symmetrizedOrbit (reversal g.val) (γ j)) atTop
              (𝓝 (liouville g.val))

## SHA-256 of inputs

    331344e032b323eae4f3fa4a2c10c787e47b775fc5735135c5cad8aa08ab031f  formalization.json
    dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
    fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
    f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4  paper/main.pdf
    118206fd1c7fee5dade2d760e8ff88e51eab26f1bb480c69d2c6efe3450ba323  blueprint/nodes/GE-D1-admissible.md
    09b25562d87f6aa245ff7dea851ee79d1b7bffbc71dedcd5e30e9f8d472253e5  blueprint/nodes/GE-D1-angle.md
    492dba53481d5919ab7e97f1a8faeefca2fd592b9a3060a02a02ad9d2ba13b62  blueprint/nodes/GE-D1-area.md
    c38f8f8b44ca87cdf330824609e1dea03b14f4ba46d51e47a27a2880463cdb3c  blueprint/nodes/GE-D1-base.md
    2baef0640ce6d0810c19fdce3022303a1999844aa6c19fd8c1293c75dcc9e8d8  blueprint/nodes/GE-D1-curve.md
    b5aa331043fa2d82be98278868cc7ad2d63b78e11c5e2179622f0181bdd4733c  blueprint/nodes/GE-D1-flow.md
    7dcdcc1e1a2ba1b1b45f36d990aef91ddf6d54d39460e90f3f165501389038a5  blueprint/nodes/GE-D1-jacobi.md
    aeb728eeba13d7eb10e089f1ea00360f40e0cb4419575a2a47c2ee10c84e7ad0  blueprint/nodes/GE-D1-law.md
    cbadafa65d553d7138e4051914516600bd12feeeea9ab800918150cf6d3f60d3  blueprint/nodes/GE-D1-line.md
    f70b28cf694a5d7a571a353e573c1a4bf75236e9b086d502ef1f8410de32c08b  blueprint/nodes/GE-D1-lines.md
    e28fd575fb1a1597ad074d0cfd27dc452389aef0371ee4419f5eacabfd606ae4  blueprint/nodes/GE-D1-liouville.md
    5e993d89e63a5f1dd5c76680b09e35f93af0fbf2783a9c8193567f78ea0c7780  blueprint/nodes/GE-D1-metric.md
    7fb03a1ee430d06e16c4a3cd84e4be8f0969b57f951f6f96a8237dcf6d145dea  blueprint/nodes/GE-D1-normal.md
    c8a730d168cb45cf4acf10aca7528c0b121fe83140703e9949c6af9bcab3de89  blueprint/nodes/GE-D1-orbit.md
    9af43d253e365ee0ebc485c21a71a3f5aac829f13ecfc2641f74d690b23a41f1  blueprint/nodes/GE-D1-orbitLaw.md
    fd51aef719eae9b87221337e575d1a30a4ecc3e93549aee208ff6622c9d5a249  blueprint/nodes/GE-D1-projected.md
    8dc285a6548efecaa629ea6e39f652a17a28204f0f0b839a353ebd366aabea47  blueprint/nodes/GE-D1-region.md
    858aa0b1d2b109829ca26002c6a538fd9e85d3d71813da584e5f9ff12b7e48d7  blueprint/nodes/GE-D1-reverse.md
    8946bfddab74daa301628e56776ab41e8ae6ca421d39afa9644382dcb551dbf6  blueprint/nodes/GE-D1-sphere.md
    5d66b966a406c4f382bb1711a1b41e1b7367deeb74f359bb7b7f645c1e0b8b06  blueprint/nodes/GE-D1-sym.md
    87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex
    d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
    f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex
    b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
    99581d06994d68f7185d4bb0a8064b685dc304bd2509df2b58697b80ff78cd97  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean
    0a03ae0cbfbc5ba5e89254ef638e500769daef65a97c981cd6a071ea0e8d3b48  formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Jacobi/Basic.lean
    e8813b11f3e3568dd3dcf5e8e3d0709d07a75159ad73aa54d8cc0c42dc222aba  formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Jacobi/Conjugate/Basic.lean
    b8c0bd79a58508b79bf2e9786cbc0688e812d0067d8f9e0b282cb8983d5b5f2f  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean
    682943044fe421acd71b7d92092cafe8b34bf3b6a5334e27181389ce0f7d3cd5  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean
    131aa14006ebe3e0792f3a4eaecc565ecc7f3fa114dbd8d74e8f82ed2f827685  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean
    db791f81c60f686d146348a77e0e1b8fd8804589f7b8556d008207fb8de6d0b4  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Segment.lean
    1e53acd26187ceb8b4d45e427d96b347a64a90b76dafb98cb80c562d57273cd4  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean
    d0e2f2d3ad904275399a5cc4cda1de48ee00ab625223864471082264a50d09f2  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_4/Proof.lean
    654ed8ffbbf2722be1d9b153b750ea2fc0a914a6546c85842a4f5332fe59ed34  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean
    c4f124f32b86766432cd09a0080dc123c5e2488f8f3b7f4302f0629e019b7823  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EmptyInteriorOfNonnegativeEuler.lean
    69ab71120dd09bfefbb8d914fdfa8a14c776404cc71219e192ef774d83ae6323  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean
    b1cbe3207d5756e7c18c5aaa97958af73e98f630d7fd0feab457eb0f117f6df7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition35.lean
    87ac0aa8d4583b24ca738d767f06dac322b98caff42b8bbcc3f1525ff6e3175d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition53.lean
    64526062f7aa665704d0bb8f66d5ed8b41850a10d2919d656bed060342d8a276  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem13.lean
    27fd18600065f693c928e5d3c0c1e9c3096fe840cff3b884b8a8539f40095dcb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem14.lean
    ed932937e31adbe3b2bbedb8077590c2af6aaae7b85bf1b55fac835ae0053663  blueprint/nodes/GE-C3.2.md
    735bca10465f76c60aa8ac32cc0e1b6a009c503e4af8a418297acd7ad28e0411  blueprint/nodes/GE-D2-index.md
    620240f84a4e907d5e907fbe34e39e31ea1f1add2971644904a1c94342f21d14  blueprint/nodes/GE-D4-push.md
    d843f817ccb7a97efbd58918dafe62adcb28bb254b6b886ce93e8720f2b062b1  blueprint/nodes/GE-L2.3.md
    69f60c5be5592053ad29770dfc76bc4f1c252fda545cd2df00034afd4ed42a6d  blueprint/nodes/GE-L2.4.md
    2cf82d85b57403361f7785be5a52592a0b670af71996859dbacb8cdfa06de99b  blueprint/nodes/GE-L3.1.md
    9d0a1b5f1ad4c02d0b0b672ee90b6f1213480953996745e2a4024a4dbf1ebc15  blueprint/nodes/GE-L4.1.md
    164e0befc34e09c26d54bbe14c5f245bb25fad5aa8d0c9f08c809337fb0d49d8  blueprint/nodes/GE-L4.2.md
    e439640b775729768f8db17710833861db2396c41d09ba1005f4fc1f19040db1  blueprint/nodes/GE-L5.1.md
    c375a744ba7924fbe916469017687f93517225e752ac5733eb1afc5f743c8b48  blueprint/nodes/GE-L5.2.md
    9769e55299a4bb7940b5f0b96110c3b492af99b034296b02f7ddc5aea941e1ea  blueprint/nodes/GE-P3.5.md
    e87c200d36ac02586acad1ff875c98524ab570b62adf385f119b51e4b57f8018  blueprint/nodes/GE-P5.3.md
    d39dc43fdd899e806a15e8fafc887890d7cd4c01c8e14621dcb08d2728a09bb3  blueprint/nodes/GE-S2-closed.md
    1f8eda053d9fc6c8363aac809e06384cf0e2cb5a7c7f54802596d0339124aadb  blueprint/nodes/GE-S2-segment.md
    63bffa9a9fa7eee4b948bd3f7d5f537095b3d14ab93b55325221d9aa00f733c2  blueprint/nodes/GE-S3-select.md
    f381f9a7fd024fa11e790aa35f6437464c3b306a6b0b98b529c9745454cf75d6  blueprint/nodes/GE-S4-bigon.md
    3b1822ff5637756619a6d5865fef094b1029e2cf390b97f8d39ca6e59642c762  blueprint/nodes/GE-S4-diverge.md
    22bf373d1dc9ffb27345c60a376adebaff9e42fb60557576998f33c587da1e89  blueprint/nodes/GE-S4-end.md
    770827e6949227b37dae7b4d8eddd451f2691bd2815c83ec24d3d751ad57e2ac  blueprint/nodes/GE-S4-linked.md
    bf75df65daef7b0415fa145f2fd145d8bdd0efda5452ccd94cd2ba644e4cd3ce  blueprint/nodes/GE-S4-min.md
    1f61cee9f667193e378c04aae9bdfa6242380f438d0bfdace22a2b10c4c7ab15  blueprint/nodes/GE-S4-track.md
    f0aa8f97fde660206fe606c564d84a0993caeecea7e93be66180c2743884894b  blueprint/nodes/GE-S5-Fermi.md
    4fbbd1a7dab8b2e5b42e4688e1e71269fa26f01956858f9771e63411963e2680  blueprint/nodes/GE-S5-axis.md
    089770a5559f91a75fcbde1dbc70dbb44ad2e7a3a301dda68e3185a7551b095c  blueprint/nodes/GE-S5-continue.md
    dba1f92e51e9a5be36ee83b49be8ab465c8aca31d90ebc5857807969447f453a  blueprint/nodes/GE-S5-displacement.md
    0a657470d0e9759ed954dccef4466356be912e987bcc419dc132ce72fac3b134  blueprint/nodes/GE-S5-iterate.md
    bd62911e91b3eb97a37479ca052486ddd819f7d30f7438091bc913f4e2069adf  blueprint/nodes/GE-S5-move.md
    947aa9b371a722095e68b1af3eb97b59ae0a3b0b1025b55a4f9c0baf44afb0a3  blueprint/nodes/GE-S5-periodic.md
    6fbced7b2bf02ff5b95cf21c9fd4fa87939c682acd8b8b331ae165c2c82d432d  blueprint/nodes/GE-S5-prime.md
    9e35f43327e5971e1b2641d5eefe04fb750ceff36ac01c4d2b786870a72b8b5d  blueprint/nodes/GE-S5-residual.md
    cef501bf31087f4da7f664dc3ea7aa84d58a0dd014615630e735f17207d38d6b  blueprint/nodes/GE-S5-shrink.md
    a0d67c80cbcb22bec21fea02d4f242a4f01bb975ece774a405bb7e627827a3ec  blueprint/nodes/GE-S6-C.md
    34154e3dc38998cc65d17f04d055ab6f2708b9dfb40f020f870c92ba0a2cfdac  blueprint/nodes/GE-S6-Hopf.md
    46032b1180c809fe9447f961d6cd9183b7d1a3fd8399fa0b0d66beefdd092649  blueprint/nodes/GE-S6-O.md
    c9c0939b2e8ebd9c365a5357556c4b485dff752d289657cd958e3b495c04c06f  blueprint/nodes/GE-S6-empty.md
    21387675c0e3eeca50dcec52883636630c83060dd33d651f955bb044e6fc232a  blueprint/nodes/GE-T1.3.md
    a67e9c832dfebd65554ed7195538dac673c60acfab7132e9dbcbbebe2d3c8cb6  blueprint/nodes/GE-T1.4.md
    0922a9c980c2a24d3b1547ffd8aa2ccea505a5cda25259da85d0f69a34d7d202  blueprint/nodes/GE-T2.8.md
    57c9e01b9419db5282da4942a84cac88fe6093bcf27b92f4b77829fc25100570  blueprint/nodes/GE-X-greenLine.md
    ea4312fadccf4cf6e725ba19d29c68def09855b8c08472020bef85fe33327d21  blueprint/nodes/GE-X-morseIndex.md
