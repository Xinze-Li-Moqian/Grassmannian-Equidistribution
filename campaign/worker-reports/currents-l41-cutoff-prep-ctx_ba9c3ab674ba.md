# GE-L4.1 · Common cutoff and local lift route

Author preparation only. Codex / gpt-6.3-astra / medium, worker_hard prepare 0. Task task_65469d0cc43d, Dispatch ctx_378b15762102, parent task_746f5efa196d / ctx_ba9c3ab674ba. Brief 8940b9a68eaa, checkout observed 882a43e5de09. No diff from brief for the assigned node files or Currents draft at inspection. All interfaces cited from the draft are proposals. No compiler, proof or independent review. Actual project formalization_Yangyang pins Lean v4.37.0-rc2 and mathlib a7bad5ae42e320dcf36ebf887120108d5239c727 (local checkout matches).

## Decisions before freezing

The paper statement at 162–170 matches overleaf 44–52. I found no need to change the paper conclusion. The following is suggested wording for the interfaces and the compressed steps in paper/sections/04-currents.tex.

* **GE-L4.1, 163–174.** Replace the draft premise “Invariant g ν” with “ν is finite” and include “ν is invariant under reversal and every time of the limit flow” in the conclusion. For the graph formulation, quantify “for all choices of pushes αⱼ of μⱼ and β of ν, αⱼ converges vaguely to β” separately from “for all choices of Liouville currents Cⱼ and K, Cⱼ converges vaguely to K”. Move push premises inside the respective clauses. Existence follows separately from GE-S4-radon once invariance is known. Draft Weak uses totalized integrals, so keep finiteness explicit or bundle FiniteMeasure. The draft at 283 already assumes the main use of GE-S2-weak.
* **GE-S4-radon and GE-S4-test, 114–117, 175–188.** Add a shared geometric child of GE-S4-track consumed by both. “For every compact Q ⊂ E there are 0 < r₀ < r₁ < r₂ < 1 and δ,B > 0, uniform over k ∈ {g} ∪ range u. Every k-line with ends in Q meets the closed disk of radius r₀ at some t₀ and stays in the closed disk of radius r₁ for |t−t₀| ≤ δ. Every k-line starting in the closed disk of radius r₂ visits that disk only at |t| ≤ B.” GE-S4-radon uses the constant sequence. Its draft conclusion at 184 exports only existence and Current, so cannot supply this estimate. Keep this child independent of disintegration to avoid a cycle. Current spells out local finiteness and invariance. If explicit Radon regularity is needed, supply the topological regularity bridge for Endpoints.
* **GE-S4-test, 179–199.** “Choose Q compact with tsupport ψ ⊆ interior Q. Choose χ supported in the radius r₂ disk and identically one on the radius r₁ disk. For every k-line c the whole-line integrand χ ∘ c is integrable, and if its ends belong to Q then Tₖ(c) ≥ 2δ.” Retain the two TestFormula clauses and common K. Draft 330–333 omits the plateau and lower bound. Use a named witness shared with the geometric child or retain the estimate as a separate provider. The formula alone gives neither integrability nor normalization because Lean totalizes division and integration.
* **GE-S4-local, 200–204.** Keep localLifts and add a companion consumed by GE-L4.1. “Under the same lift, finiteness and Weak hypotheses, for compact K ⊆ disk × S_gM the masses vⱼ(K) are uniformly bounded and w(K) is finite. For continuous Fⱼ,f with topological supports contained in K and Fⱼ → f uniformly on K, ∫ Fⱼ dvⱼ → ∫ f dw.” Include a transport child “Lift P k ρ up implies Lift P g (ρ.map (radial k g)) (up.map ((x,z) ↦ (x,radial k g z)))”. The ambient ℂ includes the boundary. Dropping the disk condition would allow infinitely many sheets on one ambient compact set.

## Ordered route and obstacles

