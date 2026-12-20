module
public import Optimization.Prescribed
import Optimization.MetricBasis
import Grassmannian.Paper.Theorem_1_2.Rescaling
import Grassmannian.Paper.Theorem_1_3.Alternative.OpenReturns
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Exact vector closing for a residual set of rays
An endpoint chart is used at the dense set of adjustable marked rays.
The density of the marked rays for generic conformal metrics will be
provided by the earlier selection theorem.
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Optimization
open Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
local notation "G" => SmoothMetric B M

/-- The equality of tangent vectors is in the original tangent bundle.
An actual positive nondegenerate return is part of the conclusion. -/
def ExactRay (r : G) (z : r.Sphere) (q : Slice r) : Prop :=
  ∃ k : ℕ → Slice r, Tendsto (fun n ↦ (k n).val) atTop (𝓝 q.val) ∧
    ∀ n, ∃ w : (k n).val.Sphere, w.val = (r.radial q.val z).val ∧
      w ∈ NondegenerateVectors (k n).val

theorem exact_of_dense {r : G} (z : r.Sphere)
    (hd : Dense {h : Slice r | Returns h.val (r.radial h.val z)})
    (q : Slice r) : ExactRay r z q := by
  let _ := complete_slice r
  let g := q.val
  let v := r.radial g z
  let E := {h : Slice r | ∃ w : h.val.Sphere, w.val = v.val ∧ w ∈ NondegenerateVectors h.val}
  have hq : q ∈ closure E := by
    rw [mem_closure_iff]
    intro U hU hu
    obtain ⟨V,hV,rfl⟩ := isOpen_induced_iff.mp hU
    obtain ⟨F,hF,hfg,hunit⟩ := g.exists_normalization v
    have hq' : F g ∈ V := by rw [hfg]; exact hu
    obtain ⟨p,hp,hret⟩ := (mem_closure_iff.mp (hd q)) _
      (hV.preimage (hF.comp continuous_subtypeVal)) hq'
    let k := F p.val
    obtain ⟨hv,c,hc,he⟩ := hunit p.val
    have hk : k ∈ Slice r := by
      have : F p.val ∈ Slice p.val := by rw [he]; exact const_scale p.val hc
      exact slice_of_mem (saturated_slice r) p.property this
    have hper : Returns k (p.val.radial k (r.radial p.val z)) := by
      change Returns (F p.val) (p.val.radial (F p.val) (r.radial p.val z))
      rw [he]
      exact rescale_returns _ _ hret hc
    rw [radial_comp,← radial_comp r g k z] at hper
    have hv' : (g.radial k v).val = v.val := by
      change k.normalizeVector v.val = v.val
      change k.inner v.val.proj v.val.snd v.val.snd = 1 at hv
      simp [SmoothMetric.normalizeVector,hv]
    obtain ⟨T,hT,hfix⟩ := hper
    obtain ⟨h,hh,hS,w,hw,ht,hnd⟩ := perturb_relative (saturated_slice r)
      k hk (g.radial k v) hT hfix (hV.mem_nhds hp)
    exact ⟨⟨h,hS⟩,hh,w,hw.trans hv',T,hT,ht,hnd⟩
  obtain ⟨k,hk,ht⟩ := mem_closure_iff_seq_limit.mp hq
  exact ⟨k,(continuous_subtypeVal.tendsto q).comp ht,hk⟩

/-- The residual set of initial rays works simultaneously at every metric
of the prescribed conformal class. -/
theorem residual_exact (r : G) [SecondCountableTopology (Slice r)]
    (hd : Dense {g : Slice r | Dense (NondegenerateVectors g.val)})
    (hchart : ∀ g : Slice r, ∀ z : r.Sphere,
      r.radial g.val z ∈ NondegenerateVectors g.val → EndpointChart r g.val z) :
    ∀ᶠ z in residual r.Sphere, ∀ q : Slice r, ExactRay r z q := by
  let H := fun U : Set (Slice r) ↦ {z : r.Sphere | ∃ q ∈ U, Returns q.val (r.radial q.val z)}
  have hopen (U : Set (Slice r)) (hU : IsOpen U) (hne : U.Nonempty) : Dense (interior (H U)) := by
    obtain ⟨q,hq,hqU⟩ := hd.exists_mem_open hU hne
    apply (Dense.preimage hq (r.radial q.val).isOpenMap).mono
    intro d hd'
    obtain ⟨k,hk,hret⟩ := vary_ray (hchart q d hd')
    obtain ⟨V,hV,rfl⟩ := isOpen_induced_iff.mp hU
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [hk.eventually (hV.eventually_mem hqU),hret] with z hz h
    exact ⟨⟨k z,slice_of_mem (saturated_slice r) q.property h.1⟩,hz,h.2⟩
  obtain ⟨b,hb,hnot,hbase⟩ := exists_countable_basis (Slice r)
  have ht : ∀ᶠ z in residual r.Sphere, ∀ V ∈ b, z ∈ interior (H V) :=
    (eventually_countable_ball hb).mpr fun V hv ↦ residual_of_dense_open isOpen_interior
       (hopen _ (hbase.isOpen hv) (Set.ne_empty_iff_nonempty.mp (by rintro rfl; exact hnot hv)))
  filter_upwards [ht] with z hz q
  refine exact_of_dense z ?_ q
  intro g
  rw [mem_closure_iff]
  intro U hU hg
  obtain ⟨V,hv,hgv,hs⟩ := hbase.mem_nhds_iff.mp (hU.mem_nhds hg)
  obtain ⟨p,hp,hr⟩ := interior_subset (hz V hv)
  exact ⟨p, hs hp,hr⟩

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

theorem conformal_exact12 {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W)
    (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
       atTop (𝓝 (c * √(g.area.mass : ℝ))))
    (r : G)
    (hchart : ∀ g : Slice r, ∀ z : r.Sphere,
      r.radial g.val z ∈ NondegenerateVectors g.val → EndpointChart r g.val z) :
    ∀ᶠ z in residual r.Sphere, ∀ q : Slice r, ExactRay r z q := by
  let _ := metric_second_countable B M
  let _ := baire_slice r
  exact residual_exact r (dense_of_mem_residual (conformal_dense hmm hreal hweyl r)) hchart

end Grassmannian.Optimization

