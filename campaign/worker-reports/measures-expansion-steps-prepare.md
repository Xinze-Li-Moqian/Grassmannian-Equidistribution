# Measures preparation at 0f81a15a50dc

Task task_0c4b644c8dc4, dispatch ctx_863f04a3ad6b, codex / gpt-6.3-astra / low, worker_routine prepare. Source inspection only. Both subprojects pin Lean v4.37.0-rc2 and Mathlib a7bad5ae42e320dcf36ebf887120108d5239c727. Candidate statements remain provisional. The appendix records declaration headers and input hashes.

Use GrassmannianYangyang for the candidate names, GE for GrassmannianEquidistribution and S for GE.SmoothMetric. Provider paths below are relative to formalization/GrassmannianEquidistribution, with L denoting Paper/Section02/Lemma_2_1. Frozen/Geometry wrappers reduce in order to g.Sphere, g.area, g.areaProbability, g.liouville, g.base, g.reverse, g.flow, g.radial r and g.admissible for UnitSphere, area, areaProbability, liouville, baseProjection, reversal, geodesicFlow, radial and admissible. Keep the same B, M, manifold and Borel instances throughout. Import the provider modules in the eventual implementation. The candidate imports alone do not expose all providers.

## GE-S2-cont · weakContinuityMeasures

Outline — Overleaf §2 lines 29–33 and paper §2 lines 4–9. Work in the smooth chart topology and transport all direction laws to r. No proof child is required.

1. **Step 1.** Area varies weakly continuously. **Justification** — S.continuous_area B M at k = ⊤, using the continuous density integral in L/Area:31–54. Total mass, if needed, is the constant-one test.
2. **Step 2.** Normalized area varies continuously. **Justification** — S.continuous_areaProbability B M, L/Area:57–60, using nonzero area on nonempty M.
3. **Step 3.** The transported Liouville probability varies continuously. **Justification** — S.continuous_liouville_reference r, L/Liouville:88ff, combining the radially mapped angular law from line 61 with normalized base area. Dimension two enters here. Frame independence allows nonorientable M.
4. **Step 4.** Flow evaluation is jointly continuous in metric, time and reference vector. **Justification** — S.continuous_radialFlow r at ⊤ with 1 ≤ ⊤, then S.radialFlow_apply, L/RadialFlow:31–36,53–65. The inner radial map goes from r to g.
5. **Step 5.** The ambient spray section varies continuously on the full tangent bundle. **Justification** — GE.continuous_metricSpray at ⊤ with 1 ≤ ⊤, Geometry/Manifold/Riemannian/Geodesic/MetricDependence:91–94. The candidate gives joint evaluation continuity. It does not assert smooth convergence of pulled-back generators in all derivatives as the node prose suggests. Flag that distinction before freeze.

## GE-S2-weak · weakLimitsInvariant

Outline — Overleaf §2 lines 23–27 and paper §2 lines 14–24. Follow L/Proof:27–40 at the individual implication level. GE.weak_limits_invariant requires both hypotheses simultaneously. The candidate has no dimension-two or Nonempty assumptions, so the whole GE-S2-cont statement cannot be specialized here. Use its general fixed-time provider directly and record this dependency distinction at sketch time.

1. **Step 1.** Project arbitrary converging finite measures. **Justification** — MeasureTheory.FiniteMeasure.tendsto_map_of_tendsto_of_continuous with hμ and continuity of r.base. No invariance or mass-one hypothesis.
2. **Step 2.** Fix any t. The pushed sequence converges to the push of ν under the limiting time map. **Justification** — S.radialFlow is the conjugate flow by definition. S.continuous_radial_time r t and GE.tendsto_finiteMeasure_map with ha, hμ and f(b,z) = r.radialFlow b t z apply on compact Y = r.Sphere. Parametric:23–40 handles uniform convergence of continuous tests on Y.
3. **Step 3.** Under flow invariance alone the time-t limit equals ν. **Justification** — substitute the equality for each j at this t in Step 2, then use tendsto_nhds_unique with hμ in Hausdorff FiniteMeasure Y. Generalize over t.
4. **Step 4.** Under reversal invariance alone the reversed limit equals ν. **Justification** — repeat Step 1 with r.reverse, substitute the reversal equalities and use tendsto_nhds_unique with hμ. This branch never invokes Step 3.

