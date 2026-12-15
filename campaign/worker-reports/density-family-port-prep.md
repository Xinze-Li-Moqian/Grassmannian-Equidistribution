# GE-S3-family v1 port preparation

Author preparation only, Codex gpt-6.3-astra medium, worker_hard prepare 0. Task task_47e7b81adf69, dispatch ctx_5c13dbd4bd1c, session 44c40538-3198-4227-ac24-f5a6d2cf6a00. Source assignment task_80c9e7134526 / ctx_f4d29d705b5e. Brief f1451369dd7a, observed HEAD 694bb984187f. The four historical files agree with 836d63c. No compiler experiment, proof or independent review. The campaign root is formalization_Yangyang. Its manifest lines 4–27 use ../formalization as a path dependency, Lean v4.37.0-rc2, TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909 and mathlib a7bad5ae42e320dcf36ebf887120108d5239c727. Both frozen files exist there despite the root-level lookup in the brief.

## Recommendation

Keep the frozen family statement. Use the smooth radial motion and reconstruct the fixed disk with a smooth parameter inverse. Use nondegeneracy directly for the smooth fixed point. Then reuse the original C¹ machinery on its recentered section. This route has no mathematical need for a symplectic input. Flag the unused GE-X-symplecticReturn edge for the canonical writer if this route is adopted. The historical diagonal saddle route does need additional project work. No claim of checked dependency closure.

paper/sections/03-conjugate-points.tex lines 267–274 concern all sufficiently small C² perturbations and retain the negative test. The family node is the smooth-path project variant. Its exact outputs are in SmoothReturnFamily.lean:40–51. Neither a C² neighborhood nor an index assertion belongs to this lemma.

## Ordered contracts for expansion

Paths below use O = formalization/GrassmannianEquidistribution, P = O/Paper/Section03/Proposition_3_5, D = O/Dynamics/StableManifold, Y = formalization_Yangyang, F = Y/GrassmannianYangyang/Frozen/Paper. Write r = h 0, t = a.period, φ s = r.radialFlow (h s), and j for subtype inclusion. Transport dependent data once along h0. The geometry abbreviations in Y/GrassmannianYangyang/Frozen/Geometry and F/HasMultiplier.lean:17–28 reuse the original types. Restrict hs to univ ×ˢ univ for TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Family.lean:47–53. P/Openness.lean:84–88 gets the required orientation from orientability.

1. **Smooth fixed section.** Supply D₀ : SectionFamily (r.embeddedRadial hg) with center a.point, slice s = S for every s, and the two smooth_slice and smooth_read fields of D/SectionFamily.lean:27–35 strengthened separately to order ∞. Keep both inverse germs. P/RadialFamily.lean:40–59 gives the actual joint smooth motion on the ambient tangent bundle near every unit vector. P/TransverseDisk.lean:25–31 lowers it to order 1. Lines 38–57 supply the angular frame, transverse linear equivalence and velocity. Retain order ∞ in the chart read and decode before lines 49–50 lower it. D/Existence.lean:94–110 takes S(y) = a.symm (a p + L(0,y)) in its chart notation. Lines 37–86 invert the time-disk chart with parameter and actually use a constant slice at line 85. The existential conclusion at 99 forgets that identity. Rebuild this part with the smooth motion, upgrading D/ParameterInverse.lean:19–43 via Y/.lake/packages/mathlib/Mathlib/Analysis/Calculus/ImplicitContDiff.lean:52–96 (order n). The original SectionFamily alone allows moving disks and order 1.

2. **Hit pair on that same disk.** Export e with the two exact fiber identities at zero, ReturnChart, smooth F and τ at zero, F(0,0)=0, τ(0,0)=t and the joint radial hit germ. D/RegularSection.lean:78–79 gives the regular fiber, P/TransverseDisk.lean:33 identifies φ 0, D/Diagonalize.lean:31–36 identifies the projected return. Read (u,y′) = D₀.coords s (φ s t (S y)). Use F(s,y)=y′ and τ(s,y)=t−u. D/SectionFamily.lean:33–44,49–69 supplies decode, centering and the projection formula. P/RadialTransfer.lean:29–32 transports the hit. D/Periodic.lean:66–93 has the correction sign but only along the center. The joint identity needs decode on the full product germ. Preserve e.slice = S, including for the hit output.

