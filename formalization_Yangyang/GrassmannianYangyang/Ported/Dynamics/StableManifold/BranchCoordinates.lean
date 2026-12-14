-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/BranchCoordinates.lean (last changed 7f9e95840, sha256 c389a792335810aef56bfacb2c079997520f96cbe391ef40f73a0abf852bff9c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.EmbeddedFlow
import Mathlib.Analysis.Calculus.Deriv.Comp

/-! # Coordinates in which a chosen weak stable branch is a plane -/

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

namespace EmbeddedFlow

local notation "P" => ℝ × ℝ
local notation "W" => ℝ × P

variable {F : EmbeddedFlow I j φ} {p : ℝ → N} {q : N}

/-- The last real coordinate is a defining function of the *chosen*
immersed branch. No assertion is made about other nearby sheets. -/
structure BranchCoordinates (F : EmbeddedFlow I j φ) (p : ℝ → N) (q : N) where
  read : ℝ → Z → W
  back : ℝ → W → N
  zero : (read 0 (j q)).2.2 = 0
  smooth_read : ContMDiffAt (𝓘(ℝ).prod I) 𝓘(ℝ,W) 1 (Function.uncurry read) (0,j q)
  smooth_back : ContMDiffAt 𝓘(ℝ,ℝ × W) I 1 (fun v : ℝ × W ↦ j (back v.1 v.2))
    (0,read 0 (j q))
  encode : ∀ᶠ v : ℝ × W in 𝓝 (0,read 0 (j q)), read v.1 (j (back v.1 v.2)) = v.2
  decode : ∀ᶠ v : ℝ × N in 𝓝 (0,q), back v.1 (read v.1 (j v.2)) = v.2
  branch : ∀ᶠ v : ℝ × N in 𝓝 (0,q), (read v.1 (j v.2)).2.2 = 0 →
    ∀ c : ℝ → N, ContinuousAt c 0 → c 0 = v.2 →
      (StableBranch (φ v.1) (p v.1) c ↔ ∀ᶠ a in 𝓝 0, (read v.1 (j (c a))).2.2 = 0)

namespace BranchCoordinates

variable (D : BranchCoordinates F p q)

def normal (s : ℝ) (z : Z) := (D.read s z).2.2
def origin := D.read 0 (j q)

theorem back_origin : D.back 0 D.origin = q := D.decode.self_of_nhds

theorem smooth_normal :
    ContMDiffAt (𝓘(ℝ).prod I) 𝓘(ℝ) 1 (Function.uncurry D.normal) (0,j q) := by
  have h : ContMDiffAt 𝓘(ℝ,W) 𝓘(ℝ) 1 (fun v : W ↦ v.2.2) D.origin :=
    contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd.snd
  exact h.comp_of_eq D.smooth_read rfl

theorem approaches : ∀ᶠ v : ℝ × N in 𝓝 (0,q), D.normal v.1 (j v.2) = 0 →
    Approaches (φ v.1) (p v.1) v.2 atTop := by
  filter_upwards [D.branch] with v hv hz
  exact ((hv hz (fun _ ↦ v.2) continuousAt_const rfl).mpr
    (Eventually.of_forall fun _ ↦ hz)).1.self_of_nhds

variable [IsManifold I 1 Z]

theorem annihilates : ∀ᶠ v : ℝ × N in 𝓝 (0,q), D.normal v.1 (j v.2) = 0 →
    MDifferentiableAt I 𝓘(ℝ) (D.normal v.1) (j v.2) ∧
    ∀ c, BranchCurve I j (φ v.1) (p v.1) v.2 c → HasDerivAt (D.normal v.1 ∘ j ∘ c) 0 0 := by
  have ht : Tendsto (fun v : ℝ × N ↦ (v.1,j v.2)) (𝓝 (0,q)) (𝓝 (0,j q)) :=
    (continuous_fst.prodMk (F.embedding.continuous.comp continuous_snd)).tendsto _
  filter_upwards [D.branch,
    ht.eventually ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp D.smooth_normal)]
    with v hv hh hz
  refine ⟨(hh.comp (j v.2) ((contMDiffAt_const (c := v.1)).prodMk
    contMDiffAt_id)).mdifferentiableAt one_ne_zero,?_⟩
  rintro c ⟨h0,hc,_,hs⟩
  exact (hasDerivAt_const _ (0 : ℝ)).congr_of_eventuallyEq ((hv hz c hc h0).mp hs)

end BranchCoordinates
end EmbeddedFlow
end GrassmannianEquidistribution
