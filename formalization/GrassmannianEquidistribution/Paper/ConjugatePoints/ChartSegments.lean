module

public import GrassmannianEquidistribution.Analysis.Distribution.Germ
public import GrassmannianEquidistribution.Dynamics.Flow.Invariance
public import GrassmannianEquidistribution.Paper.ConjugatePoints.Charts

/-!
# Assembling local time maps

A motion propagates a known pullback identity from one time to another.
In particular a segment starting at the identity needs only the equation
on the target chart. Consecutive maps compose after shrinking their domain.
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Distribution
open scoped ContDiff Distributions

namespace GrassmannianEquidistribution.Microlocal

section

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {I : Opens ℝ} {U : Opens E} {s t : ℝ}

namespace TimeMap

variable {c d b : AngularData B E}

/-- Compose two chart segments on the intersection of the first domain
with the inverse image of the second one. -/
def trans (τ : TimeMap c d) (ρ : TimeMap d b) : TimeMap c b := by
  let V : Opens E := ⟨(τ.U : Set E) ∩ τ.f ⁻¹' (ρ.U : Set E),
    (τ.f.continuousOn.mono τ.source).isOpen_inter_preimage τ.U.isOpen ρ.U.isOpen⟩
  have hV : V ≤ τ.U := inter_subset_left
  have hV₁ : (V : Set E) ⊆ τ.f.source := fun _ hx ↦ τ.source (hV hx)
  have hV₂ : MapsTo τ.f V ρ.U := fun _ hx ↦ hx.2
  have hsource : (V : Set E) ⊆ (τ.f.trans ρ.f).source := by
    rw [OpenPartialHomeomorph.trans_source]
    exact fun _ hx ↦ ⟨hV₁ hx, ρ.source (hV₂ hx)⟩
  have hmaps : MapsTo (τ.f.trans ρ.f) V b.Ω := ρ.maps.comp hV₂
  have hf : ContDiffOn ℝ (⊤ : ℕ∞) (τ.f.trans ρ.f) (τ.f.trans ρ.f).source := by
    rw [OpenPartialHomeomorph.coe_trans, OpenPartialHomeomorph.trans_source]
    exact ρ.smooth.comp (τ.smooth.mono inter_subset_left) (fun _ hx ↦ hx.2)
  have hi : ContDiffOn ℝ (⊤ : ℕ∞) (τ.f.trans ρ.f).symm (τ.f.trans ρ.f).target := by
    rw [OpenPartialHomeomorph.coe_trans_symm, OpenPartialHomeomorph.trans_target]
    exact τ.inverse.comp (ρ.inverse.mono inter_subset_left) (fun _ hx ↦ hx.2)
  refine ⟨τ.f.trans ρ.f, hf, hi, by rw [OpenPartialHomeomorph.trans_apply, τ.image, ρ.image],
    V, ⟨τ.mem, show τ.f c.z ∈ ρ.U from τ.image.symm ▸ ρ.mem⟩,
    hV.trans τ.subset, hsource, hmaps, ?_⟩
  rw [← restrictCLM_restrictCLM hV τ.subset, τ.invariant,
    restrictCLM_compCLMOfOpenPartialHomeomorph hV ρ.subset (hU'' := hV₁) (hUΩ' := hV₂),
    ρ.invariant]
  exact (compCLMOfOpenPartialHomeomorph_trans b.u).symm

variable [MeasurableSpace E] [BorelSpace E]

/-- At the initial time the two coordinate descriptions agree, for
example by the distribution transformation law on a chart overlap. -/
def ofMotion (m : SmoothMotion I U d.Ω d.X)
    (hsub : U ≤ c.Ω) (hz : c.z ∈ U) (hu : SolvesSmoothTransport d.u d.X)
    (hI : IsPreconnected (I : Set ℝ)) (hs : s ∈ I) (ht : t ∈ I)
    (hstart : (restrictCLM c.u : 𝓓'(U, ℂ)) = m.pull s d.u)
    (hend : m.e t c.z = d.z) : TimeMap c d :=
  ⟨m.e t, m.smooth t, m.inverse t, hend, U, hz, hsub, m.source t, m.maps t,
    hstart.trans (m.pull_eq hu hI hs ht)⟩

end TimeMap

end

section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {V : Opens E} [FiniteDimensional ℝ E]

/-- Restrict a smooth motion at a single time to a time map. The
distributional equality need only hold on some neighborhood. -/
def TimeMap.ofGerm {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
    {c d : AngularData B E} {I : Opens ℝ} (m : SmoothMotion I V d.Ω d.X)
    (t : ℝ) (hi : m.e t c.z = d.z) (h : AgreeNear c.z c.u (m.pull t d.u)) :
    TimeMap c d := by
  let O := h.choose
  have ho : c.z ∈ O ∧ O ≤ c.Ω ∧ O ≤ V ∧ (restrictCLM c.u : 𝓓'(O, ℂ)) =
      restrictCLM (m.pull t d.u) := h.choose_spec
  have hO := ho.2.2.1
  refine ⟨m.e t, m.smooth t, m.inverse t, hi, O, ho.1, ho.2.1,
    fun _ hx ↦ m.source t (hO hx), fun _ hx ↦ m.maps t (hO hx), ho.2.2.2.trans ?_⟩
  unfold SmoothMotion.pull
  rw [restrictCLM_compCLMOfOpenPartialHomeomorph hO (le_refl d.Ω)
    (hU'' := fun _ hx ↦ m.source t (hO hx)) (hUΩ' := fun _ hx ↦ m.maps t (hO hx)),
    restrictCLM_self]

end

end GrassmannianEquidistribution.Microlocal
