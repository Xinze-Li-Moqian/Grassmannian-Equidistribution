module

public import GrassmannianYangyang.Frozen.Hyperbolic.TightFunction
import Mathlib.Tactic.Linarith

/-!
# Nonexpansive retraction onto tight functions

We iterate Dress's averaged metric dual and take its pointwise infimum, following
Urs Lang, *Injective hulls of certain discrete metric spaces and groups*,
arXiv:1107.5971v2, Proposition 3.1. The tight span supplies the ambient extension
for the variant of the quantitative Morse lemma in Sébastien Gouëzel's AFP
development `Gromov_Hyperbolicity` (theories `Morse_Gromov_Theorem` and
`Bonk_Schramm_Extension`) and Gouëzel–Shchur, arXiv:1810.04579.
-/

public noncomputable section

open GrassmannianYangyang.Hyperbolic (IsTightFunction)

namespace GrassmannianYangyang.Library.Hyperbolic

section

variable {X : Type*} [MetricSpace X]

private def Admissible (f : X → ℝ) : Prop :=
  ∀ x y : X, dist x y ≤ f x + f y

private def dual (f : X → ℝ) (x : X) : ℝ :=
  ⨆ y : X, dist x y - f y

private lemma dual_term_le {f : X → ℝ} (hf : Admissible f) (x y : X) :
    dist x y - f y ≤ dual f x := by
  refine le_ciSup (f := fun z : X => dist x z - f z) ⟨f x, ?_⟩ y
  rintro _ ⟨z, rfl⟩
  linarith only [hf x z]

private lemma dual_le_self [Nonempty X] {f : X → ℝ} (hf : Admissible f) (x : X) :
    dual f x ≤ f x :=
  ciSup_le fun y => by linarith only [hf x y]

private lemma dual_le_add [Nonempty X] {f g : X → ℝ} {r : ℝ} (hg : Admissible g)
    (h : ∀ y : X, g y - f y ≤ r) (x : X) : dual f x ≤ dual g x + r :=
  ciSup_le fun y => by linarith only [h y, dual_term_le hg x y]

private def averageDual (f : X → ℝ) (x : X) : ℝ :=
  (f x + dual f x) / 2

private lemma averageDual_admissible {f : X → ℝ} (hf : Admissible f) :
    Admissible (averageDual f) := by
  intro x y
  unfold averageDual
  linarith only [dual_term_le hf x y, dual_term_le hf y x, dist_comm x y]

private lemma averageDual_le_self [Nonempty X] {f : X → ℝ} (hf : Admissible f) :
    averageDual f ≤ f := by
  intro x
  unfold averageDual
  linarith only [dual_le_self hf x]

private lemma averageDual_nonexpansive [Nonempty X] {f g : X → ℝ} {r : ℝ}
    (hf : Admissible f) (hg : Admissible g) (h : ∀ x : X, |f x - g x| ≤ r)
    (x : X) : |averageDual f x - averageDual g x| ≤ r := by
  unfold averageDual
  refine abs_sub_le_iff.mpr ⟨?_, ?_⟩
  · have hdual := dual_le_add hg (fun y => (abs_sub_le_iff.mp (h y)).2) x
    linarith only [(abs_sub_le_iff.mp (h x)).1, hdual]
  · have hdual := dual_le_add hf (fun y => (abs_sub_le_iff.mp (h y)).1) x
    linarith only [(abs_sub_le_iff.mp (h x)).2, hdual]

private def averagedIterate (f : X → ℝ) : ℕ → X → ℝ
  | 0 => f
  | n + 1 => averageDual (averagedIterate f n)

private lemma averagedIterate_admissible {f : X → ℝ} (hf : Admissible f) :
    ∀ n : ℕ, Admissible (averagedIterate f n)
  | 0 => hf
  | n + 1 => averageDual_admissible (averagedIterate_admissible hf n)

private lemma averagedIterate_antitone [Nonempty X] {f : X → ℝ} (hf : Admissible f) :
    Antitone (averagedIterate f) :=
  antitone_nat_of_succ_le fun n => averageDual_le_self (averagedIterate_admissible hf n)

private def retract (f : X → ℝ) (x : X) : ℝ :=
  ⨅ n : ℕ, averagedIterate f n x

private lemma retract_le_iterate {f : X → ℝ} (hf : Admissible f) (x : X) (n : ℕ) :
    retract f x ≤ averagedIterate f n x := by
  refine ciInf_le (f := fun m : ℕ => averagedIterate f m x) ⟨0, ?_⟩ n
  rintro _ ⟨m, rfl⟩
  have h := averagedIterate_admissible hf m x x
  rw [dist_self] at h
  linarith only [h]

