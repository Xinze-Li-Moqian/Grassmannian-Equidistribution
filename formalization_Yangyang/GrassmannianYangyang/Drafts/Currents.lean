import GrassmannianYangyang.Frozen.Geometry.Area
import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Conformal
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

open scoped ENNReal
open Real
namespace GrassmannianYangyang.Drafts.Currents

/- Unordered distinct endpoints encoded by the coefficients of their monic
quadratic. The quotient circle-pair topology is the subspace topology. -/
def pair (a b : ℂ) := (a+b,a*b)
abbrev Endpoints := {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ pair a b = q}
abbrev Law := Measure Endpoints
def disk := {z : ℂ | ‖z‖ < 1}
def det (a b : ℂ) := a.re * b.im - a.im * b.re
def Linked (x y : Endpoints) := ∃ a b c d : ℂ,
  pair a b = x.val ∧ pair c d = y.val ∧ det (b-a) (c-a) * det (b-a) (d-a) < 0
def Acts (d : ℂ → ℂ) (F : Endpoints → Endpoints) :=
  ∀ x a b, pair a b = x.val → (F x).val = pair (d a) (d b)

variable {Γ : Type*} [Group Γ] [Countable Γ]
structure Action (Γ : Type*) [Group Γ] where
  d : Γ → ℂ → ℂ
  act : Γ → Endpoints → Endpoints
  one : EqOn (d 1) id (closure disk)
  mul : ∀ a b, EqOn (d (a*b)) (d a ∘ d b) (closure disk)
  cont : ∀ a, ContinuousOn (d a) (closure disk)
  maps : ∀ a, MapsTo (d a) disk disk
  boundary : ∀ a, Acts (d a) (act a)
  homeo : ∀ a, Continuous (act a)

variable (A : Action Γ)
/-- GE-D4-current. Positive invariant locally finite Borel measures, with vague tests below. -/
def Current (α : Law) := IsLocallyFiniteMeasure α ∧ ∀ a, α.map (A.act a) = α

def Vague (u : ℕ → Law) (α : Law) :=
  ∀ f : Endpoints → ℝ, Continuous f → HasCompactSupport f →
    Tendsto (fun n ↦ ∫ x, f x ∂u n) atTop (𝓝 (∫ x, f x ∂α))

def Domain (D : Set (Endpoints × Endpoints)) :=
  MeasurableSet D ∧ (∀ z ∈ D, Linked z.1 z.2) ∧
    ∀ x y, Linked x y → ∃! a : Γ, (A.act a x,A.act a y) ∈ D

/-- GE-D4-intersection. Use any supplied measurable transversal for ordered links. -/
def intersection (D : Set (Endpoints × Endpoints)) (α β : Law) :=
  ((α.prod β) D).toReal

def Primitive (a : Γ) := a ≠ 1 ∧ ∀ b : Γ, ∀ m : ℕ, b^m = a → m = 1
def Axis (a : Γ) (x : Endpoints) := ∃ p q, pair p q = x.val ∧ A.d a p = p ∧ A.d a q = q

/-- GE-D4-curve. Count distinct axis translates, with the marked power. -/
def curve (x : Endpoints) (m : ℕ) : Law :=
  (m : ℝ≥0∞) • Measure.count.restrict (range (fun a ↦ A.act a x))

def ClassLaw (a : Γ) (α : Law) := ∃ b m x, Primitive b ∧ Axis A b x ∧
  0 < m ∧ b^m = a ∧ α = curve A x m

def Poincare (x y : ℂ) := 2 * (fun t : ℝ ↦ Real.log (t + √(1+t^2))) (‖x-y‖ / √((1-‖x‖^2)*(1-‖y‖^2)))
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
local notation "G" => SmoothMetric B M
def distance (p : ℂ → M) (g : G) (x y : ℂ) : ℝ :=
  (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ disk ∧ c 0 = x ∧ c 1 = y ∧
    ContMDiff 𝓘(ℝ) 𝓘(ℝ,B) ∞ (p ∘ c)), g.loopLength (p ∘ c)).toReal