## GE-S2-graph · admissibleClosedGraph

Outline — Overleaf §2 lines 29–33 and paper §2 lines 11–15. Identify the candidate fibres exactly with provider fibres. L/Reference:87–97 already packages the continuous pushforward argument underlying GE-S2-weak and GE-S2-cont. Sequential preservation alone would require a further topological justification for closedness.

1. **Step 1.** For fixed g and reference μ, membership of μ.map (r.radial g) in g.admissible is equivalent to μ ∈ r.referenceAdmissible g. **Justification** — S.admissible_to_reference r g applied to the mapped probability yields membership after mapping back. S.radial_probability_inverse g r μ cancels that round trip. The converse is S.reference_to_admissible r g. See L/Reference:34–59. The two predicates are not definitionally identical.
2. **Step 2.** The graph is closed. **Justification** — apply Step 1 at both coordinates of each pair to identify sets by extensionality, then S.reference_closed_graph r. Its underlying GE.admissible_closed_graph uses continuous fixed-time maps and continuous normalized area to impose closed equalities for all t, reversal and projection. GE-S2-weak also yields sequential stability of both invariances and GE-S2-cont identifies the limiting projection by uniqueness. Direct provider reuse bypasses formal calls to those two child declarations.
3. **Step 3.** Reference fibres are compact. **Justification** — use Step 1 at fixed g and S.compact_referenceAdmissible r g.
4. **Step 4.** Native fibres are compact. **Justification** — S.compact_admissible g directly. Neither compactness claim needs Liouville membership.

## GE-S2-disint · disintegrationAdmissible

Outline — Overleaf §2 lines 5–16 and paper §2 lines 106–117. Use one kernel on the whole bundle for every conjunct. D denotes Paper/Section02/Disintegration/Proof. No angular-coordinate choice or proof child is needed.

1. **Step 1.** Choose κ = GE.fiberKernel g.base μ. **Justification** — S.sphereStandardBorel g is a scoped instance (D:40–44). Keep it active consistently. MeasureTheory/Measure/Disintegration:24–30 defines the conditional distribution of id given the base using μ.nonempty and supplies GE.fiberKernel_markov g.base μ globally.
2. **Step 2.** Mixing κ over normalized area recovers μ. **Justification** — S.disintegrate_admissible g hμ, D:46–50, using admissible projection.
3. **Step 3.** Every μ-integrable real test satisfies the iterated integral identity. **Justification** — S.integral_disintegrate_admissible g hμ specialized to E = ℝ and the given integrability argument, D:52–59. Keep both measures coerced to Measure.
4. **Step 4.** At area-almost every x retain reversal equality and the joint conditional almost-everywhere fibre and support assertion. **Justification** — S.conditional_admissible g hμ, D:61–76, discarding only its leading pointwise probability field under the outer quantifier. S.areaProbability_ae already accounts for changing the outer null sets. No absolute continuity of conditionals is claimed.

## GE-L2.1 · lemma21WeakLimitsClosedGraph

Outline — Overleaf §2 lines 23–33 and paper §2 lines 4–24. Use all four candidate declarations directly after freeze. ConnectedSpace supplies Nonempty. Retain conditional status modulo GE-X-liouville through GE-S2-liouville.

1. **Step 1.** Obtain the entire first conjunct. **Justification** — GE-S2-weak, weakLimitsInvariant r g with implicit a, μ, ν and explicit convergence hypotheses in metric then measure order, after introducing the four universally quantified objects.
2. **Step 2.** Obtain continuity of transported Liouville. **Justification** — GE-S2-cont, third conjunct of weakContinuityMeasures r.
3. **Step 3.** For each g take reference compactness from the second conjunct of GE-S2-graph, admissibleClosedGraph r at g. **Justification** — the reference set is literally the requested one. The third conjunct concerns the native set.
4. **Step 4.** Pair compactness with the specified witness membership. **Justification** — expanding set membership asks for the double push of liouville g to r and back in admissible g. S.radial_probability_inverse r g (liouville g) reduces this to GE-S2-liouville, liouvilleMemAdmissible g. This uses only the radial identity from Reference, with no further invariance obligation.
5. **Step 5.** Return closedness. **Justification** — first conjunct of admissibleClosedGraph r from Step 3.

