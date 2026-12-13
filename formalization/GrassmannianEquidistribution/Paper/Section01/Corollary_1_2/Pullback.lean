module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Geodesic
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Pullback.Parameter
public import GrassmannianEquidistribution.Geometry.Manifold.Diffeomorph.TangentMotion
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential
import TauCeti.Geometry.Manifold.Diffeomorph.Basic

/-!
# Exact correction of a nearby periodic direction in `cor:smooth-closing`

First hold the metric fixed. A small diffeomorphism moves the prescribed
vector to a periodic vector. The pullback preserves affine time.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

variable [CompactSpace M] [T2Space M]

omit [CompactSpace M] in
theorem geodesic_pullback {N : Type*} [TopologicalSpace N] [ChartedSpace B N]
    [IsManifold 𝓘(ℝ, B) ∞ N] [T2Space N]
    (h : SmoothMetric B N) (Φ : M ≃ₘ^∞⟮IB, IB⟯ N) (z : TangentBundle IB M) (t : ℝ) :
    h.geodesic (tangentMap IB IB Φ z) t =
      Φ (geodesic ((Φ.pullbackMetricHomeomorph ⊤) h) z t) := by
  have hs : ContMDiff IB IB (∞ + 1) Φ := Φ.contMDiff.of_le (by simp)
  have hi (x) := Function.LeftInverse.injective (Φ.mfderiv_symm_apply_mfderiv_apply (by simp) x)
  rw [Diffeomorph.pullbackMetricHomeomorph_apply ⊤ Φ h hs hi]
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) :=
    ⟨(h.pullback Φ hs hi).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun y : N ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
  have H := (h.pullbackRiemannianIsometry Φ hs hi).maximalGeodesic_mfderiv z.proj z.snd t
  rw [ContMDiffRiemannianMetric.coe_pullbackRiemannianIsometry] at H
  exact H

theorem return_pullback (h : SmoothMetric B M) (Φ : M ≃ₘ^∞⟮IB, IB⟯ M)
    (z : TangentBundle IB M) (w : h.Sphere) (hw : tangentMap IB IB Φ z = w.val)
    {T : ℝ} (hr : h.flow T w = w) :
    let k : SmoothMetric B M := Φ.pullbackMetricHomeomorph ⊤ h
    ∃ u : k.Sphere, u.val = z ∧ k.flow T u = u := by
  let k : SmoothMetric B M := Φ.pullbackMetricHomeomorph ⊤ h
  have hu : k.inner z.proj z.snd z.snd = 1 := by
    rw [show k = _ from (rfl : k = Φ.pullbackMetricHomeomorph ⊤ h),
      Diffeomorph.pullbackMetricHomeomorph_apply_inner]
    have hc := h.unit_inner w
    rw [← hw] at hc
    exact hc
  let u : k.Sphere := ⟨z, (k.unit_iff z).mpr hu⟩
  refine ⟨u, rfl, (k.periodic_iff_return u T).mp ?_⟩
  have hp := (h.periodic_iff_return w T).mpr hr
  rw [← hw] at hp
  intro t
  apply Φ.injective
  exact (h.geodesic_pullback Φ z (t + T)).symm.trans
    ((hp t).trans (h.geodesic_pullback Φ z t))

theorem close_at_fixed_metric (h : SmoothMetric B M)
    (hd : Dense {w : h.Sphere | ∃ T : ℝ, 0 < T ∧ h.flow T w = w})
    (z : h.Sphere) :
    h ∈ closure {k : SmoothMetric B M | ∃ u : k.Sphere,
      u.val = z.val ∧ ∃ T : ℝ, 0 < T ∧ k.flow T u = u} := by
  obtain ⟨Φ, hs, h0, d, ht, hjet⟩ := exists_smooth_tangent_motion z.val (h.unit_ne_zero z)
  have hzero : (Φ 0).pullbackMetricHomeomorph ⊤ h = h := by
    apply ContMDiffRiemannianMetric.ext
    intro x v w
    rw [Diffeomorph.pullbackMetricHomeomorph_apply_inner, show ⇑(Φ 0) = id from funext h0,
      mfderiv_id]
    rfl
  have ht' : Tendsto (fun w : h.Sphere ↦ (Φ (d w.val)).pullbackMetricHomeomorph ⊤ h)
      (𝓝 z) (𝓝 h) :=
    ((continuous_pullback_family h Φ hs).tendsto' 0 h hzero).comp
      (ht.comp continuous_subtypeVal.continuousAt)
  rw [mem_closure_iff_nhds]
  intro U hU
  have hev : ∀ᶠ w : h.Sphere in 𝓝 z,
      (Φ (d w.val)).pullbackMetricHomeomorph ⊤ h ∈ U ∧
      tangentMap IB IB (Φ (d w.val)) z.val = w.val :=
    (ht'.eventually hU).and (continuous_subtypeVal.continuousAt.eventually hjet)
  obtain ⟨w, ⟨hU', hw⟩, T, hT, hr⟩ := mem_closure_iff_nhds.mp (hd z) _ hev
  obtain ⟨u, hu, hr'⟩ := h.return_pullback (Φ (d w.val)) z.val w hw hr
  exact ⟨_, hU', u, hu, T, hT, hr'⟩

end GrassmannianEquidistribution.SmoothMetric

