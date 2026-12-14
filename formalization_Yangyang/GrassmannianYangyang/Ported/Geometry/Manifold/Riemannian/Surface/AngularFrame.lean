-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularFrame.lean (last changed 7f9e95840, sha256 c836bcc13f8f5a36557506cd04dcba37b42b37418537d0f2708faa4767ea397c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Polar
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Analytic
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent

/-!
# Angular coordinates from oriented analytic frames

A frame determines a genuine coordinate map on an open half-circle in
each fiber. We keep the forward and inverse formulas on the ambient
tangent bundle to differentiate them before restricting to unit vectors.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

/-- Local frame data and a choice of angular branch. No flow or
differential identity is part of the data. -/
structure AngularFrame (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (order : ℕ∞ω := ω) where
  center : M
  U : Set M
  isOpen : IsOpen U
  mem : center ∈ U
  sub : U ⊆ (chartAt B center).source
  s : Fin 2 → Π x : M, TangentSpace IB x
  frame : IsLocalFrameOn IB B order s U
  ortho : ∀ x ∈ U, Orthonormal ℝ (fun i ↦ s i x)
  pos : ∀ x ∈ U, TauCeti.riemannianVolumeForm o x (fun i ↦ s i x) = 1
  δ : ℝ

namespace AngularFrame

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {n : ℕ∞ω} (c : AngularFrame o n) (e : (B × ℝ) ≃L[ℝ] E)

def source : Set SM :=
  {z | z.val.proj ∈ c.U ∧ 0 < inner ℝ (direction c.s z.val.proj c.δ) z.val.snd}

def target : Set E :=
  {w | baseCoord e w ∈ (chartAt B c.center).target ∧
    (chartAt B c.center).symm (baseCoord e w) ∈ c.U ∧
    angleCoord e w - c.δ ∈ Ioo (-(π / 2)) (π / 2)}

/-- The base and the argument of the two moving-frame components. -/
def read (z : TM) : E :=
  e (chartAt B c.center z.proj, polarAngle c.s z.proj c.δ z.snd)

/-- Decode an angular pair, with values in the ambient tangent bundle. -/
def decode (w : E) : TM :=
  let x := (chartAt B c.center).symm (baseCoord e w)
  TotalSpace.mk' B x (direction c.s x (angleCoord e w))

theorem read_mem {z : SM} (hz : z ∈ c.source) : c.read e z.val ∈ c.target e := by
  have h := c.sub hz.1
  simp only [target, mem_ofPred_eq, read, baseCoord_apply, angleCoord_apply,
    (chartAt B c.center).left_inv h]
  exact ⟨(chartAt B c.center).map_source h, hz.1, polarAngle_mem ..⟩

theorem decode_unit {w : E} (hw : w ∈ c.target e) : ‖(c.decode e w).snd‖ = 1 :=
  (direction_inner (c.ortho _ hw.2.1) _).1

theorem decode_mem {w : E} (hw : w ∈ c.target e) :
    (⟨c.decode e w, c.decode_unit e hw⟩ : SM) ∈ c.source := by
  refine ⟨hw.2.1, ?_⟩
  exact (inner_direction (c.ortho _ hw.2.1) c.δ (angleCoord e w)).1.symm ▸
    cos_pos_of_mem_Ioo hw.2.2

theorem decode_read {z : SM} (hz : z ∈ c.source) : c.decode e (c.read e z.val) = z.val := by
  rw [decode, read, baseCoord_apply, angleCoord_apply,
    (chartAt B c.center).left_inv (c.sub hz.1)]
  dsimp only
  rw [direction_polarAngle c.frame hz.1 (c.ortho _ hz.1) z.property hz.2]

theorem read_decode {w : E} (hw : w ∈ c.target e) : c.read e (c.decode e w) = w := by
  simp only [read, decode, TotalSpace.mk',
    (chartAt B c.center).right_inv hw.1, polarAngle_direction (c.ortho _ hw.2.1) hw.2.2]
  exact e.apply_symm_apply w

variable [IsManifold 𝓘(ℝ, B) (n+1) M] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

/-- Each prescribed unit tangent vector is covered, and can be placed
at the centre of the angular branch. -/
theorem exists_centered_of_order (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (z : SM) :
    ∃ c : AngularFrame o n, z ∈ c.source ∧ c.center = z.val.proj ∧
      direction c.s z.val.proj c.δ = z.val.snd := by
  obtain ⟨U, hU, hx, s, hs, ho, hp⟩ := exists_oriented_frame n o z.val.proj
  obtain ⟨δ, hδ⟩ := exists_direction hs hx (ho _ hx) z.property
  let φ := chartAt B z.val.proj
  let c : AngularFrame o n := ⟨z.val.proj, U ∩ φ.source, hU.inter φ.open_source,
    ⟨hx, mem_chart_source B _⟩, inter_subset_right, s, hs.mono inter_subset_left,
    fun y hy ↦ ho y hy.1, fun y hy ↦ hp y hy.1, δ⟩
  refine ⟨c, ⟨c.mem, ?_⟩, rfl, hδ⟩
  change 0 < inner ℝ (direction s _ δ) _
  rw [hδ, real_inner_self_eq_norm_sq, z.property, one_pow]
  exact zero_lt_one

variable [IsManifold 𝓘(ℝ, B) ω M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

omit [IsManifold 𝓘(ℝ, B) (n+1) M]
     [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
theorem exists_centered (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (z : SM) :
    ∃ c : AngularFrame o, z ∈ c.source ∧ c.center = z.val.proj ∧
      direction c.s z.val.proj c.δ = z.val.snd :=
  exists_centered_of_order (n := ω) o z

end AngularFrame
end GrassmannianEquidistribution.Surface
