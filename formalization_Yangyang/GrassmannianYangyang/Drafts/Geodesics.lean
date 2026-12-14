import GrassmannianYangyang.Frozen.Paper.Represents
import GrassmannianYangyang.Frozen.Paper.HasMultiplier
import GrassmannianYangyang.Frozen.Paper.ConformalFamily
import GrassmannianYangyang.Frozen.Paper.NormalIndex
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

open Bundle TauCeti TauCeti.Manifold ContMDiffRiemannianMetric
open scoped TauCeti
open GrassmannianEquidistribution (HasMonodromy)
namespace GrassmannianYangyang.Drafts.Geodesics
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)
local notation "IB" => 𝓘(ℝ,B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯
local notation "O" => interior (Set.ofPred (fun k : SmoothMetric B M ↦ NoConjugatePoints k))

/-- GE-D5-class. The initial lift varies, so conjugates are implicit. -/
def Represents (γ : MarkedOrbit g) := g.represents δ γ ∨ g.represents δ⁻¹ γ

/-- GE-D5-conformal. A single smooth exponent, half the log metric ratio. -/
def family {m : ℕ} (f : Fin m → Tests) (t : Fin m → ℝ) :=
  g.conformal (∑ i, t i • f i)

def Competitor (c : ℝ → M) :=
  IsPiecewiseContMDiffOn IB 1 c 0 1 ∧
  HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ c t.val)

def UniqueOrbit := ∃ γ : MarkedOrbit g, g.represents δ γ ∧
  ∀ β : MarkedOrbit g, Represents g δ β → γ.period = β.period ∧ ∃ s : ℝ,
    geodesicFlow g s β.point = γ.point ∨ geodesicFlow g s β.point = reversal g γ.point

/-- GE-L5.1. All competitors at the given monodromy. -/
theorem minimizing
    (hg : NoConjugatePoints g) (γ : MarkedOrbit g) (hγ : g.represents δ γ)
    (c : ℝ → M) (hc : Competitor (B := B) δ c) :
    ENNReal.ofReal γ.period ≤ g.loopLength c := by sorry

/-- GE-L5.2. Unique marked class and every positive iterate. -/
theorem nondegenerate
    (hg : g ∈ O) : (∀ {x : M} (a : FundamentalGroup M x), a ≠ 1 → UniqueOrbit g a) ∧
    ∀ γ : MarkedOrbit g, g.NondegenerateReturn γ.point γ.period ∧
      ∀ n : ℕ+, g.NondegenerateReturn (γ.iterate n).point (γ.iterate n).period := by sorry

/-- GE-S5-axis. Deck translation identity for any chosen compatible lift. -/
theorem axis
    (hg : NoConjugatePoints g) (γ : MarkedOrbit g)
    (c : ℝ → UniversalCover o) (hc : Continuous c)
    (hp : ∀ t, UniversalCover.proj (c t) = baseProjection g (geodesicFlow g t γ.point))
    (hd : c γ.period = δ • c 0) :
    (∀ t, c (t + γ.period) = δ • c t) ∧
    ∀ n : ℕ, (⨅ p : ℝ → UniversalCover o, ⨅ (_ : Continuous p ∧ p 0 = c 0 ∧
      p 1 = δ^n • c 0 ∧ IsPiecewiseContMDiffOn IB 1 (UniversalCover.proj ∘ p) 0 1),
      g.loopLength (UniversalCover.proj ∘ p)) = ENNReal.ofReal (n*γ.period) := by sorry

/-- GE-S5-displacement. All positive powers and the asymptotic bound. -/
theorem displacement
    {Y : Type*} [MetricSpace Y] (d : Y ≃ᵢ Y) (x y : Y) (T L : ℝ)
    (hx : ∀ n : ℕ, dist x (d^[n] x) = n*T) (hy : dist y (d y) ≤ L) :
    (∀ n : ℕ, n*T ≤ 2*dist x y + n*L) ∧ T ≤ L := by sorry

/-- GE-S5-exist. The infimum in a nontrivial class is attained. -/
theorem existence
    (hd : δ ≠ 1) : ∃ γ : MarkedOrbit g, g.represents δ γ ∧
      ∀ c, Competitor (B := B) δ c → ENNReal.ofReal γ.period ≤ g.loopLength c := by sorry

/-- GE-S5-match. Uniqueness up to reversal and time shift. -/
theorem matchClass
    (hg : g ∈ O) (hd : δ ≠ 1) : UniqueOrbit g δ := by sorry

/-- GE-S5-shrink. Equality of periods and base traces. -/
theorem sameTrace
    (hg : g ∈ O) (hd : δ ≠ 1) (γ β : MarkedOrbit g)
    (ha : Represents g δ γ) (hb : Represents g δ β) :
    γ.period = β.period ∧ range (g.traversal γ) = range (g.traversal β) := by sorry

