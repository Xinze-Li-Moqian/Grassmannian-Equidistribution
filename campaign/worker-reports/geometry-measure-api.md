# Geometry measure interface preparation

Codex / gpt-6.3-astra / low, worker_routine, task_adfdc85a1591, ctx_26a0121fc6b8 for task_2e3949f3de5f / ctx_aa1c6a9af310. Source inspection at a26bbb15a540c3d4dcb9fc02166fd58c46d551f0. All nine nodes v1. Lean v4.37.0-rc2, Mathlib a7bad5ae42e320dcf36ebf887120108d5239c727, TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909. The manifest in formalization_Yangyang resolves the paper library to ../formalization.

## Route and boundaries

1. Paper §1 lines 15–28 and Overleaf lines 9–23 use normalized area and full-circle Haar probability. The half-circle formula applies only after line projection. Expose GE-D1-angle as SmoothMetric.angular on the same metric and sphere as the frozen Liouville wrapper. Use AngularLaw lines 22–29 for SM = UnitTangent I M, Frames = OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace I x) ℂ and Θ = AddCircle (2 * π). The framed law pushes Haar probability along θ ↦ (p.proj, p.frame (angularVector θ)). Same-base equality covers all real linear isometries including reflections. Use angularLaw_eq for GE-S1-frame and GE-S2-frame. Continuous descent requires a continuous bundle metric, with no continuous global frame assumption. GE-S2-disint needs the base projection.
2. Expose GE-D1-area as SmoothMetric.area using the metric context of AreaProbability without Nonempty. Borel lines 68–90 package TauCeti.riemannianVolume I M with the bundle from g.toRiemannianMetric and g.continuous_metric. Read the restriction formula before chart integration. The Haar measure is attached to Module.finBasis, and change of frame uses the absolute determinant. Local finiteness plus compactness gives finiteness. Use Nonempty for nonzero mass and normalization. GE-D4-mass needs the total mass of the finite measure. GE-X-liouville can consume both the area restriction and angular equality.
3. Keep GE-D1-liouville unchanged. Open scoped GrassmannianEquidistribution.SmoothMetric for Borel and compact instances. At UnitTangent level install the same bundle and g.sphereMeasurable, g.sphereBorel as Liouville lines 33–38. Coerce probabilities and finite measures to Measure for integrals, retain ProbabilityMeasure for maps and weak limits. Use integral_liouville for continuous real tests, liouville_base and liouville_reverse for marginals and parity. Flow invariance is separate. GE-D1-law uses the line pushforward.
4. Paper lines 154–161 and Overleaf lines 104–111 give η and ν = period times η. GE-D1-sym uses a generic continuous R and marked full period, including repeats. Instantiate R with reversal. Involutivity is needed for reversal invariance and time reversal for flow invariance. Use continuous.measurable for composition of probability maps. GE-S1-even and GE-S4-orbit can use the invariant projection identity and period-weighted tests. GE-D2-ref pushes η along g.radial r. The frozen wrapper returns only η. For ν use the period factor explicitly.
5. Direct frozen uses under formalization_Yangyang/GrassmannianYangyang/Frozen/Paper include Theorem14:35–36 (both probabilities), Theorem13:35 and Proposition35:27 (singleton), Proposition53:36 (radial pushforward). These are statement consumers. No compiler experiment or review was performed. No missing upstream declaration identified. The remaining gate is independent statement review and freeze of angle and area, with elaboration of scoped instances still unchecked. Preserve existing constitutional signatures.

## Direct node consumers from input lists

- GE-D1-angle → GE-D2-mode, GE-S1-frame, GE-S2-disint, GE-S2-frame, GE-S4-diff, GE-S4-frame, GE-S4-max, GE-S6-parallel, GE-X-liouville
- GE-D1-area → GE-D4-mass, GE-P4.3, GE-S2-cont, GE-S2-sheet, GE-S4-diff, GE-S4-first, GE-S4-frame, GE-S4-max, GE-S5-diagonal, GE-S5-moments, GE-S5-penalty, GE-S6-GB, GE-S6-Hopf, GE-X-liStaffa, GE-X-liouville
- GE-D1-liouville → GE-D1-law, GE-D2-mode, GE-D4-mass, GE-L2.1, GE-L2.2, GE-P3.4, GE-P3.5, GE-P5.3, GE-R6.2, GE-S1-even, GE-S2-Szego, GE-S2-cont, GE-S2-liouville, GE-S3-Gdelta, GE-S3-descend, GE-S3-project, GE-S5-distinct, GE-S5-normalize, GE-S5-residual, GE-S6-nofocal, GE-S6-null, GE-S6-spec, GE-S6-sphere, GE-T1.1, GE-T1.3, GE-T1.4, GE-T2.8, GE-X-blpSzego
- GE-D1-sym → GE-D2-ref, GE-S1-even, GE-S3-cluster, GE-S4-orbit, GE-S5-diagonal, GE-S5-distinct, GE-S5-normalize, GE-S5-primitive, GE-S6-O, GE-T1.4

## Source signatures with ambient variables inherited from cited files


**formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/CircleMeasure.lean**

