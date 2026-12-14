module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Frozen.Paper.Theorem11
import GrassmannianYangyang.Frozen.Paper.SmoothBaire
import GrassmannianYangyang.Frozen.Paper.DenseDirections
import GrassmannianYangyang.Frozen.Paper.ApproximatePeriodicMarks
import GrassmannianYangyang.Frozen.Paper.RealizeTangentJet
import GrassmannianYangyang.Frozen.Paper.PullbackPeriodicMarks
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Geodesic
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Basic

@[expose] public noncomputable section

open Bundle Filter Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M

/-- Metrics with dense positive-period vectors form a dense set. -/
private theorem densePeriodicMetrics :
    Dense {h : G | Dense {z : UnitSphere h | ∃ t : ℝ, 0 < t ∧ geodesicFlow h t z = z}} := by
  let R : Set G := {h | ∃ γ : ℕ → MarkedOrbit h,
    ProjectedEquidistributed γ (lineProjection h) (lineProbability h) ∧
    Dense (⋃ j : ℕ, lineProjection h '' (geodesicFlow h).orbit (γ j).point)}
  have hR : R ∈ residual G := GrassmannianYangyang.theorem11
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨h, hhU, hhR⟩ := (GrassmannianYangyang.smoothBaire U hu hn (fun _ ↦ R)
    (fun _ ↦ hR)).2.2
  obtain ⟨γ, -, hγ⟩ := mem_iInter.mp hhR 0
  refine ⟨h, hhU, GrassmannianYangyang.denseDirections h (hγ.mono ?_)⟩
  intro ℓ hℓ
  obtain ⟨j, z, hz, rfl⟩ := mem_iUnion.mp hℓ
  obtain ⟨t, rfl⟩ := (geodesicFlow h).mem_orbit_iff.mp hz
  refine ⟨_, ⟨(γ j).period, (γ j).period_pos, ?_⟩, rfl⟩
  rw [(geodesicFlow h).apply_comm, (γ j).apply_period]

/-- Smooth closing at a prescribed unit tangent vector. -/
theorem corollary12
    (g : SmoothMetric B M) (z : UnitSphere g) :
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j : ℕ, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : UnitSphere (k j), u.val = z.val ∧ geodesicFlow (k j) (T j) u = u := by
  obtain ⟨h, w, T, hh, hw, ht⟩ :=
    GrassmannianYangyang.approximatePeriodicMarks g densePeriodicMetrics z
  obtain ⟨F, _, _, _, _, hF, he⟩ :=
    GrassmannianYangyang.realizeTangentJet z.val (g.unit_ne_zero z) (fun n ↦ (w n).val) hw
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  let tail (n : ℕ) := n + N
  have htail : Tendsto tail atTop atTop := tendsto_add_atTop_nat N
  let h' := h ∘ tail
  let F' := F ∘ tail
  let T' := T ∘ tail
  let w' (n : ℕ) : UnitSphere (h' n) := w (tail n)
  let k (n : ℕ) : G := (h' n).pullback (F' n) ((F' n).contMDiff.of_le (by simp))
    (fun x ↦ Function.LeftInverse.injective
      ((F' n).mfderiv_symm_apply_mfderiv_apply (by simp) x))
  have hk (n : ℕ) (x : M) (a b : TangentSpace IB x) :
      (k n).inner x a b = (h' n).inner (F' n x)
        (mfderiv IB IB (F' n) x a) (mfderiv IB IB (F' n) x b) :=
    ContMDiffRiemannianMetric.pullback_inner _ _ _ _ _ _ _
  have hm (n : ℕ) : tangentMap IB IB (F' n) z.val = (w' n).val :=
    hN (n + N) (Nat.le_add_left N n)
  obtain ⟨hkg, hp⟩ := GrassmannianYangyang.pullbackPeriodicMarks g z h' k (hh.comp htail)
    F' (by
      intro x K hK hKs
      obtain ⟨hmap, hunif⟩ := hF x K hK hKs
      exact ⟨htail.eventually hmap, fun m U hU ↦ htail.eventually (hunif m U hU)⟩)
    hk w' (hw.comp htail) hm T' (fun n ↦ ht (tail n))
  exact ⟨k, T', hkg, fun n ↦ ⟨(ht (tail n)).1, hp n⟩⟩

end GrassmannianYangyang.Provider
