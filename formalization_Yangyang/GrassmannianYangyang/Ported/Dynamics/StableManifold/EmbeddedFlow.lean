-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/EmbeddedFlow.lean (last changed 7f9e95840, sha256 ba068b0784295b95804d582d2bbdc452078c27504298c6a3d5b599e051d8b05f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.DifferentiableSection
public import GrassmannianYangyang.Ported.Dynamics.Flow.WeakTransversality
public import Mathlib.Geometry.Manifold.ContMDiff.Constructions
public import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-! # Families of flows on an embedded space -/

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

/-- The extension only has to be regular at points of the embedded phase space. -/
structure EmbeddedFlow (I : ModelWithCorners ℝ E H) (j : N → Z) (φ : ℝ → Flow ℝ N) where
  embedding : IsEmbedding j
  act : ℝ → ℝ → Z → Z
  eq : ∀ s t x, act s t (j x) = j (φ s t x)
  smooth : ∀ s t x, ContMDiffAt (𝓘(ℝ).prod (𝓘(ℝ).prod I)) I 1
    (fun u : ℝ × ℝ × Z ↦ act u.1 u.2.1 u.2.2) (s,t,j x)

namespace EmbeddedFlow

variable (F : EmbeddedFlow I j φ)

variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E']
  {H' : Type*} [TopologicalSpace H'] {J : ModelWithCorners ℝ E' H'}
  {Y : Type*} [TopologicalSpace Y] [ChartedSpace H' Y]
  {s t : Y → ℝ} {x : Y → N} {y : Y}

include F

theorem smooth_comp (hs : ContMDiffAt J 𝓘(ℝ) 1 s y)
    (ht : ContMDiffAt J 𝓘(ℝ) 1 t y) (hx : ContMDiffAt J I 1 (j ∘ x) y) :
    ContMDiffAt J I 1 (fun z ↦ j (φ (s z) (t z) (x z))) y := by
  have h := (F.smooth (s y) (t y) (x y)).comp y (hs.prodMk (ht.prodMk hx))
  simpa only [Function.comp_def,F.eq] using h

theorem continuous_comp {Y : Type*} [TopologicalSpace Y] {y : Y} {s t : Y → ℝ}
    {x : Y → N} (hs : ContinuousAt s y) (ht : ContinuousAt t y) (hx : ContinuousAt x y) :
    ContinuousAt (fun z ↦ φ (s z) (t z) (x z)) y := by
  refine F.embedding.isInducing.continuousAt_iff.mpr ?_
  have h := (F.smooth (s y) (t y) (x y)).continuousAt.comp_of_eq
    (hs.prodMk (ht.prodMk (F.embedding.continuous.continuousAt.comp hx))) rfl
  simpa only [Function.comp_def,F.eq] using h

theorem tendsto_comp {α : Type*} {l : Filter α} {s t : α → ℝ} {x : α → N}
    {a b : ℝ} {p : N} (hs : Tendsto s l (𝓝 a)) (ht : Tendsto t l (𝓝 b))
    (hx : Tendsto x l (𝓝 p)) :
    Tendsto (fun z ↦ φ (s z) (t z) (x z)) l (𝓝 (φ a b p)) := by
  apply F.embedding.tendsto_nhds_iff.mpr
  have h := (F.smooth a b p).continuousAt.tendsto.comp
    (hs.prodMk_nhds (ht.prodMk_nhds (F.embedding.continuous.continuousAt.tendsto.comp hx)))
  simpa only [Function.comp_def,F.eq] using h

def reverse : EmbeddedFlow I j (fun s ↦ (φ s).reverse) where
  embedding := F.embedding
  act s t z := F.act s (-t) z
  eq s t x := F.eq s (-t) x
  smooth s t x := by
    have h : ContMDiffAt 𝓘(ℝ) 𝓘(ℝ) 1 (fun r : ℝ ↦ -r) t :=
      contMDiffAt_iff_contDiffAt.mpr contDiffAt_id.neg
    exact (F.smooth s (-t) x).comp (s,t,j x) (contMDiffAt_fst.prodMk
      ((h.comp (s,t,j x) contMDiffAt_snd.fst).prodMk contMDiffAt_snd.snd))

end EmbeddedFlow
end GrassmannianEquidistribution