- L49 `theorem exists_angular_reparametrization (A : ℂ ≃ₗᵢ[ℝ] ℂ) : ∃ σ : AddCircle (2 * π) → AddCircle (2 * π), MeasurePreserving σ AddCircle.haarAddCircle AddCircle.haarAddCircle ∧ ∀ t, A (angularVector t) = angularVector (σ t)`

**formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean**

- L31 `def framedDirection (p : Frames) (θ : Θ) : SM`
- L44 `def framedLaw (p : Frames) : ProbabilityMeasure SM`
- L53 `theorem framedLaw_eq (p q : Frames) (h : p.proj = q.proj) : framedLaw p = framedLaw q`
- L79 `def angularLaw (x : M) : ProbabilityMeasure SM`
- L82 `theorem angularLaw_eq (p : Frames) : angularLaw p.proj = framedLaw p`
- L87 `theorem continuous_angularLaw : Continuous (angularLaw (I := I) (M := M))`

**formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Circle.lean**

- L72 `theorem angularLaw_projection [MeasurableSpace M] [BorelSpace M] (x : M) : ((angularLaw (I := I) x).map (footpoint I M) : Measure M) = Measure.dirac x`
- L68 `theorem angularLaw_reverse (x : M) : (angularLaw (I := I) x).map (reversal I M) = angularLaw x`

**formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Basic.lean**

- L63 `theorem chartVolumeDensity_def (α x : M) : chartVolumeDensity (I := I) α x = Real.sqrt (chartGramMatrix (I := I) α x).det`
- L115 `theorem chartVolumeDensity_changeFrame (α β : M) {x : M} (hα : x ∈ (trivializationAt E (TangentSpace I) α).baseSet) (hβ : x ∈ (trivializationAt E (TangentSpace I) β).baseSet) : chartVolumeDensity (I := I) α x = |(((trivializationAt E (TangentSpace I) β).basisAt (Module.finBasis ℝ E) hβ).toMatrix ((trivializationAt E (TangentSpace I) α).basisAt (Module.finBasis ℝ E) hα)).det| * chartVolumeDensity (I := I) β x`

**formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Measure.lean**

- L264 `theorem chartRiemannianVolume_apply [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)] (α : M) {s : Set M} (hs : MeasurableSet s) : chartRiemannianVolume (I := I) α s = ∫⁻ y in (extChartAt I α) '' (s ∩ (extChartAt I α).source), ENNReal.ofReal (chartVolumeDensity (I := I) α ((extChartAt I α).symm y)) ∂(Module.finBasis ℝ E).addHaar`

**formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean**

- L111 `def riemannianVolume : Measure M`
- L128 `theorem riemannianVolume_restrict_source (α : M) : (riemannianVolume I M).restrict (chartAt H α).source = chartRiemannianVolume (I := I) α`
- L492 `instance isLocallyFiniteMeasure_riemannianVolume : IsLocallyFiniteMeasure (riemannianVolume I M)`

**formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Support.lean**

- L38 `instance isOpenPosMeasure_riemannianVolume : Measure.IsOpenPosMeasure (riemannianVolume I M)`

**formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean**

- L32 `def sphereMeasurable : MeasurableSpace g.Sphere`
- L36 `theorem sphereBorel : BorelSpace g.Sphere`
- L42 `def linesMeasurable : MeasurableSpace g.Grassmannian`
- L47 `theorem linesBorel : BorelSpace g.Grassmannian`
- L68 `def area : FiniteMeasure M`
- L73 `theorem area_open_pos : Measure.IsOpenPosMeasure (g.area : Measure M)`
- L80 `theorem area_ne_zero : g.area ≠ 0`
- L86 `def areaProbability : ProbabilityMeasure M`
- L88 `theorem integral_areaProbability (F : M → ℝ) : ∫ x, F x ∂(g.areaProbability : Measure M) = ⨍ x, F x ∂(g.area : Measure M)`

**formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean**

- L33 `def angular : C(M, ProbabilityMeasure g.Sphere)`
- L40 `def liouville : ProbabilityMeasure g.Sphere`
- L42 `def grassmannianProbability : ProbabilityMeasure g.Grassmannian`
- L47 `theorem liouville_base : g.liouville.map g.base = g.areaProbability`
- L55 `theorem liouville_reverse : g.liouville.map g.reverse = g.liouville`
- L77 `theorem integral_liouville (F : C(g.Sphere, ℝ)) : ∫ z, F z ∂(g.liouville : Measure g.Sphere) = ⨍ x, ∫ z, F z ∂(g.angular x : Measure g.Sphere) ∂(g.area : Measure M)`

**formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean**