Remaining gate is statement freeze and applicable sketch checks before any fresh proof dispatch. No compiler experiment or independent review was performed. Confirm the continuity scope and child-use distinctions above with the lead. No additional mathematical child appears necessary for the candidate signatures.

## Source signatures

Headers below inherit the enclosing variables in the cited files. L uses IB = 𝓘(ℝ,B). MetricDependence uses IE = 𝓘(ℝ,E) and G the smooth metric type with E = B. The five candidates and Liouville input are in formalization_Yangyang/GrassmannianYangyang/Frozen/Paper. Header excerpts omit bodies.

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean:47` — `theorem continuous_area (k : ℕ∞) : letI := chartCkTopology (I := IB) (M := M) k Continuous (fun g : SmoothMetric B M ↦ g.area)`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean:57` — `theorem continuous_areaProbability [Nonempty M] : Continuous (fun g : SmoothMetric B M ↦ g.areaProbability)`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Liouville.lean:88` — `theorem continuous_liouville_reference : Continuous (fun g : SmoothMetric B M ↦ g.liouville.map (g.radial r))`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean:34` — `theorem radialFlow_apply (g : SmoothMetric B M) (t : ℝ) (z : r.Sphere) : r.radialFlow g t z = g.radial r (g.flow t (r.radial g z))`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean:53` — `theorem continuous_radialFlow (k : ℕ∞) (hk : 1 ≤ k) : letI := chartCkTopology (I := IB) (M := M) k Continuous (fun p : SmoothMetric B M × ℝ × r.Sphere ↦ r.radialFlow p.1 p.2.1 p.2.2)`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean:67` — `theorem continuous_radial_time (t : ℝ) : Continuous (fun p : SmoothMetric B M × r.Sphere ↦ r.radialFlow p.1 t p.2)`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:39` — `theorem radial_probability_inverse (μ : ProbabilityMeasure g.Sphere) : (μ.map (g.radial r)).map (r.radial g) = μ`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:45` — `theorem admissible_to_reference {μ : ProbabilityMeasure g.Sphere} (hμ : μ ∈ g.admissible) : μ.map (g.radial r) ∈ r.referenceAdmissible g`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:58` — `theorem reference_to_admissible {μ : ProbabilityMeasure r.Sphere} (hμ : μ ∈ r.referenceAdmissible g) : μ.map (r.radial g) ∈ g.admissible`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:87` — `theorem reference_closed_graph : IsClosed {p : SmoothMetric B M × ProbabilityMeasure r.Sphere | p.2 ∈ r.referenceAdmissible p.1}`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:93` — `theorem compact_admissible : IsCompact g.admissible`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:96` — `theorem compact_referenceAdmissible : IsCompact (r.referenceAdmissible g)`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:27` — `theorem weak_limits_invariant [T2Space (FiniteMeasure Y)] (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2) {ν : FiniteMeasure Y} {μ : ℕ → FiniteMeasure Y} (ha : Tendsto a atTop (𝓝 g)) (hμ : Tendsto μ atTop (𝓝 ν)) (π : C(Y, M)) (hf : ∀ t j, (μ j).map (φ (a j) t) = μ j) (hr : ∀ j, (μ j).map R = μ j) : Tendsto (fun j ↦ (μ j).map π) atTop (𝓝 (ν.map π)) ∧ (∀ t, ν.map (φ g t) = ν) ∧ ν.map R = ν`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:43` — `theorem admissible_closed_graph (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2) (ha : Continuous area) (R : C(Y, Y)) (π : C(Y, M)) : IsClosed {p : G × ProbabilityMeasure Y | p.2 ∈ admissibleProbabilities (φ p.1) R π (area p.1)}`

- `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean:91` — `theorem continuous_metricSpray (k : ℕ∞) (hk : 1 ≤ k) : letI := chartCkTopology (I := IE) (M := M) k Continuous (fun p : G × TangentBundle IE M ↦ (⟨p.2, metricSpray p.1 p.2⟩ : TangentBundle (IE).tangent (TangentBundle IE M)))`

