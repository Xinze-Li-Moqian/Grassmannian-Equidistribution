module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Homoclinic
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.RadialTransfer
public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Multipliers
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothFamilies
public import GrassmannianEquidistribution.Dynamics.StableManifold.Persistence

/-! # Openness of the three properties in Proposition 3.5 (`prop:density`)

Use the same periodic orbit for hyperbolicity, the negative compact index
test and transversality. No genericity of the perturbed metric is needed.
-/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
variable {g : ℝ → SmoothMetric B M}
variable [Fact (Module.finrank ℝ B = 2)]
local notation "P" => ℝ × ℝ

theorem continued_homoclinic (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (hs : External.SymplecticReturn B M)
    (hg : IsSmoothMetricFamilyOn g univ) (γ : (g 0).flow.PeriodicTrajectory)
    (hh : (g 0).HyperbolicReturn γ.point γ.period)
    (ht : (g 0).HasTransverseHomoclinic γ.point) :
    ∃ x : ℝ → (g 0).Sphere, Tendsto x (𝓝 0) (𝓝 γ.point) ∧ ∀ᶠ s in 𝓝 0,
      ∃ T : ℝ, 0 < T ∧
        (g s).flow T ((g 0).radial (g s) (x s)) = (g 0).radial (g s) (x s) ∧
        (g s).HyperbolicReturn ((g 0).radial (g s) (x s)) T ∧
        (g s).HasTransverseHomoclinic ((g 0).radial (g s) (x s)) := by
  let r := g 0
  have := r.sphere_compact
  let φ := fun s ↦ r.radialFlow (g s)
  let ι := fun z : r.Sphere ↦ (z.val : TM)
  have hf : φ 0 = r.flow := r.radialFlow_self
  have hreg : ∃ e : FlowCoordinates (φ 0) γ.point P, e.Regular (IB).tangent ι ∧
      DiagonalSaddle (e.poincare γ.period) := by
    rw [hf]
    exact r.hyperbolic_saddle hs γ hh
  have hm : ∀ e : FlowCoordinates (φ 0) γ.point P, e.Regular (IB).tangent ι →
      DifferentiableAt ℝ (e.poincare γ.period) 0 →
        ∀ z, Planar.Multiplier (fderiv ℝ (e.poincare γ.period) 0).toLinearMap z → ‖z‖ ≠ 1 := by
    rw [hf]
    exact fun e he hd z hz ↦ hh z ⟨e,⟨he,hd⟩,hz⟩
  obtain ⟨q,ho,h₁,h₂,hx⟩ := ht
  obtain ⟨x,hx0,hc⟩ := EmbeddedFlow.SectionFamily.persistence
    (F := r.embeddedRadial hg) (p := γ.point) (geodesic_section o hg γ.point)
    γ.period_pos (by rw [r.radialFlow_self]; exact γ.apply_period) hreg hm (q := q)
    (by rw [r.radialFlow_self]; exact ho) (by rw [r.radialFlow_self]; exact h₁)
    (by rw [r.radialFlow_self]; exact h₂) (by rw [r.radialFlow_self]; exact hx)
  refine ⟨x,hx0,?_⟩
  filter_upwards [hc] with s hh'
  obtain ⟨⟨T,hp,he,hd⟩,y,hy,hs',hu',ht'⟩ := hh'
  refine ⟨T,hp,?_,r.radial_hyperbolic (g s) he hd,r.radial_homoclinic (g s) hy hs' hu' ht'⟩
  rw [← radial_forward,he]

variable [SecondCountableTopology M]

theorem isOpen_markedHomoclinic_of_orientation (hs : External.SymplecticReturn B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) :
    IsOpen {r : SmoothMetric B M | r.HasMarkedHomoclinic} := by
  apply isOpen_of_smooth_families
  rintro g hg ⟨γ,hh,hn,ht⟩ t ht' hgt
  obtain ⟨x,hx,hc⟩ := continued_homoclinic o hs hg γ hh ht
  have hmem : (g 0).negativeIndex ((g 0).radial (g 0) γ.point) := by
    rwa [radial_self]
  have htest := (hgt.prodMk_nhds (hx.comp ht')).eventually
    ((g 0).isOpen_negativeIndex_joint.mem_nhds (x := (g 0,γ.point)) hmem)
  filter_upwards [ht'.eventually hc,htest] with n hper hneg
  obtain ⟨T,hp,hcl,hyp,htr⟩ := hper
  exact ⟨⟨_,T,hp,hcl,(g (t n)).exists_flow_ne _⟩,hyp,hneg,htr⟩

theorem isOpen_markedHomoclinic (hs : External.SymplecticReturn B M)
    (ho : TauCeti.Orientable IB M) :
    IsOpen {r : SmoothMetric B M | r.HasMarkedHomoclinic} := by
  obtain ⟨o⟩ := orientation_of_orientable ho
  exact isOpen_markedHomoclinic_of_orientation hs o

end GrassmannianEquidistribution.SmoothMetric
