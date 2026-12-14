module

public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Local
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Isometry

@[expose] public noncomputable section

open Bundle Function MeasureTheory TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianYangyang.Provider.ParallelLaw

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "I" => 𝓘(ℝ, B)
local notation "IC" => 𝓘(ℝ, ℂ)

/-- The differential of adding a constant on the Euclidean covering plane. -/
private theorem mfderiv_add_const_complex (a z : ℂ) (u : TangentSpace IC z) :
    mfderiv IC IC (fun w ↦ w + a) z u = u := by
  have h : HasFDerivAt (fun w : ℂ ↦ w + a) (ContinuousLinearMap.id ℝ ℂ) z :=
    (hasFDerivAt_id z).add_const a
  exact congrArg (fun L : ℂ →L[ℝ] ℂ ↦ L u) h.hasMFDerivAt.mfderiv

variable (g : SmoothMetric B M)

omit [FiniteDimensional ℝ B] in
/-- Translations constant on covering fibres descend to Riemannian isometries. -/
theorem existsCoverMotion {q : ℂ → M} (hsurj : Surjective q) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
    IsLocalRiemannianIsometry IC I q →
    (∀ {x y}, q x = q y → ∀ a : ℂ, q (x + a) = q (y + a)) →
    ∃ T : ℂ → RiemannianIsometry I I M M, ∀ a z, T a (q z) = q (z + a) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  intro hq hfibre
  let F (a : ℂ) (x : M) := q (surjInv hsurj x + a)
  have hF (a z : ℂ) : F a (q z) = q (z + a) :=
    hfibre (surjInv_eq hsurj (q z)) a
  have hC (a : ℂ) : ContMDiff I I ∞ (F a) := by
    apply ((hq.isLocalDiffeomorph (by simp) (by simp)).contMDiff_comp_iff hsurj le_rfl).1
    rw [show F a ∘ q = q ∘ (fun z : ℂ ↦ z + a) from funext (hF a)]
    exact hq.contMDiff.comp (contMDiff_id.add contMDiff_const)
  let T (a : ℂ) : RiemannianIsometry I I M M :=
    { toEquiv :=
        { toFun := F a
          invFun := F (-a)
          left_inv := by
            rintro x
            obtain ⟨z, rfl⟩ := hsurj x
            calc
              F (-a) (F a (q z)) = F (-a) (q (z + a)) := congrArg (F (-a)) (hF a z)
              _ = q (z + a + -a) := hF (-a) (z + a)
              _ = q z := by simp [add_assoc]
          right_inv := by
            rintro x
            obtain ⟨z, rfl⟩ := hsurj x
            calc
              F a (F (-a) (q z)) = F a (q (z + -a)) := congrArg (F a) (hF (-a) z)
              _ = q (z + -a + a) := hF a (z + -a)
              _ = q z := by simp [add_assoc] }
      contMDiff_toFun := hC a
      contMDiff_invFun := hC (-a)
      inner_mfderiv' := by
        intro x u v
        obtain ⟨z, rfl⟩ := hsurj x
        obtain ⟨u', rfl⟩ := hq.mfderiv_surjective z u
        obtain ⟨v', rfl⟩ := hq.mfderiv_surjective z v
        have heq : F a ∘ q = q ∘ (fun z : ℂ ↦ z + a) := funext (hF a)
        have hD (w : TangentSpace IC z) :
            (mfderiv I I (F a) (q z) (mfderiv IC I q z w) : B) =
              mfderiv IC I q (z + a) w := by
          have h₁ := mfderiv_comp_apply z ((hC a).mdifferentiableAt (by simp))
            (hq.mdifferentiableAt z) w
          have hs : MDifferentiableAt IC IC (fun z ↦ z + a) z :=
            ((hasFDerivAt_id z).add_const a).hasMFDerivAt.mdifferentiableAt
          have h₂ := mfderiv_comp_apply z (hq.mdifferentiableAt (z + a)) hs w
          have hcomp : (mfderiv IC I (F a ∘ q) z w : B) =
              mfderiv IC I (q ∘ fun z ↦ z + a) z w :=
            congrArg (fun f : ℂ → M ↦ (mfderiv IC I f z w : B)) heq
          exact h₁.symm.trans (hcomp.trans (h₂.trans (congrArg
            (fun r : ℂ ↦ (mfderiv IC I q (z + a) r : B)) (mfderiv_add_const_complex a z w))))
        change g.inner (F a (q z)) (mfderiv I I (F a) (q z) _) (mfderiv I I (F a) (q z) _) =
          g.inner (q z) _ _
        rw [hD u', hD v', hF]
        exact (hq.inner_mfderiv (z + a) u' v').trans (hq.inner_mfderiv z u' v').symm }
  exact ⟨T, hF⟩

variable [CompactSpace M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]

/-- A Riemannian isometry preserves the normalized area of a closed surface. -/
theorem map_areaProbability_isometry :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
    ∀ T : RiemannianIsometry I I M M, g.areaProbability.map T = g.areaProbability := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  intro T
  let := g.continuous_metric
  have he : (g.area : Measure M).map T = g.area :=
    T.measurePreserving_riemannianVolume.map_eq
  have hm : Measurable (T : M → M) := T.toDiffeomorph.continuous.measurable
  apply ProbabilityMeasure.toMeasure_injective
  rw [ProbabilityMeasure.toMeasure_map, GrassmannianEquidistribution.SmoothMetric.areaProbability,
    FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
    Measure.map_smul _ hm.aemeasurable, he]

end GrassmannianYangyang.Provider.ParallelLaw
