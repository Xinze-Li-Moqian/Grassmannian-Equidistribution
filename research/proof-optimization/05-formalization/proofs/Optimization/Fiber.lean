module
public import Optimization.Separation
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Bases

/-!
# Oriented orbit closures, fixed and moving
Current data are recorded by their real test evaluations. The equations
below apply to either ordered or unordered endpoints. Continuity is needed
only along the graph. Convexity of the projected fiber is kept explicit.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Comparison

variable {X D M I : Type*} [TopologicalSpace X] [TopologicalSpace D]
  [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]

local notation "P" => ProbabilityMeasure M
local notation "A" => C(M, ℝ)

/-- One exceptional set works for every convergent sequence in the moving
orbit closure, independently of the target probability. -/
theorem generic_closed_graph [SecondCountableTopology D] (K : X → Set D)
    (hc : ∀ x, IsClosed (K x))
    (ho : ∀ V : Set D, IsOpen V → IsOpen {x | ∃ y ∈ K x, y ∈ V}) :
    ∀ᶠ x in residual X, ∀ (u : ℕ → X) (p : ℕ → D), Tendsto u atTop (𝓝 x) →
      (∀ n, p n ∈ K (u n)) → ∀ y, Tendsto p atTop (𝓝 y) → y ∈ K x := by
  let H := fun V : Set D ↦ {x | ∃ y ∈ K x, y ∈ V}
  obtain ⟨b,hb,_,hbase⟩ := exists_countable_basis D
  have ht : ∀ᶠ x in residual X, ∀ V ∈ b, x ∈ closure (H V) ↔ x ∈ H V :=
    (eventually_countable_ball hb).mpr fun V hV ↦
      eventuallyEqSet_iff.mp (closure_residualEq (ho V (hbase.isOpen hV)).isLocallyClosed)
  filter_upwards [ht] with x hx u p hu hp y hy
  by_contra hn
  obtain ⟨V,hV,hv,hs⟩ := hbase.mem_nhds_iff.mp ((hc x).isOpen_compl.mem_nhds hn)
  have hcl : x ∈ closure (H V) := mem_closure_of_tendsto hu
    ((hy.eventually ((hbase.isOpen hV).eventually_mem hv)).mono fun n h ↦ ⟨p n,hp n,h⟩)
  obtain ⟨z,hz,hzV⟩ := (hx V hV).mp hcl
  exact (hs hzV) hz

/-- What must come from geometry for a single test F. The t_n are positive,
the m_n are comparison marginals, the p_n are selected lifts, and the
rescaled currents converge coordinate by coordinate to the target. -/
def RayData (proj : D → P) (K : X → Set D) (J : X → D → I → ℝ)
    (x : X) (a : P) (β : I → ℝ) (F : A) : Prop :=
  ∃ (u : ℕ → X) (p : ℕ → D) (m : ℕ → P) (t b : ℕ → ℝ),
    Tendsto u atTop (𝓝 x) ∧ (∀ n, p n ∈ K (u n)) ∧
    (∀ n, 0 < t n) ∧ Tendsto t atTop (𝓝 0) ∧ (∀ n, 0 < b n) ∧
    Tendsto m atTop (𝓝 a) ∧
    (∀ n, b n ≤ momentExp (m n) F (-(t n))) ∧
    (∀ n, 1 ≤ b n * momentExp (proj (p n)) F (t n)) ∧
    ∀ i, Tendsto (fun n ↦ b n * J (u n) (p n) i) atTop (𝓝 (β i))

def fiber (K : Set D) (J : D → I → ℝ) (β : I → ℝ) := {p ∈ K | J p = β}