/-- GE-S5-iterate. Every marked period including all powers. -/
theorem hyperbolic
    (hg : g ∈ O) (γ : MarkedOrbit g) :
    g.HyperbolicReturn γ.point γ.period ∧ g.NondegenerateReturn γ.point γ.period := by sorry

/-- GE-S5-prime. Robust real return roots and prime hyperbolicity. -/
theorem prime
    (hg : g ∈ O) :
    (∀ᶠ h in 𝓝 g, ∀ β : MarkedOrbit h, ∃ τ a : ℝ,
      (∃ e : GrassmannianEquidistribution.FlowCoordinates h.flow β.point (ℝ × ℝ),
        h.ReturnChart β.period e ∧
        LinearMap.trace ℝ (ℝ × ℝ) (fderiv ℝ (e.poincare β.period) 0).toLinearMap = τ) ∧
      a^2-τ*a+1=0) ∧
    ∀ γ : MarkedOrbit g, γ.period = (geodesicFlow g).minimalPeriod γ.point →
      g.HyperbolicReturn γ.point γ.period := by sorry

/-- GE-S5-periodic. Alternative normal index route to the same exclusion. -/
theorem periodic
    (hg : g ∈ O) (γ : MarkedOrbit g) : ¬ g.HasMultiplier γ.point γ.period 1 := by sorry

/-- GE-S5-self. Prime traversals have only finitely many transverse self-pairs. -/
theorem selfPairs
    (γ : MarkedOrbit g) (hp : γ.period = (geodesicFlow g).minimalPeriod γ.point) :
    let v := fun t ↦ geodesicFlow g t γ.point
    let pairs := {p : ℝ × ℝ | p.1 ∈ Ico 0 γ.period ∧ p.2 ∈ Ico 0 γ.period ∧
      p.1 ≠ p.2 ∧ baseProjection g (v p.1) = baseProjection g (v p.2)}
    pairs.Finite ∧ ∀ p ∈ pairs, v p.1 ≠ v p.2 ∧ v p.1 ≠ reversal g (v p.2) := by sorry

/- A normal coordinate box is used only through its trace and first derivatives.
The normal coordinate has unit speed and is orthogonal along r=0. -/
def Bump (γ : MarkedOrbit g) (f : Tests) (χ : ℝ → ℝ) :=
  let c := fun t ↦ baseProjection g (geodesicFlow g t γ.point)
  Function.Periodic χ γ.period ∧ ContDiff ℝ ∞ χ ∧ (∀ t, 0 ≤ χ t) ∧
  ∀ t, (χ t = 0 ∧ (∀ᶠ x in 𝓝 (c t), f x = 0)) ∨
    ∃ F : ℝ × ℝ → M, ContMDiffAt 𝓘(ℝ,ℝ × ℝ) IB ∞ F (t,0) ∧
      (∀ᶠ s in 𝓝 t, F (s,0) = c s) ∧
      (∀ᶠ p in 𝓝 (t,0), f (F p) = -(p.2^2)*χ p.1/2) ∧
      let L := mfderiv 𝓘(ℝ,ℝ × ℝ) IB F (t,0)
      g.inner _ (L (0,1)) (L (0,1)) = 1 ∧ g.inner _ (L (1,0)) (L (0,1)) = 0

/-- GE-S5-Fermi. Signed finite family of isolated-arc controls. -/
theorem fermi
    (γ : MarkedOrbit g) {n : ℕ} (f : Fin n → Tests) (χ : Fin n → ℝ → ℝ)
    (hb : ∀ i, Bump g γ (f i) (χ i)) (ε : Fin n → ℝ) (t : ℝ) :
    let x := baseProjection g (geodesicFlow g t γ.point)
    let u := ∑ i, ε i • f i
    u x = 0 ∧ mfderiv IB 𝓘(ℝ) u x = 0 ∧
      (family g f ε).scalarCurvature x / 2 =
        g.scalarCurvature x / 2 + ∑ i, ε i * χ i t := by sorry
/-- GE-S5-Fermi. Existence for a bump supported inside a simple isolated time interval. -/
theorem isolatedControl (γ : MarkedOrbit g) (I : Set ℝ) (hi : IsOpen I)
    (hi' : I ⊆ Ioo 0 γ.period) (χ : ℝ → ℝ) (hp : Function.Periodic χ γ.period)
    (hs : ContDiff ℝ ∞ χ) (hn : ∀ t, 0 ≤ χ t) (hc : tsupport χ ∩ Ico 0 γ.period ⊆ I)
    (h : ∀ s ∈ I, ∀ t ∈ Ico 0 γ.period,
      baseProjection g (geodesicFlow g s γ.point) =
      baseProjection g (geodesicFlow g t γ.point) → s = t) :
    ∃ f : Tests, Bump g γ f χ := by sorry
end GrassmannianYangyang.Drafts.Geodesics