1. Use GE-S2-weak with r = g on the transported finite measures. FiniteMeasure.tendsto_iff_forall_integral_tendsto consumes bounded continuous tests, a subset of Weak tests. Use radial_reverse, radial_self and inverse radial maps for conjugated flow and flip. For the final application (130–134, 204) use GE-S2-liouville for both invariances, then scale by total area. Add this dependency unless a mass provider already exports Invariant. GE-S2-cont supplies continuous area measure and radial probability, hence test constants for total mass and integral_smul_measure for the scaled tests. No extra orientation factor.
2. For the shared child use the first inequality pair and two-sided Shadow in uniformTracking. Still needed are compact endpoint neighborhoods in the coefficient-pair model, a common ball meeting auxiliary hyperbolic lines with those ends, and Poincaré ball/triangle estimates in the draft's explicit formula. The Model.iso field alone is a distance equality. Check the necessary auxiliary-line geometry is actually supplied. With auxiliary hit radius D, tracking R and L, take Poincaré radii D+R, D+R+1 and D+R+2 (enlarge D if necessary), δ = 1/L and B = 2L(D+R+2). Convert to Euclidean radii for ContDiffBump centered at zero. For arbitrary origins shift to a visit if one exists. No uniqueness of a line from its ends is required.
3. Use the compact parameter space ℕ with one limit point at infinity, mapping n to u n and infinity to g. This avoids a first-countability requirement on all smooth metrics. On the closed incidence set over a compact subdisk impose p(x) = baseProjection g z. Use GE-S2-cont flow continuity and radial_base. For joint lifted evaluation use IsCoveringMap.liftHomotopy on the base flow at time s t with s in I and t a free real parameter, starting at x, then evaluate at s = 1. Check path uniqueness against arbitrary Line witnesses. Curry and restrict to compact time intervals for endpoints. At infinity allow subsequences and repeated limit indices, applying endpoints to the resulting convergent metric sequence. Pass to unordered pair coefficients. Record GE-S2-cont as a direct test input if used here.
4. Truncate T to [−B,B] on the radius r₂ incidence set and use continuous_parametric_integral_of_continuous there. For continuous extension, extend ψ(ends)/max(T,2δ) jointly by Tietze on this closed incidence set, then multiply by χ on the ambient product. This gives the intended quotient on genuine lines including zeros, with K the radius r₂ disk times the compact reference sphere. Check normality of the ambient product or realize it as a metrizable space. Curry on K and use the compact convergence API, then use vanishing outside K. Separate arbitrary Tietze extensions for each n would give no uniform control.
5. For 189–195 extract the product lift from Push via Transverse. A separate lift uniqueness or compact-test equality lemma is needed for the arbitrary up in TestFormula. Establish measurability of joint evaluation on the transverse law before integral_map and integral_prod. PathSpace is a raw function type, so variable-time evaluation is not automatically measurable. Approximate time by countably valued times on the a.e. continuous paths, or work through a measurable continuous-path representative. Establish integrability first from compact sheet bounds and local finiteness. Use translation invariance of dt for shifted T. The compact-test comparison of lifts can reuse the chart reduction below without using the cutoff.
6. For 202–203 take finitely many open injective sheets covering the compact projection of K, using P.cover on the disk subtype and openness of disk in ℂ. Each cylinder has mass at most the downstairs total by Lift at 116–119 evaluated on univ. Weak tested on 1 bounds those totals uniformly. Use PartitionOfUnity on the compact projection in ℂ subordinate to those sheets. For each weighted test descend via the inverse sheet at the footpoint, extending by zero off the open image. Its possible nonzero base points lie in the image of the compact intersection of the projection with the partition member's topological support, inside that open image. This supplies continuity across the edge. Use the a.e. incidence clause and integral_map for the sheet identity, then finite sums and Weak. Compare varying and fixed tests on the finite restrictions to K with norm_integral_le_of_norm_le_const. No global finiteness upstairs.
7. For the transport child, restrict_map, map_map and radial_base preserve the sheet identity and incidence. For each given Push extract its own lift, rewrite TestFormula's second clause via integral_map under this transport, then apply the varying-test companion. Repeat for mass. This yields the tests required by Vague at 54–56.

**Remaining gate.** GE-D4-push and GE-D4-L are unfrozen v1 statement inputs. The geometric estimates, chart comparison, transport and varying-test bridge above need real providers or explicit placement in checked sketches. Standing next obligation is the Lemma 4.1 cutoff and lifted weak convergence after input freeze and fresh gated assignment. Conditional dependencies in the brief remain unresolved.

## Signature register

Literal declaration excerpts with proof bodies removed. File line numbers refer to the hashed local inputs. Section variables and instances remain as in each file. Draft namespace GrassmannianYangyang.Drafts.Currents, frozen namespace GrassmannianYangyang, strict radial namespace GrassmannianEquidistribution.SmoothMetric. Mathlib paths start below the pinned Mathlib directory.