structure Model (A : Action Γ) (h : G) where
  p : ℂ → M
  cover : IsCoveringMap (fun z : disk ↦ p z.val)
  onto : SurjOn p disk univ
  smooth : ContMDiffOn 𝓘(ℝ,ℂ) 𝓘(ℝ,B) ∞ p disk
  iso : ∀ x ∈ disk, ∀ y ∈ disk, distance p h x y = Poincare x y
  fibers : ∀ x ∈ disk, ∀ y ∈ disk, p x = p y ↔ ∃! a : Γ, A.d a x = y
  isometry : ∀ a x, x ∈ disk → ∀ y ∈ disk, Poincare (A.d a x) (A.d a y) = Poincare x y
  proper : ∀ K ⊆ disk, IsCompact K → {a | (A.d a '' K ∩ K).Nonempty}.Finite
  compact : ∃ K ⊆ disk, IsCompact K ∧ ∀ x ∈ disk, ∃ a, A.d a x ∈ K

variable {A : Action Γ} {h : SmoothMetric B M} (P : Model (B := B) (M := M) A h)
def Line (g : G) (c : ℝ → ℂ) :=
  Continuous c ∧ range c ⊆ disk ∧ ∃ z : UnitSphere g,
    ∀ t, (Model.p (B := B) P) (c t) = baseProjection g (geodesicFlow g t z)
def Ends (c : ℝ → ℂ) (a b : ℂ) := Tendsto c atBot (𝓝 a) ∧ Tendsto c atTop (𝓝 b)
def HasEnds (c : ℝ → ℂ) (x : Endpoints) := ∃ a b, Ends c a b ∧ pair a b = x.val

/-- GE-D4-mass. The unnormalized Liouville law. -/
def mass (g : G) : Measure (UnitSphere g) :=
  (area g : Measure M) univ • (liouville g : Measure (UnitSphere g))

def Invariant (g : G) (ν : Measure (UnitSphere g)) :=
  IsFiniteMeasure ν ∧ ν.map (reversal g) = ν ∧ ∀ t, ν.map (geodesicFlow g t) = ν

/- A measurable origin on each time-shift class is given by the first
closest approach to zero. Both orientations occur in this transversal. -/
abbrev PathSpace := ℝ → ℂ
def Center (c : PathSpace) :=
  ∀ t : ℝ, ‖c 0‖ ≤ ‖c t‖ ∧ (‖c 0‖ = ‖c t‖ → 0 ≤ t)
