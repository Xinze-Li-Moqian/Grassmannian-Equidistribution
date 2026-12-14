-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/LocalIsometry.lean (last changed 7f9e95840, sha256 0c4ad415ad8fbf41a822aa9e16c6caa35fcc8defbbd1b223c3f1cb9c19cef420).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.Reversal
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential

/-! # Unit directions and geodesic flow under a local Riemannian isometry -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  {N : Type*} [TopologicalSpace N] [ChartedSpace B N]

local notation "IB" => 𝓘(ℝ, B)
variable [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [RiemannianBundle (fun y : N ↦ TangentSpace 𝓘(ℝ, B) y)]
  [IsManifold 𝓘(ℝ, B) ∞ M] [IsManifold 𝓘(ℝ, B) ∞ N]
  {p : M → N} (hp : IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) p)

local notation "SM" => UnitTangent IB M
local notation "SN" => UnitTangent IB N

/-- The direction induced by the differential, without any time rescaling. -/
def directionMap : C(SM, SN) where
  toFun z := ⟨tangentMap IB IB p z.val, (hp.norm_mfderiv _ _).trans z.property⟩
  continuous_toFun := ((hp.contMDiff.continuous_tangentMap (by simp)).comp
    continuous_subtypeVal).subtype_mk _

theorem directionMap_reverse (z : SM) :
    directionMap hp (reversal IB M z) = reversal IB N (directionMap hp z) := by
  exact Subtype.ext (TotalSpace.ext rfl (heq_of_eq (map_neg (mfderiv IB IB p z.val.proj)
    z.val.snd)))

theorem directionMap_surjective (hs : Function.Surjective p) :
    Function.Surjective (directionMap hp) := by
  rintro ⟨⟨y,v⟩,hv⟩
  obtain ⟨x,rfl⟩ := hs y
  obtain ⟨w,hw⟩ := hp.mfderiv_surjective x v
  have hn : ‖w‖ = 1 := (hp.norm_mfderiv x w).symm.trans ((congrArg norm hw).trans hv)
  exact ⟨⟨⟨x,w⟩,hn⟩, Subtype.ext (TotalSpace.ext rfl (heq_of_eq hw))⟩

theorem directionMap_inj_fiber {z w : SM} (hb : z.val.proj = w.val.proj)
    (he : directionMap hp z = directionMap hp w) : z = w := by
  rcases z with ⟨⟨x,u⟩,hu⟩
  rcases w with ⟨⟨y,v⟩,hv⟩
  change x = y at hb
  subst y
  have he' : TotalSpace.mk' B (p x) (mfderiv IB IB p x u) =
      TotalSpace.mk' B (p x) (mfderiv IB IB p x v) := congrArg Subtype.val he
  have huv := hp.mfderiv_injective x (eq_of_heq ((TotalSpace.mk.inj he').2))
  subst v
  rfl

variable [FiniteDimensional ℝ B]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun y : N ↦ TangentSpace 𝓘(ℝ, B) y)]
  [T2Space M] [CompactSpace M] [T2Space N] [CompactSpace N]

theorem directionMap_flow (t : ℝ) (z : SM) :
    directionMap hp (flow IB M t z) = flow IB N t (directionMap hp z) := by
  apply Subtype.ext
  change tangentMap IB IB p (flow IB M t z).val = _
  rw [velocity_lift, velocity_lift]
  let γ := maximalGeodesic IB M z.val.proj z.val.snd
  have hγ : MDifferentiable 𝓘(ℝ) IB γ := mdifferentiableOn_univ.mp
    (isGeodesicCurveOnFrom_maximalGeodesic_univ_of_compactSpace
      z.val.proj z.val.snd).isGeodesicCurveOn.mdifferentiableOn
  have hc : maximalGeodesic IB N (directionMap hp z).val.proj (directionMap hp z).val.snd =
      p ∘ γ := funext (hp.maximalGeodesic_mfderiv
        (isGeodesicallyCompleteAt_of_compactSpace z.val.proj) z.val.snd)
  rw [hc]
  simpa only [curveVelocityLift_apply] using
    tangentMap_curveVelocityLift (hp.mdifferentiableAt (γ t)) (hγ t)

end GrassmannianEquidistribution.UnitTangent
