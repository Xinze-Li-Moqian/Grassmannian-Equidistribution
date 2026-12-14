-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean (last changed 7f9e95840c, sha256 ff24ed18da6c110576fb012f4793982b6f2374fdbfeed019da3867a300fc01f5).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Fourier.Projection

/-!
# Weak equations, mode tests and regularity in `sec:fourier`

The pairing of a function with a test is relative to the normalized
Liouville density. The factor is the same on both sides of every identity.
-/

@[expose] public noncomputable section

open Finset
open scoped ComplexConjugate

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

variable (o) in
def HasMode (u : (SM → ℂ) → ℂ) (k : ℤ) (v : (SM → ℂ) → ℂ) : Prop :=
  ∀ f, SmoothTest o f → u (dualMode o k f) = v f

variable (o) in
def IsSzego (u S : (SM → ℂ) → ℂ) : Prop :=
  IsDistribution o S ∧ ∀ f, SmoothTest o f →
    Tendsto (fun n : ℕ ↦ ∑ k ∈ range n, u (dualMode o k f)) atTop (𝓝 (S f))

variable (o) in
def verticalDerivative (f : SM → ℂ) (z : SM) : ℂ :=
  deriv (fun t ↦ f (rotate o t z)) 0

variable [T2Space M] [CompactSpace M]

def flowDerivative (f : SM → ℂ) (z : SM) : ℂ :=
  deriv (fun t ↦ f (Φ t z)) 0

variable (o) in
def horizontalDerivative (f : SM → ℂ) (z : SM) : ℂ :=
  verticalDerivative o (flowDerivative f) z - flowDerivative (verticalDerivative o f) z

variable (o) in
def WeakFirstIntegral (u : (SM → ℂ) → ℂ) : Prop :=
  ∀ f, SmoothTest o f → u (flowDerivative f) = 0

variable [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)]

def functionPairing (m : Measure SM) (F f : SM → ℂ) : ℂ :=
  ∫ z, F z * f z ∂m

variable (o) in
def RepresentsOn (m : Measure SM) (u : (SM → ℂ) → ℂ) (F : SM → ℂ) (U : Set SM) : Prop :=
  (∀ z ∈ U, SmoothAtDirection o F z) ∧
  ∀ f, SmoothTest o f → tsupport f ⊆ U → u f = functionPairing m F f

variable (o) in
def singularSupport (m : Measure SM) (u : (SM → ℂ) → ℂ) : Set SM :=
  {z | ¬∃ (U : Set SM) (F : SM → ℂ), IsOpen U ∧ z ∈ U ∧ RepresentsOn o m u F U}

end GrassmannianEquidistribution.Surface
