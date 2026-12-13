module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Scalar
import TauCeti.Analysis.Distribution.Gluing

/-!
# Reading a scalar distribution on a whole chart

A chart of the maximal atlas can cross several preferred charts.
Pull back their readings to the overlaps, then glue. The agreement
used here is proved on the test densities of a single distribution.
-/

@[expose] public noncomputable section

open Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]

local notation "IE" => 𝓘(ℝ, E)

namespace ScalarDistribution

open IsManifold Microlocal

variable [MeasurableSpace E] [BorelSpace E] (u : ScalarDistribution E N)
  {c : OpenPartialHomeomorph N E} (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ N)
  (a b : N)

abbrev overlap (c : OpenPartialHomeomorph N E) (a : N) : Opens E :=
  ⟨(c.symm.trans (chartAt E a)).source, (c.symm.trans (chartAt E a)).open_source⟩

local notation "k" => OpenPartialHomeomorph.trans (OpenPartialHomeomorph.symm c) (chartAt E a)

/-- Read a distribution in c via the preferred chart at a. -/
def readIn : 𝓓'(overlap c a, ℂ) :=
  compCLMOfOpenPartialHomeomorph k
    (contDiffOn_symm_trans_of_mem_maximalAtlas hc (chart_mem_maximalAtlas a))
    (fun _ hx ↦ (contDiffAt_symm_trans_symm_of_mem_maximalAtlas hc
      (chart_mem_maximalAtlas a) hx).contDiffWithinAt)
    subset_rfl (fun _ hx ↦ ((k).map_source hx).1) (u.read a)

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
private theorem eq_of_germs {U : Opens E} {s t : 𝓓'(U, ℂ)}
    (h : ∀ x ∈ U, AgreeNear x s t) : s = t := by
  choose W hm hs _ he using fun x : U ↦ h x x.property
  have hw : ⨆ x, W x = U :=
    le_antisymm (iSup_le hs) fun y hy ↦ Opens.mem_iSup.mpr ⟨⟨y, hy⟩, hm _⟩
  exact Distribution.eq_of_forall_restrictCLM_eq hw he

theorem readIn_compatible :
    (restrictCLM (u.readIn hc a) : 𝓓'(overlap c a ⊓ overlap c b, ℂ)) =
      restrictCLM (u.readIn hc b) := by
  apply eq_of_germs
  intro x hx
  have hxa : x ∈ overlap c a := hx.1
  have hxb : x ∈ overlap c b := hx.2
  have hxf : k x ∈ ((chartAt E a).symm.trans (chartAt E b)).source :=
    ⟨(chartAt E a).map_source hxa.2, by
      change (chartAt E a).symm (chartAt E a (c.symm x)) ∈ (chartAt E b).source
      rw [(chartAt E a).left_inv (show c.symm x ∈ (chartAt E a).source from hxa.2)]
      exact hxb.2⟩
  have he : ⇑(c.symm.trans (chartAt E b)) =ᶠ[𝓝 x]
      ((chartAt E a).symm.trans (chartAt E b)) ∘ k := by
    filter_upwards [(overlap c a).isOpen.mem_nhds hxa] with y hy
    exact congrArg (chartAt E b) ((chartAt E a).left_inv hy.2).symm
  have ha : AgreeNear x (u.readIn hc a) (u.readIn hc b) :=
    u.agreeNear_read hxa hxb hxf he
  obtain ⟨W, hw, h₁, h₂, heq⟩ := ha
  have hW := le_inf h₁ h₂
  exact ⟨W, hw, hW, hW, by
    rw [restrictCLM_restrictCLM hW inf_le_left, restrictCLM_restrictCLM hW inf_le_right, heq]⟩

omit [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]
  [MeasurableSpace E] [BorelSpace E] in
private theorem cover (c : OpenPartialHomeomorph N E) :
    ⨆ a, overlap c a = ⟨c.target, c.open_target⟩ :=
  le_antisymm (iSup_le fun _ _ hy ↦ hy.1) fun y hy ↦
    Opens.mem_iSup.mpr ⟨c.symm y, hy, mem_chart_source E _⟩

theorem existsUnique_inChart :
    ∃! v : 𝓓'(⟨c.target, c.open_target⟩, ℂ), ∀ a, restrictCLM v = u.readIn hc a := by
  obtain ⟨T, hT, _⟩ := Distribution.existsUnique_gluing (T := fun i ↦
    (ContinuousLinearMap.toUniformConvergenceCLM _ ℂ _).symm (u.readIn hc i))
    (cover c) (fun i j φ ↦ by
      simpa only [restrictCLM_apply, ContinuousLinearMap.toUniformConvergenceCLM_symm_apply]
        using DFunLike.congr_fun (u.readIn_compatible hc i j) φ)
  let v : 𝓓'(⟨c.target, c.open_target⟩, ℂ) := ContinuousLinearMap.toUniformConvergenceCLM _ ℂ _ T
  have hv (i) : restrictCLM v = u.readIn hc i := by
    ext φ
    rw [restrictCLM_apply]
    exact DFunLike.congr_fun (hT i) φ
  exact ⟨v, hv, fun _ h ↦ Distribution.eq_of_forall_restrictCLM_eq (cover c)
    (fun i ↦ (h i).trans (hv i).symm)⟩

/-- The full distribution in any smooth chart. -/
def inChart (hc : c ∈ maximalAtlas IE ∞ N) : 𝓓'(⟨c.target, c.open_target⟩, ℂ) :=
  (u.existsUnique_inChart hc).choose

theorem restrict_inChart : restrictCLM (u.inChart hc) = u.readIn hc a :=
  (u.existsUnique_inChart hc).choose_spec.1 a

theorem inChart_preferred (a : N) :
    u.inChart (chart_mem_maximalAtlas a) = u.read a := by
  apply Distribution.eq_of_forall_restrictCLM_eq (cover (chartAt E a))
  intro i
  rw [restrict_inChart]
  exact (u.read_change subset_rfl).symm

end ScalarDistribution

end GrassmannianEquidistribution
