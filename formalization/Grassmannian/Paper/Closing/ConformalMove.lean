module

public import Grassmannian.Geometry.Riemannian.Conformal
public import Grassmannian.Paper.Preliminaries.Persistence
import Mathlib.Analysis.Calculus.ImplicitFunction.ProdDomain

/-! Periodic rays in the unit sphere of a fixed reference metric. -/

@[expose] public noncomputable section

open Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "Tests" => C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯

/-- The two conformal parameters in the ray move, as a map into the relative
smooth topology of the class. -/
def conformalBumpFamily (h : SmoothMetric B M) (u v : Tests) (p : ℝ × ℝ) :
    h.conformalClass :=
  ⟨h.conformal (p.1 • u + p.2 • v), ⟨p.1 • u + p.2 • v, rfl⟩⟩

omit [CompactSpace M] [T2Space M] in
theorem continuous_conformalBumpFamily (h : SmoothMetric B M) (u v : Tests) :
    Continuous (conformalBumpFamily h u v) := by
  apply Continuous.subtype_mk
  apply h.continuous_conformal
  change ContMDiff (𝓘(ℝ, ℝ × ℝ).prod 𝓘(ℝ, B)) 𝓘(ℝ) ∞
    (fun q : (ℝ × ℝ) × M ↦ q.1.1 * u q.2 + q.1.2 * v q.2)
  have h₁ : ContMDiff 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ) ∞ (Prod.fst : ℝ × ℝ → ℝ) :=
    contDiff_fst.contMDiff
  have h₂ : ContMDiff 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ) ∞ (Prod.snd : ℝ × ℝ → ℝ) :=
    contDiff_snd.contMDiff
  exact ((h₁.comp contMDiff_fst).mul (u.contMDiff.comp contMDiff_snd)).add
    ((h₂.comp contMDiff_fst).mul (v.contMDiff.comp contMDiff_snd))

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem conformalBumpFamily_zero (h : SmoothMetric B M) (u v : Tests) :
    conformalBumpFamily h u v 0 = ⟨h, h.mem_conformalClass_self⟩ := by
  apply Subtype.ext
  simp [conformalBumpFamily]

/-- Positive rays of periodic trajectories of `h`, represented by vectors of unit
length for `r`. -/
def periodicRays (r h : SmoothMetric B M) : Set r.Sphere :=
  {d | ∃ T : ℝ, 0 < T ∧ h.flow T (r.radial h d) = r.radial h d}

variable (B M) in
/-- The local conclusion of the conformal move lemma, expressed in the sphere of
the metric at the center of the perturbation. -/
def ConformalRayNeighborhood : Prop :=
  ∀ (h : SmoothMetric B M) (d : h.Sphere), d ∈ periodicRays h h →
    ∀ W : Set h.conformalClass, W ∈ 𝓝 ⟨h, h.mem_conformalClass_self⟩ →
      {e : h.Sphere | ∃ k ∈ W, e ∈ periodicRays h k.val} ∈ 𝓝 d

/-- Changing the reference metric preserves periodic rays. -/
theorem radial_mem_periodicRays_iff (r h g : SmoothMetric B M) (d : r.Sphere) :
    r.radial h d ∈ periodicRays h g ↔ d ∈ periodicRays r g := by
  simp only [periodicRays, mem_ofPred_eq, Surfaces.Alternative.radial_comp]

/-- The neighborhood form of the conformal move lemma makes the union of periodic
rays open over any relatively open set of conformal metrics. -/
theorem isOpen_union_periodicRays (hmove : ConformalRayNeighborhood B M)
    (r : SmoothMetric B M) (W : Set r.conformalClass) (hW : IsOpen W) :
    IsOpen {d : r.Sphere | ∃ k ∈ W, d ∈ periodicRays r k.val} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro d ⟨h, hh, hd⟩
  let e : h.val.conformalClass ≃ₜ r.conformalClass :=
    Homeomorph.setCongr (r.conformalClass_eq h.property)
  have he : e ⟨h.val, h.val.mem_conformalClass_self⟩ = h := Subtype.ext rfl
  have hWe : e ⁻¹' W ∈ 𝓝 (⟨h.val, h.val.mem_conformalClass_self⟩ : h.val.conformalClass) :=
    (hW.preimage e.continuous).mem_nhds (by simpa only [mem_preimage, he] using hh)
  have hne := hmove h.val (r.radial h.val d)
    ((radial_mem_periodicRays_iff r h.val h.val d).mpr hd) _ hWe
  apply mem_of_superset ((r.radial h.val).continuous.continuousAt.preimage_mem_nhds hne)
  rintro y ⟨k, hk, hy⟩
  exact ⟨e k, hk, (radial_mem_periodicRays_iff r h.val k.val y).mp hy⟩

/-- The local implicit-function argument for Lemma 6.2. In a chart centered at
the periodic ray, the equation is the difference of the returning and initial
ray. The derivative in the metric and period parameters is required to be
invertible. -/
theorem conformal_move_of_endpoint_submersion
    {E P : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup P] [NormedSpace ℝ P] [CompleteSpace P]
    (h : SmoothMetric B M) (d : h.Sphere) (e : OpenPartialHomeomorph h.Sphere E)
    (he : d ∈ e.source) (p : P) (k : P → h.conformalClass) (τ : P → ℝ)
    (hk : Tendsto k (𝓝 p) (𝓝 ⟨h, h.mem_conformalClass_self⟩))
    (ht : ∀ᶠ q in 𝓝 p, 0 < τ q)
    (D : E × P → E) (D' : E × P →L[ℝ] E)
    (hD : HasStrictFDerivAt D D' (e d, p)) (h0 : D (e d, p) = 0)
    (hrank : (D' ∘L ContinuousLinearMap.inr ℝ E P).IsInvertible)
    (hreturn : ∀ᶠ q : E × P in 𝓝 (e d, p), D q = 0 →
      (k q.2).val.flow (τ q.2) (h.radial (k q.2).val (e.symm q.1)) =
        h.radial (k q.2).val (e.symm q.1))
    (W : Set h.conformalClass) (hW : W ∈ 𝓝 ⟨h, h.mem_conformalClass_self⟩) :
    {z : h.Sphere | ∃ j ∈ W, z ∈ periodicRays h j.val} ∈ 𝓝 d := by
  obtain ⟨s, hs, hsolve⟩ : ∃ s : E → P, Tendsto s (𝓝 (e d)) (𝓝 p) ∧
      ∀ᶠ y in 𝓝 (e d), D (y, s y) = 0 :=
    ⟨_, hD.tendsto_implicitFunctionOfProdDomain hrank,
      (hD.eventually_apply_implicitFunctionOfProdDomain hrank).mono fun _ hy ↦ hy.trans h0⟩
  have hpair := tendsto_id.prodMk_nhds hs
  have hnear : ∀ᶠ y in 𝓝 (e d), k (s y) ∈ W ∧ e.symm y ∈ periodicRays h (k (s y)).val := by
    filter_upwards [(hk.comp hs).eventually hW, hs.eventually ht, hsolve, hpair.eventually hreturn]
      with y hy ht' hzero hf
    exact ⟨hy, τ (s y), ht', hf hzero⟩
  have hcont : Tendsto e (𝓝 d) (𝓝 (e d)) :=
    (e.continuousOn.continuousAt (e.open_source.mem_nhds he)).tendsto
  filter_upwards [hcont.eventually hnear, e.open_source.mem_nhds he] with z hz hzsource
  refine ⟨k (s (e z)), hz.1, ?_⟩
  have hy := hz.2
  rwa [e.left_inv hzsource] at hy

end Grassmannian