3. **Smooth graph.** Use the base chart and O/Paper/Definitions/Dynamics/Multipliers.lean:35–45 to exclude multiplier 1 by ha. O/LinearAlgebra/Planar/Multipliers.lean:46–48 (multiplier_ofReal) converts that to absence of a real eigenvector at 1. Finite dimensionality gives invertibility of I−D₂F. Use the pinned fixed-point API below at order ∞ to export x with x 0 = 0, smoothness at zero and the local fixed-point graph. D/Continuation.lean:20–34 gives the partial derivative identification. Its wrapper assumes DiagonalSaddle and gives only C¹. D/Periodic.lean:53–56 also hides x and the relation to the original disk. Neither wrapper alone suffices.

4. **Retain hyperbolicity.** Recenter D₀ using D/Change.lean:31–65 with identity linear part and x downgraded to C¹. Export C.Periodic T for T(s)=τ(s,x s) with C.slice s 0 = S(x s), T 0 = t. The hit gives closure and positivity follows locally from t>0. D/Periodic.lean:32–35,50–51 and 94–99 identify the required data and base return. D/Persistence.lean:50–58,61–66 shows the fiber and derivative transfer independent of the homoclinic part. Apply D/Variation.lean:32–59 to this C and T, then C.fiber, C.poincare_eq and P/RadialTransfer.lean:45–65 to get hyperbolicity for every actual chart. The latter uses hasMultiplier_iff (O/Paper/Definitions/Dynamics/Multipliers.lean:52–63). No diagonal assumption occurs in Periodic.hyperbolic.

5. **Uniform C¹ on one neighborhood.** D/Variation.lean:45–53 only gives derivative convergence at the moving center. Use joint order 1 on a product neighborhood from the smooth hit, restrict to a compact smaller closed disk about zero and a small time interval, and take both F and its partial derivative (joint derivative composed with the continuous right inclusion). Joint continuity gives local uniform convergence in y at s=0, then Y/.lake/packages/mathlib/Mathlib/Topology/UniformSpace/LocallyUniformConvergence.lean:144 upgrades each on the same compact disk. Shrink inside the joint hit neighborhood as well. This supplies F/SmoothReturnFamily.lean:44–47.

## Genuine interface and dependency issues

* P/Openness.lean:47–50 uses O/Paper/Section03/Proposition_3_4/Multipliers.lean:29–36, which requires O/Paper/External/SymplecticReturn.lean:34–41. F/ExternalSymplecticReturn.lean:25–26,39–61 gives a disk σ in the normal plane, differential splitting, local inverse and preserved pairing. It gives neither a regular FlowCoordinates chart nor an ambient projection extension. For the historical route, a separate adapter must identify the normal plane with ℝ², transport the alternating form and show it is nonzero, and construct the regular box with slice agreeing as a germ using transversality and an ambient read. Then use the hit comparison and determinant in O/Paper/External/SymplecticReturn.lean:47–58. The stub alone cannot fill hs. The adapter is relevant to a diagonal saddle consumer even if the family drops that input.
* blueprint/nodes/GE-S3-cross.md:7–8 lists family as a proof input. F/PersistentCrossing.lean:20–34 is generic over embedded flows and already assumes D.Periodic T and DiagonalSaddle. It cannot directly apply a metric specialization. F/SmoothReturnFamily.lean:40–51 exports neither object, nor even nearby inverse flow boxes. The generic crossing should consume the sequences and transport construction. A metric application should consume crossing and a shared recentered section with the same mark and time, adding the diagonal saddle via a regular chart and a fixed linear change as in D/Persistence.lean:45–49. Keep witness identities through this change. Flag the family → cross edge for reassignment, without weakening either theorem.
* blueprint/nodes/GE-S3-C2.md:7–8 and F/Persistence.lean:36–50 require chartCkTopology 2. The historical P/Openness.lean:70–82 smooth-family openness argument does not establish that topology or the prescribed neighborhood of mark and period. A separate C² parameter dependence and continuation argument is needed at that consumer. No family statement defect identified. Remaining uncertainty is elaboration of the smooth upgrades and the dependent transports, outside this preparation scope.

