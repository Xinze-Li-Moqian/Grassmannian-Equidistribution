# GE-X-liouville • proposed Proof and child boundaries

Draft for Lead 9, ctx_1a7e69e3ec16. Read with ge-x-liouville-flow-api.md and ge-x-liouville-measure-bridge.md, TauCeti c7c4564a2d2b. Keep the Cartan flow and Legendre/Darboux chart route of the current Proof. Replace its final FTC step by uniform comparison on one thin annulus. This eliminates varying-time Fubini, differentiating a parameter integral, and a joint measurability assumption on the pointwise frame.

## Proof

Use the frozen External.Liouville context, installing g's RiemannianBundle exactly as in the predicate and Borel structures on TM and T*M. Write S_t for UnitTangent.sprayFlow, Φ_t for g.flow, ρ for tangent norm, N for normalization on ρ>0, μ for the Liouville measure in degree 2 of the kinetic Cartan form and J(F) for External.liouvilleIntegral g F. Orientation is unused.

For continuous real F let A_F(x) be its angular integral at x in the frozen convention. This is continuous. Indeed A_F/(2π) is evaluation of the continuous probability law g.angular x against the bounded continuous test F. Use the framed-law integral identity pointwise, as in SmoothMetric.integral_liouville and integral_liouville_normalized. This also proves linearity and monotonicity of J by ordinary integrability on compact M. Shift by ‖F‖ to reduce to nonnegative F.

For b>1 let H_b(F) be F(Nz) on 1<ρ(z)<b and zero elsewhere, and m_b=(b²−1)/2. The chart and polar lemmas below give ∫ H_b(F) dμ=m_b J(F) with integrability, in particular μ(1<ρ<b)=m_b J(1). For ε>0, continuity on the compact sphere gives a neighborhood of time t on which |F(Φ_s u)−F(Φ_t u)|≤ε for every u (tube lemma at {t}×SM). Choose b>1 so that rt belongs to this neighborhood for 1<r<b, by continuity at r=1, also for t≤0. Speed rescaling and norm preservation imply everywhere

    |H_b(F)(S_t z) − H_b(F ∘ Φ_t)(z)| ≤ ε H_b(1)(z).

Integrate using invariance of μ. Cancel m_b>0 to get |J(F)−J(F ∘ Φ_t)|≤ε J(1). Let ε decrease to zero. Subtract the constant shift. This proves the exact unnormalized identity without dividing by the total area.

## Proposed child statements and proof routes

Names are local proposals. Quantify over the frozen B,M,g context throughout. Wave one consists of the first four independent lemmas.

1. SprayMeasure. For every t, MeasurePreserving S_t μ μ. Take L=mechanicalLagrangian (ofRiemannianBundle IB M) 0. Hyperregularity implies symplecticity of cartanTwoForm L. Rewrite the smooth energy Hamiltonian field by hamiltonianVectorField_lagrangianEnergy_eq_geodesicSpray, transport complete_spray and apply measurePreserving_globalFlowDiffeomorph_liouvilleMeasure with dimension 4=2·2. Identify the time maps via flowOf_eq_globalFlow. Keep completeness and smoothness proof arguments behind function extensionality.

2. SprayScale. For r>0, u∈SM and t real, S_t(r u)=r Φ_(rt)(u), where scaling is in the indicated fibre. Unfold sprayFlow_eq and flow_val. Use maximalGeodesic_smul on the whole line by completeness and differentiate the resulting curve identity with curveVelocity_comp. For the zero section use speed conservation separately, so the indicator comparison covers all TM.

3. CotangentChart. For each preferred chart α, use the area construction's model basis reindexed by Fin 2 and dual coordinates on covectors. With e the resulting cotangent chart into EuclideanSpace² × EuclideanSpace², canonical Liouville measure restricted to its source equals the pushforward of volume restricted to its target by e.symm. Verify the Darboux pullback by evaluating inChartAt_symplecticForm_apply on two vectors and expanding the dual pairing in those coordinates. Apply OpenPartialHomeomorph.map_symm_volume_restrict_target. Check the same basis normalization for base Haar and the area density, even for a nonorthonormal model basis.

4. FibreJacobian. At x in α define T_x from ℂ to Euclidean coordinates by applying the chosen frame, metric flat and the chart's covector coordinates. For any measurable nonnegative k, ∫⁻ p, k p = ofReal(chartVolumeDensity α x) * ∫⁻ w, k(T_x w). The rows of T_x are the frame preimages of the chart basis vectors by the mechanical Legendre formula. In orthonormal source coordinates T_x T_xᵀ is the chart Gram matrix. Take determinants and the positive square root, then use linear change of variables. This uses a frame only for fixed x.

5. BaseDisintegration (3,4). For Borel h : TM → ℝ≥0∞ whose fibre integral W(x)=∫⁻ w : ℂ, h(x,frameAtPoint x w) is measurable, ∫⁻ h dμ=∫⁻ W d(g.area). Push forward via legendreDiffeomorph using mpullback_legendreMap_symplecticForm and Homeomorph.measurePreserving_liouvilleMeasure. On a measurable base piece inside one chart restrict over its entire fibre, use 3 and Tonelli in chart coordinates on h composed with inverse Legendre and inverse chart. Only after the inner integral is formed apply 4 pointwise. Use setLIntegral_riemannianVolume_of_subset and sum a disjointified finite chart cover. No assertion about joint measurability of frameAtPoint is needed.

6. ShellIntegral (5). For b>1, F continuous nonnegative, H_b(F) is measurable and integrable with integral m_b J(F). Define by dependent if on the open shell, using continuity there. Apply Complex.lintegral_comp_polarCoord_symm at fixed x to ofReal of the lift. Real linearity identifies polar coordinates with r times framedDirection. The positive radial factor integrates to m_b. Convert the bounded angular integral to real form and shift (−π,π) to (0,2π) by periodicity, endpoints null. Thus W(x)=ofReal(m_b A_F(x)), measurable by the angular-law argument above. Apply 5, obtain finiteness by compactness and convert to real integrals. The parent uses 1,2,6.

Review priority is the chart identity and Haar normalization in 3–4. These are mathematical contracts, with no Lean elaboration or gate request.
