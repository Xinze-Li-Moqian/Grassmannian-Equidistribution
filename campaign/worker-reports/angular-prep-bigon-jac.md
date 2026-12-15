# Angular preparation for GE-S4-bigon and GE-S4-jac

Author preparation only, codex / gpt-6.3-astra / medium, worker_hard pool 0, task_ca4a1bd3415f, ctx_d9e970fcffd4. Brief at d37d85ca7839, shared checkout observed at 32c026be025e88bd9b4ab7ba7e1569591e6e0da5. Both frozen files are in formalization_Yangyang/GrassmannianYangyang/Frozen/Paper. The root-level missing-file messages in the brief do not apply there. Source inspection only, no compiler checks. Pins from formalization_Yangyang are leanprover/lean4:v4.37.0-rc2, mathlib a7bad5ae42e320dcf36ebf887120108d5239c727 and TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909. Both package HEADs match. The strict library is the path dependency ../formalization.

## Bigon → GE-S4-short

Paper §4 lines 266–272 uses normal balls and minimization upstairs. UniqueCrossing.lean:34–54 freezes radial injectivity directly in Short, also requiring embeddings on the **closed** interval and unique homeomorphism for any two continuous pairs through the specified hit. UniversalCoverMinimization.lean requires a metric, smooth Riemannian structure and local isometry on X. The frozen lift quantifier supplies only topology, simple connectivity, covering and surjectivity. The following expansion needs no GE-S4-min theorem. Flag the unused blueprint proof edge for the lead when recording the expansion. No change to Short, χ or hg is needed.

1. **Short segment embedding**. For each v, output IsEmbedding of the frozen segment. Use the same initial state Φ(-s)v twice with times s+t and s+u. Both are in [s,2s] inside (0,r) since r>3s. Flow composition reduces equal endpoints to Short's premise. This shift covers zero and closed endpoints and avoids comparing a loop with a zero-length ray. Combine continuity with compact-to-Hausdorff closed embedding.
2. **Transverse hit uniqueness**. For one hit (a,b) and any other meeting (c,d) on the closed segments, output (a,b)=(c,d). If either difference vanishes use step 1. Otherwise take the two states at the first hit, reversing exactly those for which the corresponding difference is negative. Reversibility identifies the terminal points at positive times |c−a| and |d−b| ≤ s. Short equates the oriented states. Involutivity leaves equal or opposite unit vectors at the hit, giving dot ±1 and sine zero. Isolate this last dependent-cast simplification with the actual subtype reversal, whose second component is negation. Restriction to hits yields Subsingleton. Tangential overlaps alone never enter the argument.
3. **Pointed deck action**. For a covering q as frozen and x,y with q x=q y, output a unique homeomorphism e with q ∘ e=q and e x=y. Obtain local path connectivity first on M from charts and then on X by local homeomorphism. Lift q itself through q with prescribed x↦y and y↦x. The two composites agree with identity by uniqueness on the connected domain. Bundle the inverse maps and apply the same uniqueness to any rival. Deck membership is literally the required composition equality.
4. **Paired lifts**. For any two continuous interval maps agreeing at a,b, output the entire final lifts clause. Use convexity and nonemptiness (a suffices) for contractibility and local path connectivity of Icc. Choose one common point above the hit by surjectivity. Lift both maps based at a and b via pointed continuous-map lifting, which avoids splitting a unit path at an interior time. Step 3 moves the common point to the second pair's common point. Covering uniqueness on Icc yields both composition equalities. Evaluation at a forces the deck value for uniqueness. This step needs neither transversality nor shortness. Assemble steps 1, 2 and 4 at the frozen lets.

## Jacobian → GE-S4-fatou

Paper §4 lines 288–315. CrossingJacobian.lean:32–56 quantifies over every T satisfying Transport. Its d is an infimum of forward travel times. No metric distance identity or smooth parallel transport is supplied. The requested conclusion is a one-sided pointwise liminf in ℝ≥0∞. The no-hit case uses the bottom element. At a hit fix h=(a,b), x the common footpoint, u,v the velocities there, and J=√(1−⟪u,v⟫²)>0. Work with the bundle of g throughout. Avoid adding a metric instance on M. Proposed child contracts follow in dependency order.

