module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Length
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Conformal

/-! # Conformal changes preserving a marked trajectory in `lem:nondegenerate` -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

namespace SmoothMetric

variable (g : SmoothMetric B M)

/-- Agreement of the first jets along a geodesic preserves its full lift
and time parametrization, hence also the marked monodromy. -/
theorem conformal_same_orbit (γ : g.flow.PeriodicTrajectory) (u : Tests)
    (h0 : ∀ t, u (g.base (g.flow t γ.point)) = 0)
    (h1 : ∀ t, HasMFDerivAt IB 𝓘(ℝ) u (g.base (g.flow t γ.point)) 0) :
    ∃ β : (g.conformal u).flow.PeriodicTrajectory, β.period = γ.period ∧
      β.point.val = γ.point.val ∧
      ∀ t, ((g.conformal u).flow t β.point).val = (g.flow t γ.point).val := by
  let h := g.conformal u
  have hz : u (g.base γ.point) = 0 := by simpa using h0 0
  let z : h.Sphere := ⟨γ.point.val, (h.unit_iff _).mpr (by
    change u γ.point.val.proj = 0 at hz
    simp [h,conformal_inner,hz,g.unit_inner])⟩
  have he (t : ℝ) : (h.flow t z).val = (g.flow t γ.point).val := by
    apply metricSprayFlow_eq (g := g) (h := h) (z := γ.point.val)
    intro s
    apply metricSpray_rescale
    · change Real.exp (2 * u (g.base (g.flow s γ.point))) = 1
      simp [h0]
    · have hd : ContMDiff 𝓘(ℝ) 𝓘(ℝ) ∞ (fun x : ℝ ↦ Real.exp (2*x)) :=
        Real.contDiff_exp.comp_contMDiff (contMDiff_const.mul contMDiff_id)
      exact (((hd.mdifferentiable (by simp) _).hasMFDerivAt.comp _ (h1 s))).congr_mfderiv
        (by ext; simp; rfl)
  have hr : h.flow γ.period z = z := by
    apply Subtype.ext
    rw [he,γ.apply_period]
  exact ⟨⟨z,γ.period,γ.period_pos,hr,h.exists_flow_ne z⟩,rfl,rfl,he⟩

theorem traversal_competitor (γ : g.flow.PeriodicTrajectory) :
    IsPiecewiseContMDiffOn IB 1 (g.traversal γ) 0 1 :=
  IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one
    ((g.traversal_smooth γ).of_le (by norm_num)).contMDiffOn

variable [ConnectedSpace M] {o : M} {δ : FundamentalGroup M o} {g}

theorem period_le_of_represents (hg : g.noConjugatePoints)
    {γ β : g.flow.PeriodicTrajectory} (hγ : g.represents δ γ) (hβ : g.represents δ β) :
    γ.period ≤ β.period := by
  have h := lemma51 hg hγ (g.traversal_competitor β) hβ
  rw [g.traversal_length] at h
  exact (ENNReal.ofReal_le_ofReal_iff β.period_pos.le).mp h

theorem same_period (hg : g.noConjugatePoints)
    {γ β : g.flow.PeriodicTrajectory} (hγ : g.represents δ γ) (hβ : g.represents δ β) :
    γ.period = β.period :=
  le_antisymm (period_le_of_represents hg hγ hβ) (period_le_of_represents hg hβ hγ)

end SmoothMetric
end GrassmannianEquidistribution
