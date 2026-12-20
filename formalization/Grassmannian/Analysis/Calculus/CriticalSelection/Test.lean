module

public import Grassmannian.Analysis.Calculus.CriticalSelection.Normalize
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# A scalar test from a continuous family of represented lengths

Only one parameter and one test are involved. At each interior time the
spectral quantity is a finite positive sum of lengths. A first variation with
a boundary term is sufficient. No derivative of the spectral quantity, no
choice of a differentiable family of realizations, and no uniform dimension
bound on the finite-dimensional models enter this result.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology ContDiff

namespace Grassmannian.CriticalSelection

variable {D E : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A finite family of segments in coordinates. The ambient parameter space
includes time, initial data and marked lengths. The maps need be smooth only
at configurations used to represent a value. -/
structure LengthModel (D E : Type*) [NormedAddCommGroup D] [NormedSpace ℝ D]
    [NormedAddCommGroup E] [NormedSpace ℝ E] where
  time : D →L[ℝ] ℝ
  n : ℕ
  weight : Fin n → ℝ
  length : Fin n → D → ℝ
  initial : Fin n → D → E
  final : Fin n → D → E
  covector : Fin n → D → E →L[ℝ] ℝ

namespace LengthModel

variable (L : LengthModel D E)

/-- A closed configuration with an allowed average for each summand, giving
the spectral value at the chosen time. The final equation is the first
variation of length with two endpoint terms. -/
def Realizes (R : ℝ → Prop) (t w : ℝ) : Prop :=
  ∃ p : D, L.time p = t ∧ (∑ i, L.weight i * L.length i p) = w ∧
    ∀ i, 0 < L.weight i ∧ 0 < L.length i p ∧ L.final i p = L.initial i p ∧
      ContDiffAt ℝ ∞ (L.length i) p ∧ ContDiffAt ℝ ∞ (L.covector i) p ∧
      ContDiffAt ℝ ∞ (L.initial i) p ∧ ContDiffAt ℝ ∞ (L.final i) p ∧
      ∃ a, R a ∧ ∀ v : D, fderiv ℝ (L.length i) p v = L.length i p * a * L.time v +
        L.covector i p (fderiv ℝ (L.final i) p v - fderiv ℝ (L.initial i) p v)

/-- The normalized, corrected objective associated with a fixed model. -/
def objective (A : ℝ → ℝ) : D → ℝ :=
  normalizedSum L.time (areaPotential A) Finset.univ L.weight
    (fun i ↦ corrected (L.length i) (L.covector i) (L.initial i) (L.final i))

/-- A realizing configuration is critical in all variables except the
parameter. One allowed average bounds the remaining derivative. -/
theorem critical {R : ℝ → Prop} {t w b : ℝ} {A : ℝ → ℝ} (hr : L.Realizes R t w)
    (hw : 0 < w) (hA : 0 < A t) (hsm : ContDiffAt ℝ ∞ A t)
    (hd : HasDerivAt A (2 * A t * b) t) :
    ∃ p, ContDiffAt ℝ ∞ (L.objective A) p ∧ L.time p = t ∧
      L.objective A p = Real.log w - areaPotential A t ∧
      ∃ a, R a ∧ ∃ d ≤ a - b, ∀ v, fderiv ℝ (L.objective A) p v = d * L.time v := by
  obtain ⟨p, rfl, hw', h⟩ := hr
  let H := fun i ↦ corrected (L.length i) (L.covector i) (L.initial i) (L.final i)
  have he (i) : H i p = L.length i p := by
    simp [H, corrected, (h i).2.2.1]
  have hrep (i) : ∃ a, R a ∧ ContDiffAt ℝ ∞ (H i) p ∧
      HasFDerivAt (H i) ((H i p * a) • L.time) p := by
    obtain ⟨_, _, hc, hT, hP, hX, hY, a, ha, hv⟩ := h i
    refine ⟨a, ha, ?_⟩
    rw [he]
    exact (corrected_critical hT hP hX hY hc hv).2
  choose a ha ha' ha'' using hrep
  have hsum : (∑ i, L.weight i * H i p) = w := by simpa only [he] using hw'
  have hm (i) : 0 ≤ L.weight i * H i p := by
    rw [he]
    exact (mul_pos (h i).1 (h i).2.1).le
  have hB : ContDiffAt ℝ ∞ (areaPotential A) (L.time p) := (hsm.log hA.ne').div_const 2
  obtain ⟨hcont, i, -, d, hd', hv⟩ := normalizedSum_critical (s := Finset.univ)
    hB (areaPotential_deriv hA hd) (fun i _ ↦ ha' i) (fun i _ ↦ ha'' i)
    (fun i _ ↦ hm i) (by rwa [hsum])
  refine ⟨p, hcont, rfl, ?_, a i, ha i, d, hd', hv⟩
  change Real.log (∑ i, L.weight i * H i p) - _ = _
  rw [hsum]

end LengthModel


variable {ι : Type*} [Countable ι] {F : ι → Type*} [∀ i, NormedAddCommGroup (F i)]
  [∀ i, NormedSpace ℝ (F i)] [∀ i, FiniteDimensional ℝ (F i)]
  {α β ε c : ℝ} {A mean : ℝ → ℝ} {R : ℝ → ℝ → Prop}
  {scale : ℕ → ℝ} {W : ℕ → ℝ → ℝ}

/-- A continuous spectrum with endpoint asymptotics and finite length
representations supplies a witness to the one-sided test. The predicate
R specifies which averages are available at each time. -/
theorem exists_above_of_length_models (L : ∀ i, LengthModel (F i) E)
    (hab : α < β) (hε : 0 < ε) (hc : 0 < c) (hscale : ∀ n, 0 < scale n)
    (hA : ∀ t ∈ Icc α β, 0 < A t) (hsm : ∀ t ∈ Icc α β, ContDiffAt ℝ ∞ A t)
    (hder : ∀ t ∈ Ioo α β, HasDerivAt A (2 * A t * mean t) t)
    (hW : ∀ n, ContinuousOn (W n) (Icc α β)) (hpos : ∀ n, ∀ t ∈ Icc α β, 0 < W n t)
    (hαlim : Tendsto (fun n ↦ W n α / scale n) atTop (𝓝 (c * √(A α))))
    (hβlim : Tendsto (fun n ↦ W n β / scale n) atTop (𝓝 (c * √(A β))))
    (hrep : ∀ n, ∀ t ∈ Ioo α β, ∃ i, (L i).Realizes (R t) t (W n t)) :
    ∃ t ∈ Ioo α β, ∃ a, R t a ∧ mean t < a + ε := by
  have ha := left_mem_Icc.mpr hab.le
  have hb := right_mem_Icc.mpr hab.le
  have hlim := normalized_endpoint_limit (hA α ha) (hA β hb) hc hscale
    (fun n ↦ hpos n α ha) (fun n ↦ hpos n β hb) hαlim hβlim
  have hneg : -ε * (β - α) < 0 := mul_neg_of_neg_of_pos (neg_lt_zero.mpr hε) (sub_pos.mpr hab)
  obtain ⟨n, hn⟩ := (hlim.eventually (lt_mem_nhds hneg)).exists
  let w := fun t ↦ Real.log (W n t) - areaPotential A t
  have hB : ContinuousOn (areaPotential A) (Icc α β) :=
    fun t ht ↦ (((hsm t ht).log (hA t ht).ne').div_const 2).continuousAt.continuousWithinAt
  have hw : ContinuousOn w (Icc α β) := ((hW n).log (fun t ht ↦ (hpos n t ht).ne')).sub hB
  by_contra! h
  apply hn.not_ge
  refine secant_le_of_critical_selection (τ := fun i ↦ (L i).time)
    (A := fun i ↦ (L i).objective A) hab hw ?_
  intro t ht
  obtain ⟨i, hi⟩ := hrep n t ht
  have ht' := Ioo_subset_Icc_self ht
  obtain ⟨p, hs, hp, he, a, hR, d, hd, hgrad⟩ :=
    (L i).critical hi (hpos n t ht') (hA t ht') (hsm t ht') (hder t ht)
  exact ⟨i, p, hs, hp, he, d, by linarith only [hd, h t ht a hR], hgrad⟩

end Grassmannian.CriticalSelection