private lemma retract_admissible [Nonempty X] {f : X → ℝ} (hf : Admissible f) :
    Admissible (retract f) := by
  intro x y
  have hmono := averagedIterate_antitone hf
  have hpair (n m : ℕ) : dist x y ≤ averagedIterate f n x + averagedIterate f m y := calc
    dist x y ≤ averagedIterate f (max n m) x + averagedIterate f (max n m) y :=
      averagedIterate_admissible hf (max n m) x y
    _ ≤ _ := add_le_add (hmono (le_max_left n m) x) (hmono (le_max_right n m) y)
  have hx (m : ℕ) : dist x y - averagedIterate f m y ≤ retract f x :=
    le_ciInf fun n => by linarith only [hpair n m]
  have hy : dist x y - retract f x ≤ retract f y :=
    le_ciInf fun m => by linarith only [hx m]
  linarith only [hy]

private lemma retract_tight [Nonempty X] {f : X → ℝ} (hf : Admissible f) :
    IsTightFunction (retract f) := by
  have hp := retract_admissible hf
  refine ⟨hp, fun x => le_antisymm (dual_le_self hp x) ?_⟩
  change retract f x ≤ dual (retract f) x
  have hlim : 2 * retract f x - dual (retract f) x ≤ retract f x := by
    refine le_ciInf fun n => ?_
    have hdual := dual_le_add hp (r := 0) (fun y => sub_nonpos.mpr (retract_le_iterate hf y n)) x
    have hsucc := retract_le_iterate hf x (n + 1)
    change retract f x ≤ (averagedIterate f n x + dual (averagedIterate f n) x) / 2 at hsucc
    linarith only [hdual, hsucc]
  linarith only [hlim]

private lemma retract_eq_of_tight {f : X → ℝ} (hf : IsTightFunction f) : retract f = f := by
  have hstep : averageDual f = f := by
    funext x
    have hx : dual f x = f x := hf.2 x
    unfold averageDual
    linarith only [hx]
  have hiter : ∀ n : ℕ, averagedIterate f n = f := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [averagedIterate, ih, hstep]
  funext x
  simp [retract, hiter]

private lemma retract_nonexpansive [Nonempty X] {f g : X → ℝ} {r : ℝ}
    (hf : Admissible f) (hg : Admissible g) (h : ∀ x : X, |f x - g x| ≤ r)
    (x : X) : |retract f x - retract g x| ≤ r := by
  have hiter (n : ℕ) : ∀ y : X, |averagedIterate f n y - averagedIterate g n y| ≤ r := by
    induction n with
    | zero => exact h
    | succ n ih =>
      exact averageDual_nonexpansive (averagedIterate_admissible hf n)
        (averagedIterate_admissible hg n) ih
  have hbound {a b : X → ℝ} (ha : Admissible a)
      (hab : ∀ n : ℕ, averagedIterate a n x - averagedIterate b n x ≤ r) :
      retract a x - retract b x ≤ r := by
    have hle : retract a x - r ≤ retract b x :=
      le_ciInf fun n => by linarith only [retract_le_iterate ha x n, hab n]
    linarith only [hle]
  exact abs_sub_le_iff.mpr
    ⟨hbound hf fun n => (abs_sub_le_iff.mp (hiter n x)).1,
      hbound hg fun n => (abs_sub_le_iff.mp (hiter n x)).2⟩

end

/-- A single retraction onto tight functions preserves every finite uniform bound on the
coordinate differences of admissible inputs. -/
theorem existsTightRetraction {X : Type*} [MetricSpace X] [Nonempty X] :
    let A : (X → ℝ) → Prop := fun f => ∀ x y : X, dist x y ≤ f x + f y
    ∃ P : (X → ℝ) → (X → ℝ),
      (∀ f : X → ℝ, A f → IsTightFunction (P f)) ∧
      (∀ f : X → ℝ, IsTightFunction f → P f = f) ∧
      ∀ f g : X → ℝ, ∀ r : ℝ, A f → A g →
        (∀ x : X, |f x - g x| ≤ r) → ∀ x : X, |P f x - P g x| ≤ r := by
  exact ⟨retract, fun _ => retract_tight, fun _ => retract_eq_of_tight,
    fun _ _ _ => retract_nonexpansive⟩

end GrassmannianYangyang.Library.Hyperbolic
