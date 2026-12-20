module
public import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Data.Set.Card
import Mathlib.Tactic.Linarith

/-!
# The mass of any disjoint family of parameter-circle rectangles

A contact at time x is seen by all initial times in the preceding arc.
-/
@[expose] public noncomputable section

open Filter Set MeasureTheory TopologicalSpace
open scoped ENNReal Topology
namespace Grassmannian.Optimization.Windows

variable {T : ℝ} [hT : Fact (0 < T)]
local notation "C₀" => AddCircle T
local notation "η" => (@AddCircle.haarAddCircle T _)
def before (s : ℝ) (x : C₀) : Set C₀ :=
  {y | ∃ a ∈ Ioo (0:ℝ) s, y + (a : C₀) = x}

omit hT in
private theorem before_image (s x : ℝ) :
    before s (x : C₀) = ((↑) : ℝ → C₀) '' Ioo (x-s) x := by
  ext y
  constructor
  · rintro ⟨a,⟨ha,has⟩,he⟩
    exact ⟨x-a,⟨by linarith, by linarith⟩,by rw [AddCircle.coe_sub,←he,add_sub_cancel_right]⟩
  · rintro ⟨b,⟨hb,hbx⟩,rfl⟩
    exact ⟨x-b,⟨by linarith, by linarith⟩,by rw [← AddCircle.coe_add,add_sub_cancel]⟩

omit hT in
theorem before_open (s : ℝ) (x : C₀) : IsOpen (before s x) := by
  obtain ⟨b,rfl⟩ := QuotientAddGroup.mk_surjective x
  rw [before_image s b]
  exact QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo

theorem before_haar {s : ℝ} (hs : 0 < s) (hsT : s ≤ T) (x : C₀) :
    (η (before s x)).toReal = s / T := by
  have hvol : volume (before s x) = ENNReal.ofReal s := by
    obtain ⟨a,rfl⟩ := QuotientAddGroup.mk_surjective x
    rw [AddCircle.add_projection_respects_measure T (a-s) (before_open s _).measurableSet,
      before_image s a]
    have hi : Ioo (a-s) a ⊆ Ioc (a-s) (a-s+T) := by
      rintro b ⟨h₁,h₂⟩
      exact ⟨h₁,by linarith⟩
    have he : ((↑) : ℝ → C₀) ⁻¹' (((↑) : ℝ → C₀) '' Ioo (a-s) a) ∩ Ioc (a-s) (a-s+T) =
        Ioo (a-s) a := by
      ext b
      exact ⟨fun ⟨⟨c,hc,he⟩,hb⟩ ↦
        (AddCircle.coe_eq_coe_iff_of_mem_Ioc (hi hc) hb).mp he ▸ hc,
        fun hb ↦ ⟨⟨b,hb,rfl⟩,hi hb⟩⟩
    exact (congrArg volume he).trans (by rw [Real.volume_Ioo,sub_sub_cancel])
  have hm := congrArg ENNReal.toReal hvol
  rw [AddCircle.volume_eq_smul_haarAddCircle,smul_apply,smul_eq_mul,ENNReal.toReal_mul,
    ENNReal.toReal_ofReal hs.le, ENNReal.toReal_ofReal hT.out.le] at hm
  exact (eq_div_iff hT.out.ne').mpr ((mul_comm _ _).trans hm)

def rectangle (s : ℝ) (q : C₀ × C₀) : Set (C₀ × C₀) :=
  before s q.1 ×ˢ before s q.2

theorem mass_finite {s : ℝ} (hs : 0 < s) (hsT : s ≤ T)
    (D : Finset (C₀ × C₀)) (hd : (↑D : Set (C₀ × C₀)).PairwiseDisjoint (rectangle s)) :
    (((η).prod η) (⋃ q ∈ D, rectangle s q)).toReal = D.card * (s/T)^2 := by
  rw [measure_biUnion_finset hd (fun q _ ↦
    ((before_open s q.1).prod (before_open s q.2)).measurableSet)]
  rw [ENNReal.toReal_sum (fun q _ ↦ measure_ne_top _ _)]
  have he (q : C₀ × C₀) : (((η).prod η) (rectangle s q)).toReal = (s/T)^2 := by
    rw [rectangle,Measure.prod_prod,ENNReal.toReal_mul,before_haar hs hsT,before_haar hs hsT,pow_two]
  simp_rw [he]
  rw [Finset.sum_const,nsmul_eq_mul]

theorem mass_rectangles {s : ℝ} (hs : 0 < s) (hsT : s ≤ T)
    (D : Set (C₀ × C₀)) (hd : D.PairwiseDisjoint (rectangle s)) :
    D.Finite ∧ (((η).prod η) (⋃ q ∈ D, rectangle s q)).toReal = D.ncard * (s/T)^2 := by
  have hp : 0 < (s/T)^2 := sq_pos_of_pos (div_pos hs hT.out)
  have hf : D.Finite := by
    by_contra hi
    obtain ⟨n,hn⟩ := exists_nat_gt (1 / (s/T)^2)
    obtain ⟨d,hd',he⟩ := Set.Infinite.exists_subset_card_eq hi n
    obtain hl := (div_lt_iff₀ hp).mp hn
    rw [←he,←mass_finite hs hsT d (Set.Pairwise.mono hd' hd)] at hl
    exact (not_le.mpr hl) (by
      simpa using ENNReal.toReal_mono (measure_ne_top _ _)
        (measure_mono (μ := (η).prod η) (subset_univ (⋃ q ∈ d, rectangle s q))))
  refine ⟨hf,?_⟩
  have h := mass_finite hs hsT hf.toFinset (by simpa using hd)
  simpa [Set.ncard_eq_toFinset_card D hf] using h

end Grassmannian.Optimization.Windows