1. **Local radial upper bound**. For pairs (y,z) near (x,x), produce smooth local inverse L(y,z) in TM with base y, exponential z, L(x,x)=0ₓ, and 0≤d(y,z)≤‖L(y,z).snd‖. Use the variable-base theorem and its local inverse below. Convert a nonzero vector to a unit state by dividing by its norm, using velocity_lift and riemannianExp_smul for the arrival time. For zero, y=z and any unit state at y witnesses time zero (or handle the singleton-infimum empty convention separately). Nonnegativity and the upper bound use the bounded-below, nonempty time set. Consequently d tends to zero in both orders. Only the upper bound enters the kernel. The reverse order is essential for Transport. Fixed-base normal logs alone do not justify dependence on y.
2. **Continuity of T at the diagonal**. For w₀ in S output continuity of (x',w')↦T x' w' at (p w₀,w₀), and locally p(T x' w')=x'. The latter follows at once from the two witness cases once d<r_T. The former needs an argument because measurability gives no such limit. Suggested compactness route: take a contrary sequence approaching the diagonal, discard equal bases and choose witnesses zₙ,Vₙ. Times ℓₙ=d(p wₙ,xₙ) tend to zero by step 1. Extract zₙ→z₀ by sphere compactness. For any tₙ∈[0,ℓₙ], Φ(tₙ)zₙ→z₀. Every cluster value U of Vₙ(tₙ) is over p w₀ and satisfies ⟪U,z₀⟫=⟪w₀,z₀⟫ by continuity of inner product on the same-base subset. This level set on the two-dimensional unit circle has at most two elements, by resolving the perpendicular component in the one-dimensional complement. Choose disjoint open neighborhoods of the possible values, the one around w₀ inside the desired neighborhood. All path images eventually lie in their union, since otherwise bad points have a convergent subsequence by compactness. Connectedness and Vₙ(0)=wₙ force the endpoint into the first neighborhood. The singleton case uses just that neighborhood. Verify first countability of TM and S via bundle charts or use the compact closed-projection version of the argument. Never use continuity of frozen dot off the equal-base locus. Package same-base continuity separately via a dependent pair representation and ContinuousAt.inner_bundle.
3. **First-order displacement**. For h+k in the time square, compose L with the two footpoints. Output, for every C>1, eventually d(γ_z(a+k₁),γ_w(b+k₂))≤C‖A k‖₂, where A k has orthonormal coordinates of −k₁u+k₂v. Recenter each flow by map_add and use the smooth radial curve at zero with velocity given by the frozen state. The differential of (base,exp) in the zero-section splitting is (ξ,η)↦(ξ,ξ+η), so the inverse vertical part is second minus first. Read the preferred trivialization's second component with the fixed inverse fibre linear equivalence at x. Its differential at zero has the required intrinsic columns by zeroSectionTangentEquiv_symm_apply. Use fixed orthonormal coordinates there. To compare varying norms with the frozen norm, pull back the metric via the trivialization, bound it by C₁ times the fixed norm locally using continuity uniformly on the compact fixed unit circle and homogeneity. The coordinate remainder is o(‖k‖), hence o(‖A k‖₂) by the bounded inverse in step 4. Choose C₁,C₂>1 with C₁C₂≤C. This avoids constructing a smooth orthonormal frame or asserting that the chart is an isometry on a neighborhood.
4. **Two-dimensional linear algebra** (independent of steps 1–3). For unit u,v output an endomorphism A of ℝ×ℝ in orthonormal output coordinates with |det A|=J and ‖A k‖₂=‖−k₁u+k₂v‖. Use the basis u,(v−⟪u,v⟫u)/J. The matrix rows are (−1,⟪u,v⟫) and (0,J). The same perpendicular decomposition supports the level-set helper in step 2. The standard product norm is the max norm. Define the disk through the complex norm of the pair, never through Metric.ball on ℝ×ℝ.
5. **Localized linear change of variables**. Given A,h,J as above and C>1, set Eε=h+A⁻¹(disk(ε/C)). Output measurable Eε of volume π(ε/C)²/J for ε>0, eventually contained in any fixed neighborhood of h. Translation invariance, the Haar preimage formula, complex volume preservation and disk volume suffice. The inverse is continuous and C is fixed. This uses only the linear Jacobian. The nonlinear image theorem below is an alternative requiring injectivity, a neighborhood of regularity and continuous determinant control.
6. **Integral comparison and limit**. Fix 0<λ<1. Steps 1–2 and same-base continuity give transported sine ≥λJ near h. Step 3 places all of Eε strictly inside the kernel support for small ε. Step 5 also places it inside the open time square using the positive margin min(a,b,s−a,s−b). Compare the nested lintegrals pointwise with the indicator of Eε times ofReal(λJ/(πε²)). Apply product integration only to this measurable minorant with restricted volume factors. Its integral is ofReal(λ/C²). No measurability of an infimum or the full integrand is required for monotonicity. For each y<1 in ℝ≥0∞ choose λ near 1 and C near 1 from above with y<ofReal(λ/C²), then use the eventual lower bound characterization of liminf. All smallness thresholds may depend on the chosen hit, g, T, its radius, λ and C. No uniformity over z,w, no uniqueness of the hit and no GE-S4-min are needed.

