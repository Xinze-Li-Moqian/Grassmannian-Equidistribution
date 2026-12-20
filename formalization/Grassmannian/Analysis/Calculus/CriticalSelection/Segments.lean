module

public import Grassmannian.Analysis.Calculus.CriticalSelection.Test
import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Assembling countably many segment charts into arbitrary finite realizations

All closed segments have independent spatial variables and a common time.
The endpoint covectors are extra free variables. Only their values at the
chosen configurations enter the first variation, so they need not be chosen
smoothly as functions of the trajectory. Finite lists of charts and integer
multiplicities form a countable set.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology ContDiff

namespace Grassmannian.CriticalSelection

/-- A single segment chart, with spatial data in D at a real time. -/
structure SegmentModel (D E : Type*) where
  length : ℝ × D → ℝ
  initial : ℝ × D → E
  final : ℝ × D → E

namespace SegmentModel

variable {D E : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A segment of length l with average a, closed at the chosen time.
Only a covector at this configuration is required. -/
def Realizes (L : SegmentModel D E) (t l a : ℝ) : Prop :=
  ∃ (u : D) (P : E →L[ℝ] ℝ), L.length (t,u) = l ∧
    L.final (t,u) = L.initial (t,u) ∧
    ContDiffAt ℝ ∞ L.length (t,u) ∧ ContDiffAt ℝ ∞ L.initial (t,u) ∧
    ContDiffAt ℝ ∞ L.final (t,u) ∧
    ∀ v : ℝ × D, fderiv ℝ L.length (t,u) v = l * a * v.1 +
      P (fderiv ℝ L.final (t,u) v - fderiv ℝ L.initial (t,u) v)

/-- Separate free spatial and dual variables for every term. -/
abbrev Data (D E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] (n : ℕ) :=
  ℝ × (Fin n → D × (E →L[ℝ] ℝ))

variable {ι : Type*} {n : ℕ}

def extract (i : Fin n) : Data D E n →L[ℝ] ℝ × D :=
  let q : Data D E n →L[ℝ] D × (E →L[ℝ] ℝ) :=
    (ContinuousLinearMap.proj i).comp (ContinuousLinearMap.snd ℝ ℝ _)
  (ContinuousLinearMap.fst ℝ ℝ _).prod ((ContinuousLinearMap.fst ℝ _ _).comp q)

def dual (i : Fin n) : Data D E n →L[ℝ] E →L[ℝ] ℝ :=
  let q : Data D E n →L[ℝ] D × (E →L[ℝ] ℝ) :=
    (ContinuousLinearMap.proj i).comp (ContinuousLinearMap.snd ℝ ℝ _)
  (ContinuousLinearMap.snd ℝ _ _).comp q

/-- The fixed model for a chart list with integral multiplicities. -/
def assemble (L : ι → SegmentModel D E) (J : Fin n → ι × ℕ) :
    LengthModel (Data D E n) E where
  time := ContinuousLinearMap.fst ℝ _ _
  n := n
  weight i := (J i).2
  length i := (L (J i).1).length ∘ extract i
  initial i := (L (J i).1).initial ∘ extract i
  final i := (L (J i).1).final ∘ extract i
  covector i := dual i

/-- Choose the segment data independently at a given time and combine them
using the common time coordinate and independent endpoint covectors. -/
theorem assemble_realizes {L : ι → SegmentModel D E} {J : Fin n → ι × ℕ} {R : ℝ → Prop}
    {t w : ℝ} {l a : Fin n → ℝ} (hsum : (∑ i, ((J i).2 : ℝ) * l i) = w)
    (hm : ∀ i, 0 < (J i).2) (hl : ∀ i, 0 < l i) (ha : ∀ i, R (a i))
    (h : ∀ i, (L (J i).1).Realizes t (l i) (a i)) : (assemble L J).Realizes R t w := by
  unfold Realizes at h
  choose u P h₁ h₂ hT hX hY hvar using h
  let p : Data D E n := (t, fun i ↦ (u i, P i))
  have he (i) : (assemble L J).length i p = l i := h₁ i
  refine ⟨p, rfl, ?_, fun i ↦ ?_⟩
  · simp only [he]
    exact hsum
  · let q : Data D E n →L[ℝ] ℝ × D := extract i
    let C := L (J i).1
    have hsT : ContDiffAt ℝ ∞ C.length (q p) := hT i
    have hsX : ContDiffAt ℝ ∞ C.initial (q p) := hX i
    have hsY : ContDiffAt ℝ ∞ C.final (q p) := hY i
    refine ⟨show (0 : ℝ) < ((J i).2 : ℝ) by exact_mod_cast hm i, by rw [he]; exact hl i,
      h₂ i, hsT.comp _ q.contDiff.contDiffAt, (dual (D := D) (E := E) i).contDiff.contDiffAt,
      hsX.comp _ q.contDiff.contDiffAt, hsY.comp _ q.contDiff.contDiffAt, a i, ha i, ?_⟩
    intro v
    rw [he]
    change fderiv ℝ (C.length ∘ q) p v = l i * a i * (q v).1 +
      P i (fderiv ℝ (C.final ∘ q) p v - fderiv ℝ (C.initial ∘ q) p v)
    rw [fderiv_comp p (hsT.differentiableAt (by simp)) q.differentiableAt,
      fderiv_comp p (hsY.differentiableAt (by simp)) q.differentiableAt,
      fderiv_comp p (hsX.differentiableAt (by simp)) q.differentiableAt,
      q.hasFDerivAt.fderiv]
    exact hvar i (q v)

end SegmentModel


variable {D E : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D] [FiniteDimensional ℝ D]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {ι : Type*} [Countable ι] {α β ε c : ℝ} {A mean : ℝ → ℝ} {R : ℝ → ℝ → Prop}
  {scale : ℕ → ℝ} {W : ℕ → ℝ → ℝ}

/-- Each spectral value can use an arbitrary finite sum of segments. The
chart, multiplicity, length and average may all depend on the index and time. -/
theorem exists_above_of_segments (L : ι → SegmentModel D E)
    (hab : α < β) (hε : 0 < ε) (hc : 0 < c) (hscale : ∀ n, 0 < scale n)
    (hA : ∀ t ∈ Icc α β, 0 < A t) (hsm : ∀ t ∈ Icc α β, ContDiffAt ℝ ∞ A t)
    (hder : ∀ t ∈ Ioo α β, HasDerivAt A (2 * A t * mean t) t)
    (hW : ∀ n, ContinuousOn (W n) (Icc α β)) (hpos : ∀ n, ∀ t ∈ Icc α β, 0 < W n t)
    (hαlim : Tendsto (fun n ↦ W n α / scale n) atTop (𝓝 (c * √(A α))))
    (hβlim : Tendsto (fun n ↦ W n β / scale n) atTop (𝓝 (c * √(A β))))
    (hrep : ∀ n, ∀ t ∈ Ioo α β, ∃ (k : ℕ) (m : Fin k → ℕ) (l a : Fin k → ℝ),
      (∑ i, (m i : ℝ) * l i) = W n t ∧ ∀ i, 0 < m i ∧ 0 < l i ∧ R t (a i) ∧
        ∃ j, (L j).Realizes t (l i) (a i)) :
    ∃ t ∈ Ioo α β, ∃ a, R t a ∧ mean t < a + ε := by
  let I := Σ k : ℕ, Fin k → ι × ℕ
  let F := fun j : I ↦ SegmentModel.Data D E j.1
  let H : ∀ j : I, LengthModel (F j) E := fun j ↦ SegmentModel.assemble L j.2
  refine exists_above_of_length_models (F := F) H hab hε hc hscale hA hsm hder
    hW hpos hαlim hβlim ?_
  intro n t ht
  obtain ⟨k, m, l, a, hsum, hp⟩ := hrep n t ht
  choose j hj using fun i ↦ (hp i).2.2.2
  let J := fun i ↦ (j i, m i)
  exact ⟨⟨k, J⟩, SegmentModel.assemble_realizes (L := L) (J := J) (a := a) (l := l)
    hsum (fun i ↦ (hp i).1) (fun i ↦ (hp i).2.1) (fun i ↦ (hp i).2.2.1) hj⟩

end Grassmannian.CriticalSelection
