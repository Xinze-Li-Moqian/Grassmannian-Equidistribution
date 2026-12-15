module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Frame
import GrassmannianYangyang.Library.Hyperbolic.FrameExists

/-!
# FrameExists

This statement supports the Morse tracking proof from Sébastien Gouëzel's AFP
theory Morse_Gromov_Theorem and Gouëzel–Shchur, arXiv:1810.04579.
Source correspondence:
Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local proofs through Rec (1268–1539).
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic

/-- η is the strictly enlarged constant. -/
theorem existsMorseFrame {X : Type*} [MetricSpace X] {δ η u z v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f : ℝ → X} (hz : z ∈ Icc u v) (hf : ContinuousOn f (Icc u v))
    (hlarge : 18 * η < Metric.gromovProduct (f z) (f u) (f v)) :
    ∃ l r : ℝ, ∃ p : ℝ → X, ∃ H : Set X, ∃ m : X, MorseFrame η u l z r v f p H m :=
  GrassmannianYangyang.Hyperbolic.Provider.existsMorseFrame hδ hX hη hz hf hlarge

end GrassmannianYangyang.Hyperbolic
