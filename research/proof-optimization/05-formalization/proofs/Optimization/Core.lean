module

public import Optimization.Relative

/-!
# Interior along the whole conformal leaf through a metric

A nearby conformal family remains in this core. Relative interior in a saturated space S implies membership in the core.
There is no assertion that different leaves admit the same neighborhood.
-/

@[expose] public noncomputable section
open Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Optimization

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯

/-- The core is not asserted to be open in the ambient space. -/
def Core (A : Set G) : Set G :=
  {g | ∀ᶠ h in 𝓝 g, h ∈ Slice g → h ∈ A}

variable {g : SmoothMetric B M} {A : Set (SmoothMetric B M)}

theorem core_subset : Core A ⊆ A := fun x hx ↦
  (show ∀ᶠ h in 𝓝 x, h ∈ Slice x → h ∈ A from hx).self_of_nhds (mem_slice x)

theorem core_of_tendsto {α : Type*} {l : Filter α} {k : α → G}
    (hg : g ∈ Core A) (hk : Tendsto k l (𝓝 g)) (hs : ∀ᶠ i in l, k i ∈ Slice g) :
    ∀ᶠ i in l, k i ∈ A := by
  filter_upwards [hk.eventually (show ∀ᶠ h in 𝓝 g, h ∈ Slice g → h ∈ A from hg), hs]
    with i hi hj
  exact hi hj

theorem core_near (hg : g ∈ Core A) :
    ∀ᶠ h in 𝓝 g, h ∈ Slice g → h ∈ Core A := by
  have hu : ∀ᶠ h in 𝓝 g, h ∈ Slice g → h ∈ A := hg
  filter_upwards [eventually_eventually_nhds.mpr hu] with h hh hs
  apply Filter.Eventually.mono hh
  intro k hk hks
  obtain ⟨u,rfl⟩ := hks
  exact hk (saturated_slice g h hs u)

theorem relative_core {S : Set G} (hS : Saturated S) (q : S)
    (h : q ∈ interior {x : S | x.val ∈ A}) : q.val ∈ Core A := by
  obtain ⟨W,hsub,hW,hq⟩ := mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp h)
  obtain ⟨V,hV,rfl⟩ := isOpen_induced_iff.mp hW
  change ∀ᶠ k in 𝓝 q.val, k ∈ Slice q.val → k ∈ A
  filter_upwards [hV.mem_nhds (show q.val ∈ V from hq)] with k hk hs
  obtain ⟨u,rfl⟩ := hs
  exact hsub (show (⟨q.val.conformal u, hS q.val q.property u⟩ : S) ∈
    Subtype.val ⁻¹' V from hk)

theorem slice_of_mem {S : Set G} (hS : Saturated S) (hg : g ∈ S) : Slice g ⊆ S := by
  rintro _ ⟨u,rfl⟩
  exact hS g hg u

end Grassmannian.Optimization

