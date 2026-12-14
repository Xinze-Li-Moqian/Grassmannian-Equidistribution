-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/TestFunction/TimeSlice.lean (last changed d40ad8a47, sha256 85713fe711383785e15fe18e9abbc04f98028b67a2c8f61e1ae63f550b546dad).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Analysis.Distribution.TensorProduct

/-!
# Differentiating a moving test function against a distribution

A compactly supported smooth family on time × space is a single test
function. Tau Ceti's partial pairing theorem differentiates it in time
without introducing a norm on the space of test functions.
-/

@[expose] public section

noncomputable section

open Set Filter TopologicalSpace TestFunction Distribution LineDeriv MeasureTheory
open scoped Distributions ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {I : Opens ℝ} {U : Opens E} {t : ℝ}

def timeSlice (ψ : 𝓓(I ×ˢ U, ℝ)) (t : ℝ) : 𝓓(U, ℝ) :=
  sliceRight (V := I ×ˢ U) (show MapsTo Prod.snd ((I ×ˢ U : Opens (ℝ × E)) : Set (ℝ × E)) U
    from fun _ hx ↦ hx.2) ψ t

theorem timeSlice_apply (ψ : 𝓓(I ×ˢ U, ℝ)) (t : ℝ) (x : E) :
    timeSlice ψ t x = ψ (t, x) := by
  unfold timeSlice
  exact sliceRight_apply _ _ _

def timeVelocity (ψ : 𝓓(I ×ˢ U, ℝ)) (t : ℝ) : 𝓓(U, ℝ) :=
  timeSlice (∂_{((1, 0) : ℝ × E)} ψ) t

theorem hasDerivAt_timeSlice (ψ : 𝓓(I ×ˢ U, ℝ)) (t : ℝ) (x : E) :
    HasDerivAt (fun s ↦ ψ (s, x)) (timeVelocity ψ t x) t := by
  have hh : HasDerivAt (fun s ↦ (s, x)) ((1, 0) : ℝ × E) t :=
    (hasDerivAt_id t).prodMk (hasDerivAt_const t x)
  have hd := ((ψ.contDiff.differentiable (by simp)) (t, x)).hasFDerivAt.comp_hasDerivAt t hh
  rw [timeVelocity, timeSlice_apply, lineDerivOp_apply_eq_fderiv]
  exact hd

theorem hasDerivAt_timePairing (u : 𝓓'(U, F)) (ψ : 𝓓(I ×ˢ U, ℝ)) (t : ℝ) :
    HasDerivAt (fun s ↦ u (timeSlice ψ s)) (u (timeVelocity ψ t)) t := by
  have hV : ((I ×ˢ U : Opens (ℝ × E)) : Set (ℝ × E)) ⊆ (I : Set ℝ) ×ˢ (U : Set E) :=
    subset_rfl
  let g := u.partialPairing hV ψ
  have hd := (g.contDiff.differentiable (by simp) t).hasFDerivAt.hasDerivAt
  have he : (fun s ↦ u (timeSlice ψ s)) = (g : ℝ → F) := by
    funext s
    rw [show g s = _ from partialPairing_apply (hV := hV) u ψ s]
    rfl
  have hvel : ∂_{(1 : ℝ)} g t = u (timeVelocity ψ t) := by
    unfold g
    rw [lineDerivOp_partialPairing, partialPairing_apply]
    rfl
  rw [he, ← hvel, lineDerivOp_apply_eq_fderiv]
  exact hd

variable [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

theorem hasDerivAt_timeIntegral (ψ : 𝓓(I ×ˢ U, ℝ)) {g : E → ℝ} (hg : Continuous g) (t : ℝ) :
    HasDerivAt (fun s ↦ ∫ x, ψ (s, x) * g x) (∫ x, timeVelocity ψ t x * g x) t := by
  have hi := hg.locallyIntegrable.locallyIntegrableOn (μ := volume) (U : Set E)
  have h := hasDerivAt_timePairing (ofFun U g volume ⊤) ψ t
  simpa only [ofFun_apply hi, smul_eq_mul, timeSlice_apply] using h

end GrassmannianEquidistribution.Microlocal
