module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox
public import Mathlib.Analysis.Fourier.AddCircle

/-! Local action-angle bands, with no global injectivity assumption. -/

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
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

abbrev Phase := AddCircle (1 : ℝ) × AddCircle (1 : ℝ)
abbrev Plane := ℝ × ℝ
abbrev Space := Plane × ℝ

def wrap (v : Plane) : Phase := (v.1, v.2)

def shift (x : Phase) (i : ℝ) (w : Space) : Phase × ℝ := (x + wrap w.1, i + w.2)

def action (g : SmoothMetric B M) (φ : ℝ → g.Sphere) : ℝ :=
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  inner ℝ (φ 0).val.snd (mfderiv 𝓘(ℝ) IB (fun s ↦ (φ s).val.proj) 0 1)

def LocalChart (g : SmoothMetric B M) (F : Space → g.Sphere) : Prop :=
  ContMDiffAt 𝓘(ℝ,Space) (IB).tangent ∞ (fun w ↦ (F w).val) 0 ∧
  ∃ b : TM → Space,
    ContMDiffAt (IB).tangent 𝓘(ℝ,Space) ∞ b (F 0).val ∧
    (∀ᶠ w in 𝓝 0, b (F w).val = w) ∧ (∀ᶠ z : g.Sphere in 𝓝 (F 0), F (b z.val) = z)

structure Band (g : SmoothMetric B M) where
  F : Phase × ℝ → g.Sphere
  r : ℝ
  pos : 0 < r
  v : Plane
  A : Space →L[ℝ] ℝ
  C : Space →L[ℝ] ℝ
  inK : ∀ x, g.conjugateDirection (F (x,0))
  move : ∀ i, |i| < r → ∀ (t : ℝ) (x : Phase),
    g.flow t (F (x,i)) = F (x + wrap (t • v), i)
  chart : ∀ i, |i| < r → ∀ x, LocalChart g (F ∘ shift x i)
  pairing : ∀ i, |i| < r → ∀ x (w : ℝ → Space), w 0 = 0 → ∀ u, HasDerivAt w u 0 →
    action g (F ∘ shift x i ∘ w) = A u + i * C u
  deck : ∀ i, |i| < r → ∀ x y, F (x,i) = F (y,i) →
    ∀ a, F (x+a,i) = F (y+a,i)

/-- Only a local first integral on the disk is used. -/
structure Seed (g : SmoothMetric B M) where
  p : g.Sphere
  e : FlowCoordinates g.flow p Plane
  Fp : TM → Plane
  Fc : TM → ℝ
  sl : ∀ᶠ y in 𝓝 (0 : Plane), ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞ (fun w ↦ (e.slice w).val) y
  pj : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) ∞ Fp z
  pe : e.project =ᶠ[𝓝 p] (fun w ↦ Fp w.val)
  cl : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc z
  ce : e.clock =ᶠ[𝓝 p] (fun w ↦ Fc w.val)
  recurs : ∃ t : ℕ → ℝ, Tendsto t atTop atTop ∧ Tendsto (fun n ↦ g.flow (t n) p) atTop (𝓝 p)
  conjugate : g.conjugateDirection p
  free : ∀ᶠ x in 𝓝 (0 : Plane), ∀ t : ℝ, g.flow t (e.slice x) = e.slice x → t = 0
  h : Plane → ℝ
  zero : h 0 = 0
  smooth : ∀ᶠ x in 𝓝 (0 : Plane), ContDiffAt ℝ ∞ h x
  reg : fderiv ℝ h 0 ≠ 0
  invariant : ∀ᶠ xy in 𝓝 ((0,0) : Plane × Plane),
    ∀ t : ℝ, g.flow t (e.slice xy.1) = e.slice xy.2 → h xy.1 = h xy.2

end Grassmannian.NoWidth
