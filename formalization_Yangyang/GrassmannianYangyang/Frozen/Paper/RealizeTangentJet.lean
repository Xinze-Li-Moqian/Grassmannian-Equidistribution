module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.RealizeTangentJet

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


/-- GE-S1-jet. One chart for the whole tail of the sequence. -/
theorem realizeTangentJet
    (z : TM) (hz : z.snd ≠ 0) (w : ℕ → TM) (hw : Tendsto w atTop (𝓝 z)) :
    ∃ (F : ℕ → Diff) (K : Set M), IsCompact K ∧ K ⊆ (chartAt B z.proj).source ∧
      (∀ n : ℕ, EqOn (F n) id Kᶜ) ∧ (∀ (x : M) (K : Set B), IsCompact K → K ⊆ (chartAt B x).target →
    (∀ᶠ n in atTop, MapsTo (F n) ((chartAt B x).symm '' K) (chartAt B x).source) ∧
    ∀ k : ℕ, TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ k ((chartAt B x) ∘ F n ∘ (chartAt B x).symm))
      (iteratedFDeriv ℝ k (id : B → B)) atTop K) ∧
      ∀ᶠ n in atTop, tangentMap IB IB (F n) z = w n :=
  Provider.realizeTangentJet z hz w hw

end GrassmannianYangyang
