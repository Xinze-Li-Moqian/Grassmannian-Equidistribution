module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.PullbackPeriodicMarks

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle 𝓘(ℝ,B) M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M


/-- GE-S1-pullback. Exact tangent-map equality and unchanged time. -/
theorem pullbackPeriodicMarks
    (z : UnitSphere g) (h k : ℕ → SmoothMetric B M) (hh : Tendsto h atTop (𝓝 g))
    (F : ℕ → Diff) (hf : (∀ (x : M) (K : Set B), IsCompact K → K ⊆ (chartAt B x).target →
    (∀ᶠ n in atTop, MapsTo (F n) ((chartAt B x).symm '' K) (chartAt B x).source) ∧
    ∀ k : ℕ, TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ k ((chartAt B x) ∘ F n ∘ (chartAt B x).symm))
      (iteratedFDeriv ℝ k (id : B → B)) atTop K))
    (hp : ∀ (n : ℕ) (x : M) (v w : TangentSpace IB x), (k n).inner x v w =
      (h n).inner (F n x) (mfderiv IB IB (F n) x v) (mfderiv IB IB (F n) x w))
    (a : ∀ n : ℕ, UnitSphere (h n)) (hw : Tendsto (fun n ↦ (a n).val) atTop (𝓝 z.val))
    (he : ∀ n : ℕ, tangentMap IB IB (F n) z.val = (a n).val)
    (T : ℕ → ℝ) (ht : ∀ n : ℕ, 0 < T n ∧ geodesicFlow (h n) (T n) (a n) = a n) :
    Tendsto k atTop (𝓝 g) ∧ ∀ n : ℕ, (k n).inner z.val.proj z.val.snd z.val.snd = 1 ∧
      ∃ w : UnitSphere (k n), w.val = z.val ∧ geodesicFlow (k n) (T n) w = w :=
  Provider.pullbackPeriodicMarks g z h k hh F hf hp a hw he T ht

end GrassmannianYangyang