The largest unresolved implementation costs are the same-base compactness/transport helper and the varying-fibre derivative-to-norm comparison. These are genuine local geometry obligations. They cannot be inferred from T's measurability or a fixed-base logarithm. No independent review, proof result or change to the dependency graph is claimed.

## Source signatures

These are source-level headers with section variables inherited as in the cited files. Paths use Y for formalization_Yangyang/GrassmannianYangyang/Frozen, G for formalization/GrassmannianEquidistribution, M for Mathlib and T for TauCeti at the pins above. The frozen common context is UniqueCrossing.lean:19–30 or CrossingJacobian.lean:18–29. Local notation S, p and Φ means UnitSphere g, baseProjection g and geodesicFlow g.

**Y/Paper/UniqueCrossing.lean** · namespace `GrassmannianYangyang`

- L34 · `theorem uniqueCrossing (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g) (s : ℝ) (z w : S) : let dot (z w : S) : ℝ := if h : z.val.proj = w.val.proj then g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0 let sine (z w : S) := √(1 - dot z w ^ 2) let Short (s : ℝ) := 0 < s ∧ ∃ r : ℝ, r > 3*s ∧ ∀ z w : S, p z = p w → ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r → p (Φ a z) = p (Φ b w) → z = w ∧ a = b let hits (s : ℝ) (z w : S) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧ p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)} let segment := fun (v : S) (t : Icc (0 : ℝ) s) ↦ p (Φ t.val v) Short s → Topology.IsEmbedding (segment z) ∧ Topology.IsEmbedding (segment w) ∧ (hits s z w).Subsingleton ∧ ∀ (a b : Icc (0 : ℝ) s), (a.val, b.val) ∈ hits s z w → ∀ (X : Type*) [TopologicalSpace X] [SimplyConnectedSpace X] (q : X → M), IsCoveringMap q → Function.Surjective q → let lifts := fun (c d : Icc (0 : ℝ) s → X) ↦ Continuous c ∧ Continuous d ∧ q ∘ c = segment z ∧ q ∘ d = segment w ∧ c a = d b ∃ c d : Icc (0 : ℝ) s → X, lifts c d ∧ ∀ c' d' : Icc (0 : ℝ) s → X, lifts c' d' → ∃! e : X ≃ₜ X, q ∘ e = q ∧ e ∘ c = c' ∧ e ∘ d = d'`

**Y/Paper/CrossingJacobian.lean** · namespace `GrassmannianYangyang`