- L26 `def orbitProbability : ProbabilityMeasure Y`
- L30 `def symmetrizedOrbit : ProbabilityMeasure Y`
- L53 `theorem symmetrizedOrbit_map (q : C(Y, Z)) (h : ∀ y, q (R y) = q y) : (symmetrizedOrbit R γ).map q = (orbitProbability γ).map q`
- L59 `theorem symmetrizedOrbit_reversal (hr : Function.Involutive R) : (symmetrizedOrbit R γ).map R = symmetrizedOrbit R γ`
- L67 `theorem symmetrizedOrbit_flow (hr : ∀ t y, φ t (R y) = R (φ (-t) y)) (t : ℝ) : (symmetrizedOrbit R γ).map (φ t) = symmetrizedOrbit R γ`
- L75 `theorem integral_symmetrizedOrbit [CompactSpace Y] (H : C(Y, ℝ)) : ∫ y, H y ∂(symmetrizedOrbit R γ : Measure Y) = ((∫ t in (0 : ℝ)..γ.period, H (φ t γ.point)) + ∫ t in (0 : ℝ)..γ.period, H (R (φ t γ.point))) / (2 * γ.period)`
- L86 `theorem period_mul_integral_projection (q : C(Y, Z)) (h : ∀ y, q (R y) = q y) (H : C(Z, ℝ)) : γ.period * (∫ z, H z ∂((symmetrizedOrbit R γ).map q : Measure Z)) = ∫ t in (0 : ℝ)..γ.period, H (q (φ t γ.point))`

**formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ReferenceOrbit.lean**

- L24 `def referenceOrbit (r g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) : ProbabilityMeasure r.Sphere`

**formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean**

- L19 `abbrev liouville {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] (g : SmoothMetric B M) : ProbabilityMeasure (UnitSphere g)`

**formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean**

- L18 `abbrev symmetrizedOrbit {Y : Type u} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] {φ : Flow ℝ Y} (R : C(Y, Y)) (γ : φ.PeriodicTrajectory) : ProbabilityMeasure Y`

## SHA-256 inputs

- `331344e032b323eae4f3fa4a2c10c787e47b775fc5735135c5cad8aa08ab031f` formalization.json
- `dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24` formalization_Yangyang/lean-toolchain
- `fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44` formalization_Yangyang/lake-manifest.json
- `87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d` paper/sections/01-introduction.tex
- `f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40` overleaf/sections/01-introduction.tex
- `09b25562d87f6aa245ff7dea851ee79d1b7bffbc71dedcd5e30e9f8d472253e5` blueprint/nodes/GE-D1-angle.md
- `492dba53481d5919ab7e97f1a8faeefca2fd592b9a3060a02a02ad9d2ba13b62` blueprint/nodes/GE-D1-area.md
- `e28fd575fb1a1597ad074d0cfd27dc452389aef0371ee4419f5eacabfd606ae4` blueprint/nodes/GE-D1-liouville.md
- `5d66b966a406c4f382bb1711a1b41e1b7367deeb74f359bb7b7f645c1e0b8b06` blueprint/nodes/GE-D1-sym.md
- `5e993d89e63a5f1dd5c76680b09e35f93af0fbf2783a9c8193567f78ea0c7780` blueprint/nodes/GE-D1-metric.md
- `7fb03a1ee430d06e16c4a3cd84e4be8f0969b57f951f6f96a8237dcf6d145dea` blueprint/nodes/GE-D1-normal.md
- `c8a730d168cb45cf4acf10aca7528c0b121fe83140703e9949c6af9bcab3de89` blueprint/nodes/GE-D1-orbit.md
- `858aa0b1d2b109829ca26002c6a538fd9e85d3d71813da584e5f9ff12b7e48d7` blueprint/nodes/GE-D1-reverse.md
- `8946bfddab74daa301628e56776ab41e8ae6ca421d39afa9644382dcb551dbf6` blueprint/nodes/GE-D1-sphere.md
- `0be9a5978116f3a9d1a36dc0f420050b93bc2f9e3fd00fc97c151680312dc779` formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/CircleMeasure.lean
- `5d747c5f2905a0547e01023c05a99f0494fe332674028b38b05b47e3aaef2a02` formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean
- `bfae6793a318d87ac1f05cb0d452fd300a93c418e3d8ccdd62f5b90c10583312` formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Circle.lean
- `a3544162e69ddfdc74db684d34f467c05dc55413313b9443bcb55beccd2bd4e7` formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Basic.lean
- `a9c33ca68b2223065bb06c7f948ef61276f0f7d1a9ce3dcc20882c34129b19c1` formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Measure.lean
- `3e62712bcfd64bb6c9aced9f7d3b694c0206712afca62933632acfc39d1bb296` formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean
- `19dfc9bf3931571161b82c5174cd2a4c1918e8858950e16af95ea940af180c50` formalization/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Support.lean
- `c4235c9d021072c74ae1844f02779244ad3851a823c4d1ac791726569fa242c3` formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean
- `0bc05f98ac873e37661e09f46ba7e5406887da0fabf9dd2407c1b353245f829c` formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean
- `7d7738a46c74830d8df2aebaf7ec621f4fe62781d8766b256542de6671fce79d` formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean
- `110f327407884834dc4e4a9e9e0575c8056579c6b29c28eff425553a68c908a7` formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ReferenceOrbit.lean
- `82c22d61ef532989977ea11ab3e117b48fe43f4be58e023782be0c611829f855` formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean
- `a7711aac2fe5fe52f93d4c24996b9c98ddbe124440adf9a09f601816abc35b18` formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean
