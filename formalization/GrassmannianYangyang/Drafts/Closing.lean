import GrassmannianYangyang.Frozen.Geometry.LineProjection
import GrassmannianYangyang.Frozen.Geometry.Admissible
import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
import GrassmannianYangyang.Frozen.Geometry.Liouville
import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Frozen.Geometry.Radial
import GrassmannianYangyang.Frozen.Geometry.OrbitProbability
import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel

noncomputable section
open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000

namespace GrassmannianYangyang.Drafts.Closing
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle 𝓘(ℝ,B) M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M

def Periodic := {z : UnitSphere g | ∃ t > (0:ℝ), geodesicFlow g t z = z}

def NearIdentity (F : ℕ → Diff) :=
  ∀ (x : M) (K : Set B), IsCompact K → K ⊆ (chartAt B x).target →
    (∀ᶠ n in atTop, MapsTo (F n) ((chartAt B x).symm '' K) (chartAt B x).source) ∧
    ∀ k : ℕ, TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ k ((chartAt B x) ∘ F n ∘ (chartAt B x).symm))
      (iteratedFDeriv ℝ k (id : B → B)) atTop K

/-- GE-S1-directions. Reverse the other unit vector over a periodic line. -/
theorem denseDirections
    (h : Dense (lineProjection g '' Periodic g)) : Dense (Periodic g) := by sorry

/-- GE-S1-approx. Convergence in the total tangent bundle. -/
theorem approximate
    (hd : Dense {h : SmoothMetric B M | Dense (Periodic h)}) (z : UnitSphere g) :
    ∃ (h : ℕ → SmoothMetric B M) (w : ∀ n, UnitSphere (h n)) (T : ℕ → ℝ),
      Tendsto h atTop (𝓝 g) ∧ Tendsto (fun n ↦ (w n).val) atTop (𝓝 z.val) ∧
      ∀ n, 0 < T n ∧ geodesicFlow (h n) (T n) (w n) = w n := by sorry

/-- GE-S1-jet. One chart for the whole tail of the sequence. -/
theorem jet
    (z : TM) (hz : z.snd ≠ 0) (w : ℕ → TM) (hw : Tendsto w atTop (𝓝 z)) :
    ∃ (F : ℕ → Diff) (K : Set M), IsCompact K ∧ K ⊆ (chartAt B z.proj).source ∧
      (∀ n, EqOn (F n) id Kᶜ) ∧ NearIdentity F ∧
      ∀ᶠ n in atTop, tangentMap IB IB (F n) z = w n := by sorry

/-- GE-S1-pullback. Exact tangent-map equality and unchanged time. -/
theorem pullback
    (z : UnitSphere g) (h k : ℕ → SmoothMetric B M) (hh : Tendsto h atTop (𝓝 g))
    (F : ℕ → Diff) (hf : NearIdentity F)
    (hp : ∀ n x v w, (k n).inner x v w =
      (h n).inner (F n x) (mfderiv IB IB (F n) x v) (mfderiv IB IB (F n) x w))
    (a : ∀ n, UnitSphere (h n)) (hw : Tendsto (fun n ↦ (a n).val) atTop (𝓝 z.val))
    (he : ∀ n, tangentMap IB IB (F n) z.val = (a n).val)
    (T : ℕ → ℝ) (ht : ∀ n, 0 < T n ∧ geodesicFlow (h n) (T n) (a n) = a n) :
    Tendsto k atTop (𝓝 g) ∧ ∀ n, (k n).inner z.val.proj z.val.snd z.val.snd = 1 ∧
      ∃ w : UnitSphere (k n), w.val = z.val ∧ geodesicFlow (k n) (T n) w = w := by sorry
end GrassmannianYangyang.Drafts.Closing
