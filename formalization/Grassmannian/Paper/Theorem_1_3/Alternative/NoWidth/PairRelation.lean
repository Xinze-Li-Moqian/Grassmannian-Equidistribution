module

public import Grassmannian.Dynamics.Contact.Band.Basic
public import Grassmannian.Paper.Theorem_1_3.Alternative.OpenReturns
public import Grassmannian.Geometry.Liouville.RadialFlow
public import Grassmannian.Topology.ResidualHits
public import Grassmannian.MeasureTheory.Probability.Borel

/-! Simultaneous observations at a common time, with no time bound. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

section Topology

/-- A lower semicontinuous family of sets has the sequential upper
closed-graph property at every point of a residual set, after closure. -/
theorem generic_closed_limits {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology Y] (A : X → Set Y)
    (ho : ∀ W : Set Y, IsOpen W → IsOpen {x | ∃ y ∈ A x, y ∈ W}) :
    ∀ᶠ x in residual X, ∀ (u : ℕ → X) (v : ℕ → Y) (y : Y), Tendsto u atTop (𝓝 x) →
      Tendsto v atTop (𝓝 y) → (∀ᶠ n in atTop, v n ∈ A (u n)) → y ∈ closure (A x) := by
  let H := fun W : Set Y ↦ {x | ∃ y ∈ A x, y ∈ W}
  obtain ⟨b,hb,_,hbase⟩ := exists_countable_basis Y
  have h : ∀ᶠ x in residual X, ∀ W ∈ b, x ∈ closure (H W) ↔ x ∈ H W :=
    (eventually_countable_ball hb).mpr fun W hW ↦
      eventuallyEqSet_iff.mp (closure_residualEq (ho W (hbase.isOpen hW)).isLocallyClosed)
  filter_upwards [h] with x hx u v y hu hv ha
  rw [mem_closure_iff]
  intro V hV hy
  obtain ⟨W,hW,hw,hWV⟩ := hbase.mem_nhds_iff.mp (hV.mem_nhds hy)
  have hp : x ∈ closure (H W) := by
    apply isClosed_closure.mem_of_tendsto hu
    filter_upwards [ha, hv.eventually ((hbase.isOpen hW).mem_nhds hw)] with n hn hn'
    exact subset_closure ⟨v n,hn,hn'⟩
  obtain ⟨z,hz,hzW⟩ := (hx W hW).mp hp
  exact ⟨z,hWV hzW,hz⟩

abbrev Quad (Q : Type*) := (Q × Q) × Q × Q

def observations {Q : Type*} [TopologicalSpace Q] (φ : Flow ℝ Q) : Set (Quad Q) :=
  {a | ∃ t : ℝ, φ t a.1.1 = a.2.1 ∧ φ t a.1.2 = a.2.2}

end Topology

local notation "G" => SmoothMetric B M

def PairStable (g : G) : Prop :=
  ∀ (h : ℕ → G) (t : ℕ → ℝ) (x y z w : g.Sphere),
    Tendsto h atTop (𝓝 g) →
    Tendsto (fun n ↦ g.radialFlow (h n) (t n) x) atTop (𝓝 z) →
    Tendsto (fun n ↦ g.radialFlow (h n) (t n) y) atTop (𝓝 w) →
      ((x,y),z,w) ∈ closure (observations g.flow)

open Surfaces.Alternative

private theorem ref_flow (r g h : G) (t : ℝ) (x : g.Sphere) :
    r.radialFlow h t (g.radial r x) = g.radial r (g.radialFlow h t x) := by
  rw [r.radialFlow_apply, g.radialFlow_apply, radial_comp, radial_comp]

private theorem change_reference (r g : G) {x y z w : g.Sphere}
    (h : ((g.radial r x,g.radial r y),g.radial r z,g.radial r w) ∈
      closure (observations (r.radialFlow g))) :
    ((x,y),z,w) ∈ closure (observations g.flow) := by
  let f : Quad r.Sphere → Quad g.Sphere := fun a ↦
    ((r.radial g a.1.1,r.radial g a.1.2),r.radial g a.2.1,r.radial g a.2.2)
  have hc : Continuous f := by unfold f; fun_prop
  have he : ∀ a ∈ observations (r.radialFlow g), f a ∈ observations g.flow := by
    rintro ⟨⟨a,b⟩,c,d⟩ ⟨t,ht,ht'⟩
    refine ⟨t,?_,?_⟩
    · change g.flow t (r.radial g a) = r.radial g c
      change r.radialFlow g t a = c at ht
      rw [← ht, r.radialFlow_apply, radial_comp,g.radial_self]
    · change g.flow t (r.radial g b) = r.radial g d
      change r.radialFlow g t b = d at ht'
      rw [← ht', r.radialFlow_apply, radial_comp,g.radial_self]
  have hh := map_mem_closure hc h he
  simpa only [f, radial_comp,g.radial_self] using hh

private theorem open_observation_hits {X Q : Type*} [TopologicalSpace X] [TopologicalSpace Q]
    (φ : X → Flow ℝ Q) (hc : ∀ t, Continuous (fun a : X × Q ↦ φ a.1 t a.2))
    (W : Set (Quad Q)) (hW : IsOpen W) : IsOpen {g | ∃ y ∈ observations (φ g), y ∈ W} := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro g ⟨⟨⟨x,y⟩,z,w⟩,⟨t,ht,ht'⟩,hw⟩
  have hc' (q : Q) : Continuous (fun g : X ↦ φ g t q) :=
    (hc t).comp (f := fun a : X ↦ (a,q)) (continuous_id.prodMk continuous_const)
  have hmem : ((x,y),φ g t x,φ g t y) ∈ W := by
    change φ g t x = z at ht
    change φ g t y = w at ht'
    rwa [ht, ht']
  have htend : Continuous (fun g : X ↦ ((x,y),φ g t x,φ g t y)) :=
    continuous_const.prodMk ((hc' x).prodMk (hc' y))
  filter_upwards [(htend.continuousAt (x := g)).preimage_mem_nhds (hW.mem_nhds hmem)] with h hh
  exact ⟨((x,y),φ h t x,φ h t y), ⟨t,rfl,rfl⟩,hh⟩

set_option maxHeartbeats 500000 in
theorem genericPairStable [SecondCountableTopology M] : ∀ᶠ g : G in residual G, PairStable g := by
  by_cases hG : Nonempty G
  case neg => exact Eventually.of_forall fun g ↦ (hG ⟨g⟩).elim
  obtain ⟨r⟩ := hG
  let _ : SecondCountableTopology r.Sphere := r.sphereSecondCountable
  let A := fun g : G ↦ observations (r.radialFlow g)
  have ho := open_observation_hits (X := G) (Q := r.Sphere) r.radialFlow r.continuous_radial_time
  filter_upwards [generic_closed_limits A ho] with g hlim h t x y z w hh hz hw
  apply change_reference r g
  let v : ℕ → Quad r.Sphere := fun n ↦ ((g.radial r x,g.radial r y),
    g.radial r (g.radialFlow (h n) (t n) x),g.radial r (g.radialFlow (h n) (t n) y))
  apply hlim h v _ hh
  · exact tendsto_const_nhds.prodMk_nhds
      ((((g.radial r).continuous.tendsto _).comp hz).prodMk_nhds
        (((g.radial r).continuous.tendsto _).comp hw))
  · exact Eventually.of_forall fun n ↦ ⟨t n,ref_flow ..,ref_flow ..⟩

end Grassmannian.NoWidth
