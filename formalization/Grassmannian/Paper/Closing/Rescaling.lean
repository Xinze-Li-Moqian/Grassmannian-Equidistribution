module

public import Grassmannian.Geometry.UnitTangentBundle.Radial
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Rescale
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Rescale
import TauCeti.Topology.VectorBundle.Smul

/-!
# Constant rescaling in `cor:smooth-closing`

Before the local correction, normalize the varying metric on the prescribed
vector. The resulting map is continuous in every chart derivative. It need
not preserve genericity. It does preserve density of periodic directions.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open ContMDiffRiemannianMetric

omit [FiniteDimensional ℝ B] in
theorem exists_normalization (g : SmoothMetric B M) (z : g.Sphere) :
    ∃ F : SmoothMetric B M → SmoothMetric B M, Continuous F ∧ F g = g ∧
      ∀ h, (F h).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ c : ℝ, ∃ hc : 0 < c, F h = h.rescale (fun _ ↦ c) contMDiff_const (fun _ ↦ hc) := by
  let c := fun h : SmoothMetric B M ↦ (h.inner z.val.proj z.val.snd z.val.snd)⁻¹
  have hp (h : SmoothMetric B M) := h.pos _ _ (g.unit_ne_zero z)
  have hc (h) : 0 < c h := inv_pos.mpr (hp h)
  have hcc : Continuous c :=
    (continuous_inner_apply (I := IB) ⊤ z.val.proj z.val.snd z.val.snd).inv₀ (fun h ↦ (hp h).ne')
  let F : SmoothMetric B M → SmoothMetric B M := fun h ↦
    h.rescale (fun _ ↦ c h) contMDiff_const (fun _ ↦ hc h)
  refine ⟨F, continuous_rescale_const_chartCk ⊤ (g := id) hc continuous_id hcc, ?_, ?_⟩
  · apply ContMDiffRiemannianMetric.ext
    intro x v w
    simp only [F, rescale_inner, c, g.unit_inner z, inv_one, one_mul]
  · intro h
    exact ⟨(h.rescale_inner _ _ _ _ _ _).trans (inv_mul_cancel₀ (hp h).ne'), c h, hc h, rfl⟩

variable [CompactSpace M] [T2Space M]

/-- A constant rescaling preserves a periodic ray and scales its period
by the positive square root of the metric factor. -/
theorem periodic_radial_rescale (h : SmoothMetric B M) (w : h.Sphere)
    {c T : ℝ} (hc : 0 < c) (hret : h.flow T w = w) :
    let k : SmoothMetric B M := h.rescale (fun _ ↦ c) contMDiff_const (fun _ ↦ hc)
    k.flow (Real.sqrt c * T) (h.radial k w) = h.radial k w := by
  let k : SmoothMetric B M := h.rescale (fun _ ↦ c) contMDiff_const (fun _ ↦ hc)
  let a := Real.sqrt c
  have ha : 0 < a := Real.sqrt_pos.mpr hc
  have hv : (h.radial k w).val =
      TotalSpace.mk' B w.val.proj (a⁻¹ • w.val.snd) := by
    change k.normalizeVector w.val = _
    simp [k, a, normalizeVector, rescale_inner, h.unit_inner]
  have heq (t : ℝ) : k.geodesic (h.radial k w).val t = h.geodesic w.val (a⁻¹ * t) := by
    rw [hv]
    exact (h.maximalGeodesic_rescale_const hc w.val.proj (a⁻¹ • w.val.snd) t).trans
      (h.geodesic_smul w.val _ t)
  apply (k.periodic_iff_return _ _).mp
  intro t
  rw [heq, heq, mul_add, inv_mul_cancel_left₀ ha.ne']
  exact (h.periodic_iff_return w T).mpr hret _

theorem dense_periodic_rescale (h : SmoothMetric B M)
    (hd : Dense {w : h.Sphere | ∃ T : ℝ, 0 < T ∧ h.flow T w = w})
    {c : ℝ} (hc : 0 < c) :
    let k : SmoothMetric B M := h.rescale (fun _ ↦ c) contMDiff_const (fun _ ↦ hc)
    Dense {u : k.Sphere | ∃ T : ℝ, 0 < T ∧ k.flow T u = u} := by
  let k : SmoothMetric B M := h.rescale (fun _ ↦ c) contMDiff_const (fun _ ↦ hc)
  let a := Real.sqrt c
  have ha : 0 < a := Real.sqrt_pos.mpr hc
  have he : a ^ 2 = c := Real.sq_sqrt hc.le
  have hu (w : h.Sphere) : k.inner w.val.proj (a⁻¹ • w.val.snd) (a⁻¹ • w.val.snd) = 1 := by
    unfold k
    rw [rescale_inner, h.fiber_square_smul, h.unit_inner w, mul_one, inv_pow, he, mul_inv_cancel₀ hc.ne']
  let R : h.Sphere → k.Sphere := fun w ↦
    ⟨⟨w.val.proj, a⁻¹ • w.val.snd⟩, (k.unit_iff _).mpr (hu w)⟩
  have hr : Continuous R := by
    apply Continuous.subtype_mk
    exact (continuous_const (y := a⁻¹)).smul_totalSpace continuous_subtypeVal
  have hs : Function.Surjective R := by
    intro u
    have hw : h.inner u.val.proj (a • u.val.snd) (a • u.val.snd) = 1 := by
      have hv := k.unit_inner u
      unfold k at hv
      rw [rescale_inner] at hv
      rw [h.fiber_square_smul, he, hv]
    refine ⟨⟨⟨u.val.proj, a • u.val.snd⟩, (h.unit_iff _).mpr hw⟩, Subtype.ext ?_⟩
    change TotalSpace.mk' B u.val.proj (a⁻¹ • a • u.val.snd) = u.val
    rw [inv_smul_smul₀ ha.ne']
  apply (hs.denseRange.dense_image hr hd).mono
  rintro _ ⟨w, ⟨T, hT, hret⟩, rfl⟩
  refine ⟨a * T, mul_pos ha hT, (k.periodic_iff_return (R w) _).mp ?_⟩
  have heq (t : ℝ) : k.geodesic (R w).val t = h.geodesic w.val (a⁻¹ * t) :=
    (h.maximalGeodesic_rescale_const hc w.val.proj (a⁻¹ • w.val.snd) t).trans
      (h.geodesic_smul w.val _ t)
  intro t
  rw [heq, heq, mul_add, inv_mul_cancel_left₀ ha.ne']
  exact (h.periodic_iff_return w T).mpr hret _

end Grassmannian.SmoothMetric
