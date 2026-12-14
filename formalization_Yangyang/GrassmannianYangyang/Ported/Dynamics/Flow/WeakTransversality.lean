-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/WeakTransversality.lean (last changed 7f9e95840, sha256 9139705b78ffe77badbdf7ac122ae41dafc5436d7caa3f4d1b4bf0a8615c5485).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.Asymptotic
public import TauCeti.Dynamics.Flow.Basic
public import Mathlib.Geometry.Manifold.MFDeriv.Basic

/-! # Tangent transversality for weak branches of saddle orbits

Work in the ambient manifold via the inclusion j. For two planes tangent
to immersed surfaces inside a three-manifold, transversality means there
is a covector annihilating the first plane but not the second. We use
differentials of local scalar functions as covectors and curve velocities
on the individual branches as tangent vectors. The tail condition records
the topology of a branch, avoiding arbitrary jumps among different local
sheets of the global immersed set.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
open scoped Manifold
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z] {j : N → Z}

/-- A differentiable germ on the branch through z. -/
def BranchCurve (I : ModelWithCorners ℝ E H) (j : N → Z)
    (φ : Flow ℝ N) (p z : N) (c : ℝ → N) : Prop :=
  c 0 = z ∧ ContinuousAt c 0 ∧ MDifferentiableAt 𝓘(ℝ) I (j ∘ c) 0 ∧ StableBranch φ p c

/-- The stable plane of p and the unstable plane of q at z are distinct.
The probe is only required to be differentiable at the crossing. -/
def TransverseBranches (I : ModelWithCorners ℝ E H) (j : N → Z)
    (φ : Flow ℝ N) (p q z : N) : Prop :=
  ∃ F : Z → ℝ, MDifferentiableAt I 𝓘(ℝ) F (j z) ∧
    (∀ c, BranchCurve I j φ p z c → HasDerivAt (F ∘ j ∘ c) 0 0) ∧
    ∃ c, BranchCurve I j φ.reverse q z c ∧
      ∃ d : ℝ, d ≠ 0 ∧ HasDerivAt (F ∘ j ∘ c) d 0

theorem Approaches.backward (h : Approaches φ.reverse p q atTop) :
    Approaches φ p q atBot := by
  unfold Approaches at h ⊢
  rw [Flow.orbit_reverse] at h
  exact (h.comp tendsto_neg_atBot_atTop).congr fun t ↦ by simp [Flow.reverse_apply]

theorem TransverseBranches.separated {z : N} (h : TransverseBranches I j φ p q z) :
    ∃ c : ℝ → N, c 0 = z ∧ ContinuousAt c 0 ∧ ¬ StableBranch φ p c ∧
      ∀ᶠ a in 𝓝 0, Approaches φ q (c a) atBot := by
  obtain ⟨F,_,hs,c,⟨h0,hc,hm,hu⟩,d,hd,hv⟩ := h
  exact ⟨c,h0,hc,fun hh ↦ hd (hv.unique (hs c ⟨h0,hc,hm,hh⟩)),
    hu.1.mono fun _ ha ↦ ha.backward⟩

end GrassmannianEquidistribution
