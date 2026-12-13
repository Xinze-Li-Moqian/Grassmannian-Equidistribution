module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.FourierConvention
public import TauCeti.Analysis.Distribution.WaveFrontSet.SingularSupport
import TauCeti.Analysis.Distribution.TestFunction.Integral
import TauCeti.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# Length measure on the horizontal axis

The measure is induced by the inner product on the line, pushed into the plane.
It solves the horizontal transport equation. All nonzero conormals occur, with
both signs. The singular support is the whole line.
-/

@[expose] public section

noncomputable section

open LineDeriv MeasureTheory TopologicalSpace
open scoped Distributions RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] {Ω : Opens E}

/-- The distribution obtained by integrating on a linear subspace. -/
def subspaceMeasure (Ω : Opens E) (V : Submodule ℝ E) : 𝓓'(Ω, ℂ) :=
  Distribution.ofFun Ω 1 (volume.map ((↑) : V → E)) ⊤

/-- Tangential transport vanishes, even on an open part of the ambient space. -/
theorem lineDeriv_subspaceMeasure {V : Submodule ℝ E} {v : E} (hv : v ∈ V) :
    ∂_{v} (subspaceMeasure Ω V) = 0 := by
  have he : Topology.IsClosedEmbedding ((↑) : V → E) :=
    V.isClosedEmbedding_subtype V.isClosed_of_finiteDimensional
  have := Measure.isFiniteMeasureOnCompacts_map_of_isProperMap volume he.isProperMap
  ext φ
  let ψ : 𝓓((⊤ : Opens V), ℝ) :=
    ⟨fun y ↦ φ y, φ.contDiff.comp V.subtypeL.contDiff,
      φ.hasCompactSupport.comp_isClosedEmbedding he, Set.subset_univ _⟩
  have hd : ∫ y : V, lineDeriv ℝ φ y v = 0 :=
    TestFunction.integral_lineDeriv_eq_zero ψ ⟨v, hv⟩
  have h1 : LocallyIntegrableOn (1 : E → ℂ) Ω (volume.map ((↑) : V → E)) :=
    locallyIntegrableOn_const (1 : ℂ)
  rw [Distribution.lineDerivOp_apply_apply, map_neg, subspaceMeasure,
    Distribution.ofFun_apply h1,
    he.measurableEmbedding.integral_map]
  simp only [Pi.one_apply, TestFunction.lineDerivOp_apply, integral_smul_const, hd]
  simp

/-- The Fourier transform is constant along translates of the conormal space. -/
theorem cutoffFourier_subspaceMeasure_add {V : Submodule ℝ E} {ν : E} (hν : ν ∈ Vᗮ)
    (φ : 𝓓(Ω, ℂ)) (ξ : E) :
    cutoffFourier (subspaceMeasure Ω V) φ (ξ + ν) =
      cutoffFourier (subspaceMeasure Ω V) φ ξ := by
  simp only [cutoffFourier, subspaceMeasure, Distribution.localFourier_ofFun_one_map_subtype,
    smul_add, map_add, map_smul, Submodule.orthogonalProjectionOnto_eq_zero_iff.mpr hν,
    smul_zero, add_zero]

/-- Horizontal length measure in the standard orthonormal frame. -/
def horizontalLength : 𝓓'((⊤ : Opens (EuclideanSpace ℝ (Fin 2))), ℂ) :=
  subspaceMeasure ⊤ (ℝ ∙ EuclideanSpace.single (0 : Fin 2) (1 : ℝ))

/-- The example is a distributional solution of ∂ₓu = 0. -/
theorem lineDeriv_horizontalLength :
    ∂_{EuclideanSpace.single (0 : Fin 2) (1 : ℝ)} horizontalLength = 0 :=
  lineDeriv_subspaceMeasure (Submodule.mem_span_singleton_self _)

private theorem mem_horizontal_iff (x : EuclideanSpace ℝ (Fin 2)) :
    x ∈ ℝ ∙ EuclideanSpace.single (0 : Fin 2) (1 : ℝ) ↔ x 1 = 0 := by
  rw [Submodule.mem_span_singleton]
  constructor
  · rintro ⟨t, rfl⟩
    simp
  · intro h
    refine ⟨x 0, PiLp.ext ?_⟩
    simp [Fin.forall_fin_two, PiLp.single_apply, h]

/-- A point on the axis and a nonzero vertical covector are necessary and sufficient. -/
theorem mem_waveFrontSet_horizontalLength {x ξ : EuclideanSpace ℝ (Fin 2)} :
    (x, ξ) ∈ horizontalLength.waveFrontSet ↔ x 1 = 0 ∧ ξ 0 = 0 ∧ ξ 1 ≠ 0 := by
  rw [horizontalLength, subspaceMeasure, Distribution.waveFrontSet_ofFun_one_map_subtype]
  have hz : ξ = 0 ↔ ξ 0 = 0 ∧ ξ 1 = 0 := by
    constructor
    · rintro rfl
      simp
    · intro h
      apply PiLp.ext
      simp [Fin.forall_fin_two, h]
  simp [mem_horizontal_iff, Submodule.mem_orthogonal_singleton_iff_inner_right,
    EuclideanSpace.inner_single_left, hz]
  tauto

/-- Projection to the base recovers precisely the horizontal axis. -/
theorem mem_singularSupport_horizontalLength {x : EuclideanSpace ℝ (Fin 2)} :
    x ∈ horizontalLength.singularSupport ↔ x 1 = 0 := by
  rw [← Distribution.fst_image_waveFrontSet]
  constructor
  · rintro ⟨⟨y, ξ⟩, h, rfl⟩
    exact (mem_waveFrontSet_horizontalLength.mp h).1
  · intro h
    refine ⟨(x, EuclideanSpace.single 1 1), mem_waveFrontSet_horizontalLength.mpr ?_, rfl⟩
    simp [h]

end GrassmannianEquidistribution.Microlocal