## Exact source signatures

Extracts omit bodies. Section parameters and notation are those of the cited files. Original declarations are under GrassmannianEquidistribution, frozen ones under GrassmannianYangyang. P uses SmoothMetric, D uses EmbeddedFlow.SectionFamily except Saddle.continue_fixedPoint. P in the signature text denotes ℝ × ℝ, W denotes ℝ × P.

formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturnFamily.lean (19–30, 33–51)

    universe u v
    variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
      [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
      [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

    open Bundle
    variable (g : SmoothMetric B M)
    local notation "G" => SmoothMetric B M
    local notation "IB" => 𝓘(ℝ,B)
    open GrassmannianEquidistribution (FlowCoordinates)
    local notation "Plane" => ℝ × ℝ

    theorem smoothReturnFamily
        (a : MarkedOrbit g) (ha : g.HyperbolicReturn a.point a.period)
        (ho : TauCeti.Orientable IB M) (h : ℝ → G) (h0 : h 0 = g)
        (hs : ContMDiff ((𝓘(ℝ)).prod IB) ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ∞
          (fun q : ℝ × M ↦ TotalSpace.mk'
            (E := fun x : M ↦ TangentSpace IB x →L[ℝ] TangentSpace IB x →L[ℝ] ℝ)
            (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).inner q.2))) :
        ∃ (e : FlowCoordinates (geodesicFlow g) a.point Plane)
          (F : ℝ × Plane → Plane) (τ : ℝ × Plane → ℝ) (x : ℝ → Plane),
          g.ReturnChart a.period e ∧ x 0 = 0 ∧ τ (0,0) = a.period ∧ ContDiffAt ℝ ∞ x 0 ∧
          ContDiffAt ℝ ∞ F 0 ∧ ContDiffAt ℝ ∞ τ 0 ∧
          (∃ U : Set Plane, U ∈ 𝓝 0 ∧
            TendstoUniformlyOn (fun t y ↦ F (t,y)) (fun y ↦ F (0,y)) (𝓝 0) U ∧
            TendstoUniformlyOn (fun t ↦ fderiv ℝ (fun y ↦ F (t,y)))
              (fderiv ℝ (fun y ↦ F (0,y))) (𝓝 0) U) ∧
          (∀ᶠ p in 𝓝 (0 : ℝ × Plane), radial g (h p.1) (e.slice (F p)) =
            geodesicFlow (h p.1) (τ p) (radial g (h p.1) (e.slice p.2))) ∧
          ∀ᶠ t in 𝓝 (0:ℝ), F (t,x t) = x t ∧ 0 < τ (t,x t) ∧
            (h t).HyperbolicReturn (radial g (h t) (e.slice (x t))) (τ (t,x t))


formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean (27–71)

    theorem externalSymplecticReturn
        (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] :
        ∀ (g : GrassmannianEquidistribution.SmoothMetric B M)
          (γ : g.flow.PeriodicTrajectory),
          letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
            ⟨g.toRiemannianMetric⟩
          let θ : g.Sphere := γ.point
          let a : ℝ := γ.period
          let c : ℝ → M := fun t ↦ (g.flow t θ).val.proj
          let Nθ : Type u :=
            (Submodule.span ℝ ({θ.val.snd} : Set (TangentSpace 𝓘(ℝ, B) θ.val.proj)))ᗮ ×
            (Submodule.span ℝ ({θ.val.snd} : Set (TangentSpace 𝓘(ℝ, B) θ.val.proj)))ᗮ
          ∃ (U : Set Nθ) (σ : Nθ → g.Sphere) (P : Nθ → Nθ) (δ : Nθ → ℝ) (Q : Nθ → Nθ),
            IsOpen U ∧ (0 : Nθ) ∈ U ∧
            σ 0 = θ ∧
            ContMDiffOn 𝓘(ℝ, Nθ) (𝓘(ℝ, B)).tangent ∞ (fun u : Nθ ↦ (σ u).val) U ∧
            (∀ (u : Nθ),
              mfderiv 𝓘(ℝ, Nθ) 𝓘(ℝ, B) (fun w : Nθ ↦ (σ w).val.proj) 0 u = u.1.val) ∧
            (∀ (u : Nθ),
              alongCurve (leviCivitaConnection 𝓘(ℝ, B) M)
                (fun t : ℝ ↦ (σ (t • u)).val.proj)
                (fun t : ℝ ↦ (σ (t • u)).val.snd) 0 = u.2.val) ∧
            P 0 = 0 ∧ (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), DifferentiableAt ℝ P u) ∧
            Q 0 = 0 ∧ (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), DifferentiableAt ℝ Q u) ∧
            (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), Q (P u) = u) ∧
            (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), P (Q u) = u) ∧
            δ 0 = a ∧ (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), DifferentiableAt ℝ δ u) ∧
            (∀ᶠ (u : Nθ) in 𝓝 (0 : Nθ), σ (P u) = g.flow (δ u) (σ u)) ∧
            (∀ (w₁ : Nθ) (w₂ : Nθ),
              inner ℝ (fderiv ℝ P 0 w₁).2.val (fderiv ℝ P 0 w₂).1.val -
                inner ℝ (fderiv ℝ P 0 w₁).1.val (fderiv ℝ P 0 w₂).2.val =
              inner ℝ w₁.2.val w₂.1.val - inner ℝ w₁.1.val w₂.2.val) ∧
            (∀ (J : ∀ (t : ℝ), TangentSpace 𝓘(ℝ, B) (c t)),
              IsJacobiFieldOn 𝓘(ℝ, B) c J univ →
              (∀ (t : ℝ), inner ℝ (curveVelocity 𝓘(ℝ, B) c t) (J t) = 0) →
              ∀ (w₀ : Nθ) (wₐ : Nθ)
                (h0 : c 0 = θ.val.proj) (ha : c a = θ.val.proj),
                h0 ▸ J 0 = w₀.1.val →
                h0 ▸ alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c J 0 = w₀.2.val →
                ha ▸ J a = wₐ.1.val →
                ha ▸ alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c J a = wₐ.2.val →
                fderiv ℝ P 0 w₀ = wₐ)


formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialFamily.lean (17–22, 37–37, 43–44, 48–50)

    variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ∞ M]

    local notation "IB" => 𝓘(ℝ,B)
    local notation "TM" => TangentBundle IB M
    variable {g : ℝ → SmoothMetric B M}

    variable [CompactSpace M] [T2Space M] (r : SmoothMetric B M)

    theorem ambientMotion_apply (s t : ℝ) (z : r.Sphere) :
        r.ambientMotion g s t z.val = (r.radialFlow (g s) t z).val

    theorem smooth_ambientMotion (hg : IsSmoothMetricFamilyOn g univ) (s t : ℝ) (z : r.Sphere) :
        ContMDiffAt (𝓘(ℝ).prod (𝓘(ℝ).prod (IB).tangent)) (IB).tangent ∞
          (fun p : ℝ × ℝ × TM ↦ r.ambientMotion g p.1 p.2.1 p.2.2) (s,t,z.val)


formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/TransverseDisk.lean (25–27, 33–33, 36–40)

    def embeddedRadial (r : SmoothMetric B M) (hg : IsSmoothMetricFamilyOn g univ) :
        EmbeddedFlow (IB).tangent (fun z : r.Sphere ↦ (z.val : TM))
          (fun s ↦ r.radialFlow (g s))

    theorem radialFlow_self (r : SmoothMetric B M) : r.radialFlow r = r.flow

    variable [Fact (Module.finrank ℝ B = 2)]

    theorem geodesic_section (o : TauCeti.Manifold.Orientation IB M (Fin 2))
        (hg : IsSmoothMetricFamilyOn g univ) (p : (g 0).Sphere) :
        ∃ D : EmbeddedFlow.SectionFamily ((g 0).embeddedRadial hg), D.slice 0 0 = p


formalization/GrassmannianEquidistribution/Dynamics/StableManifold/RegularSection.lean (78–79)

    theorem fiber : ∀ᶠ s in 𝓝 0, ∃ e : FlowCoordinates (φ s) (D.slice s 0) P,
        e.Regular I j ∧ e.slice = D.slice s ∧ ⇑e.toOpenPartialHomeomorph = D.coords s


formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Continuation.lean (18–23)

    variable {R : ℝ → (ℝ × ℝ) → ℝ × ℝ}

    theorem continue_fixedPoint (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
        (h0 : R 0 0 = 0) (hd : DiagonalSaddle (R 0)) :
        ∃ c : ℝ → P, c 0 = 0 ∧ ContDiffAt ℝ 1 c 0 ∧
          ∀ᶠ v : ℝ × P in 𝓝 0, R v.1 v.2 = v.2 ↔ c v.1 = v.2


formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Analysis/Calculus/ImplicitFunction/FixedPoint.lean (61–65)

    theorem exists_contDiffAt_and_eventually_apply_eq_iff (hΦ : ContDiffAt 𝕜 n Φ u) (hn : n ≠ 0)
        (hu : Φ u = u.2)
        (hinv : (ContinuousLinearMap.id 𝕜 E₂ - fderiv 𝕜 Φ u ∘L .inr 𝕜 E₁ E₂).IsInvertible) :
        ∃ ψ : E₁ → E₂, ψ u.1 = u.2 ∧ ContDiffAt 𝕜 n ψ u.1 ∧
          ∀ᶠ v in 𝓝 u, Φ v = v.2 ↔ ψ v.1 = v.2


formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean (15–19, 28–28, 32–35, 37–37, 53–56)

    variable {N : Type*} [TopologicalSpace N]
      {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
      {H : Type*} [TopologicalSpace H]
      {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
      {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

    variable {F : EmbeddedFlow I j φ} (D : SectionFamily F)

    structure Periodic (T : ℝ → ℝ) : Prop where
      smooth : ContDiffAt ℝ 1 T 0
      positive : 0 < T 0
      closes : ∀ᶠ s in 𝓝 0, φ s (T s) (D.slice s 0) = D.slice s 0

    variable {D} {T : ℝ → ℝ}

    theorem periodic_continuation {t : ℝ} (ht : 0 < t) (h0 : φ 0 t (D.slice 0 0) = D.slice 0 0)
        (hd : DiagonalSaddle (D.returns (fun _ ↦ t) 0)) :
        ∃ (C : SectionFamily F) (T : ℝ → ℝ), C.slice 0 0 = D.slice 0 0 ∧ T 0 = t ∧
          C.Periodic T ∧ DiagonalSaddle (C.returns T 0)


formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Variation.lean (45–47, 55–58)

    theorem Periodic.tendsto_derivative (h : D.Periodic T) :
        Tendsto (fun s ↦ fderiv ℝ (D.returns T s) 0) (𝓝 0)
          (𝓝 (fderiv ℝ (D.returns T 0) 0))

    theorem Periodic.hyperbolic (h : D.Periodic T)
        (hh : ∀ z, Planar.Multiplier (fderiv ℝ (D.returns T 0) 0).toLinearMap z → ‖z‖ ≠ 1) :
        ∀ᶠ s in 𝓝 0, ∀ z, Planar.Multiplier (fderiv ℝ (D.returns T s) 0).toLinearMap z →
          ‖z‖ ≠ 1


formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialTransfer.lean (24–27, 45–50)

    variable (r h : SmoothMetric B M)

    local notation "P" => ℝ × ℝ
    local notation "inclR" => (fun z : r.Sphere ↦ (z.val : TM))

    theorem radial_hyperbolic {x : r.Sphere} {T : ℝ}
        (hf : r.radialFlow h T x = x)
        (he : ∃ e : FlowCoordinates (r.radialFlow h) x P, e.Regular (IB).tangent inclR ∧
          DifferentiableAt ℝ (e.poincare T) 0 ∧
          ∀ z, Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z → ‖z‖ ≠ 1) :
        h.HyperbolicReturn (r.radial h x) T


formalization/GrassmannianEquidistribution/Paper/External/SymplecticReturn.lean (34–41)

    def External.SymplecticReturn : Prop :=
      ∀ (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory),
        ∃ (e : FlowCoordinates g.flow γ.point P) (G : P → P) (δ : P → ℝ),
          e.Regular (IB).tangent (fun w ↦ (w.val : TM)) ∧ G 0 = 0 ∧
          DifferentiableAt ℝ G 0 ∧ δ 0 = γ.period ∧ DifferentiableAt ℝ δ 0 ∧
          (∀ᶠ y in 𝓝 0, e.slice (G y) = g.flow (δ y) (e.slice y)) ∧
          ∃ Ω : AlternatingMap ℝ P ℝ (Fin 2), Ω ≠ 0 ∧
            ∀ v : Fin 2 → P, Ω (fderiv ℝ G 0 ∘ v) = Ω v

## SHA-256 of inputs

- 7acf5bd0e66dfe73b812457230828b1572dc055a582cce8bcc847613dcfd0960  formalization.json
- 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
- dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
- fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
- 0491440e1f1a6fc42af147bbec201aeaf8aa1263a6fd0fac9439f0195cd4a8af  blueprint/nodes/GE-S3-family.md
- bda9a05899c6c4e126ee24aa3ad83fcf6630db27ea28513a803d3c7eafb338ee  blueprint/nodes/GE-D1-flow.md
- 8630d9c8ddf8d56ff08b2146e27c78029d004eb15541cf4e67ef408671be8559  blueprint/nodes/GE-D1-metric.md
- 5a85bdfcd918d1302b01febcda2b1565b8c7e33390deff72894cba58e986d3a9  blueprint/nodes/GE-D1-orbit.md
- caa7e0afa374b11472f60b2224dbfcfbbd76c499fccd73ec99e3af9791bce492  blueprint/nodes/GE-D1-sphere.md
- c201f687323dbba373636a2e8538e2baa0e625256c00a42e1d22f3d58aabe861  blueprint/nodes/GE-D2-radial.md
- 9402e38dc344b731e826c397ccc24ac42c45859716fc6f95a4bd02e2e9397943  blueprint/nodes/GE-D2-return.md
- 4a78139105828d8f756777bc59aafca85e9e6561c097b822947d8fe3718ba052  blueprint/nodes/GE-X-symplecticReturn.md
- ae5b498b666e18bbde4267eaaa68842b9211868da6d7d2290f6fd0580fcb76fc  blueprint/nodes/GE-S3-cross.md
- 4417d346ab2c0d620e8c5f0af3b92aa0c537fad69669eafc414fda18db45e485  blueprint/nodes/GE-S3-C2.md
- d39e53758686adbb2e898114364d1d5cf83a9cf3b2051992c07416e68e7e645f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturnFamily.lean
- 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean
- 0834d7d0848d2ef571b2f75a783cde24ad2f13fd7e633c655c2483fd69e56e84  formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialFamily.lean
- 9df5f696cf55ed87d125c60c8df08ae75b208d724c7a5e54e7fdeefbdf9a0617  formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/TransverseDisk.lean
- dbb5bb538ce63712f7726eb0e3e90e8f5a67b7f0ec281594489e8e87d6622982  formalization/GrassmannianEquidistribution/Dynamics/StableManifold/RegularSection.lean
- 7afb5c610f132e83ef468c873ec0243e301132b28bf1d3ad24bceabf3ef749c3  formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Continuation.lean
- e039c7176c3d5a9768c048ddb832fb863f85aeae2da78055e473565be332274b  formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Analysis/Calculus/ImplicitFunction/FixedPoint.lean
- e41bdd0050071b02242b975bf08614d4c310ea4a9407080dffaeb9eeefc7aa67  formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean
- a36683a01c64338381d3f114896559b28d198a7751fa09cbb7efa9e7d85c2dc9  formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Variation.lean
- 4e3b9cc9d2d7dcb9dcd6dcd5cab0a1d287b8500ac87f288dcdda9e1bb821fc5f  formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialTransfer.lean
- 25030b40107bf4625ab9d51768165652f03db39029dc14e3b2bf991e39110dac  formalization/GrassmannianEquidistribution/Paper/External/SymplecticReturn.lean
- 9e233e07857616e45ff53f8e16207d5a67d1adc2bf9d795a7ed23d2cb1f36d20  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PersistentCrossing.lean
- b84c04672aa565d07fb5adfc791c2c444105262a9304f877af72d1b1da2297e7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Persistence.lean
