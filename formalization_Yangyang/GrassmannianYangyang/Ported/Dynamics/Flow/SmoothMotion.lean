-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/SmoothMotion.lean (last changed d40ad8a472, sha256 e3640da0cf5d3e9b4d5f466de51d3ee4f38c901dc7ab5884a5bed7c25030c9d9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.TestFunction.TimeSlice
public import TauCeti.Analysis.Distribution.ChangeOfVariables
import Mathlib.Analysis.Calculus.Deriv.Abs
import TauCeti.Analysis.Calculus.FDeriv.Det.Basic
import TauCeti.Analysis.Calculus.FDeriv.Equiv

/-!
# Moving test densities for a local flow

The formula for the pushforward contains the absolute Jacobian of the
inverse map. Its joint smoothness is only needed on an open tube containing
images of the chosen source chart. Compact support then gives a global
smooth test function after localization in time.
-/

@[expose] public section

noncomputable section

open Set Filter TopologicalSpace TestFunction Distribution
open scoped Topology ContDiff Distributions

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- A segment of flow in coordinates. The map at the first time may be a
chart transition. Values of e outside I can be filled in with any one
of the maps in I. All time regularity and ODE hypotheses are local to I. -/
structure SmoothMotion (I : Opens ℝ) (U Ω : Opens E) (X : E → E) where
  e : ℝ → OpenPartialHomeomorph E E
  smooth : ∀ s, ContDiffOn ℝ (⊤ : ℕ∞) (e s) (e s).source
  inverse : ∀ s, ContDiffOn ℝ (⊤ : ℕ∞) (e s).symm (e s).target
  source : ∀ s, (U : Set E) ⊆ (e s).source
  maps : ∀ s, MapsTo (e s) U Ω
  joint : ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ e p.1 p.2) ((I : Set ℝ) ×ˢ (U : Set E))
  tube : Set (ℝ × E)
  isOpen : IsOpen tube
  image : ∀ s ∈ I, ∀ x ∈ U, (s, e s x) ∈ tube
  target : ∀ p ∈ tube, p.2 ∈ (e p.1).target
  invJoint : ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ (e p.1).symm p.2) tube
  ode : ∀ s ∈ I, ∀ x ∈ U, HasDerivAt (fun r ↦ e r x) (X (e s x)) s

namespace SmoothMotion

variable {I : Opens ℝ} {U Ω : Opens E} {X : E → E} (m : SmoothMotion I U Ω X)

def push (s : ℝ) (φ : 𝓓(U, ℝ)) : 𝓓(Ω, ℝ) :=
  pushforwardCLM (m.e s) (m.smooth s) (m.inverse s) (m.source s) (m.maps s) φ

def pull (s : ℝ) (u : 𝓓'(Ω, ℂ)) : 𝓓'(U, ℂ) :=
  compCLMOfOpenPartialHomeomorph (m.e s) (m.smooth s) (m.inverse s) (m.source s) (m.maps s) u

theorem pull_apply (s : ℝ) (u : 𝓓'(Ω, ℂ)) (φ : 𝓓(U, ℝ)) :
    m.pull s u φ = u (m.push s φ) :=
  compCLMOfOpenPartialHomeomorph_apply u φ

omit [FiniteDimensional ℝ E] in
theorem smooth_inverse_derivative {p : ℝ × E} (hp : p ∈ m.tube) :
    ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ fderiv ℝ (m.e q.1).symm q.2) p := by
  obtain ⟨S, W, hS, hs, hW, hw, hsub⟩ := mem_nhds_prod_iff'.mp (m.isOpen.mem_nhds hp)
  have hh : ContDiffOn ℝ ∞ (fun q : ℝ × E ↦ fderiv ℝ (m.e q.1).symm q.2) (S ×ˢ W) :=
    ContDiffOn.fderiv_right (f := fun s y ↦ (m.e s).symm y) hW
      ((m.invJoint.mono hsub).of_le (by simp))
  exact hh.contDiffAt ((hS.prod hW).mem_nhds ⟨hs, hw⟩)

omit [FiniteDimensional ℝ E] in
private theorem smooth_jacobian {p : ℝ × E} (hp : p ∈ m.tube) :
    ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ |(fderiv ℝ (m.e q.1).symm q.2).det|) p := by
  have hn := (m.e p.1).symm.det_fderiv_ne_zero_of_contDiffOn
    (m.inverse p.1) (m.smooth p.1) (by simp) (m.target p hp)
  exact (ContinuousLinearMap.contDiff_det.contDiffAt.comp p
    (m.smooth_inverse_derivative hp)).abs hn

