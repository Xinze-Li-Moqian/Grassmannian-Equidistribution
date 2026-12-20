module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SeedRecurrence
public import Mathlib.Topology.OpenPartialHomeomorph.Constructions
public import Mathlib.Analysis.Calculus.FDeriv.Add
public import Mathlib.Topology.Algebra.Group.Basic

/-! Translating a smooth disk to a recurrent point where the first integral
is regular. The two extensions represent the translated projection and clock
on an open neighborhood, not just at the new center. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M

private theorem translated_regular {f : Plane → ℝ} {y : Plane} (hf : ContDiffAt ℝ ∞ f y)
    (hr : fderiv ℝ f y ≠ 0) : fderiv ℝ (fun x ↦ f (x+y) - f y) 0 ≠ 0 := by
  have hd : HasFDerivAt f (fderiv ℝ f y) (0+y) := by
    rw [zero_add]
    exact (hf.differentiableAt (by simp)).hasFDerivAt
  have ht : HasFDerivAt (fun x ↦ f (x+y) - f y) (fderiv ℝ f y) 0 := by
    simpa only [ContinuousLinearMap.comp_id, Function.comp_def, id_eq] using
      (hd.comp (0 : Plane) ((hasFDerivAt_id (0 : Plane)).add_const y)).sub_const (f y)
  exact ht.fderiv.symm ▸ hr

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
theorem seed_at_regular (g : SmoothMetric B M) (p : g.Sphere)
    (e : FlowCoordinates g.flow p Plane) (Fp : TM → Plane) (Fc : TM → ℝ)
    (sl : ∀ᶠ y in 𝓝 (0 : Plane), ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞ (fun w ↦ (e.slice w).val) y)
    (pj : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) ∞ Fp z)
    (pe : e.project =ᶠ[𝓝 p] (fun w ↦ Fp w.val))
    (cl : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc z)
    (ce : e.clock =ᶠ[𝓝 p] (fun w ↦ Fc w.val))
    (V : Set g.Sphere) (hV : V ∈ 𝓝 p)
    (hK : ∀ z ∈ V, g.conjugateDirection z)
    (hfree : ∀ z ∈ V, ∀ t : ℝ, g.flow t z = z → t = 0)
    (f : Plane → ℝ) (hf : ∀ᶠ x in 𝓝 (0 : Plane), ContDiffAt ℝ ∞ f x)
    (hi : ∀ x y, e.slice x ∈ V → e.slice y ∈ V →
      ∀ t : ℝ, g.flow t (e.slice x) = e.slice y → f x = f y) :
    ∀ᶠ y in 𝓝 (0 : Plane), Recurs g.flow (e.slice y) → fderiv ℝ f y ≠ 0 →
      Nonempty (Seed g) := by
  have hι : Tendsto (fun y : Plane ↦ ((0 : ℝ),y)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  have hval := (continuous_subtypeVal.tendsto p).comp e.slice_tendsto
  have hnear : ∀ᶠ y in 𝓝 (0 : Plane), e.slice y ∈ V := e.slice_tendsto hV
  filter_upwards [hι (e.toOpenPartialHomeomorph.open_target.mem_nhds e.target_zero),
    hι.eventually e.time.eventually_nhds, sl.eventually_nhds,
    hval.eventually pj.eventually_nhds, e.slice_tendsto.eventually pe.eventually_nhds,
    hval.eventually cl.eventually_nhds, e.slice_tendsto.eventually ce.eventually_nhds,
    hnear.eventually_nhds, hf.eventually_nhds] with y hy ht hsl hpj hpe hcl hce hV' hf'
  intro hrec hreg
  let d : FlowCoordinates g.flow (e.slice y) Plane := {
    toOpenPartialHomeomorph := e.toOpenPartialHomeomorph.transHomeomorph
      ((Homeomorph.refl ℝ).prodCongr (Homeomorph.subRight y))
    mem := e.toOpenPartialHomeomorph.map_target hy
    center := by
      change ((e.toOpenPartialHomeomorph (e.slice y)).1,
        (e.toOpenPartialHomeomorph (e.slice y)).2 - y) = (0 : ℝ × Plane)
      unfold FlowCoordinates.slice
      rw [e.toOpenPartialHomeomorph.right_inv hy]
      exact Prod.ext rfl (sub_self y)
    time := by
      have h' : Tendsto (fun z : ℝ × Plane ↦ (z.1,z.2+y)) (𝓝 0) (𝓝 (0,y)) :=
        (continuous_fst.prodMk (continuous_snd.add continuous_const)).tendsto' 0 _ (Prod.ext rfl (zero_add y))
      exact h'.eventually ht }
  have ha : Tendsto (fun x : Plane ↦ x+y) (𝓝 0) (𝓝 y) :=
    (continuous_id.add continuous_const).tendsto' 0 _ (zero_add y)
  have hmem : ∀ᶠ x in 𝓝 (0 : Plane), d.slice x ∈ V := ha.eventually hV'
  refine ⟨⟨e.slice y, d, (fun z ↦ Fp z - y), Fc, ?_, ?_, ?_, hcl, hce,
    hrec, hK _ hV'.self_of_nhds, ?_, (fun x ↦ f (x+y) - f y), by simp, ?_,
    translated_regular hf'.self_of_nhds hreg, ?_⟩⟩
  · filter_upwards [ha.eventually hsl] with x hx
    have hs : ContDiffAt ℝ ∞ (fun a : Plane ↦ a+y) x := contDiffAt_id.add contDiffAt_const
    have h := hx.comp x (contMDiffAt_iff_contDiffAt.mpr hs)
    exact h
  · filter_upwards [hpj] with z hz
    have hs : ContDiffAt ℝ ∞ (fun a : Plane ↦ a-y) (Fp z) := contDiffAt_id.sub contDiffAt_const
    exact (contMDiffAt_iff_contDiffAt.mpr hs).comp z hz
  · filter_upwards [hpe] with z hz
    exact congrArg (fun a ↦ a-y) hz
  · exact hmem.mono fun x hx ↦ hfree _ hx
  · filter_upwards [ha.eventually hf'] with x hx
    exact (hx.comp x (contDiffAt_id.add contDiffAt_const)).sub contDiffAt_const
  · filter_upwards [(continuous_fst.tendsto ((0,0) : Plane × Plane)).eventually hmem,
      (continuous_snd.tendsto ((0,0) : Plane × Plane)).eventually hmem] with xy hx hy'
    exact fun t h ↦ congrArg (fun a ↦ a - f y) (hi (xy.1+y) (xy.2+y) hx hy' t h)

end Grassmannian.NoWidth
