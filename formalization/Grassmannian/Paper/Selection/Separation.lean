module

public import Grassmannian.Paper.Selection.AdmissibleMetrics
public import Grassmannian.Paper.Preliminaries.OrbitHull
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import Grassmannian.Paper.Preliminaries.PrimitivePersistence
import Grassmannian.Paper.Preliminaries.ReturnReversal
import all Grassmannian.MeasureTheory.InvariantMeasures.Separation
import all Grassmannian.Paper.Preliminaries.ExtendTests
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Topology.ContinuousMap.Compact

/-! Proposition 3.8. Separation is applied within the closed convex hull
of the primitive nondegenerate orbital probabilities. -/

@[expose] public noncomputable section

open Filter MeasureTheory Set Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯

private abbrev Regular (g : G) (γ : g.flow.PeriodicTrajectory) : Prop :=
  γ.period = γ.primitive.period ∧ g.NondegenerateReturn γ.point γ.period

private abbrev RegularVectors (g : G) : Set g.Sphere :=
  {z | ∃ γ : g.flow.PeriodicTrajectory, γ.point = z ∧ Regular g γ}

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private theorem shifted_regular (g : G) (γ : g.flow.PeriodicTrajectory) (hγ : Regular g γ) (s : ℝ) :
    g.flow s γ.point ∈ RegularVectors g := by
  have hs (t : ℝ) : g.flow t (g.flow s γ.point) = g.flow s (g.flow t γ.point) := by
    rw [← g.flow.map_add, ← g.flow.map_add, add_comm t s]
  have hT : g.flow γ.period (g.flow s γ.point) = g.flow s γ.point := by
    rw [hs, γ.apply_period]
  let δ : g.flow.PeriodicTrajectory :=
    ⟨g.flow s γ.point, γ.period, γ.period_pos, hT, g.exists_flow_ne _⟩
  refine ⟨δ, rfl, (period_eq_primitive_iff g δ).mpr ?_,
    nondegenerateReturn_flow g s hγ.2⟩
  intro t ht hlt he
  change g.flow t (g.flow s γ.point) = g.flow s γ.point at he
  rw [hs] at he
  have hfix : g.flow t γ.point = γ.point :=
    (g.flow.toHomeomorph s).injective he
  exact (period_eq_primitive_iff g γ).mp hγ.1 t ht hlt hfix

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private theorem reversed_regular (g : G) {z : g.Sphere} (hz : z ∈ RegularVectors g) :
    g.reverse z ∈ RegularVectors g := by
  obtain ⟨γ, rfl, hprim, hnd⟩ := hz
  have hneg (t : ℝ) (h : g.flow t γ.point = γ.point) : g.flow (-t) γ.point = γ.point := by
    simpa only [← g.flow.map_add, neg_add_cancel, Flow.map_zero_apply] using
      congrArg (g.flow (-t)) h.symm
  have hT : g.flow γ.period (g.reverse γ.point) = g.reverse γ.point := by
    rw [g.flow_reverse, hneg _ γ.apply_period]
  let δ : g.flow.PeriodicTrajectory :=
    ⟨g.reverse γ.point, γ.period, γ.period_pos, hT, g.exists_flow_ne _⟩
  refine ⟨δ, rfl, (period_eq_primitive_iff g δ).mpr ?_,
    nondegenerateReturn_reverse g γ.apply_period hnd⟩
  intro t ht hlt he
  have hh : g.flow (-t) γ.point = γ.point := g.reverse_involutive.injective
    (by simpa [δ, g.flow_reverse] using he)
  have hfix : g.flow t γ.point = γ.point := by simpa using hneg (-t) hh
  exact (period_eq_primitive_iff g γ).mp hprim t ht hlt hfix

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private theorem orbit_regular_mem (g : G) (γ : g.flow.PeriodicTrajectory) (hγ : Regular g γ) :
    symmetrizedOrbit g.reverse γ ∈ invariantSupported g.flow g.reverse
      (closure (RegularVectors g)) := by
  let _ : CompactSpace g.Sphere := g.sphere_compact
  let _ : SecondCountableTopology g.Sphere := g.sphereSecondCountable
  refine ⟨symmetrizedOrbit_flow g.reverse γ g.flow_reverse,
    symmetrizedOrbit_reversal g.reverse γ g.reverse_involutive, ?_⟩
  apply (support_subset_iff_integrals_vanish isClosed_closure _).mpr
  intro F hF
  have h₁ (t : ℝ) : F (g.flow t γ.point) = 0 :=
    hF (subset_closure (shifted_regular g γ hγ t))
  have h₂ (t : ℝ) : F (g.reverse (g.flow t γ.point)) = 0 :=
    hF (subset_closure (reversed_regular g (shifted_regular g γ hγ t)))
  simp only [integral_symmetrizedOrbit, h₁, h₂, intervalIntegral.integral_zero, add_zero, zero_div]

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private theorem closure_regular_subset_invariantSupported (g : G) :
    closure (g.orbitMixtures (Regular g)) ⊆
      invariantSupported g.flow g.reverse (closure (RegularVectors g)) := by
  let _ : CompactSpace g.Sphere := g.sphere_compact
  let _ : SecondCountableTopology g.Sphere := g.sphereSecondCountable
  apply closure_minimal _ (isCompact_invariantSupported g.flow g.reverse isClosed_closure).isClosed
  rintro μ ⟨n, γ, a, ha, hγ, rfl⟩
  have hreg i := orbit_regular_mem g (γ i) (hγ i)
  refine ⟨fun t ↦ ?_, ?_, (support_subset_iff_integrals_vanish isClosed_closure _).mpr ?_⟩
  · rw [map_weightedProbability _ _ _ _ _ (g.flow.continuous_toFun t).measurable]
    congr 1
    funext i
    exact (hreg i).1 t
  · rw [map_weightedProbability _ _ _ _ _ g.reverse.continuous.measurable]
    congr 1
    funext i
    exact (hreg i).2.1
  · intro F hF
    rw [integral_weightedProbability]
    have hz (i : Fin (n + 1)) :=
      (support_subset_iff_integrals_vanish isClosed_closure _).mp (hreg i).2.2 F hF
    simp [hz]

private def projectedLaw (g : G) (μ : ProbabilityMeasure g.Sphere) : WeakDual ℝ C(M, ℝ) :=
  lawFunctional (μ.map g.base)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [Nonempty M] in
private theorem continuous_projectedLaw (g : G) : Continuous (projectedLaw g) :=
  continuous_lawFunctional.comp (ProbabilityMeasure.continuous_map g.base.continuous)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [Nonempty M] in
private theorem convex_projected_mixtures (g : G) :
    Convex ℝ (projectedLaw g '' g.orbitMixtures (Regular g)) := by
  rintro _ ⟨μ, ⟨n, γ, a, ha, hγ, rfl⟩, rfl⟩ _ ⟨ν, ⟨k, δ, b, hb, hδ, rfl⟩, rfl⟩ x y hx hy hxy
  by_cases h₀ : x = 0
  · have h₁ : y = 1 := by linarith
    simp only [h₀, h₁, zero_smul, one_smul, zero_add]
    exact mem_image_of_mem _ ⟨k, δ, b, hb, hδ, rfl⟩
  by_cases h₀' : y = 0
  · have h₁ : x = 1 := by linarith
    simp only [h₀', h₁, zero_smul, one_smul, add_zero]
    exact mem_image_of_mem _ ⟨n, γ, a, ha, hγ, rfl⟩
  let A := ∑ i, a i
  let D := ∑ i, b i
  have hA : 0 < A := Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty
  have hD : 0 < D := Finset.sum_pos (fun i _ ↦ hb i) Finset.univ_nonempty
  let w : Fin ((n + 1) + (k + 1)) → ℝ :=
    Fin.addCases (fun i ↦ x / A * a i) (fun i ↦ y / D * b i)
  let η : Fin ((n + 1) + (k + 1)) → g.flow.PeriodicTrajectory := Fin.addCases γ δ
  have hw : ∀ i, 0 < w i := by
    apply Fin.addCases (motive := fun i ↦ 0 < w i) <;> intro i
    · simpa [w] using mul_pos (div_pos (lt_of_le_of_ne hx (Ne.symm h₀)) hA) (ha i)
    · simpa [w] using mul_pos (div_pos (lt_of_le_of_ne hy (Ne.symm h₀')) hD) (hb i)
  have hη : ∀ i, Regular g (η i) := by
    apply Fin.addCases (motive := fun i ↦ Regular g (η i)) <;> intro i
    · simpa [η] using hγ i
    · simpa [η] using hδ i
  let μ := weightedProbability Finset.univ w (fun i _ ↦ (hw i).le)
    (Finset.sum_pos (fun i _ ↦ hw i) Finset.univ_nonempty)
    (fun i ↦ symmetrizedOrbit g.reverse (η i))
  refine ⟨μ, ⟨n + 1 + k, η, w, hw, hη, rfl⟩, ?_⟩
  have hs : ∑ i, w i = 1 := by
    rw [Fin.sum_univ_add]
    simp only [w, Fin.addCases_left, Fin.addCases_right, ← Finset.mul_sum]
    change x / A * A + y / D * D = 1
    rw [div_mul_cancel₀ _ hA.ne', div_mul_cancel₀ _ hD.ne', hxy]
  apply ContinuousLinearMap.ext
  intro F
  let α := weightedProbability Finset.univ a (fun i _ ↦ (ha i).le) hA
    (fun i ↦ symmetrizedOrbit g.reverse (γ i))
  let β := weightedProbability Finset.univ b (fun i _ ↦ (hb i).le) hD
    (fun i ↦ symmetrizedOrbit g.reverse (δ i))
  change (∫ z, F z ∂(μ.map g.base).toMeasure) =
    x * (∫ z, F z ∂(α.map g.base).toMeasure) + y * (∫ z, F z ∂(β.map g.base).toMeasure)
  dsimp only [μ, α, β]
  simp only [map_weightedProbability _ _ _ _ _ g.base.continuous.measurable,
    integral_weightedProbability, hs, div_one]
  rw [Fin.sum_univ_add]
  simp only [w, η, Fin.addCases_left, Fin.addCases_right, mul_assoc, ← Finset.mul_sum]
  ring

omit [Fact (finrank ℝ B = 2)] in
/-- A single admissible measure belongs to the orbital hull and is
concentrated on the closure of the primitive nondegenerate vectors. -/
theorem exists_admissible_mem_orbitHull (g : G) (f : ℕ → Tests)
    (hd : Dense (range fun j ↦ (⟨f j, (f j).contMDiff.continuous⟩ : C(M, ℝ))))
    (hg : g ∈ admissibleMetrics f) :
    ∃ σ : ProbabilityMeasure g.Sphere, σ ∈ g.orbitHull ∧ σ ∈ g.admissible ∧
      σ.toMeasure.support ⊆ closure {z | ∃ γ : g.flow.PeriodicTrajectory,
        γ.point = z ∧ γ.period = γ.primitive.period ∧ g.NondegenerateReturn γ.point γ.period} := by
  let _ : CompactSpace g.Sphere := g.sphere_compact
  let _ : SecondCountableTopology g.Sphere := g.sphereSecondCountable
  let K := closure (g.orbitMixtures (Regular g))
  let P := projectedLaw g '' K
  have hc : IsCompact P := isClosed_closure.isCompact.image (continuous_projectedLaw g)
  have hv : Convex ℝ P := by
    have he : P = closure (projectedLaw g '' g.orbitMixtures (Regular g)) :=
      (image_closure_subset_closure_image (continuous_projectedLaw g)).antisymm
        (closure_minimal (image_mono subset_closure) hc.isClosed)
    rw [he]
    exact (convex_projected_mixtures g).closure
  have hmem : lawFunctional g.areaProbability ∈ P := by
    by_contra hm
    have : LocallyConvexSpace ℝ (WeakDual ℝ C(M, ℝ)) :=
      WeakBilin.locallyConvexSpace (B := topDualPairing ℝ C(M, ℝ))
    obtain ⟨l, b, hl, hb⟩ := geometric_hahn_banach_closed_point hv hc.isClosed hm
    obtain ⟨H, hH⟩ := LinearMap.dualEmbedding_surjective (topDualPairing ℝ C(M, ℝ)) l
    have he (ν : ProbabilityMeasure M) : l (lawFunctional ν) = ∫ x, H x ∂ν.toMeasure :=
      (congrArg (fun T ↦ T (lawFunctional ν)) hH).symm
    rw [he] at hb
    let ε := ((∫ x, H x ∂g.areaProbability.toMeasure) - b) / 3
    have hε : 0 < ε := by dsimp [ε]; linarith
    obtain ⟨F, ⟨j, rfl⟩, hdist⟩ := Metric.mem_closure_iff.mp (hd H) ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨γ, hprim, hnd, htest⟩ :=
      mem_iInter.mp (mem_iInter.mp hg j) n
    let μ := symmetrizedOrbit g.reverse γ
    have hμ : μ ∈ K := subset_closure (by
      refine ⟨0, fun _ ↦ γ, fun _ ↦ 1, fun _ ↦ one_pos, fun _ ↦ ⟨hprim, hnd⟩, ?_⟩
      apply ProbabilityMeasure.toMeasure_injective
      ext1 E hE
      simp [μ, weightedProbability_apply])
    let F : C(M, ℝ) := ⟨f j, (f j).contMDiff.continuous⟩
    have hbound x : dist (F x) (H x) ≤ ε :=
      (ContinuousMap.dist_apply_le_dist x).trans (by rw [dist_comm]; exact hdist.le)
    have h₁ := probIntegral_dist_le g.areaProbability F H hbound
    have h₂ := probIntegral_dist_le (μ.map g.base) F H hbound
    have hproj : (∫ t in (0 : ℝ)..γ.period, F (g.base (g.flow t γ.point))) / γ.period =
        ∫ x, F x ∂(μ.map g.base).toMeasure :=
      (div_eq_iff γ.period_pos.ne').mpr
        ((period_mul_integral_projection g.reverse γ g.base g.base_reverse F).symm.trans
          (mul_comm _ _))
    change (∫ x, F x ∂g.areaProbability.toMeasure) - 1 / ((n : ℝ) + 1) <
      (∫ t in (0 : ℝ)..γ.period, F (g.base (g.flow t γ.point))) / γ.period at htest
    rw [hproj] at htest
    have hl' := hl (projectedLaw g μ) (mem_image_of_mem _ hμ)
    change l (lawFunctional (μ.map g.base)) < b at hl'
    rw [he] at hl'
    rw [Real.dist_eq, abs_le] at h₁ h₂
    dsimp only [ε] at hn h₁ h₂
    linarith only [h₁.1, h₂.2, htest, hl', hn]
  obtain ⟨σ, hσ, hm⟩ := hmem
  have ⟨hf, hr, hs⟩ := closure_regular_subset_invariantSupported g hσ
  refine ⟨σ, closure_mono ?_ hσ, ⟨hf, hr, ProbabilityMeasure.toMeasure_injective ?_⟩, hs⟩
  · rintro μ ⟨n, γ, a, ha, hγ, hμ⟩
    exact ⟨n, γ, a, ha, fun i ↦ (hγ i).1, hμ⟩
  · apply ext_of_forall_integral_eq_of_IsFiniteMeasure
    intro F
    exact congrArg (fun l : WeakDual ℝ C(M, ℝ) ↦ l F.toContinuousMap) hm

end Grassmannian.Surfaces.Alternative
