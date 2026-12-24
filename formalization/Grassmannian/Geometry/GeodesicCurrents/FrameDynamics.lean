module

public import Grassmannian.Geometry.GeodesicCurrents.FrameFlow
public import Grassmannian.Geometry.GeodesicCurrents.FrameQuotient
public import Grassmannian.Geometry.GeodesicCurrents.FramePeriodization

@[expose] public noncomputable section

open Set MeasureTheory Topology
open scoped Matrix Topology

namespace Grassmannian.Surfaces.ClosingMatrix

open Measures

variable (Γ : Subgroup Frame)

/-- Right multiplication on the left quotient of the frame group. -/
def frameRight (r : Frame) : FrameQuotient Γ → FrameQuotient Γ :=
  fun x ↦ Quotient.liftOn x (fun g ↦ frameQuotientMk Γ (g * r)) (by
    intro g h he
    obtain ⟨γ, hγ⟩ := (frameQuotientMk_eq_iff Γ g h).mp (Quotient.sound he)
    exact (frameQuotientMk_eq_iff Γ _ _).mpr ⟨γ, by rw [hγ, mul_assoc]⟩)

theorem frameRight_mk (r g : Frame) :
    frameRight Γ r (frameQuotientMk Γ g) = frameQuotientMk Γ (g * r) := rfl

theorem frameRight_one (x : FrameQuotient Γ) : frameRight Γ 1 x = x := by
  refine Quotient.inductionOn x (fun g ↦ ?_)
  change frameQuotientMk Γ (g * 1) = frameQuotientMk Γ g
  rw [mul_one]

theorem frameRight_mul (r s : Frame) (x : FrameQuotient Γ) :
    frameRight Γ r (frameRight Γ s x) = frameRight Γ (s * r) x := by
  refine Quotient.inductionOn x (fun g ↦ ?_)
  change frameQuotientMk Γ ((g * s) * r) = frameQuotientMk Γ (g * (s * r))
  rw [mul_assoc]

theorem continuous_frameQuotientMk : Continuous (frameQuotientMk Γ) :=
  continuous_quotient_mk'

theorem continuous_frameRight : Continuous (Function.uncurry (frameRight Γ)) := by
  have hq := MulAction.isOpenQuotientMap_quotientMk (Γ := Γ) (T := Frame)
  have hp : IsQuotientMap (Prod.map (id : Frame → Frame) (frameQuotientMk Γ)) :=
    ((Homeomorph.refl Frame).isOpenMap.prodMap hq.isOpenMap).isQuotientMap
      (continuous_id.prodMap hq.continuous) (Function.surjective_id.prodMap hq.surjective)
  apply hp.continuous_iff.mpr
  change Continuous (fun p : Frame × Frame ↦ frameQuotientMk Γ (p.2 * p.1))
  exact (continuous_frameQuotientMk Γ).comp (continuous_snd.mul continuous_fst)

/-- The forward geodesic flow on the oriented frame quotient. -/
def quotientFrameFlow (t : ℝ) : FrameQuotient Γ → FrameQuotient Γ :=
  frameRight Γ (frameTranslation t)

theorem continuous_frameRight_apply (r : Frame) : Continuous (frameRight Γ r) := by
  have hp : IsQuotientMap (frameQuotientMk Γ) :=
    (MulAction.isOpenQuotientMap_quotientMk (Γ := Γ) (T := Frame)).isQuotientMap
  apply hp.continuous_iff.mpr
  change Continuous (fun g : Frame ↦ frameQuotientMk Γ (g * r))
  exact (continuous_frameQuotientMk Γ).comp (continuous_id.mul continuous_const)

theorem continuous_frameTranslation : Continuous (frameTranslation : ℝ → Frame) := by
  apply continuous_induced_rng.mpr
  change Continuous (fun t : ℝ ↦ (frameTranslation t).val)
  simp_rw [frameTranslation_entries]
  change Continuous (fun t : ℝ ↦ fun (i j : Fin 2) ↦
    (!![Real.exp (t / 2), 0; 0, Real.exp (-t / 2)] : Matrix (Fin 2) (Fin 2) ℝ) i j)
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  fin_cases i <;> fin_cases j
  · exact Real.continuous_exp.comp (continuous_id.div_const _)
  · exact continuous_const
  · exact continuous_const
  · exact Real.continuous_exp.comp (continuous_id.neg.div_const _)

theorem continuous_quotientFrameFlow : Continuous (Function.uncurry (quotientFrameFlow Γ)) :=
  (continuous_frameRight Γ).comp ((continuous_frameTranslation.comp continuous_fst).prodMk continuous_snd)

theorem quotientFrameFlow_zero (x : FrameQuotient Γ) : quotientFrameFlow Γ 0 x = x := by
  rw [quotientFrameFlow, frameTranslation_zero, frameRight_one]

theorem quotientFrameFlow_add (t s : ℝ) (x : FrameQuotient Γ) :
    quotientFrameFlow Γ (t + s) x = quotientFrameFlow Γ t (quotientFrameFlow Γ s x) := by
  rw [quotientFrameFlow, add_comm t s, frameTranslation_mul]
  exact (frameRight_mul Γ _ _ _).symm

theorem quotientFrameFlow_mk (g : Frame) (t : ℝ) :
    quotientFrameFlow Γ t (frameQuotientMk Γ g) = frameQuotientMk Γ (g * frameTranslation t) :=
  frameRight_mk Γ _ _

def quotientFrameReverse : FrameQuotient Γ → FrameQuotient Γ := frameRight Γ frameFlip

theorem quotientFrameFlow_reverse (t : ℝ) (x : FrameQuotient Γ) :
    quotientFrameFlow Γ t (quotientFrameReverse Γ x) =
      quotientFrameReverse Γ (quotientFrameFlow Γ (-t) x) := by
  simp only [quotientFrameFlow, quotientFrameReverse, frameRight_mul, frameFlip_mul]

/-- The Borel transversal is a measure fundamental domain for invariant
upstairs measures. -/
theorem frameTransversal_fundamentalDomain
    {μ : Measure Frame} {D : Set Frame} (hD : MeasurableSet D)
    (htrans : ∀ x, ∃! g ∈ D, frameQuotientMk Γ g = x) : IsFundamentalDomain Γ D μ := by
  apply IsFundamentalDomain.mk' hD.nullMeasurableSet
  intro g
  obtain ⟨y, ⟨hy, hq⟩, hu⟩ := htrans (frameQuotientMk Γ g)
  obtain ⟨γ, he⟩ := (frameQuotientMk_eq_iff Γ y g).mp hq
  refine ⟨γ, show γ.val * g ∈ D from he ▸ hy, fun δ hδ ↦ ?_⟩
  change δ.val * g ∈ D at hδ
  apply Subtype.ext
  apply mul_right_cancel (b := g)
  exact (hu (δ.val * g) ⟨hδ, (frameQuotientMk_eq_iff Γ _ _).mpr ⟨δ, rfl⟩⟩).trans he

end Grassmannian.Surfaces.ClosingMatrix