### formalization_Yangyang/GrassmannianYangyang/Drafts/Currents.lean

L77–81

    variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
      [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
      [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    local notation "G" => SmoothMetric B M

L97–102

    variable {A : Action Γ} {h : SmoothMetric B M} (P : Model (B := B) (M := M) A h)
    def Line (g : G) (c : ℝ → ℂ) :=
      Continuous c ∧ range c ⊆ disk ∧ ∃ z : UnitSphere g,
        ∀ t, (Model.p (B := B) P) (c t) = baseProjection g (geodesicFlow g t z)
    def Ends (c : ℝ → ℂ) (a b : ℂ) := Tendsto c atBot (𝓝 a) ∧ Tendsto c atTop (𝓝 b)
    def HasEnds (c : ℝ → ℂ) (x : Endpoints) := ∃ a b, Ends c a b ∧ pair a b = x.val

L105–109

    def mass (g : G) : Measure (UnitSphere g) :=
      (area g : Measure M) univ • (liouville g : Measure (UnitSphere g))
    
    def Invariant (g : G) (ν : Measure (UnitSphere g)) :=
      IsFiniteMeasure ν ∧ ν.map (reversal g) = ν ∧ ∀ t, ν.map (geodesicFlow g t) = ν

L113–130

    abbrev PathSpace := ℝ → ℂ
    def Center (c : PathSpace) :=
      ∀ t : ℝ, ‖c 0‖ ≤ ‖c t‖ ∧ (‖c 0‖ = ‖c t‖ → 0 ≤ t)
    def Lift (g : G) (ν : Measure (UnitSphere g)) (up : Measure (ℂ × UnitSphere g)) :=
      (∀ᵐ z ∂up, z.1 ∈ disk ∧ (Model.p (B := B) P) z.1 = baseProjection g z.2) ∧
        ∀ W ⊆ disk, IsOpen W → InjOn (Model.p (B := B) P) W →
          (up.restrict (W ×ˢ univ)).map Prod.snd = ν.restrict (baseProjection g ⁻¹' ((Model.p (B := B) P) '' W))
    def Transverse (g : G) (ν : Measure (UnitSphere g)) (τ : Measure PathSpace) :=
      SigmaFinite τ ∧ (∀ᵐ c ∂τ, Line P g c ∧ Center c) ∧
      ∃ z : PathSpace → UnitSphere g, Measurable z ∧
        (∀ᵐ c ∂τ, ∀ t, (Model.p (B := B) P) (c t) = baseProjection g (geodesicFlow g t (z c))) ∧
        Lift P g ν ((τ.prod (volume : Measure ℝ)).map
          (fun q ↦ (q.1 q.2, geodesicFlow g q.2 (z q.1))))
    
    /-- GE-D4-push. Graph of the pushforward, before proving existence and uniqueness. -/
    def Push (g : G) (ν : Measure (UnitSphere g)) (α : Law) :=
      ∃ (τ : Measure PathSpace) (e : PathSpace → Endpoints), Transverse P g ν τ ∧
        Measurable e ∧ (∀ᵐ c ∂τ, HasEnds c (e c)) ∧ τ.map e = α

L182–184

    theorem radonPush
        (hg : NoConjugatePoints g) (ν : Measure (UnitSphere g)) (hi : Invariant g ν) :
        (∃ α, Push P g ν α) ∧ ∀ α, Push P g ν α → Current A α

L249–256

    variable (u : ℕ → SmoothMetric B M)
    /-- GE-S4-track. Common parameters for lines and both rays. -/
    theorem uniformTracking
        (hg : NoConjugatePoints g) (hu : ∀ n, NoConjugatePoints (u n)) (ht : Tendsto u atTop (𝓝 g)) :
        ∃ L ≥ (1 : ℝ), ∃ R ≥ (0 : ℝ), ∀ k ∈ insert g (range u), ∀ c, Line P k c →
          (∀ s t, |s-t| / L ≤ Poincare (c s) (c t) ∧ Poincare (c s) (c t) ≤ L*|s-t|) ∧
          ∃ d x, Line P h d ∧ HasEnds c x ∧ HasEnds d x ∧ Shadow c d R univ ∧
            Shadow c d R (Ici 0) ∧ Shadow c d R (Iic 0)

L259–264

    theorem endpoints
        (hg : NoConjugatePoints g) (hu : ∀ n, NoConjugatePoints (u n)) (ht : Tendsto u atTop (𝓝 g))
        (c : ℕ → PathSpace) (d : PathSpace) (hc : ∀ n, Line P (u n) (c n)) (hd : Line P g d)
        (hv : ∀ R : ℝ, TendstoUniformlyOn c d atTop (Icc (-R) R))
        (a b : ℕ → ℂ) (x y : ℂ) (hn : ∀ n, Ends (c n) (a n) (b n)) (he : Ends d x y) :
        Tendsto a atTop (𝓝 x) ∧ Tendsto b atTop (𝓝 y)

L266–267

    def Weak {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] (μ : ℕ → Measure Y) (ν : Measure Y) :=
      ∀ f : Y → ℝ, Continuous f → Tendsto (fun n ↦ ∫ z, f z ∂μ n) atTop (𝓝 (∫ z, f z ∂ν))

L270–277

    theorem localLifts
        (μ : ℕ → Measure (UnitSphere g)) (ν : Measure (UnitSphere g))
        (hf : ∀ n, IsFiniteMeasure (μ n)) (hf' : IsFiniteMeasure ν) (hw : Weak μ ν)
        (v : ℕ → Measure (ℂ × UnitSphere g)) (w : Measure (ℂ × UnitSphere g))
        (hv : ∀ n, Lift P g (μ n) (v n)) (hw' : Lift P g ν w)
        (f : ℂ × UnitSphere g → ℝ) (hc : Continuous f) (hs : HasCompactSupport f)
        (hk : tsupport f ⊆ disk ×ˢ univ) :
        Tendsto (fun n ↦ ∫ z, f z ∂v n) atTop (𝓝 (∫ z, f z ∂w))

L280–287

    theorem currentContinuity
        (hg : NoConjugatePoints g) (hu : ∀ n, NoConjugatePoints (u n)) (ht : Tendsto u atTop (𝓝 g))
        (μ : ∀ n, Measure (UnitSphere (u n))) (ν : Measure (UnitSphere g))
        (hm : ∀ n, Invariant (u n) (μ n)) (hn : Invariant g ν)
        (hw : Weak (fun n ↦ (μ n).map (radial (u n) g)) ν)
        (α C : ℕ → Law) (β K : Law) (ha : ∀ n, Push P (u n) (μ n) (α n))
        (hb : Push P g ν β) (hc : ∀ n, LiouvilleCurrent P (u n) (C n)) (hk : LiouvilleCurrent P g K) :
        Vague α β ∧ Vague C K

L317–323

    def TestFormula (g k : G) (ψ : Endpoints → ℝ) (χ : ℂ → ℝ)
        (F : ℂ × UnitSphere g → ℝ) :=
      (∀ c z, Continuous c → range c ⊆ disk →
        (∀ t, (Model.p (B := B) P) (c t) = baseProjection k (geodesicFlow k t z)) →
        ∀ x, HasEnds c x → F (c 0,radial k g z) = χ (c 0)*ψ x / (∫ t, χ (c t))) ∧
      (∀ ν up α, Invariant k ν → Lift P k ν up → Push P k ν α →
        (∫ x, ψ x ∂α) = ∫ z, F (z.1,radial k g z.2) ∂up)

L326–333

    theorem compactFormula
        (hg : NoConjugatePoints g) (hu : ∀ n, NoConjugatePoints (u n)) (ht : Tendsto u atTop (𝓝 g))
        (ψ : Endpoints → ℝ) (hc : Continuous ψ) (hs : HasCompactSupport ψ) :
        ∃ (χ : ℂ → ℝ) (F : ℕ → ℂ × UnitSphere g → ℝ) (f : ℂ × UnitSphere g → ℝ)
          (K : Set (ℂ × UnitSphere g)), ContDiff ℝ ∞ χ ∧ HasCompactSupport χ ∧ tsupport χ ⊆ disk ∧
          (∀ x, 0 ≤ χ x) ∧ IsCompact K ∧ K ⊆ disk ×ˢ univ ∧
          (∀ n, Continuous (F n) ∧ tsupport (F n) ⊆ K ∧ TestFormula P g (u n) ψ χ (F n)) ∧
          Continuous f ∧ tsupport f ⊆ K ∧ TestFormula P g g ψ χ f ∧ TendstoUniformly F f atTop

### formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean

L26–41

    theorem weakLimitsInvariant
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
        (r g : SmoothMetric B M)
        {a : ℕ → SmoothMetric B M} (ha : Tendsto a atTop (𝓝 g))
        {μ : ℕ → FiniteMeasure (UnitSphere r)} {ν : FiniteMeasure (UnitSphere r)}
        (hμ : Tendsto μ atTop (𝓝 ν)) :
        Tendsto (fun j : ℕ ↦ (μ j).map (baseProjection r)) atTop (𝓝 (ν.map (baseProjection r))) ∧
        ((∀ (t : ℝ) (j : ℕ),
            (μ j).map ((radial (a j) r).conjFlow (geodesicFlow (a j)) t) = μ j) →
          ∀ (t : ℝ), ν.map ((radial g r).conjFlow (geodesicFlow g) t) = ν) ∧
        ((∀ (j : ℕ), (μ j).map (reversal r) = μ j) →
          ν.map (reversal r) = ν)

### formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean

L26–40

    theorem weakContinuityMeasures
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
        (r : SmoothMetric B M) :
        Continuous (fun g : SmoothMetric B M ↦ area g) ∧
        Continuous (fun g : SmoothMetric B M ↦ areaProbability g) ∧
        Continuous (fun g : SmoothMetric B M ↦ (liouville g).map (radial g r)) ∧
        Continuous (fun p : SmoothMetric B M × ℝ × UnitSphere r ↦
          radial p.1 r (geodesicFlow p.1 p.2.1 (radial r p.1 p.2.2))) ∧
        Continuous (fun p : SmoothMetric B M × TangentBundle 𝓘(ℝ, B) M ↦
          (⟨p.2, GrassmannianEquidistribution.metricSpray p.1 p.2⟩ :
            TangentBundle (𝓘(ℝ, B)).tangent (TangentBundle 𝓘(ℝ, B) M)))

### formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean

L21–29

    theorem liouvilleMemAdmissible
        {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
        [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
        {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
        [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
        [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
        [ConnectedSpace M]
        (g : SmoothMetric B M) :
        liouville g ∈ admissible g

### formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean

L102–102

    theorem radial_base (z : g.Sphere) : h.base (g.radial h z) = g.base z

L104–104

    theorem radial_reverse (z : g.Sphere) : g.radial h (g.reverse z) = h.reverse (g.radial h z)

L111–111

    theorem radial_self (z : g.Sphere) : g.radial g z = z

### Topology/Covering/Basic.lean

L342–342

    protected theorem isLocalHomeomorph : IsLocalHomeomorph f

### Topology/Homotopy/Lifting.lean

L310–310

    variable (H : C(I × A, X)) (f : C(A, E)) (H_0 : ∀ a, H (0, a) = p (f a))

L316–316

    @[simps] def liftHomotopy : C(I × A, E)

L324–324

    lemma liftHomotopy_lifts : p ∘ cov.liftHomotopy H f H_0 = H

L327–327

    lemma liftHomotopy_zero (a : A) : cov.liftHomotopy H f H_0 (0, a) = f a

### Analysis/Calculus/BumpFunction/Basic.lean

L137–137

    theorem one_of_mem_closedBall (hx : x ∈ closedBall c f.rIn) : f x = 1

L142–142

    theorem nonneg : 0 ≤ f x

L157–157

    theorem tsupport_eq : tsupport f = closedBall c f.rOut

L166–166

    protected theorem hasCompactSupport [FiniteDimensional ℝ E] : HasCompactSupport f

L203–203

    protected theorem contDiff : ContDiff ℝ n f

### Topology/TietzeExtension.lean

L468–470

    theorem exists_extension_forall_mem_of_isClosedEmbedding (f : C(X, ℝ)) {t : Set ℝ} {e : X → Y}
        [hs : OrdConnected t] (hf : ∀ x, f x ∈ t) (hne : t.Nonempty) (he : IsClosedEmbedding e) :
        ∃ g : C(Y, ℝ), (∀ y, g y ∈ t) ∧ g ∘ e = f

### Topology/CompactOpen.lean

L483–483

    def curry (f : C(X × Y, Z)) : C(X, C(Y, Z))

### Topology/UniformSpace/CompactConvergence.lean

L104–106

    theorem tendsto_iff_forall_isCompact_tendstoUniformlyOn
        {ι : Type u₃} {p : Filter ι} {F : ι → C(α, β)} {f} :
        Tendsto F p (𝓝 f) ↔ ∀ K, IsCompact K → TendstoUniformlyOn (fun i a => F i a) f p K

L336–337

    theorem tendsto_iff_tendstoUniformly :
        Tendsto F p (𝓝 f) ↔ TendstoUniformly (fun i a => F i a) f p

### Topology/PartitionOfUnity.lean

L626–628

    theorem exists_isSubordinate [NormalSpace X] [ParacompactSpace X] (hs : IsClosed s) (U : ι → Set X)
        (ho : ∀ i, IsOpen (U i)) (hU : s ⊆ ⋃ i, U i) :
        ∃ f : PartitionOfUnity ι X s, f.IsSubordinate U

L160–160

    theorem sum_eq_one {x : X} (hx : x ∈ s) : ∑ᶠ i, f i x = 1

### MeasureTheory/Measure/FiniteMeasure.lean

L725–729

    theorem tendsto_iff_forall_integral_tendsto {γ : Type*} {F : Filter γ} {μs : γ → FiniteMeasure Ω}
        {μ : FiniteMeasure Ω} :
        Tendsto μs F (𝓝 μ) ↔
          ∀ f : Ω →ᵇ ℝ,
            Tendsto (fun i ↦ ∫ x, f x ∂(μs i : Measure Ω)) F (𝓝 (∫ x, f x ∂(μ : Measure Ω)))

### MeasureTheory/Measure/Map.lean

L209–210

    theorem map_map {g : β → γ} {f : α → β} (hg : Measurable g) (hf : Measurable f) :
        (μ.map f).map g = μ.map (g ∘ f)

### MeasureTheory/Measure/Restrict.lean

L332–333

    theorem restrict_map {f : α → β} (hf : Measurable f) {s : Set β} (hs : MeasurableSet s) :
        (μ.map f).restrict s = (μ.restrict <| f ⁻¹' s).map f

### MeasureTheory/Integral/Bochner/Set.lean

L1129–1133

    theorem continuous_parametric_integral_of_continuous
        [FirstCountableTopology X] [LocallyCompactSpace X]
        [SecondCountableTopologyEither Y E] [IsLocallyFiniteMeasure μ]
        {f : X → Y → E} (hf : Continuous f.uncurry) {s : Set Y} (hs : IsCompact s) :
        Continuous (∫ y in s, f · y ∂μ)

### MeasureTheory/Integral/Bochner/Basic.lean

L1015–1016

    theorem norm_integral_le_of_norm_le_const [IsFiniteMeasure μ] {f : α → G} {C : ℝ}
        (h : ∀ᵐ x ∂μ, ‖f x‖ ≤ C) : ‖∫ x, f x ∂μ‖ ≤ C * μ.real univ

L1063–1064

    theorem integral_smul_measure (f : α → G) (c : ℝ≥0∞) :
        ∫ x, f x ∂c • μ = c.toReal • ∫ x, f x ∂μ

L1092–1094

    theorem integral_map {β} [MeasurableSpace β] {φ : α → β} (hφ : AEMeasurable φ μ) {f : β → G}
        (hfm : AEStronglyMeasurable f (Measure.map φ μ)) :
        ∫ y, f y ∂Measure.map φ μ = ∫ x, f (φ x) ∂μ

### MeasureTheory/Integral/Prod.lean

L441–442

    theorem integral_prod (f : α × β → E) (hf : Integrable f (μ.prod ν)) :
        ∫ z, f z ∂μ.prod ν = ∫ x, ∫ y, f (x, y) ∂ν ∂μ

## SHA-256 inputs

    b8e4e6bb6f5bb943e4caaede9487cd9f4943eb494b37b8c12c3f5293b3196289  formalization.json
    dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
    fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
    d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
    c8241b349580556f01a586e8c637644201b9b8906ad9deb8af997efd96f7db05  overleaf/sections/04-currents.tex
    96a4bb1b4b481ad708c89c55edf2bbb9d9bd262ef021c940decab1c553ad2815  blueprint/nodes/GE-L4.1.md
    b87ec2501a2975e0ec46239801c94c4c6ea2d6c2d07ff593901ce8711207a37d  blueprint/nodes/GE-S4-test.md
    f8f885a676547cdb9edf3ef56d368e476a6c23b3d6a39106101fc13617df8391  blueprint/nodes/GE-S4-local.md
    e1eab08962259037abc7b85e2911c2b8cf9bf4b3b674be74a598c373b1ced055  blueprint/nodes/GE-S4-radon.md
    2f12858e40cf3b5e0f6cc2330ea0be575cd93c70e9ed700b8322b9163f3b5178  blueprint/nodes/GE-D1-region.md
    7fa2fd5189cda2b3e50041c70f29c78e3a2e4fcd931f7078b3d6c5dbc9b597b4  blueprint/nodes/GE-D2-radial.md
    06588310538a55544bf2f64b9f54a5bc67b3379ab0ceb8f74045b0ad3bcb2b03  blueprint/nodes/GE-D4-L.md
    f8847cc165da30e6a863f47c8159dad47683638514dd7a53ff76abb2dba9b29d  blueprint/nodes/GE-D4-push.md
    713a211cb179764bc8ea63bad367b2c6c8a54aae9925c9d55b44378c2bff09d4  blueprint/nodes/GE-S2-cont.md
    380daecddba6fceb7d1fa244f738eda6784e700f28ac266ba863ab26f360d64b  blueprint/nodes/GE-S2-weak.md
    18a236dd440b8e1a5945c1ea1a53b747fc8cf8fe79a4bd92cdf8f339ec5d9155  blueprint/nodes/GE-D4-mass.md
    f9b177bb45bcc100540685f2e28f377fbab098fba19b4b9bee44627bb14781e8  formalization_Yangyang/GrassmannianYangyang/Drafts/Currents.lean
    95d7b4d3387ec6df2492790423d2d7db2ff71f363b2532cede1a34a7da8459ff  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean
    0a209f9aec31d2f9f24d2879e8a14f4f3287a9cbb1778e8bc9e8c54ca15d81d6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean
    1fd7af2ab40dbed6f8c47101a2f29c016a0f51954264f8eaced6818060932a5c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean
    7d9194023469b48ea1b4d7467b3e1c39570b7e0efa1a4a732372033c97522560  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean
    fb7a05035ab2324844e319aacfecc2c4f90a09ca258003ae8ba84cef8052fe25  formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/Covering/Basic.lean
    382635a862a60e4381cebbf09b487283bebf33ec3e1ab8011e925ce1923a1f30  formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/Homotopy/Lifting.lean
    20d1f41575af11e5f54689b282705d67a798121fa823f1c450f50b2c5d42d82d  formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Calculus/BumpFunction/Basic.lean
    3e11ad3620844b5d232870ff19c855f0c6247297e7834d5c8ce2745af2bb2bb3  formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/TietzeExtension.lean
    e491692405eade84d532bd78c1a3cb1573ad54624de1892bd94521bd4a58953c  formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/CompactOpen.lean
    5ccc11f8d14763714c5cc3a38922e7c1a8e914868a5fc2bbdf691b4939445d8c  formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/UniformSpace/CompactConvergence.lean
    1bbda3546a90139ce85a3e255a3eff58a017fffb7cd132b3f99d103bf50f03ab  formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/PartitionOfUnity.lean
    1805fa9d294cf02c73a845198c5be4f925a93c6512fd269772c7426d001ac9e8  formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/FiniteMeasure.lean
    1058b3036507e50188a22c5be4fc27080165e49a917df7098097a3c1bfb3ba69  formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Map.lean
    5117d9b7d74ec0a0ac371924df6437685b983a2925408c7149ed572cdd4a8eb1  formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Restrict.lean
    88ae3fe12b6785cb8e23bf4b0ad3db5bfafb6b55068da5d3036077acd0a0d294  formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Integral/Bochner/Set.lean
    7571bb85d7b02c823b2f6bcb5ec8f192dd647a2d404ebfff848829f29b58ac8b  formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Integral/Bochner/Basic.lean
    0c8bad0999f44d2dc61fc8bbb12de6bb5e37bb04a6ff1d00f5307578d784248a  formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Integral/Prod.lean