/-- The same proof covers reverse selection at a fixed metric (take X to
be a singleton) and forward selection at a closed-graph point. -/
theorem recover_fiber [HasOuterApproxClosed M] [CompactSpace D] [FirstCountableTopology D]
    (proj : D → P) (hproj : Continuous proj) (K : X → Set D) (J : X → D → I → ℝ)
    (x : X) (a : P) (β : I → ℝ)
    (hgraph : ∀ (u : ℕ → X) (p : ℕ → D), Tendsto u atTop (𝓝 x) →
      (∀ n, p n ∈ K (u n)) → ∀ y, Tendsto p atTop (𝓝 y) → y ∈ K x)
    (hJ : ∀ (u : ℕ → X) (p : ℕ → D), Tendsto u atTop (𝓝 x) →
      (∀ n, p n ∈ K (u n)) → ∀ y ∈ K x, Tendsto p atTop (𝓝 y) →
      ∀ i, Tendsto (fun n ↦ J (u n) (p n) i) atTop (𝓝 (J x y i)))
    (hc : IsCompact (fiber (K x) (J x) β))
    (hv : Convex ℝ ((functional ∘ proj) '' fiber (K x) (J x) β))
    {T : Set A} (hd : Dense T) (data : ∀ F ∈ T, RayData proj K J x a β F) :
    ∃ p ∈ K x, J x p = β ∧ proj p = a := by
  suffices ∃ p ∈ fiber (K x) (J x) β, proj p = a by
    obtain ⟨p,⟨hp,hj⟩,ha⟩ := this
    exact ⟨p,hp,hj,ha⟩
  refine simultaneous proj hproj hc hv a hd ?_
  intro F hF
  obtain ⟨u,p,m,t,b,hu,hp,ht,ht0,hb,hm0,h1,h2,h3⟩ := data F hF
  refine ⟨p,m,t,b,ht,ht0,hb,hm0,h1,h2,?_⟩
  intro φ hφ y hy
  have hu' := hu.comp hφ.tendsto_atTop
  have hp' : ∀ n, (p ∘ φ) n ∈ K ((u ∘ φ) n) := fun n ↦ hp (φ n)
  have hmem := hgraph _ _ hu' hp' y hy
  refine ⟨hmem,funext fun i ↦ ?_⟩
  have hj := hJ _ _ hu' hp' y hmem hy i
  have hlim := (scales F ht ht0 hb h1 h2).comp hφ.tendsto_atTop
  simpa only [one_mul] using tendsto_nhds_unique (hlim.mul hj) ((h3 i).comp hφ.tendsto_atTop)

/-- Fixed metric form. Neither a residual set nor a moving closure is used.
The raw data are precisely the normalized-current convergence and the two
length inequalities. -/
theorem recover_fixed [HasOuterApproxClosed M] [CompactSpace D] [FirstCountableTopology D]
    (proj : D → P) (hproj : Continuous proj) (K : Set D) (hk : IsClosed K)
    (J : D → I → ℝ) (hJ : ContinuousOn J K)
    (a : P) (β : I → ℝ)
    (hv : Convex ℝ ((functional ∘ proj) '' fiber K J β))
    {T : Set A} (hd : Dense T)
    (data : ∀ F ∈ T, ∃ (p : ℕ → D) (m : ℕ → P) (t b : ℕ → ℝ),
      (∀ n, p n ∈ K) ∧ (∀ n, 0 < t n) ∧ Tendsto t atTop (𝓝 0) ∧
      (∀ n, 0 < b n) ∧ Tendsto m atTop (𝓝 a) ∧
      (∀ n, b n ≤ momentExp (m n) F (-(t n))) ∧
      (∀ n, 1 ≤ b n * momentExp (proj (p n)) F (t n)) ∧
      ∀ i, Tendsto (fun n ↦ b n * J (p n) i) atTop (𝓝 (β i))) :
    ∃ p ∈ K, J p = β ∧ proj p = a := by
  have hc : IsCompact (fiber K J β) := by
    change IsCompact (K ∩ J ⁻¹' {β})
    exact (hJ.preimage_isClosed_of_isClosed hk isClosed_singleton).isCompact
  refine recover_fiber proj hproj (fun _ : Unit ↦ K) (fun _ ↦ J) () a β ?_ ?_ hc hv hd ?_
  · intro _ p _ hp y hy
    exact hk.mem_of_tendsto hy (Eventually.of_forall hp)
  · intro _ p _ hp y hy hlim i
    exact tendsto_pi_nhds.mp ((hJ y hy).tendsto.comp
      (tendsto_nhdsWithin_iff.mpr ⟨hlim,Eventually.of_forall hp⟩)) i
  · intro F hF
    obtain ⟨p,m,t,b,hp,ht,ht0,hb,hm0,h1,h2,h3⟩ := data F hF
    exact ⟨fun _ ↦ (),p,m,t,b,tendsto_const_nhds,hp,ht,ht0,hb,hm0,h1,h2,h3⟩

end Grassmannian.Optimization.Comparison