- L32 · `theorem crossingJacobian (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g) (s : ℝ) (T : M → S → S) (z w : S) : let dot (z w : S) : ℝ := if h : z.val.proj = w.val.proj then g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0 let sine (z w : S) := √(1 - dot z w ^ 2) let Short (s : ℝ) := 0 < s ∧ ∃ r : ℝ, r > 3*s ∧ ∀ z w : S, p z = p w → ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r → p (Φ a z) = p (Φ b w) → z = w ∧ a = b let hits (s : ℝ) (z w : S) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧ p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)} let d (x y : M) := sInf {t : ℝ | 0 ≤ t ∧ ∃ z : S, p z = x ∧ p (Φ t z) = y} let Transport (T : M → S → S) := Measurable (Function.uncurry T) ∧ ∃ r : ℝ, r > (0 : ℝ) ∧ ∀ w : S, ∀ x : M, d (p w) x < r → (p w = x → T x w = w) ∧ (p w ≠ x → ∃ (z : S) (v : ℝ → S), p z = p w ∧ p (Φ (d (p w) x) z) = x ∧ v 0 = w ∧ v (d (p w) x) = T x w ∧ Continuous v ∧ ∀ t : ℝ, p (v t) = p (Φ t z) ∧ dot (v t) (Φ t z) = dot w z)  let ball (ε : ℝ) (x y : M) := if d x y < ε then 1/(π*ε^2) else 0 let kernel (T : M → S → S) (ε : ℝ) (z w : S) := ball ε (p z) (p w) * sine z (T (p z) w) Short s → Transport T → (if (hits s z w).Nonempty then 1 else 0 : ℝ≥0∞) ≤ liminf (fun ε ↦ ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s, ENNReal.ofReal (kernel T ε (Φ a z) (Φ b w))) (𝓝[>] 0)`

**Y/Paper/UniversalCoverMinimization.lean** · namespace `GrassmannianYangyang`

- L20 · `theorem universalCoverMinimization {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M] {X : Type w} [MetricSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X] [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)] [IsRiemannianManifold 𝓘(ℝ, B) X] [SimplyConnectedSpace X] (g : SmoothMetric B M) (hg : NoConjugatePoints g) (q : X → M) (hq : IsCoveringMap q) : letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩ IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q → (∀ p : M, IsCoveringMap (riemannianExp 𝓘(ℝ, B) M p)) ∧ (∀ x : X, Function.Bijective (riemannianExp 𝓘(ℝ, B) X x)) ∧ (∀ x : X, ∀ v : TangentSpace 𝓘(ℝ, B) x, dist x (riemannianExp 𝓘(ℝ, B) X x v) = ‖v‖) ∧ ∀ γ : ℝ → X, IsGeodesicCurve 𝓘(ℝ, B) γ → (∀ t : ℝ, ‖curveVelocity 𝓘(ℝ, B) γ t‖ = 1) → ∀ s t : ℝ, dist (γ s) (γ t) = |t - s|`

**G/Paper/Definitions/Geometry/SmoothMetric.lean** · namespace `GrassmannianEquidistribution.SmoothMetric`

- L49 · `theorem reverse_involutive : Function.Involutive g.reverse`
- L53 · `theorem base_reverse (z : g.Sphere) : g.base (g.reverse z) = g.base z`
- L92 · `theorem sphere_compact [CompactSpace M] : CompactSpace g.Sphere`
- L104 · `def flow : Flow ℝ g.Sphere`
- L108 · `theorem flow_reverse (t : ℝ) (z : g.Sphere) : g.flow t (g.reverse z) = g.reverse (g.flow (-t) z)`

**G/Geometry/Manifold/Riemannian/UnitTangent.lean** · namespace `GrassmannianEquidistribution.UnitTangent`

- L81 · `theorem velocity_lift (z : UnitTangent I M) (t : ℝ) : (flow I M t z).val = TotalSpace.mk' B (maximalGeodesic I M z.val.proj z.val.snd t) (curveVelocity I (maximalGeodesic I M z.val.proj z.val.snd) t)`

**M/Dynamics/Flow.lean** · namespace `Flow`

- L123 · `protected theorem continuous {β : Type*} [TopologicalSpace β] {t : β → τ} (ht : Continuous t) {f : β → α} (hf : Continuous f) : Continuous fun x => ϕ (t x) (f x)`
- L133 · `theorem map_add (t₁ t₂ : τ) (x : α) : ϕ (t₁ + t₂) x = ϕ t₁ (ϕ t₂ x)`
- L138 · `theorem map_zero_apply (x : α) : ϕ 0 x = x`

**M/Topology/Separation/Hausdorff.lean**

- L683 · `theorem Continuous.isClosedEmbedding [CompactSpace X] [T2Space Y] {f : X → Y} (h : Continuous f) (hf : Function.Injective f) : IsClosedEmbedding f`

**M/Analysis/Convex/Contractible.lean**

- L36 · `protected theorem Convex.contractibleSpace (hs : Convex ℝ s) (hne : s.Nonempty) : ContractibleSpace s`

