# Compact index and Jacobi preparation

Author preparation only, codex / gpt-6.3-astra / low, worker_routine. Task task_65076d74f32a, dispatch ctx_10979e0ca7c9, parent task_4932eea95e05. Static source inspection at a26bbb15a540c3d4dcb9fc02166fd58c46d551f0, interfaces v1. No compilation, proof or independent review.

The nested formalization_Yangyang project pins Lean v4.37.0-rc2, local ../formalization, TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909 and mathlib a7bad5ae42e320dcf36ebf887120108d5239c727. Paths below are repository relative. Library names are under GrassmannianEquidistribution unless qualified otherwise.

## GE-D2-index and conjugacy

Overleaf §2 lines 64–88 and paper §2 lines 40–50 use the complete real parameter line, including one-sided periodic orbits. Recommend transparent reuse of SmoothMetric.normalIndex with negativeIndex as the existential consumer and conjugateDirection as the geometry adapter. Keep the same b available to GE-S2-persist. Frozen GrassmannianYangyang.baseProjection and geodesicFlow supply g.base and g.flow. No orientation, periodic normal or distinguished time zero. The index function takes arbitrary real functions and the predicate enforces test regularity.

`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:18–47`

    namespace GrassmannianEquidistribution.SmoothMetric

    variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

    local notation "IB" => 𝓘(ℝ, B)

    open MeasureTheory ContMDiffRiemannianMetric

    variable [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

    /-- Normal index form evaluated on the diagonal, in `eq:index`. -/
    def normalIndex (z : g.Sphere) (b : ℝ → ℝ) : ℝ :=
      ∫ t : ℝ, (deriv b t) ^ 2 - g.scalarCurvature (g.base (g.flow t z)) / 2 * b t ^ 2

    def negativeIndex (z : g.Sphere) : Prop :=
      ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ g.normalIndex z b < 0

    def conjugateDirection (z : g.Sphere) : Prop :=
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      HasConjugatePoints IB (fun t ↦ g.base (g.flow t z))

    theorem noConjugatePoints_iff : g.noConjugatePoints ↔ ∀ z : g.Sphere, ¬g.conjugateDirection z


    theorem negativeIndex_iff (z : g.Sphere) :
        letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
        g.negativeIndex z ↔ ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧
          (∫ t : ℝ, (deriv b t) ^ 2 -
            Surface.gaussianCurvature IB (g.flow t z).val.proj * b t ^ 2) < 0

`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean:17–28`

    namespace GrassmannianEquidistribution

    variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
      [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
      [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

    /-- In §2.2 neither conjugate time is fixed at zero. Tau Ceti's predicate
    includes distinctness and a Jacobi field nonzero somewhere on the parameter set. -/
    def HasConjugatePoints (γ : ℝ → M) : Prop :=
      ∃ a b : ℝ, TauCeti.Manifold.IsConjugateOn I γ Set.univ a b

`formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Jacobi/Conjugate/Basic.lean:80–83`

    def IsConjugateOn : Prop :=
      a ∈ s ∧ b ∈ s ∧ a ≠ b ∧
        ∃ V : ∀ t, TangentSpace I (γ t), IsJacobiFieldOn I γ V s ∧
          V a = 0 ∧ V b = 0 ∧ ∃ t ∈ s, V t ≠ 0

## GE-S2-segment

Use the complete-line equivalence in SmoothMetric as the child consumed by GE-L2.3, GE-L2.4 and GE-S2-closed. Retain the v1 proof edge to GE-X-morseIndex separately from the public mathematical conclusion. The existing reusable theorem takes hm explicitly. Its local context for both SmoothMetric results is the index context above with [Fact (Module.finrank ℝ B = 2)] and T2Space preceding CompactSpace.

`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:32–35`

    variable [T2Space M] [CompactSpace M] [Fact (Module.finrank ℝ B = 2)] (g : SmoothMetric B M)

    theorem conjugateDirection_iff_negativeIndex (hm : External.MorseIndex B M) (z : g.Sphere) :
        g.conjugateDirection z ↔ g.negativeIndex z

`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Segment.lean:30–34`

    theorem interior_conjugate_iff_negative_test (hm : External.MorseIndex B M)
        (z : g.Sphere) (a b : ℝ) (hab : a < b) :
        letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
        (∃ t ∈ Ioo a b, IsConjugateOn IB (fun u ↦ g.base (g.flow u z)) (Icc a t) a t) ↔
          ∃ f : 𝓓((⟨Ioo a b,isOpen_Ioo⟩ : Opens ℝ), ℝ), g.normalIndex z f < 0

Paper §2 lines 50–55 give the bridge omitted at overleaf lines 90–97. Route in Proof.lean lines 36–57 and Segment.lean lines 35–57 follows this order.

1. Pass between full-line conjugacy and ordered endpoints using the existing geodesic restriction and extension equivalence. Extend the later endpoint t to t+1 for the strict interior condition. Endpoint nullity alone cannot give negativity.
2. Supply the unit-speed parallel tangent frame and bounded continuous matrix diag(0,K), K equal to half scalar curvature along the orbit. Apply the strict vector statement below. The registered witness in formalization/ExternalInputs/MorseIndex.lean lines 23–30 is ExternalInputs.morseIndex (B M) : External.MorseIndex B M with CompactSpace, T2Space, SecondCountableTopology and ConnectedSpace on M. It remains an unproved external obligation. GE-X-morseIndex cites PSU Def. 3.7.14 and Thm. 3.7.18, pp. 97–100.
3. Use normal_segment_index and negative_segment_index_iff for tangential energy and H¹₀ density (IndexForm/Dirichlet.lean lines 24–69). Conversely enclose tsupport in an open interval with strict margins and package the same test in 𝓓. Keep the segment condition on Icc a t distinct from the test domain Ioo a b.

`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Segment.lean:50–51`

    theorem hasConjugatePoints_iff_segment (hγ : IsGeodesicCurve I γ) :
        HasConjugatePoints I γ ↔ ∃ a b : ℝ, a < b ∧ IsConjugateOn I γ (Icc a b) a b

`formalization/GrassmannianEquidistribution/Paper/External/MorseIndex.lean:35–58`

    def segmentIndex {Ω : Opens ℝ} (C : Fin 2 → Fin 2 → ℝ →ᵇ ℝ)
        (V : Fin 2 → W1p0 volume Ω 2) : ℝ :=
      (∑ i, ‖W1p.gradient (V i).val‖ ^ 2) -
        ∑ i, ∑ j, ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 (C i j) (W1p.value (V i).val),
          W1p.value (V j).val⟫_ℝ

    variable (B M) [T2Space M] in
    /-- Sign of Ind, with the right endpoint *excluded*. No smooth compactly
    supported scalar extremal, complete-line conjugacy, or stability is assumed. -/
    def MorseIndex : Prop :=
      Module.finrank ℝ B = 2 → ∀ g : SmoothMetric B M,
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ γ : ℝ → M, IsGeodesicCurve IB γ → (∀ t, ‖curveVelocity IB γ t‖ = 1) →
      ∀ a b : ℝ, a < b →
      ∀ P : Fin 2 → ∀ t, TangentSpace IB (γ t),
        (∀ i, ∀ t ∈ Icc a b, ContMDiffAt 𝓘(ℝ) (IB).tangent ∞
          (fun u ↦ TotalSpace.mk' B (γ u) (P i u)) t ∧
          alongCurve (leviCivitaConnection IB M) γ (P i) t = 0) →
        (∀ t ∈ Icc a b, Orthonormal ℝ (fun i ↦ P i t)) →
      ∀ C : Fin 2 → Fin 2 → ℝ →ᵇ ℝ, (∀ i j, ∀ t ∈ Icc a b,
        C i j t = ⟪(leviCivitaConnection IB M).curvatureTensor (γ t)
          (P i t) (curveVelocity IB γ t) (curveVelocity IB γ t), P j t⟫_ℝ) →
        ((∃ t ∈ Ioo a b, IsConjugateOn IB γ (Icc a t) a t) ↔
          ∃ V : Fin 2 → W1p0 volume (⟨Ioo a b,isOpen_Ioo⟩ : Opens ℝ) 2, segmentIndex C V < 0)

`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Normal.lean:30–32`

    theorem normal_segment_index {Ω : Opens ℝ} (K : ℝ →ᵇ ℝ) (V : Fin 2 → W1p0 volume Ω 2) :
        External.segmentIndex ![![0,0],![0,K]] V =
          ‖W1p.gradient (V 0).val‖ ^ 2 + dirichletIndex K (V 1).val

`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Normal.lean:36–38`

    theorem negative_segment_index_iff (Ω : Opens ℝ) (K : ℝ →ᵇ ℝ) :
        (∃ V : Fin 2 → W1p0 volume Ω 2, External.segmentIndex ![![0,0],![0,K]] V < 0) ↔
          ∃ b : 𝓓(Ω, ℝ), (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0

## GE-S2-square

Overleaf §2 lines 100–107 and paper §2 lines 62–69 require equality for every smooth compact test. Proposed child under the index context takes g, z, implicit j b : ℝ → ℝ, hj, hp, heq below with K t = g.scalarCurvature (g.base (g.flow t z)) / 2, hb : ContDiff ℝ ∞ b and hs below. Return g.normalIndex z b equal to the exact right integral below. Reuse the scalar identity by lowering test regularity to C¹ and unfolding the diagonal index. No additional K regularity, Morse input or uniform positive lower bound on j. The total derivative uses b² j′/j. Keep equality for GE-S3-clear. GE-L2.4 consumes nonnegativity against the negative witness as in Paper/Section02/Lemma_2_4/Proof.lean lines 28–37.

`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean:42–46`

    namespace GrassmannianEquidistribution.Microlocal
    variable {j K b : ℝ → ℝ}
    theorem index_eq_of_positive_jacobi (hj : ContDiff ℝ 2 j) (hp : ∀ t, 0 < j t)
        (heq : ∀ t, deriv (deriv j) t = -K t * j t)
        (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b) :
        (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) =
          ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2

## Remaining gates

GE-D1-jacobi is statement-specified. Freeze it before GE-D2-index, then freeze the segment or square child after independent statement review. All three targets are scaffold. Segment coverage remains conditional on the registered external witness even after local implementation. Next obligation is a frozen segment or square child under a fresh gated assignment.

## Input SHA-256

    b5aa331043fa2d82be98278868cc7ad2d63b78e11c5e2179622f0181bdd4733c  blueprint/nodes/GE-D1-flow.md
    c38f8f8b44ca87cdf330824609e1dea03b14f4ba46d51e47a27a2880463cdb3c  blueprint/nodes/GE-D1-base.md
    7dcdcc1e1a2ba1b1b45f36d990aef91ddf6d54d39460e90f3f165501389038a5  blueprint/nodes/GE-D1-jacobi.md
    735bca10465f76c60aa8ac32cc0e1b6a009c503e4af8a418297acd7ad28e0411  blueprint/nodes/GE-D2-index.md
    1f8eda053d9fc6c8363aac809e06384cf0e2cb5a7c7f54802596d0339124aadb  blueprint/nodes/GE-S2-segment.md
    225c1c4d624de0de88b12f0ec0be980a7cdbf7c7c21dbc9fc83898d327174b89  blueprint/nodes/GE-S2-square.md
    ea4312fadccf4cf6e725ba19d29c68def09855b8c08472020bef85fe33327d21  blueprint/nodes/GE-X-morseIndex.md
    d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
    b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
    331344e032b323eae4f3fa4a2c10c787e47b775fc5735135c5cad8aa08ab031f  formalization.json
    fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
    dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
    e8813b11f3e3568dd3dcf5e8e3d0709d07a75159ad73aa54d8cc0c42dc222aba  formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Jacobi/Conjugate/Basic.lean
    131aa14006ebe3e0792f3a4eaecc565ecc7f3fa114dbd8d74e8f82ed2f827685  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean
    99581d06994d68f7185d4bb0a8064b685dc304bd2509df2b58697b80ff78cd97  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean
    1e53acd26187ceb8b4d45e427d96b347a64a90b76dafb98cb80c562d57273cd4  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean
    3932f4c3d4e5530b87d1c146d20428b5f6ecbab6fb3b742dcd0c8f05b377993f  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Segment.lean
    db791f81c60f686d146348a77e0e1b8fd8804589f7b8556d008207fb8de6d0b4  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Segment.lean
    d1952ddc3ee92b990b7d5a3fd87594f52144e5087e6c7186614d044c6a020556  formalization/GrassmannianEquidistribution/Paper/External/MorseIndex.lean
    c42ea7416fc755a527841e1aa218f3f6c75277f4d43b6008c64c19fc0c8f485b  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Normal.lean
    81a0898a9a5952eda9194a9b06ada9fb8a016ba2e9f7391d54db75cdc695b7d4  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean
    d0e2f2d3ad904275399a5cc4cda1de48ee00ab625223864471082264a50d09f2  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_4/Proof.lean
    f9a30b9209f4a9022a92f09d426e8fff737f99e6699646ebb6c845de2de5b92b  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Dirichlet.lean
    4d2065a6e85f2f6d1a9d55a231459ac12444d02287ca4706bb6d85ab47f62bfd  formalization/ExternalInputs/MorseIndex.lean
