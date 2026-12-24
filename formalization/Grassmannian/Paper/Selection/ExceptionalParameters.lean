module

public import Grassmannian.Paper.Selection.DegenerateJacobi
public import Grassmannian.Geometry.GeodesicFlow.SquarePerturbation
import Grassmannian.Analysis.ODE.PeriodicJacobi
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A nondegenerate return arbitrarily close to a prescribed return

The coefficient of the Jacobi equation varies affinely along the
unchanged marked curve. Doubling the period avoids choosing a periodic
unit normal on the original surface.
-/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯
local notation "G" => SmoothMetric B M

/-- Except at countably many parameters, the very same tangent vector
has a nondegenerate return at the very same positive time. -/
theorem square_countable_exceptions (z : g.Sphere) {T : ℝ}
    (hT : 0 < T) (hfix : g.flow T z = z) (f : Tests)
    (hf : ∀ t : ℝ, f (g.base (g.flow t z)) = 0)
    (hreg : ∃ t ∈ Ioo (0 : ℝ) T, mfderiv IB 𝓘(ℝ) f (g.base (g.flow t z)) ≠ 0) :
    ∃ A : Set ℝ, A.Countable ∧ ∀ s ∉ A, let h := g.conformal (s • (f * f))
      ∃ w : h.Sphere, w.val = z.val ∧ h.flow T w = w ∧ h.NondegenerateReturn w T := by
  let γ := fun t : ℝ ↦ g.base (g.flow t z)
  let K := fun t : ℝ ↦ g.scalarCurvature (γ t) / 2
  have hγ : Continuous γ := (g.smooth_base_orbit z).continuous
  have hK : Continuous K := (g.continuous_scalarCurvature.comp hγ).div_const _
  obtain ⟨a,ha,hwp⟩ := g.square_weight f
  have hn (t : ℝ) : 0 ≤ (a ∘ γ) t := (hwp (γ t) (hf t)).1
  have hp : ∃ t ∈ Ioo (0 : ℝ) (2 * T), 0 < (a ∘ γ) t := by
    obtain ⟨t,ht,he⟩ := hreg
    exact ⟨t,⟨ht.1,ht.2.trans (by linarith)⟩,(hwp (γ t) (hf t)).2.1 he⟩
  have hcnt := countable_periodic_jacobi (mul_pos two_pos hT) hK (ha.comp hγ) hn hp
  refine ⟨_,hcnt,fun s hs ↦ ?_⟩
  let h := g.conformal (s • (f * f))
  obtain ⟨w,hw,horb⟩ := g.square_same_orbit z f hf s
  have hret : h.flow T w = w := Subtype.ext ((horb T).trans
    ((congrArg Subtype.val hfix).trans hw.symm))
  refine ⟨w,hw,hret,?_⟩
  by_contra hd
  obtain ⟨j,hj,he,hnz,hv,hdv⟩ := jacobi_of_degenerate_return h w hret hd
  apply hs
  refine ⟨j,hj,fun t ↦ ?_,hnz,hv,hdv⟩
  have hbase : h.base (h.flow t w) = γ t := congrArg TotalSpace.proj (horb t)
  have hcurv : h.scalarCurvature (γ t) / 2 = K t - s * (a ∘ γ) t :=
    (hwp (γ t) (hf t)).2.2 s
  rw [he, hbase, hcurv]

/-- Lemma 3.1 after constructing a common defining function. Every marked
arclength orbit keeps its parametrization, with one parameter for the family. -/
theorem simultaneous_square_perturbation {ι : Type*} [Countable ι]
    (z : ι → g.Sphere) (T : ι → ℝ) (hT : ∀ i, 0 < T i)
    (hfix : ∀ i, g.flow (T i) (z i) = z i) (f : Tests)
    (hf : ∀ i t, f (g.base (g.flow t (z i))) = 0)
    (hreg : ∀ i, ∃ t ∈ Ioo (0 : ℝ) (T i), mfderiv IB 𝓘(ℝ) f (g.base (g.flow t (z i))) ≠ 0)
    {U : Set G} (hU : U ∈ 𝓝 g) :
    ∃ s : ℝ, let h := g.conformal (s • (f * f))
      h ∈ U ∧ ∀ i, ∃ w : h.Sphere,
        (∀ t, (h.flow t w).val = (g.flow t (z i)).val) ∧ h.NondegenerateReturn w (T i) := by
  choose A hA hgood using fun i ↦ square_countable_exceptions g (z i) (hT i) (hfix i) f (hf i)
    (hreg i)
  have hcnt : (⋃ i, A i).Countable := Set.countable_iUnion hA
  have hnear : ∀ᶠ s : ℝ in 𝓝 0, g.conformal (s • (f * f)) ∈ U := by
    apply (g.continuous_conformal_ray (f * f)).continuousAt.preimage_mem_nhds
    rwa [zero_smul, g.conformal_zero]
  obtain ⟨s, hs, hsU⟩ := ((mem_closure_iff_frequently.mp (hcnt.dense_compl ℝ 0)).and_eventually
    hnear).exists
  refine ⟨s, hsU, fun i ↦ ?_⟩
  obtain ⟨w, hw, -, hnd⟩ := hgood i s (fun hm ↦ hs (mem_iUnion.mpr ⟨i, hm⟩))
  obtain ⟨v, hv, hsame⟩ := g.square_same_orbit (z i) f (hf i) s
  have he : v = w := Subtype.ext (hv.trans hw.symm)
  exact ⟨w, he ▸ hsame, hnd⟩

/-- A perturbation in the prescribed smooth neighbourhood. Equality of
points is in the fixed ambient tangent bundle. -/
theorem square_return_near (z : g.Sphere) {T : ℝ}
    (hT : 0 < T) (hfix : g.flow T z = z) (f : Tests)
    (hf : ∀ t : ℝ, f (g.base (g.flow t z)) = 0)
    (hreg : ∃ t ∈ Ioo (0 : ℝ) T, mfderiv IB 𝓘(ℝ) f (g.base (g.flow t z)) ≠ 0)
    {U : Set G} (hU : U ∈ 𝓝 g) :
    ∃ h ∈ U, ∃ w : h.Sphere, w.val = z.val ∧ h.flow T w = w ∧ h.NondegenerateReturn w T := by
  obtain ⟨A,hA,hgood⟩ := square_countable_exceptions g z hT hfix f hf hreg
  have hev : ∀ᶠ s : ℝ in 𝓝 0, g.conformal (s • (f * f)) ∈ U := by
    apply (g.continuous_conformal_ray (f * f)).continuousAt.preimage_mem_nhds
    rwa [zero_smul, g.conformal_zero]
  obtain ⟨s,hs,hs'⟩ := ((mem_closure_iff_frequently.mp (hA.dense_compl ℝ 0)).and_eventually
    hev).exists
  exact ⟨_,hs',hgood s hs⟩

end Grassmannian.Surfaces.Alternative