**M/Geometry/Manifold/ChartedSpace.lean**

- L270 · `theorem ChartedSpace.locallyPathConnectedSpace [LocallyPathConnectedSpace H] : LocallyPathConnectedSpace M`

**T/Topology/IsLocalHomeomorph/Basic.lean** · namespace `IsLocalHomeomorph`

- L192 · `theorem locallyPathConnectedSpace [LocallyPathConnectedSpace B] {p : E → B} (hp : IsLocalHomeomorph p) : LocallyPathConnectedSpace E`

For path lifting the context is cov : IsCoveringMap p, γ : C(I, X), e : E and γ_0 : γ 0 = p e. For continuous-map lifting the chosen point equality has the opposite orientation.

**M/Topology/Homotopy/Lifting.lean** · namespace `IsCoveringMap`

- L220 · `theorem exists_path_lifts : ∃ Γ : C(I, E), p ∘ Γ = γ ∧ Γ 0 = e`
- L261 · `def liftPath : C(I, E)`
- L263 · `lemma liftPath_lifts : p ∘ cov.liftPath γ e γ_0 = γ`
- L264 · `lemma liftPath_zero : cov.liftPath γ e γ_0 0 = e`
- L501 · `theorem existsUnique_continuousMap_lifts [SimplyConnectedSpace A] [LocallyPathConnectedSpace A] (f : C(A, X)) (a₀ : A) (e₀ : E) (he : p e₀ = f a₀) : ∃! F : C(A, E), F a₀ = e₀ ∧ p ∘ F = f`

**M/Topology/Covering/Basic.lean** · namespace `IsCoveringMap`

- L370 · `theorem eq_of_comp_eq [PreconnectedSpace A] (h₁ : Continuous g₁) (h₂ : Continuous g₂) (he : f ∘ g₁ = f ∘ g₂) (a : A) (ha : g₁ a = g₂ a) : g₁ = g₂`

**M/Topology/Covering/Deck.lean** · namespace `deck`

- L51 · `theorem mem_iff {h : E ≃ₜ E} : h ∈ deck p ↔ p ∘ h = p`
- L54 · `theorem comp_eq (h : deck p) : p ∘ (h : E ≃ₜ E) = p`

**T/Geometry/Manifold/Riemannian/Geodesic/Exponential.lean** · namespace `TauCeti.Manifold`

- L200 · `theorem riemannianExp_smul [T2Space M] (p : M) (v : TangentSpace I p) (t : ℝ) : riemannianExp I M p (t • v) = maximalGeodesic I M p v t`
- L430 · `theorem contMDiffAt_riemannianExp_smul_zero [T2Space M] (p : M) (v : TangentSpace I p) : ContMDiffAt 𝓘(ℝ) I ∞ (fun s : ℝ ↦ riemannianExp I M p (s • v)) 0`
- L440 · `@[simp] theorem curveVelocity_riemannianExp_smul_zero [T2Space M] (p : M) (v : TangentSpace I p) : curveVelocity I (fun s : ℝ ↦ riemannianExp I M p (s • v)) 0 = v`
- L521 · `theorem isLocalDiffeomorphAt_riemannianExp_zero [T2Space M] (p : M) : IsLocalDiffeomorphAt 𝓘(ℝ, TangentSpace I p) I ∞ (riemannianExp I M p) 0`

**T/Geometry/Manifold/Riemannian/Geodesic/Normal/Basic.lean** · namespace `TauCeti.Manifold.IsNormalDomain`

- L494 · `theorem contMDiffOn_riemannianLog (h : IsNormalDomain I M p U) : ContMDiffOn I 𝓘(ℝ, TangentSpace I p) ∞ (riemannianLog I M p U) (riemannianExp I M p '' U)`

**T/Geometry/Manifold/Riemannian/Geodesic/Exponential/VariableBase.lean** · namespace `TauCeti.Manifold`