def Lift (g : G) (ν : Measure (UnitSphere g)) (up : Measure (ℂ × UnitSphere g)) :=
  (∀ᵐ z ∂up, z.1 ∈ disk ∧ (Model.p (B := B) P) z.1 = baseProjection g z.2) ∧
    ∀ W ⊆ disk, IsOpen W → InjOn (Model.p (B := B) P) W →
      (up.restrict (W ×ˢ univ)).map Prod.snd = ν.restrict (baseProjection g ⁻¹' ((Model.p (B := B) P) '' W))
def Transverse (g : G) (ν : Measure (UnitSphere g)) (τ : Measure PathSpace) :=
  SigmaFinite τ ∧ (∀ᵐ c ∂τ, Line P g c ∧ Center c) ∧
  ∃ z : PathSpace → UnitSphere g, Measurable z ∧
    (∀ᵐ c ∂τ, ∀ t, (Model.p (B := B) P) (c t) = baseProjection g (geodesicFlow g t (z c))) ∧
    Lift P g ν ((τ.prod (volume : Measure ℝ)).map
      (fun q ↦ (q.1 q.2, geodesicFlow g q.2 (z q.1))))

/-- GE-D4-push. Graph of the pushforward, before proving existence and uniqueness. -/
def Push (g : G) (ν : Measure (UnitSphere g)) (α : Law) :=
  ∃ (τ : Measure PathSpace) (e : PathSpace → Endpoints), Transverse P g ν τ ∧
    Measurable e ∧ (∀ᵐ c ∂τ, HasEnds c (e c)) ∧ τ.map e = α

/-- GE-D4-L. No additional scaling of the endpoint push. -/
def LiouvilleCurrent (g : G) := Push P g (mass g)

/-- GE-D4-length. Length relative to the given Liouville current. -/
def length (D : Set (Endpoints × Endpoints)) (C α : Law) := (π/2)*intersection D α C

/-- GE-S4-hyp. The same disk and deck group for all comparison metrics. -/
theorem hyperbolicModel
    (χ : surfaceEuler B M < 0) :
    ∃ (Γ : Type) (_inst : Group Γ) (_ : Countable Γ) (A : @Action Γ _inst) (h : G), letI := _inst; Nonempty (Model A h) := by sorry

def Cross (c d : PathSpace) (S : Set ℂ) :=
  ∃ s t, c s = d t ∧ c s ∈ S ∧ det (deriv c s) (deriv d t) ≠ 0

def Valid (A : Action Γ) (D : Set (Endpoints × Endpoints)) :=
  (∀ α β, Current A α → Current A β → intersection D α β = intersection D β α) ∧
  (∀ α β γ, Current A α → Current A β → Current A γ →
    intersection D (α+β) γ = intersection D α γ + intersection D β γ) ∧
  (∀ r : ℝ≥0∞, r ≠ ⊤ → ∀ α β, Current A α → Current A β →
    intersection D (r • α) β = r.toReal * intersection D α β) ∧
  ∀ u v α β, (∀ n, Current A (u n)) → (∀ n, Current A (v n)) →
    Current A α → Current A β → Vague u α → Vague v β →
    Tendsto (fun n ↦ intersection D (u n) (v n)) atTop (𝓝 (intersection D α β))

variable (g k : SmoothMetric B M)
/-- GE-S4-min. Every lifted segment minimizes uniquely. -/
theorem minimizing
    (hg : NoConjugatePoints g) :
    (∀ c, Line P g c → ∀ s t, distance (Model.p (B := B) P) g (c s) (c t) = |t-s|) ∧
    ∀ x ∈ disk, ∀ y ∈ disk, x ≠ y →
      ∃! c, Line P g c ∧ c 0 = x ∧ ∃ t > 0, c t = y := by sorry

/-- GE-S4-diverge. Crossing lines have disjoint endpoint sets. -/
theorem disjointEnds
    (hg : NoConjugatePoints g) (c d : PathSpace) (hc : Line P g c) (hd : Line P g d)
    (hx : Cross c d disk) (a b e f : ℂ) (h₁ : Ends c a b) (h₂ : Ends d e f) :
    Disjoint ({a,b} : Set ℂ) {e,f} := by sorry

/-- GE-S4-linked. The crossing is unique and detects alternating endpoints. -/
theorem crossingCriterion
    (hg : NoConjugatePoints g) (c d : PathSpace) (hc : Line P g c) (hd : Line P g d)
    (hne : range c ≠ range d) (x y : Endpoints) (hx : HasEnds c x) (hy : HasEnds d y) :
    (Cross c d disk ↔ Linked x y) ∧ (range c ∩ range d).Subsingleton := by sorry

/-- GE-S4-lift. Uniqueness on the centered transversal. -/
theorem transverseLaw
    (hg : NoConjugatePoints g) (ν : Measure (UnitSphere g)) (hi : Invariant g ν) :
    ∃! τ, Transverse P g ν τ := by sorry

/-- GE-S4-radon. Local finiteness and invariance of the full endpoint push. -/
theorem radonPush
    (hg : NoConjugatePoints g) (ν : Measure (UnitSphere g)) (hi : Invariant g ν) :
    (∃ α, Push P g ν α) ∧ ∀ α, Push P g ν α → Current A α := by sorry

/-- GE-S4-tangent. Tangencies to a fixed lifted geodesic are null. -/
theorem tangentNull
    (hg : NoConjugatePoints g) (hk : NoConjugatePoints k)
    (c : PathSpace) (hc : Line P g c) (τ : Measure PathSpace) (ht : Transverse P k (mass k) τ) :
    τ {d | ∃ s t, c s = d t ∧ det (deriv c s) (deriv d t) = 0} = 0 := by sorry

def speed (g k : G) (z : UnitSphere g) :=
  √(k.inner z.val.proj z.val.snd z.val.snd)

def Represents (g : G) (γ : MarkedOrbit g) (a : Γ) :=
  ∃ c : PathSpace, Continuous c ∧ range c ⊆ disk ∧
    (∀ t, (Model.p (B := B) P) (c t) = g.traversal γ t) ∧ c 1 = A.d a (c 0)

def Fundamental (A : Action Γ) (W : Set ℂ) :=
  MeasurableSet W ∧ W ⊆ disk ∧ ∀ x ∈ disk, ∃! a, A.d a x ∈ W

variable {D : Set (Endpoints × Endpoints)}
include P in
/-- GE-S4-domain. All Borel selectors have the same finite mass. -/
theorem domainIndependence
    (d : Domain A D) (D' : Set (Endpoints × Endpoints)) (d' : Domain A D')
    (α β : Law) (ha : Current A α) (hb : Current A β) :
    (α.prod β) D ≠ ⊤ ∧ (α.prod β) D = (α.prod β) D' := by sorry

/-- GE-S4-actual. Select an ordered crossing by its base point. -/
theorem actualLines
    (hg : NoConjugatePoints g) (d : Domain A D) (W : Set ℂ) (hw : Fundamental A W)
    (μ ν : Measure (UnitSphere g)) (hm : Invariant g μ) (hn : Invariant g ν)
    (σ τ : Measure PathSpace) (hs : Transverse P g μ σ) (ht : Transverse P g ν τ)
    (α β : Law) (ha : Push P g μ α) (hb : Push P g ν β) :
    (α.prod β) D = (σ.prod τ) {q | Cross q.1 q.2 W} := by sorry

/-- GE-S4-orbit. Traversal multiplicity is retained. -/
theorem orbitalCurrent
    (hg : NoConjugatePoints g) (γ : MarkedOrbit g) (a : Γ) (ha : Represents P g γ a)
    (α : Law) (hc : ClassLaw A a α) :
    Push P g (ENNReal.ofReal γ.period • (referenceOrbit g g γ : Measure (UnitSphere g))) α := by sorry

/-- GE-S4-crofton. Self-pairing and marked length. -/
theorem crofton
    (hg : NoConjugatePoints g) (d : Domain A D) (C : Law) (hc : LiouvilleCurrent P g C) :
    intersection D C C = 2 * (area g : Measure M).real univ / π ∧
    length D C C = (area g : Measure M).real univ ∧
    ∀ γ a α, Represents P g γ a → ClassLaw A a α → length D C α = γ.period := by sorry

/-- GE-S4-count. Ordered transverse count between metrics. -/
theorem mixedCount
    (hg : NoConjugatePoints g) (hk : NoConjugatePoints k) (d : Domain A D)
    (C K : Law) (hc : LiouvilleCurrent P g C) (hd : LiouvilleCurrent P k K) :
    intersection D C K ≤ 2/π * ∫ z, speed g k z ∂mass g := by sorry

/-- GE-L4.2. General and conformal bounds. -/
theorem lengthBound
    (hg : NoConjugatePoints g) (hk : NoConjugatePoints k) (d : Domain A D)
    (C K : Law) (hc : LiouvilleCurrent P g C) (hd : LiouvilleCurrent P k K) :
    length D K C ≤ (∫ z, speed g k z ∂mass g) ∧
    ∀ f : C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯, k = g.conformal f →
      length D K C ≤ ∫ x, Real.exp (f x) ∂(area g : Measure M) := by sorry

def Shadow (c d : PathSpace) (R : ℝ) (I : Set ℝ) :=
  (∀ t ∈ I, ∃ s ∈ I, Poincare (c t) (d s) ≤ R) ∧
  (∀ s ∈ I, ∃ t ∈ I, Poincare (c t) (d s) ≤ R)

variable (u : ℕ → SmoothMetric B M)
/-- GE-S4-track. Common parameters for lines and both rays. -/
theorem uniformTracking
    (hg : NoConjugatePoints g) (hu : ∀ n, NoConjugatePoints (u n)) (ht : Tendsto u atTop (𝓝 g)) :
    ∃ L ≥ (1 : ℝ), ∃ R ≥ (0 : ℝ), ∀ k ∈ insert g (range u), ∀ c, Line P k c →
      (∀ s t, |s-t| / L ≤ Poincare (c s) (c t) ∧ Poincare (c s) (c t) ≤ L*|s-t|) ∧
      ∃ d x, Line P h d ∧ HasEnds c x ∧ HasEnds d x ∧ Shadow c d R univ ∧
        Shadow c d R (Ici 0) ∧ Shadow c d R (Iic 0) := by sorry

/-- GE-S4-end. Compact-open convergence of lifted geodesics preserves ordered ends. -/
theorem endpoints
    (hg : NoConjugatePoints g) (hu : ∀ n, NoConjugatePoints (u n)) (ht : Tendsto u atTop (𝓝 g))
    (c : ℕ → PathSpace) (d : PathSpace) (hc : ∀ n, Line P (u n) (c n)) (hd : Line P g d)
    (hv : ∀ R : ℝ, TendstoUniformlyOn c d atTop (Icc (-R) R))
    (a b : ℕ → ℂ) (x y : ℂ) (hn : ∀ n, Ends (c n) (a n) (b n)) (he : Ends d x y) :
    Tendsto a atTop (𝓝 x) ∧ Tendsto b atTop (𝓝 y) := by sorry

def Weak {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] (μ : ℕ → Measure Y) (ν : Measure Y) :=
  ∀ f : Y → ℝ, Continuous f → Tendsto (fun n ↦ ∫ z, f z ∂μ n) atTop (𝓝 (∫ z, f z ∂ν))

/-- GE-S4-local. Full lifts on a fixed reference bundle. -/
theorem localLifts
    (μ : ℕ → Measure (UnitSphere g)) (ν : Measure (UnitSphere g))
    (hf : ∀ n, IsFiniteMeasure (μ n)) (hf' : IsFiniteMeasure ν) (hw : Weak μ ν)
    (v : ℕ → Measure (ℂ × UnitSphere g)) (w : Measure (ℂ × UnitSphere g))
    (hv : ∀ n, Lift P g (μ n) (v n)) (hw' : Lift P g ν w)
    (f : ℂ × UnitSphere g → ℝ) (hc : Continuous f) (hs : HasCompactSupport f)
    (hk : tsupport f ⊆ disk ×ˢ univ) :
    Tendsto (fun n ↦ ∫ z, f z ∂v n) atTop (𝓝 (∫ z, f z ∂w)) := by sorry

/-- GE-L4.1. Vague convergence after radial identification. -/
theorem currentContinuity
    (hg : NoConjugatePoints g) (hu : ∀ n, NoConjugatePoints (u n)) (ht : Tendsto u atTop (𝓝 g))
    (μ : ∀ n, Measure (UnitSphere (u n))) (ν : Measure (UnitSphere g))
    (hm : ∀ n, Invariant (u n) (μ n)) (hn : Invariant g ν)
    (hw : Weak (fun n ↦ (μ n).map (radial (u n) g)) ν)
    (α C : ℕ → Law) (β K : Law) (ha : ∀ n, Push P (u n) (μ n) (α n))
    (hb : Push P g ν β) (hc : ∀ n, LiouvilleCurrent P (u n) (C n)) (hk : LiouvilleCurrent P g K) :
    Vague α β ∧ Vague C K := by sorry

def DeckHalf {H : Type*} [Group H] (A : Action Γ) (U : Action H) (j : H →* Γ) (b : Γ) :=
  Function.Injective j ∧ b ∉ range j ∧ (∀ a, a ∈ range j ∨ ∃ t, a = b * j t) ∧
    ∀ t, U.d t = A.d (j t) ∧ U.act t = A.act (j t)

variable {H : Type*} [Group H] [Countable H] (U : Action H) (j : H →* Γ) (b : Γ)
section
include P
/-- GE-S4-axes. Deck symmetrization with full multiplicity. -/
theorem projectedAxes
    (hh : DeckHalf A U j b) (a : H) (α β : Law) (ha : ClassLaw U a α)
    (hb : ClassLaw A (j a) β) : β = α + α.map (A.act b) := by sorry

/-- GE-S4-pair. Doubling and descent of the pairing. -/
theorem pairDescent
    (hh : DeckHalf A U j b) (d : Domain A D) (E : Set (Endpoints × Endpoints))
    (e : Domain U E) (hv : Valid U E) :
    Valid A D ∧ ∀ α β, Current A α → Current A β →
      intersection E α β = 2 * intersection D α β := by sorry

/-- GE-S4-density. Project an approximating sequence and halve its weights. -/
theorem curveDescent
    (hh : DeckHalf A U j b) (α : Law) (hα : Current A α)
    (w : ℕ → ℝ) (hw : ∀ n, 0 < w n) (a : ℕ → H) (v : ℕ → Law)
    (hv : ∀ n, ClassLaw U (a n) (v n)) (ht : Vague (fun n ↦ ENNReal.ofReal (w n) • v n) α) :
    ∃ c : ℕ → Law, (∀ n, ClassLaw A (j (a n)) (c n)) ∧
      Vague (fun n ↦ ENNReal.ofReal (w n / 2) • c n) α := by sorry
end

def TestFormula (g k : G) (ψ : Endpoints → ℝ) (χ : ℂ → ℝ)
    (F : ℂ × UnitSphere g → ℝ) :=
  (∀ c z, Continuous c → range c ⊆ disk →
    (∀ t, (Model.p (B := B) P) (c t) = baseProjection k (geodesicFlow k t z)) →
    ∀ x, HasEnds c x → F (c 0,radial k g z) = χ (c 0)*ψ x / (∫ t, χ (c t))) ∧
  (∀ ν up α, Invariant k ν → Lift P k ν up → Push P k ν α →
    (∫ x, ψ x ∂α) = ∫ z, F (z.1,radial k g z.2) ∂up)

/-- GE-S4-test. Continuous extensions of the normalized whole-line test. -/
theorem compactFormula
    (hg : NoConjugatePoints g) (hu : ∀ n, NoConjugatePoints (u n)) (ht : Tendsto u atTop (𝓝 g))
    (ψ : Endpoints → ℝ) (hc : Continuous ψ) (hs : HasCompactSupport ψ) :
    ∃ (χ : ℂ → ℝ) (F : ℕ → ℂ × UnitSphere g → ℝ) (f : ℂ × UnitSphere g → ℝ)
      (K : Set (ℂ × UnitSphere g)), ContDiff ℝ ∞ χ ∧ HasCompactSupport χ ∧ tsupport χ ⊆ disk ∧
      (∀ x, 0 ≤ χ x) ∧ IsCompact K ∧ K ⊆ disk ×ˢ univ ∧
      (∀ n, Continuous (F n) ∧ tsupport (F n) ⊆ K ∧ TestFormula P g (u n) ψ χ (F n)) ∧
      Continuous f ∧ tsupport f ⊆ K ∧ TestFormula P g g ψ χ f ∧ TendstoUniformly F f atTop := by sorry

def arcInner (g : G) (x v w : ℂ) :=
  let L := mfderiv 𝓘(ℝ,ℂ) 𝓘(ℝ,B) (Model.p (B := B) P) x
  g.inner ((Model.p (B := B) P) x) (L v) (L w)

/-- GE-S4-densityAngle. Count all transverse hits on an arclength arc. -/
theorem angleDensity
    (hg : NoConjugatePoints g) (τ : Measure PathSpace) (ht : Transverse P g (mass g) τ)
    (c : PathSpace) (hc : ContDiff ℝ ∞ c) (L : ℝ) (hl : 0 < L)
    (hd : MapsTo c (Ioo 0 L) disk)
    (hs : ∀ t ∈ Ioo 0 L, arcInner P g (c t) (deriv c t) (deriv c t) = 1)
    (f : ℝ → ℝ → ℝ≥0∞) (hf : Measurable (Function.uncurry f)) :
    (∫⁻ d, ∑' s : Ioo 0 L, ∑' t : ℝ,
      if c s = d t ∧ det (deriv c s) (deriv d t) ≠ 0 then
        f s (Real.arccos ((if det (deriv c s) (deriv d t) < 0 then -1 else 1) *
          arcInner P g (c s) (deriv c s) (deriv d t))) else 0 ∂τ) =
      ∫⁻ s in Ioo 0 L, ∫⁻ θ in Ioo 0 π, f s θ * ENNReal.ofReal (Real.sin θ / π) := by sorry

/- Disk presentation of a finite-type oriented surface without cusps.
The core condition means that both ideal ends belong to the limit set. -/
def LimitPoint (A : Action Γ) (z : ℂ) :=
  ‖z‖ = 1 ∧ z ∈ closure (range (fun a ↦ A.d a 0))
def Core (A : Action Γ) (α : Law) :=
  Current A α ∧ ∀ᵐ x ∂α, ∃ p q, pair p q = x.val ∧ LimitPoint A p ∧ LimitPoint A q

variable (A)
/-- GE-S4-Bonahon. Single-curve density and continuous symmetric bilinear intersection. -/
theorem bonahon
    (fg : ∃ S : Finset Γ, Subgroup.closure (S : Set Γ) = ⊤)
    (discrete : ∀ K ⊆ disk, IsCompact K → {a | (A.d a '' K ∩ K).Nonempty}.Finite)
    (iso : ∀ a x, x ∈ disk → ∀ y ∈ disk, Poincare (A.d a x) (A.d a y) = Poincare x y)
    (free : ∀ a : Γ, a ≠ 1 → (∀ z ∈ disk, A.d a z ≠ z) ∧ ∃ x, Axis A a x)
    (oriented : ∀ a x y z, ‖x‖ = 1 → ‖y‖ = 1 → ‖z‖ = 1 → det (y-x) (z-x) > 0 →
      det (A.d a y - A.d a x) (A.d a z - A.d a x) > 0)
    (nonElementary : ∃ a b : Γ, a*b ≠ b*a) (d : Domain A D) :
    (∀ α, Core A α → ∃ (w : ℕ → ℝ) (c : ℕ → Law),
      (∀ n, 0 < w n ∧ ∃ a, ClassLaw A a (c n)) ∧ Vague (fun n ↦ ENNReal.ofReal (w n) • c n) α) ∧
    (∀ α β, Core A α → Core A β → intersection D α β = intersection D β α) ∧
    (∀ α β γ, Core A α → Core A β → Core A γ →
      intersection D (α+β) γ = intersection D α γ + intersection D β γ) ∧
    (∀ r : ℝ≥0∞, r ≠ ⊤ → ∀ α β, Core A α → Core A β →
      intersection D (r • α) β = r.toReal * intersection D α β) ∧
    ∀ v w α β, (∀ n, Core A (v n)) → (∀ n, Core A (w n)) → Core A α → Core A β →
      Vague v α → Vague w β →
      Tendsto (fun n ↦ intersection D (v n) (w n)) atTop (𝓝 (intersection D α β)) := by sorry

end GrassmannianYangyang.Drafts.Currents