/-- A single compact test in space-time agrees with the moving density
for a neighborhood of the specified time, simultaneously at all points. -/
theorem exists_time_test (φ : 𝓓(U, ℝ)) {t : ℝ} (ht : t ∈ I) :
    ∃ ψ : 𝓓(I ×ˢ Ω, ℝ), ∀ᶠ s in 𝓝 t, timeSlice ψ s = m.push s φ := by
  obtain ⟨χ, hχ⟩ := TestFunction.exists_eventually_eq_one_nhds (n := ⊤) ht
  let Φ := fun p : ℝ × E ↦ (p.1, m.e p.1 p.2)
  let K := Φ '' (tsupport χ ×ˢ tsupport φ)
  let f := fun p : ℝ × E ↦ χ p.1 * m.push p.1 φ p.2
  have hK : IsCompact K := (χ.hasCompactSupport.isCompact.prod φ.hasCompactSupport).image_of_continuousOn
    (continuousOn_fst.prodMk (m.joint.continuousOn.mono
      (prod_mono χ.tsupport_subset φ.tsupport_subset)))
  have hfs : tsupport f ⊆ K := by
    apply closure_minimal _ hK.isClosed
    rintro ⟨s, y⟩ hy
    change χ s * m.push s φ y ≠ 0 at hy
    have hys : y ∈ tsupport (m.push s φ) := subset_tsupport _ (right_ne_zero_of_mul hy)
    obtain ⟨x, hx, rfl⟩ := tsupport_pushforwardCLM_subset φ hys
    exact ⟨(s, x), ⟨subset_tsupport χ (left_ne_zero_of_mul hy), hx⟩, rfl⟩
  have hT : K ⊆ m.tube := by
    rintro _ ⟨⟨s, x⟩, hx, rfl⟩
    exact m.image s (χ.tsupport_subset hx.1) x (φ.tsupport_subset hx.2)
  have hΩ : K ⊆ ((I ×ˢ Ω : Opens (ℝ × E)) : Set (ℝ × E)) := by
    rintro _ ⟨⟨s, x⟩, hx, rfl⟩
    exact ⟨χ.tsupport_subset hx.1, m.maps s (φ.tsupport_subset hx.2)⟩
  have hf : ContDiff ℝ ∞ f := by
    apply contDiff_iff_contDiffAt.mpr
    intro p
    by_cases hp : p ∈ m.tube
    · have hd := (χ.contDiff.comp contDiff_fst).contDiffAt.mul
        ((m.smooth_jacobian hp).smul (φ.contDiff.contDiffAt.comp p
          (m.invJoint.contDiffAt (m.isOpen.mem_nhds hp))))
      refine hd.congr_of_eventuallyEq ?_
      filter_upwards [m.isOpen.mem_nhds hp] with q hq
      simp only [f, Function.comp_apply, push,
        pushforwardCLM_apply_of_mem φ (m.target q hq)]
      rfl
    · exact (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
        (notMem_tsupport_iff_eventuallyEq.mp (fun h ↦ hp (hT (hfs h))))
  let ψ : 𝓓(I ×ˢ Ω, ℝ) := ⟨f, hf, hK.of_isClosed_subset (isClosed_tsupport _) hfs, hfs.trans hΩ⟩
  refine ⟨ψ, hχ.mono fun s hs ↦ ?_⟩
  ext x
  rw [timeSlice_apply]
  change χ s * m.push s φ x = _
  rw [hs, one_mul]

end SmoothMotion

/-- Backward differential from the target chart for a fixed motion. -/
def SmoothMotion.back {I : Opens ℝ} {U Ω : Opens E} {X : E → E}
    (m : SmoothMotion I U Ω X) (s : ℝ) (z : E) : E →L[ℝ] E :=
  fderiv ℝ (m.e s).symm (m.e s z)

variable {I : Opens ℝ} {U Ω : Opens E} {X : E → E} {s : ℝ}

theorem SmoothMotion.pull_of_refl (m : SmoothMotion I U Ω X)
    (h : m.e s = OpenPartialHomeomorph.refl E) (u : 𝓓'(Ω, ℂ)) :
    m.pull s u = restrictCLM u := by
  unfold pull
  generalize m.smooth s = hs, m.inverse s = hi, m.source s = hu, m.maps s = hv
  revert hs hi hu hv
  rw [h]
  intro hs hi hu hv
  rw [compCLMOfOpenPartialHomeomorph_refl]

end GrassmannianEquidistribution.Microlocal