- L91 · `theorem mfderiv_prodMk_proj_riemannianExp_zeroSection_apply (p : M) (u v : TangentSpace I p) : mfderiv I.tangent (I.prod I) (fun z : TangentBundle I M ↦ (z.proj, riemannianExp I M z.proj z.snd)) (zeroSection E (TangentSpace I) p) ((TauCeti.Bundle.zeroSectionTangentEquiv (I := I) p).symm (u, v)) = (u, u + v)`
- L132 · `theorem isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection (p : M) : IsLocalDiffeomorphAt I.tangent (I.prod I) ∞ (fun z : TangentBundle I M ↦ (z.proj, riemannianExp I M z.proj z.snd)) (zeroSection E (TangentSpace I) p)`

**T/Geometry/Manifold/VectorBundle/ZeroSection.lean** · namespace `TauCeti.Bundle`

- L67 · `theorem zeroSectionTangentEquiv_apply (b : B) (w : TangentSpace (I.prod 𝓘(𝕜, F)) (zeroSection F V b)) : zeroSectionTangentEquiv (I := I) b w = (w.1, (trivializationAt F V b).symmL 𝕜 b w.2)`
- L77 · `theorem zeroSectionTangentEquiv_symm_apply (b : B) (w : TangentSpace I b × V b) : (zeroSectionTangentEquiv (I := I) b).symm w = (w.1, (trivializationAt F V b).continuousLinearMapAt 𝕜 b w.2)`

**M/Geometry/Manifold/LocalDiffeomorph.lean** · namespace `IsLocalDiffeomorphAt for the local inverse lemmas`

- L164 · `def IsLocalDiffeomorphAt (f : M → N) (x : M) : Prop`
- L185 · `lemma localInverse_mem_source (hf : IsLocalDiffeomorphAt I J n f x) : f x ∈ hf.localInverse.source`
- L194 · `lemma contMDiffOn_localInverse (hf : IsLocalDiffeomorphAt I J n f x) : CMDiff[hf.localInverse.source] n hf.localInverse`
- L209 · `lemma localInverse_right_inv (hf : IsLocalDiffeomorphAt I J n f x) {y : N} (hy : y ∈ hf.localInverse.source) : f (hf.localInverse y) = y`
- L415 · `@[expose] def IsLocalDiffeomorphAt.mfderivToContinuousLinearEquiv (hf : IsLocalDiffeomorphAt I J n f x) (hn : n ≠ 0) : TangentSpace I x ≃L[𝕜] TangentSpace J (f x)`

**M/Topology/VectorBundle/Riemannian.lean**

- L112 · `lemma ContinuousAt.inner_bundle (hv : ContinuousAt (fun m ↦ (v m : TotalSpace F E)) x) (hw : ContinuousAt (fun m ↦ (w m : TotalSpace F E)) x) : ContinuousAt (fun b ↦ ⟪v b, w b⟫) x`

**M/MeasureTheory/Measure/Lebesgue/EqHaar.lean** · namespace `MeasureTheory.Measure`

- L262 · `theorem addHaar_preimage_linearMap {f : E →ₗ[ℝ] E} (hf : LinearMap.det f ≠ 0) (s : Set E) : μ (f ⁻¹' s) = ENNReal.ofReal |(LinearMap.det f)⁻¹| * μ s`

**M/MeasureTheory/Measure/Lebesgue/Complex.lean** · namespace `Complex`

- L63 · `theorem volume_preserving_equiv_real_prod : MeasurePreserving measurableEquivRealProd`

**M/MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean**

- L421 · `theorem Complex.volume_ball (a : ℂ) (r : ℝ) : volume (Metric.ball a r) = .ofReal r ^ 2 * NNReal.pi`

**M/MeasureTheory/Function/Jacobian.lean** · namespace `MeasureTheory`

- L1094 · `theorem lintegral_abs_det_fderiv_eq_addHaar_image (hs : MeasurableSet s) (hf' : ∀ x ∈ s, HasFDerivWithinAt f (f' x) s x) (hf : InjOn f s) : (∫⁻ x in s, ENNReal.ofReal |(f' x).det| ∂μ) = μ (f '' s)`

**M/MeasureTheory/Measure/Prod.lean** · namespace `MeasureTheory.Measure for prod_restrict and MeasureTheory for lintegral_prod`

