# GE-D1-orbitLaw v1 → GE-S6-nofocal v1

Author preparation only, codex / gpt-6.3-astra / low, task_75ff111af970, ctx_34f0b3dad516. Brief 704bdfd7767b, observed checkout b1390888f4d4. No compiler or proof work. Pins in formalization_Yangyang (Lean v4.37.0-rc2, path ../formalization, TauCeti c7c4564a2d2b, mathlib a7bad5ae42e3). Paths below relative to formalization/GrassmannianEquidistribution unless indicated.

## Source and consumer decision

Cite paper/sections/01-introduction.tex:119–123 explicitly for **before** symmetrization and paper/sections/06-conclusion.tex:100–106 for time-preserving projection, singleton fibres, orientation cover and final symmetrization. Overleaf §6 line 7 is a placeholder. Both introductions (paper 154–161, overleaf 104–111) define only ν and η = ν/ℓ in eq:orbital. The oriented probability is the positive-velocity full-period average. Its reversal is generally a different law. Base and unoriented line tests cannot distinguish these laws. An arbitrary velocity-sensitive continuous test can, and an odd test vanishes after averaging with its reversal.

Only GE-S6-nofocal directly lists orbitLaw. Request one sequence γ : ℕ → MarkedOrbit g with both Tendsto (fun j ↦ orbitProbability (γ j)) atTop (𝓝 m_g) and Tendsto (fun j ↦ symmetrizedOrbit g.reverse (γ j)) atTop (𝓝 m_g). Add accepted GE-D1-sym to its statement inputs if spelling out both, and GE-D1-reverse if referenced directly. No distinctness or primitive period requirement. The existing D1-orbitLaw consumer test is the first integral below, whereas D1-sym tests the period times the second.

## Pinned route

1. Mirror Frozen/Geometry/SymmetrizedOrbit.lean's generic transparent abbreviation for GrassmannianEquidistribution.orbitProbability γ, specialized by transparent MarkedOrbit g and UnitSphere g = g.Sphere. Paper/Definitions/Measures/Orbital.lean:21–31 uses Y,Z topological measurable Borel spaces, φ : Flow ℝ Y, γ : φ.PeriodicTrajectory, R : C(Y,Y). Both laws return ProbabilityMeasure Y. The first is (@AddCircle.haarAddCircle γ.period _).toProbabilityMeasure.map γ.circleMap. The second is midpointProbability of the first and its map by R. Import Paper/Definitions/Measures/Borel.lean:32–38 and open scoped GrassmannianEquidistribution.SmoothMetric for sphereMeasurable : MeasurableSpace g.Sphere and sphereBorel : BorelSpace g.Sphere. Use g.sphere_compact : CompactSpace g.Sphere (Paper/Definitions/Geometry/SmoothMetric.lean:92) where needed. Orbital alone does not import this sphere instance module.
2. TauCeti/Dynamics/Flow/ClosedOrbit.lean:393–422 supplies Flow.PeriodicTrajectory.circleMap γ : AddCircle γ.period → Y, circleMap_coe γ (t : ℝ) : γ.circleMap t = φ t γ.point, continuous_circleMap γ : Continuous γ.circleMap and range_circleMap γ : Set.range γ.circleMap = φ.orbit γ.point. Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean:645–664 gives ProbabilityMeasure.toMeasure_map ν : (ν.map f).toMeasure = ν.toMeasure.map f and map_apply' ν (hf : AEMeasurable f ν) (hA : MeasurableSet A) : (ν.map f : Measure Z) A = (ν : Measure Y) (f ⁻¹' A). Use γ.continuous_circleMap.measurable.aemeasurable. Unprimed map_apply returns NNReal. This gives zero on measurable sets disjoint from the oriented orbit. Paper/Section01/Theorem_1_4/Distinct.lean:54–66 base_orbit_zero (γ : g.flow.PeriodicTrajectory) {U : Set M} (hU : MeasurableSet U) (hs : Disjoint U (g.base '' g.flow.orbit γ.point)) gives (((symmetrizedOrbit g.reverse γ).map g.base : ProbabilityMeasure M) : Measure M) U = 0. This projected support result does not identify the oriented law. No topological support equality needed.
3. Orbital.lean:33,42,53,75,86 supplies these signatures, writing I(H) for ∫ t in (0 : ℝ)..γ.period, H (φ t γ.point), and μ for orbitProbability γ, η for symmetrizedOrbit R γ.

- integral_orbitProbability γ (H : C(Y,ℝ)) gives ∫ y, H y ∂(μ : Measure Y) = I(H) / γ.period.
- flow_map_orbitProbability γ (t : ℝ) gives μ.map (φ t) = μ.
- symmetrizedOrbit_map R γ (q : C(Y,Z)) (h : ∀ y, q (R y) = q y) gives η.map q = μ.map q.
- integral_symmetrizedOrbit R γ [CompactSpace Y] (H : C(Y,ℝ)) gives ∫ y, H y ∂(η : Measure Y) = (I(H) + I(H.comp R)) / (2 * γ.period).
- period_mul_integral_projection R γ q h (H : C(Z,ℝ)) gives γ.period * (∫ z, H z ∂(η.map q : Measure Z)) = I(H.comp q).

4. For the time factor q use MeasureTheory/Measure/WeightedProbability.lean:22 integral_map_probability (μ : ProbabilityMeasure Y) (q : C(Y,Z)) (H : C(Z,ℝ)) giving ∫ z, H z ∂(μ.map q : Measure Z) = ∫ y, H (q y) ∂(μ : Measure Y). Apply the oriented period test to H.comp q. The smallest extra consumer lemma if desired is (orbitProbability γ).map q = orbitProbability δ for δ : ψ.PeriodicTrajectory, q γ.point = δ.point, γ.period = δ.period and ∀ t y, q (φ t y) = ψ t (q y). Keep the projected marked period even if nonminimal. A stationary quotient point requires a parameter-time average instead of a PeriodicTrajectory unless nonstationarity is supplied. Reversal blindness of q is unavailable for general flow factors.
5. After oriented convergence, Mathlib probability file:367–373 characterizes Tendsto by all f : Y →ᵇ ℝ on coerced measures, and :672–675 tendsto_map_of_tendsto_of_continuous νs ν lim f_cont gives Tendsto (fun i ↦ (νs i).map f) L (𝓝 (ν.map f)). Use Paper/Definitions/Measures/Liouville.lean:55 liouville_reverse : g.liouville.map g.reverse = g.liouville. WeightedProbability.lean:93 integral_midpointProbability [CompactSpace Y] (α β : ProbabilityMeasure Y) (H : C(Y,ℝ)) gives the integral against midpointProbability α β as the sum of the two integrals divided by 2. Use the underlying continuous map of each bounded test.

No extra geometry proof API required. Remaining consumer work is the actual marked lift and projection data and uniqueness of the lifted limit. The nofocal node has no complete Lean provider. Elaboration and import closure remain unchecked by assignment.

## SHA-256 inputs
ce3a2416c3a0806811d726439ee3765b6a25eb3c276ed4fb48650cc447ac6429  blueprint/nodes/GE-D1-orbitLaw.md
c773d1a041f742df783e786fe53028042d407ae1a336e5e4e2efd8fac6ff6564  blueprint/nodes/GE-D1-orbit.md
afac38d3c98f76fc0e76cc547a56df06d4e097dc8b821c97fc27e6a480c2ee86  blueprint/nodes/GE-D1-metric.md
1c6a1f700c554ee21dffc31dce58c023c363b93ab15f2174cb4aa71f044d8e4d  blueprint/nodes/GE-D1-flow.md
4dc5b9ae9427cbb8afebb739cd2390f74a5c82e4119da1a7a6f76a9002eb5d09  blueprint/nodes/GE-D1-sphere.md
9f03006692acc6b1da04fa48fe5a5473928cd192d67814b9d0c93f69c3fed6f8  blueprint/nodes/GE-D1-sym.md
b8ce574899fb4e08f814c0a949fd76a79e36b0450eba746fdba8a126b8593d86  blueprint/nodes/GE-S6-nofocal.md
7d7738a46c74830d8df2aebaf7ec621f4fe62781d8766b256542de6671fce79d  formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean
87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex
97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
