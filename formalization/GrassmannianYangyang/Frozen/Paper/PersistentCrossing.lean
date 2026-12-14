module

public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianEquidistribution.Dynamics.StableManifold.Homoclinic
import GrassmannianYangyang.Provider.Paper.PersistentCrossing

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.EmbeddedFlow
namespace GrassmannianYangyang

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

variable [IsManifold I 1 Z] [T2Space N] [RegularSpace N]
variable {F : EmbeddedFlow I j φ} {D : SectionFamily F} {T : ℝ → ℝ}

/-- Continuation on the transported stable and unstable branches, off the full moving orbit. -/
theorem persistentCrossing (h : D.Periodic T)
    (hd : DiagonalSaddle (D.returns T 0))
    {q : N} (ho : q ∉ (φ 0).orbit (D.slice 0 0))
    (hs : Approaches (φ 0) (D.slice 0 0) q atTop)
    (hu : Approaches (φ 0) (D.slice 0 0) q atBot)
    (ht : TransverseBranches I j (φ 0) (D.slice 0 0) (D.slice 0 0) q) :
    ∃ z : ℝ → N, z 0 = q ∧ Tendsto z (𝓝 0) (𝓝 q) ∧
      ∀ᶠ s in 𝓝 0, z s ∉ (φ s).orbit (D.slice s 0) ∧
        Approaches (φ s) (D.slice s 0) (z s) atTop ∧
        Approaches (φ s) (D.slice s 0) (z s) atBot ∧
        TransverseBranches I j (φ s) (D.slice s 0) (D.slice s 0) (z s) :=
  Provider.persistentCrossing h hd ho hs hu ht

end GrassmannianYangyang