- `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Parametric.lean:35` — `theorem tendsto_finiteMeasure_map {ι : Type*} {l : Filter ι} {g : G} {a : ι → G} {ν : FiniteMeasure Y} {μ : ι → FiniteMeasure Y} (ha : Tendsto a l (𝓝 g)) (hμ : Tendsto μ l (𝓝 ν)) {f : G → Y → Z} (hf : Continuous (Function.uncurry f)) : Tendsto (fun i ↦ (μ i).map (f (a i))) l (𝓝 (ν.map (f g)))`

- `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Disintegration.lean:24` — `def fiberKernel : Kernel X Y`

- `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Disintegration.lean:28` — `theorem fiberKernel_markov : IsMarkovKernel (fiberKernel π μ)`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:40` — `theorem sphereStandardBorel : StandardBorelSpace g.Sphere`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:46` — `theorem disintegrate_admissible (h : μ ∈ g.admissible) : (g.areaProbability : Measure M).bind (fiberKernel g.base μ) = (μ : Measure g.Sphere)`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:52` — `theorem integral_disintegrate_admissible (h : μ ∈ g.admissible) {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {f : g.Sphere → E} (hf : Integrable f (μ : Measure g.Sphere)) : ∫ z, f z ∂(μ : Measure g.Sphere) = ∫ x, ∫ z, f z ∂fiberKernel g.base μ x ∂(g.areaProbability : Measure M)`

- `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:61` — `theorem conditional_admissible (h : μ ∈ g.admissible) : ∀ᵐ x ∂(g.area : Measure M), IsProbabilityMeasure (fiberKernel g.base μ x) ∧ (fiberKernel g.base μ x).map g.reverse = fiberKernel g.base μ x ∧ ∀ᵐ z ∂fiberKernel g.base μ x, g.base z = x ∧ z ∈ (μ : Measure g.Sphere).support`

- `formalization/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/FiniteMeasure.lean:955` — `lemma tendsto_map_of_tendsto_of_continuous {ι : Type*} {L : Filter ι} (νs : ι → FiniteMeasure Ω) (ν : FiniteMeasure Ω) (lim : Tendsto νs L (𝓝 ν)) {f : Ω → Ω'} (f_cont : Continuous f) : Tendsto (fun i ↦ (νs i).map f) L (𝓝 (ν.map f))`

- `formalization/.lake/packages/mathlib/Mathlib/Topology/Separation/Hausdorff.lean:179` — `theorem tendsto_nhds_unique [T2Space X] {f : Y → X} {l : Filter Y} {a b : X} [NeBot l] (ha : Tendsto f l (𝓝 a)) (hb : Tendsto f l (𝓝 b)) : a = b`

- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean:25` — `theorem weakContinuityMeasures {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] (r : SmoothMetric B M) : Continuous (fun g : SmoothMetric B M ↦ area g) ∧ Continuous (fun g : SmoothMetric B M ↦ areaProbability g) ∧ Continuous (fun g : SmoothMetric B M ↦ (liouville g).map (radial g r)) ∧ Continuous (fun p : SmoothMetric B M × ℝ × UnitSphere r ↦ radial p.1 r (geodesicFlow p.1 p.2.1 (radial r p.1 p.2.2))) ∧ Continuous (fun p : SmoothMetric B M × TangentBundle 𝓘(ℝ, B) M ↦ (⟨p.2, GrassmannianEquidistribution.metricSpray p.1 p.2⟩ : TangentBundle (𝓘(ℝ, B)).tangent (TangentBundle 𝓘(ℝ, B) M)))`

- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean:25` — `theorem weakLimitsInvariant {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] (r g : SmoothMetric B M) {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g)) {μ : ℕ → FiniteMeasure (UnitSphere r)} {ν : FiniteMeasure (UnitSphere r)} (hμ : Tendsto μ atTop (𝓝 ν)) : Tendsto (fun j : ℕ ↦ (μ j).map (baseProjection r)) atTop (𝓝 (ν.map (baseProjection r))) ∧ ((∀ (t : ℝ) (j : ℕ), (μ j).map ((radial (a j) r).conjFlow (geodesicFlow (a j)) t) = μ j) → ∀ (t : ℝ), ν.map ((radial g r).conjFlow (geodesicFlow g) t) = ν) ∧ ((∀ (j : ℕ), (μ j).map (reversal r) = μ j) → ν.map (reversal r) = ν)`

- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGraph.lean:21` — `theorem admissibleClosedGraph {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] (r : SmoothMetric B M) : IsClosed {p : SmoothMetric B M × ProbabilityMeasure (UnitSphere r) | p.2.map (radial r p.1) ∈ admissible p.1} ∧ (∀ (g : SmoothMetric B M), IsCompact {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g}) ∧ (∀ (g : SmoothMetric B M), IsCompact (admissible g))`

- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean:25` — `theorem disintegrationAdmissible {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] (g : SmoothMetric B M) {μ : ProbabilityMeasure (UnitSphere g)} (hμ : μ ∈ admissible g) : ∃ (κ : Kernel M (UnitSphere g)), IsMarkovKernel κ ∧ (areaProbability g : Measure M).bind κ = (μ : Measure (UnitSphere g)) ∧ (∀ (f : UnitSphere g → ℝ), Integrable f (μ : Measure (UnitSphere g)) → ∫ z : UnitSphere g, f z ∂(μ : Measure (UnitSphere g)) = ∫ x : M, ∫ z : UnitSphere g, f z ∂(κ x) ∂(areaProbability g : Measure M)) ∧ (∀ᵐ x ∂(area g : Measure M), (κ x).map (reversal g) = κ x ∧ ∀ᵐ z ∂(κ x), baseProjection g z = x ∧ z ∈ (μ : Measure (UnitSphere g)).support)`

- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma21.lean:27` — `theorem lemma21WeakLimitsClosedGraph {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (r : SmoothMetric B M) : (∀ (g : SmoothMetric B M) (a : ℕ → SmoothMetric B M) (μ : ℕ → FiniteMeasure (UnitSphere r)) (ν : FiniteMeasure (UnitSphere r)), Tendsto a atTop (𝓝 g) → Tendsto μ atTop (𝓝 ν) → Tendsto (fun j : ℕ ↦ (μ j).map (baseProjection r)) atTop (𝓝 (ν.map (baseProjection r))) ∧ ((∀ (t : ℝ) (j : ℕ), (μ j).map ((radial (a j) r).conjFlow (geodesicFlow (a j)) t) = μ j) → ∀ (t : ℝ), ν.map ((radial g r).conjFlow (geodesicFlow g) t) = ν) ∧ ((∀ (j : ℕ), (μ j).map (reversal r) = μ j) → ν.map (reversal r) = ν)) ∧ Continuous (fun g : SmoothMetric B M ↦ (liouville g).map (radial g r)) ∧ (∀ (g : SmoothMetric B M), IsCompact {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g} ∧ (liouville g).map (radial g r) ∈ {μ : ProbabilityMeasure (UnitSphere r) | μ.map (radial r g) ∈ admissible g}) ∧ IsClosed {p : SmoothMetric B M × ProbabilityMeasure (UnitSphere r) | p.2.map (radial r p.1) ∈ admissible p.1}`

- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean:20` — `theorem liouvilleMemAdmissible {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (g : SmoothMetric B M) : liouville g ∈ admissible g`

## SHA-256 inputs

- formalization.json `bb27df8e0fad8ccd7566c329865ae5c59ac61858fbb24e1e988696b39f84dca1`
- overleaf/sections/02-preliminaries.tex `b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376`
- paper/sections/02-preliminaries.tex `d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99`
- formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean `94c6d9ba8c92861074d6811ec2fad68bf58729765d15d58bbe5e35b15ca030a0`
- formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Liouville.lean `c43b074088a5ef2ccad3e03542c8768708c4a24b49fa15f5983de2af9db427d2`
- formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean `8e4b28d10b722f3d7fa948ddc2040af105d3694e090fc372d2b6303239fe640a`
- formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean `09e6aeb27b87f32f7758047fcb2a6202f13181b267ebd7e6728b10c28e8789aa`
- formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean `37e153e12c877a895655ff02171e8a9dcaba93ed4c141289ee2913a94ebdae9a`
- formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean `440c0393b22cf7cf96ddb81086d9af70e652fe4ce9aa150285ce5452fa5f90d6`
- formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Parametric.lean `52285da7cb28a5384c156d2e0ddd4982e2b8edae5623b7b66e099f8b77a17da1`
- formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Disintegration.lean `1fa071297724560394ece9459e9a73419bec68e3ae06a8ea3efc6249fd6b43a9`
- formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean `7c6a87015b9ae29f1e1c88eb1008c86b8c62f4ee5b58fd75763371dd34b95529`
- formalization/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/FiniteMeasure.lean `1805fa9d294cf02c73a845198c5be4f925a93c6512fd269772c7426d001ac9e8`
- formalization/.lake/packages/mathlib/Mathlib/Topology/Separation/Hausdorff.lean `98002f273bf364fafa5a980aa0beb9ce926625aaf520813a6c1517b4456afe36`
- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean `ba6c35ad0c5c29c5bbc2c9954e2ec6b78136facc9226ac4ea04194ad7ad9d5bc`
- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean `f656eef6f13d7fc5258e2d06c866da47c26f52ecfad9ae6ea34e02b61b605955`
- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGraph.lean `e0b3a3e707f90253ded8c57f80384941d29d1282b50a50714efdaaaf52e434e7`
- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean `da71036b32a1b85df344491842e72bcdb7fdc5a9eae23d86e1d4af578a4bb116`
- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma21.lean `378c3a3f45aa07338ec00481f0ff8b22163bde1c9fd7b32cade04812d7b43491`
- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean `e0b56ec74a1397dd8fb5b2fb28f1a1014d06bfa3a1c0f1fab6b573d6a59624a8`
- blueprint/nodes/GE-S2-cont.md `1f0f2c9860dcdf4d24f024f5ea0e2de8d870d7d0c5fc7e8c870a85e0d9826072`
- blueprint/nodes/GE-S2-weak.md `e3779cc6f4eb61d42a54efd74834307c33a28ca2fb90f4b7100b77fedacce46a`
- blueprint/nodes/GE-S2-graph.md `9ed39e7cbb656e0ff63aad983b4c461ef315dbce245778971cd54db0e150189c`
- blueprint/nodes/GE-S2-disint.md `bead129914e0d0d2ad7ccf5bdefd4023bc2e1a5472d4a3869fd87b8db18caf1e`
- blueprint/nodes/GE-L2.1.md `18d4fdf73a023684323195155611c57a8b5013ac32d78db8e5f5e6feebe9a1d1`
- blueprint/nodes/GE-S2-liouville.md `51196bf30fc6d89d8a64122ed4ac72d2e2d1ed50b964154d8da1bcf15bb2fc40`
- blueprint/nodes/GE-D1-normal.md `a2554a4a438b75767aaa18c8810ba65e95e6be32a944e47649292716cbcdb476`
- blueprint/nodes/GE-D1-area.md `33238d2c4b68aa3f3314b05a30749c02e8d1734fc9eb018314b9f00fa821bd5b`
- blueprint/nodes/GE-D1-angle.md `31c63f4da76dea217c2a1cb02bab5875b884edfbeaf7130a77f36d56dbd9b563`
- blueprint/nodes/GE-D1-liouville.md `bbd1a2f092186506149c7243b8dc283b02b063b6049bc1b644eb2ff31008dcd0`
- blueprint/nodes/GE-D1-admissible.md `70aac30fcdac40012f823af3339e5590fd4817136343778a278391cd6f910882`
- blueprint/nodes/GE-D1-flow.md `1c6a1f700c554ee21dffc31dce58c023c363b93ab15f2174cb4aa71f044d8e4d`
- blueprint/nodes/GE-D1-base.md `b450df8c4f1c8c04e230a0c9886eb4fed08924cde8991115656816f078ff5b0c`
- blueprint/nodes/GE-D1-reverse.md `b2e485f40986271afa589995853401f6e5fe19c697653079a33131888341b1ef`
- blueprint/nodes/GE-D2-radial.md `7fa2fd5189cda2b3e50041c70f29c78e3a2e4fcd931f7078b3d6c5dbc9b597b4`