- L796 · `theorem prod_restrict (s : Set α) (t : Set β) : (μ.restrict s).prod (ν.restrict t) = (μ.prod ν).restrict (s ×ˢ t)`
- L1037 · `theorem lintegral_prod [SFinite ν] (f : α × β → ℝ≥0∞) (hf : AEMeasurable f (μ.prod ν)) : ∫⁻ z, f z ∂μ.prod ν = ∫⁻ x, ∫⁻ y, f (x, y) ∂ν ∂μ`

**M/MeasureTheory/Integral/Lebesgue/Basic.lean** · namespace `MeasureTheory`

- L540 · `theorem lintegral_indicator_const {s : Set α} (hs : MeasurableSet s) (c : ℝ≥0∞) : ∫⁻ a, s.indicator (fun _ => c) a ∂μ = c * μ s`

**M/Order/LiminfLimsup.lean:685–690** · generated dual `Filter.le_liminf_iff'` for a densely ordered conditionally complete linear order. After the default coboundedness and boundedness arguments the type is `x ≤ liminf u f ↔ ∀ y, y < x → ∀ᶠ (a : α) in f, y ≤ u a`. Use f = 𝓝[>] (0 : ℝ), β = ℝ≥0∞.

## SHA-256 of local inputs

- `f2d15f729a4e95fa101474139ab7f5eb1b117a76ce1f6334125183b851f940ac` formalization.json
- `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` paper/sections/04-currents.tex
- `dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24` formalization_Yangyang/lean-toolchain
- `fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44` formalization_Yangyang/lake-manifest.json
- `43ad772b7f5e1991fbc509e6da42fba5d5bfd0ab9cd4c092707370a980d892d6` blueprint/nodes/GE-D1-base.md
- `bda9a05899c6c4e126ee24aa3ad83fcf6630db27ea28513a803d3c7eafb338ee` blueprint/nodes/GE-D1-flow.md
- `8630d9c8ddf8d56ff08b2146e27c78029d004eb15541cf4e67ef408671be8559` blueprint/nodes/GE-D1-metric.md
- `569891574e66b357c3c7a2d68d25852d3de12d188d99406b320c68ddbf8ad011` blueprint/nodes/GE-D1-region.md
- `caa7e0afa374b11472f60b2224dbfcfbbd76c499fccd73ec99e3af9791bce492` blueprint/nodes/GE-D1-sphere.md
- `a1eaba1d83143c74a72478b5d51a3e372bb290e8ca1b6386fdf0477647b8bf5d` blueprint/nodes/GE-D4-chi.md
- `c280871c0ac6de924e588c79a7230c8a4e176bb7d9bae6b95077023ecc4346b9` blueprint/nodes/GE-S4-min.md
- `f424002504871de852c82c405e43b7204d37bc3673e885182b683b41de272e81` blueprint/nodes/GE-S4-bigon.md
- `41e13f42de65df56abe9aa8ff78a0f6faaee9403a9974d3a6ee8ce82deb3f613` blueprint/nodes/GE-S4-jac.md
- `cb07c9cd1e9240a79b93af874cb049f5f62a20a437d214cb9781d2ed3fa68dc8` formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean
- `ed8191fbaad00099e80b1f9ed1125e4accdf1b15f68d51d4b6bc3ee46c396b27` formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean
- `5abc75f76275e1716ffe7287aca9d9fdd9dd459c135133558647ae81ab2d5ec5` formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean
- `b8c0bd79a58508b79bf2e9786cbc0688e812d0067d8f9e0b282cb8983d5b5f2f` formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean
- `f6cd0013ead4ade99fbc99d40e92ae7d9078cbfe4500c29fe06555e30b336363` formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean
- `72166e0b1ccac3fda79ec47f81f2dbc1e036c45d1b455114774ef053093502c2` formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SurfaceEuler.lean
- `ac33e01b2923f607a12cba7664a0fa56a18f4fa1d8b79c871665031ceb65a2f5` formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean
- `9f6f1398d292a86c46827d5b04a6041c499f5040e0fd496eff227a386557fa5c` formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean
- `60d3a508990a2a5ec60549897847e6c9f3e3069834775af905ff0870ef6179a5` formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean
- `682943044fe421acd71b7d92092cafe8b34bf3b6a5334e27181389ce0f7d3cd5` formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean
- `6d26457af2044e4edb1c564c025c790ac8de4d6334bd3ec86f74a2e6f3aaad97` formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean
