module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
import GrassmannianYangyang.Provider.Paper.FermiControls

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

open Bundle CovariantDerivative TauCeti TauCeti.Manifold ContMDiffRiemannianMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)

local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

/-- Signed conformal controls on an isolated arclength arc, chosen before
the coefficients. The normal coordinate follows a unit normal geodesic. -/
theorem fermiControls (γ : MarkedOrbit g) {m : ℕ} [NeZero m]
    (I : Set ℝ) (hi : IsOpen I) (hi' : I ⊆ Ioo 0 γ.period)
    (χ : Fin m → ℝ → ℝ)
    (hb : ∀ i : Fin m, Function.Periodic (χ i) γ.period ∧ ContDiff ℝ ∞ (χ i) ∧
      (∀ t : ℝ, 0 ≤ χ i t) ∧ tsupport (χ i) ∩ Ico 0 γ.period ⊆ I) :
    let c := fun t : ℝ ↦ (g.flow t γ.point).val.proj
    (∀ s ∈ I, ∀ t ∈ Ico 0 γ.period, c s = c t → s = t) →
    ∃ f : Fin m → Tests,
      (∀ (i : Fin m) (t : ℝ), (χ i t = 0 ∧ ∀ᶠ x in 𝓝 (c t), f i x = 0) ∨
        ∃ F : ℝ × ℝ → M, (∀ᶠ p in 𝓝 (t, 0), ContMDiffAt 𝓘(ℝ, ℝ × ℝ) IB ∞ F p) ∧
          (∀ᶠ s in 𝓝 t, F (s, 0) = c s ∧ ∃ z : g.Sphere,
            (∀ᶠ r in 𝓝 (0 : ℝ), F (s, r) = (g.flow r z).val.proj)) ∧
          (∀ᶠ p in 𝓝 (t, 0), f i (F p) = -(p.2 ^ 2) * χ i p.1 / 2) ∧
          ∀ᶠ s in 𝓝 t, let L := mfderiv 𝓘(ℝ, ℝ × ℝ) IB F (s, 0);
          g.inner _ (L (0, 1)) (L (0, 1)) = 1 ∧ g.inner _ (L (1, 0)) (L (0, 1)) = 0) ∧
      ∀ (ε : Fin m → ℝ) (t : ℝ),
        let x := c t
        let u := ∑ i, ε i • f i
        let h := conformalFamily g f ε
        let G := fun k : SmoothMetric B M ↦ k.toNondegenerateMetric.chartMetric x
        u x = 0 ∧ mfderiv IB 𝓘(ℝ) u x = 0 ∧
        G h (chartAt B x x) = G g (chartAt B x x) ∧
        fderiv ℝ (G h) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x) ∧
        h.scalarCurvature x / 2 = g.scalarCurvature x / 2 + ∑ i, ε i * χ i t :=
  Provider.fermiControls g γ I hi hi' χ hb

end GrassmannianYangyang
