import GrassmannianYangyang.Drafts.Analytic
import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Twist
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

open Bundle TauCeti Real
open scoped ComplexConjugate RealInnerProductSpace
open GrassmannianEquidistribution.Surface
namespace GrassmannianYangyang.Drafts.Literature

section Surface
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]
variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "P" => Fourier.project g o
local notation "m₀" => (liouville g : Measure (UnitSphere g))
local notation "Φ" => geodesicFlow g

def anti (u : D) (f : S → ℂ) := u (fun z ↦ conj (f z))

/-- GE-X-blpExpansion. The test argument in the source is conjugate-linear. -/
theorem expansion
    : letI : R := ⟨g.toRiemannianMetric⟩
      ∀ u : D, IsDistribution o u → ∃ v : ℤ → D,
        (∀ k, IsDistribution o (v k) ∧ HasMode o (v k) k (v k)) ∧
        ∀ f, SmoothTest o f → (∀ k, anti g (v k) f = anti g u (P k f)) ∧
          HasSum (fun k ↦ anti g (v k) f) (anti g u f) := by sorry

/-- GE-X-blpSmoothProjection. Character and orthogonal projection on smooth sections. -/
theorem projection
    : letI : R := ⟨g.toRiemannianMetric⟩
      ∀ f, SmoothTest o f →
        (∀ z, HasSum (fun k : ℤ ↦ P k f z) (f z)) ∧
        ∀ k : ℤ, SmoothTest o (P k f) ∧ (∀ z, verticalDerivative o (P k f) z =
          k * Complex.I * P k f z) ∧ ∀ h, SmoothTest o h →
          (∀ z, verticalDerivative o h z = k * Complex.I * h z) →
          (∫ z, (f z - P k f z) * conj (h z) ∂m₀) = 0 := by sorry

def cut (f : S → ℂ) (z : S) := ∑' k : ℕ, P k f z
def ladder (s : ℤ) (f : S → ℂ) (z : S) :=
  letI : R := ⟨g.toRiemannianMetric⟩
  (flowDerivative f z - s * Complex.I * horizontalDerivative o f z) / 2
def attenuated (a : M → ℂ) (u : D) : D :=
  letI : R := ⟨g.toRiemannianMetric⟩
  fun f ↦ -u (flowDerivative f) + u (fun z ↦ a (baseProjection g z) * f z)

/-- GE-X-blpSzego. Equations (2.8) and (4.1) including the attenuation. -/
theorem commutator
    : letI : R := ⟨g.toRiemannianMetric⟩
      (∀ f, SmoothTest o f → cut g o (flowDerivative f) - flowDerivative (cut g o f) =
        ladder g o 1 (P (-1) f) - ladder g o (-1) (P 0 f)) ∧
      ∀ (a : M → ℂ) (u : D) (b : ℤ → S → ℂ) (h : S → ℂ),
        ContMDiff 𝓘(ℝ,B) 𝓘(ℝ,ℂ) ∞ a → IsDistribution o u →
        (∀ k, SmoothTest o (b k) ∧ HasMode o u k (functionPairing m₀ (b k))) →
        SmoothTest o h → (∀ f, SmoothTest o f → attenuated g a u f = functionPairing m₀ h f) →
        ∃ v w, IsSzego o u v ∧ IsSzego o (attenuated g a u) w ∧
          ∀ f, SmoothTest o f → attenuated g a v f = w f +
            functionPairing m₀ (ladder g o (-1) (b 0) - ladder g o 1 (b (-1))) f := by sorry

/-- GE-T2.8. Smooth low modes on an invariant distribution. -/
theorem singularSupportLaw
    : letI : R := ⟨g.toRiemannianMetric⟩
      ∀ (u : D) (a b : S → ℂ), IsDistribution o u → WeakFirstIntegral o u →
        SmoothTest o a → SmoothTest o b → HasMode o u 0 (functionPairing m₀ a) →
        HasMode o u 1 (functionPairing m₀ b) →
        let K := singularSupport o m₀ u
        IsClosed K ∧ (∀ t, Φ t '' K = K) ∧ ∀ z ∈ K, ¬ HasConjugatePoints g (fun t ↦ baseProjection g (Φ t z)) := by sorry

/-- GE-X-liStaffa. One sequence for all smooth real tests. -/
theorem baseSequence
    : ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M), ∃ a : ℕ → MarkedOrbit h,
      ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f →
        Tendsto (fun n : ℕ ↦
          (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
            f (baseProjection h (geodesicFlow h t (a j).point))) /
            (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
          (𝓝 (∫ x, f x ∂(areaProbability h : Measure M))) := by sorry

/-- GE-T2.11. Smooth surface instance with the truncated third jet. -/
theorem genericJets
    : ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M),
      h.GenericJets ∧ h.TransverseIntersections := by sorry

def asymptotic (p : S) (l : Filter ℝ) := {q : S | ∃ s : ℝ,
  ∀ U : Set (S × S), IsOpen U → (∀ x, (x,x) ∈ U) →
    ∀ᶠ t in l, (Φ t q, Φ (t+s) p) ∈ U}

/- An immersed path is continuous for the uniform-on-the-whole-tail topology.
The phase is allowed to vary along it. -/
open Classical in
def branch (p : S) (l : Filter ℝ) (x y : S) :=
  ∃ c : ℝ → S, c 0 = x ∧ c 1 = y ∧ (∀ r ∈ Icc 0 1,
    c r ∈ asymptotic g p l ∧ c r ∉ (Φ).orbit p) ∧
    ∀ r ∈ Icc 0 1, ∀ U : Set (S × S), IsOpen U → (∀ z, (z,z) ∈ U) →
      ∀ᶠ s in 𝓝[Icc 0 1] r, ∀ t : ℝ, (if l = atTop then 0 ≤ t else t ≤ 0) →
        (Φ t (c s), Φ t (c r)) ∈ U

/-- GE-X-contrerasOliveira. Every branch and both closures. -/
theorem homoclinics
    (hk : g.KupkaSmale) (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period) :
    let p := γ.point
    let W := asymptotic g p
    closure (W atTop) = closure (W atBot) ∧ ∀ l : Filter ℝ, l = atTop ∨ l = atBot →
      ∀ x ∈ W l \ (Φ).orbit p, ∃ y ∈ (W atTop ∩ W atBot) \ (Φ).orbit p,
        ∀ t, branch g p l x (Φ t y) := by sorry
end Surface

section Analysis

def gromov {X : Type*} [MetricSpace X] (x y w : X) := (dist x w + dist y w - dist x y)/2
/-- GE-X-morseTracking. The interval map need not be continuous. -/
theorem tracking
    {X : Type*} [MetricSpace X] (δ a b L C : ℝ) (hδ : 0 ≤ δ)
    (hyp : ∀ x y z w : X, min (gromov x y w) (gromov y z w) - δ ≤ gromov x z w)
    (hab : a ≤ b) (hL : 1 ≤ L) (hC : 0 ≤ C) (f c : ℝ → X)
    (hf : ∀ s ∈ Icc a b, ∀ t ∈ Icc a b,
      |s-t|/L-C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L*|s-t|+C)
    (h₀ : c 0 = f a) (h₁ : c (dist (f a) (f b)) = f b)
    (hc : ∀ s ∈ Icc 0 (dist (f a) (f b)), ∀ t ∈ Icc 0 (dist (f a) (f b)),
      dist (c s) (c t) = |s-t|) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92*L^2*(C+δ) := by sorry

/-- GE-X-abbondandoloMajer. Spectral splitting in the adapted maximum norm. -/
theorem stableGraph
    {A B : Type*} [NormedAddCommGroup A] [NormedSpace ℝ A] [CompleteSpace A]
    [NormedAddCommGroup B] [NormedSpace ℝ B] [CompleteSpace B]
    (k : WithTop ℕ∞) (hk : 1 ≤ k) (f : OpenPartialHomeomorph (A × B) (A × B))
    (h : (0:A × B) ∈ f.source) (h₀ : f 0 = 0) (hf : ContDiffOn ℝ k f f.source)
    (hi : ContDiffOn ℝ k f.symm f.target) (a : A ≃L[ℝ] A) (b : B ≃L[ℝ] B)
    (hd : ∀ p : A × B, fderiv ℝ f 0 p = (a p.1, b p.2))
    (ha : ‖a.toContinuousLinearMap‖ < 1) (hb : ‖b.symm.toContinuousLinearMap‖ < 1) :
    ∃ r₀ > (0:ℝ), ∀ r ∈ Ioc 0 r₀, Metric.closedBall 0 r ⊆ f.source ∧
      ∃ w : A → B, ContDiffOn ℝ k w (Metric.closedBall 0 r) ∧ w 0 = 0 ∧ fderiv ℝ w 0 = 0 ∧
        ∀ p : A × B, (p.1 ∈ Metric.closedBall 0 r ∧ p.2 = w p.1) ↔
          (∀ n : ℕ, f^[n] p ∈ Metric.closedBall 0 r) ∧
            Tendsto (fun n : ℕ ↦ f^[n] p) atTop (𝓝 0) := by sorry

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/- Normal Jacobi data in a parallel frame. T s t transports data at s to t. -/
abbrev JacobiMap (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] :=
  ℝ → ℝ → ((E × E) ≃L[ℝ] (E × E))
def symmetric (a : E →L[ℝ] E) := ∀ x y, ⟪a x,y⟫ = ⟪x,a y⟫
def graphOf (a : E →L[ℝ] E) := {p : E × E | p.2 = a p.1}

open Fourier
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
abbrev Func (E H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := (E → ℂ) →ₗ[ℂ] H
def estimateOn (K : Set E) (m : ℕ) (C : ℝ) (u : Func E H) (f : E → ℂ) :=
  ∀ b : ℝ, 0 ≤ b → (∀ j ≤ m, ∀ x ∈ K, ‖iteratedFDeriv ℝ j f x‖ ≤ b) → ‖u f‖ ≤ C*b
def cone (Γ : Set E) (ξ : E) := IsOpen Γ ∧ ξ ∈ Γ ∧ 0 ∉ Γ ∧
  ∀ t : ℝ, 0 < t → ∀ y ∈ Γ, t • y ∈ Γ
def fbiDecay (u : Func E H) (p ξ : E) :=
  ∃ (χ : E → ℂ) (W Γ : Set E) (C δ : ℝ), Test univ χ ∧ (∀ᶠ x in 𝓝 p, χ x = 1) ∧
    IsOpen W ∧ p ∈ W ∧ cone Γ ξ ∧ 0 < C ∧ 0 < δ ∧ ∀ x ∈ W, ∀ η ∈ Γ,
      ‖u (fun y ↦ χ y * Complex.exp ((-‖η‖/2 * ‖x-y‖^2 : ℝ) -
        Complex.I * (⟪y-x,η⟫ : ℂ)))‖ ≤ C * Real.exp (-δ*‖η‖)

/-- GE-X-swCriterion. Proposition B.2 with the equivalent B.1 FBI test. -/
theorem criterion
    (u : Func E H) (hu : ∀ K : Set E, IsCompact K → ∃ (m : ℕ) (C : ℝ), 0 < C ∧
      ∀ f, Test K f → estimateOn K m C u f) (p ξ : E) (hne : ξ ≠ 0) :
    fbiDecay u p ξ ↔ ∃ (W K Γ : Set E) (v : ℕ → Func E H) (m : ℕ) (C : ℝ),
      IsOpen W ∧ p ∈ W ∧ IsCompact K ∧ cone Γ ξ ∧ 0 < C ∧
      ∀ n : ℕ, 1 ≤ n → (∀ f, ContDiff ℝ ∞ f → estimateOn K m C (v n) f) ∧
        (∀ f, Test W f → v n f = u f) ∧ ∀ y ∈ Γ,
        ‖y‖^n * ‖((2*Real.pi) ^ (-(finrank ℝ E : ℝ)/2)) •
          v n (fun x ↦ Complex.exp (-Complex.I * (⟪x,y⟫ : ℂ)))‖ ≤ C * (C*(n+1))^n := by sorry

/-- GE-X-swOperator. Principal-symbol inclusion in arbitrary analytic coordinates. -/
theorem operator
    (U : Set E) (h : IsOpen U) (u w : Functional E) (hu : Dist U u) (hw : Dist U w) :
    OperatorRule U u w := by sorry

variable {N : Type*} [TopologicalSpace N] [ChartedSpace E N] [IsManifold 𝓘(ℝ,E) ω N]
  [T2Space N] [SecondCountableTopology N]
def zeroOn (u : (N → ℂ) →ₗ[ℂ] ℂ) (V : Set N) :=
  ∀ f, ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,ℂ) ∞ f → HasCompactSupport f → tsupport f ⊆ V → u f = 0

def chartLaw (u : (N → ℂ) →ₗ[ℂ] ℂ) :=
  ∀ x : N, let e := chartAt E x;
    ∃ v : Functional E, Dist e.target v ∧
      (∀ f, Test e.target f → v f = u (e.source.indicator (fun y ↦ f (e y)))) ∧
      ∀ p ξ, WF e.target v p ξ → ¬ WF e.target v p (-ξ)

/-- GE-T2.10. Local and global vanishing for a distribution density. -/
theorem uniqueContinuation
    : (∀ (Z : Set N) (x : N), x ∈ Z → ∀ ρ : N → ℝ, ContMDiffAt 𝓘(ℝ,E) 𝓘(ℝ) ∞ ρ x →
    mfderiv 𝓘(ℝ,E) 𝓘(ℝ) ρ x ≠ 0 → (∀ᶠ y in 𝓝 x, y ∈ Z ↔ ρ y = 0) →
    ∃ U : Set N, IsOpen U ∧ x ∈ U ∧ (∀ y ∈ U, y ∈ Z ↔ ρ y = 0) ∧ IsConnected (U ∩ {y | ρ y < 0}) ∧
      IsConnected (U ∩ {y | 0 < ρ y}) ∧ ∀ u, chartLaw (E:=E) u →
      zeroOn (E:=E) u (U ∩ {y | ρ y < 0}) →
        ∃ V : Set N, IsOpen V ∧ Z ∩ U ⊆ V ∧ V ⊆ U ∧ zeroOn (E:=E) u V) ∧
    (ConnectedSpace N → ∀ u, chartLaw (E:=E) u → ∀ U : Set N, IsOpen U → U.Nonempty →
      zeroOn (E:=E) u U → zeroOn (E:=E) u univ) := by sorry
end Analysis

section Whitney
universe u v
variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type v} [TopologicalSpace M] [ChartedSpace E M] [T2Space M] [SecondCountableTopology M]
local notation "IE" => 𝓘(ℝ,E)
abbrev Space (m : ℕ) := EuclideanSpace ℝ (Fin m)
def embedded [IsManifold IE ω M] {d : ℕ} (i : M → Space d) :=
  Topology.IsEmbedding i ∧ ContMDiff IE 𝓘(ℝ,Space d) ω i ∧
    ∀ x, Function.Injective (mfderiv IE 𝓘(ℝ,Space d) i x)

/-- GE-X-whitneyEmbedding. Analytic realization in dimension twice the dimension plus one. -/
theorem embedding
    (r : WithTop ℕ∞) (hr : 1 ≤ r) (h : r ≤ ∞) [IsManifold IE r M] :
    ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace E N)
      (_ : IsManifold IE ω N) (_ : M ≃ₘ^r⟮IE,IE⟯ N)
      (ι : N → Space (2 * finrank ℝ E + 1)), embedded (E:=E) ι := by sorry

structure Atlas (E M : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] where
  ι : Type
  chart : ι → OpenPartialHomeomorph M E
  radius : ι → ℝ
  pos : ∀ i, 0 < radius i
  regular : ∀ i, chart i ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ω M
  extendsTo : ∀ i, Metric.closedBall 0 (radius i) ⊆ (chart i).target
  covers : ∀ p, ∃ i, p ∈ (chart i).source ∧ ‖chart i p‖ < radius i
  finite : ∀ K : Set M, IsCompact K →
    {i | ∃ p ∈ K, p ∈ (chart i).source ∧ ‖chart i p‖ < radius i}.Finite

/-- GE-X-whitneyApproximation. All partial derivatives through order r including order zero. -/
theorem approximation
    {m n a b : ℕ} [IsManifold IE ω M] (hm : finrank ℝ E = m)
    {N : Type*} [TopologicalSpace N] [ChartedSpace (Space n) N] [IsManifold 𝓘(ℝ,Space n) ω N]
    [T2Space N] [SecondCountableTopology N] (i : M → Space a) (j : N → Space b)
    (hi : embedded (E:=E) i) (hj : embedded (E:=Space n) j)
    (A : Atlas E M) (B : Atlas (Space n) N) (r : ℕ)
    (f : M → N) (hf : ContMDiff IE 𝓘(ℝ,Space n) r f) (η : C(M,ℝ)) (hp : ∀ p, 0 < η p) :
    ∃ F : M → N, ContMDiff IE 𝓘(ℝ,Space n) ω F ∧ ∀ l, ∀ x ∈ Metric.ball 0 (A.radius l),
      let p := (A.chart l).symm x
      ∃ k, (∀ y ∈ ({f p,F p} : Set N), y ∈ (B.chart k).source ∧ ‖B.chart k y‖ < B.radius k) ∧
        ∀ d ≤ r, ∀ v : Fin d → Fin (finrank ℝ E),
          ‖iteratedFDeriv ℝ d (B.chart k ∘ F ∘ (A.chart l).symm) x (fun z ↦ stdOrthonormalBasis ℝ E (v z)) -
           iteratedFDeriv ℝ d (B.chart k ∘ f ∘ (A.chart l).symm) x (fun z ↦ stdOrthonormalBasis ℝ E (v z))‖ <
             η p := by sorry
end Whitney

section Perturbation
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M]
  [IsManifold 𝓘(ℝ,E) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
local notation "IE" => 𝓘(ℝ,E)
local notation "Metrics" => (fun r ↦ ContMDiffRiemannianMetric IE r E (fun x : M ↦ TangentSpace IE x))
variable {r : WithTop ℕ∞}
abbrev Form (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] := E →L[ℝ] E →L[ℝ] ℝ
abbrev Coeff (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] := E →L[ℝ] E →L[ℝ] E

def components (g : Metrics r) (p : M) (x : E) : Form E :=
  g.toNondegenerateMetric.chartMetric p x

/- Finite intersections of uniform chart derivative neighborhoods restricted to Cʳ. -/
def Ctwo (g : Metrics r) (U : Set (Metrics r)) :=
  ∃ (n : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ), 0 < ε ∧
    (∀ i, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
    ∀ h : Metrics r, (∀ i, ∀ d : ℕ, d ≤ 2 → ∀ x ∈ K i,
      ‖iteratedFDeriv ℝ d (components h (p i)) x -
       iteratedFDeriv ℝ d (components g (p i)) x‖ < ε) → h ∈ U

def christoffel (G : E → Form E) (V : Set E) (A : E → Coeff E) :=
  ∀ x ∈ V, ∀ u v w, 2 * G x (A x u v) w =
    fderiv ℝ G x u v w + fderiv ℝ G x v u w - fderiv ℝ G x w u v

def unitLine (g : Metrics r) (c : ℝ → M) :=
  ContMDiff 𝓘(ℝ) IE 2 c ∧ ∀ t : ℝ, ∀ p : M, c t ∈ (chartAt E p).source →
    let e := chartAt E p
    let x := (e ∘ c) t
    let v := deriv (e ∘ c) t
    components g p x v v = 1 ∧ ∃ A, christoffel (components g p) e.target A ∧
      deriv (deriv (e ∘ c)) t + A x v v = 0


/- Theorem C(i) in arbitrary dimension. Use germs of families of complete unit
geodesics as sections. Read the contact form in coordinates as g(v,dx). -/
def vel (p : M) (c : ℝ → M) : E × E :=
  ((chartAt E p) (c 0), deriv (chartAt E p ∘ c) 0)
def shift (c : ℝ → M) (s : ℝ) (t : ℝ) := c (t+s)
def lifted (c : ℝ → M) (t : ℝ) : TangentBundle IE M :=
  ⟨c t, mfderiv 𝓘(ℝ) IE c t 1⟩

abbrev Disk (n : ℕ) := Fin (2*n) → ℝ
abbrev Center (q : ℕ) := Fin q → ℂ

def sectionReturn {n : ℕ} (g : Metrics r) (c : ℝ → M) (T : ℝ)
    (s : Disk n → ℝ → M) (F : Disk n → Disk n) :=
  let p := c 0
  let chart := fun z : Disk n × ℝ ↦ vel (E:=E) p (shift (s z.1) z.2)
  s 0 = c ∧ Function.Injective (fderiv ℝ chart 0) ∧ F 0 = 0 ∧
  ∃ τ : Disk n → ℝ, τ 0 = T ∧ ContDiffAt ℝ 3 F 0 ∧ ContDiffAt ℝ 3 τ 0 ∧
    ContDiffAt ℝ 3 chart 0 ∧ ∀ᶠ z in 𝓝 0, unitLine g (s z) ∧
      s z 0 ∈ (chartAt E p).source ∧ s (F z) = shift (s z) (τ z)

def eigen {n : ℕ} (F : Disk n → Disk n) (z : ℂ) :=
  let L := fderiv ℝ F 0
  ∃ a b : Disk n, (a ≠ 0 ∨ b ≠ 0) ∧ L a = z.re • a - z.im • b ∧ L b = z.im • a + z.re • b

def centerForm {q : ℕ} (g : Metrics r) (p : M) (d : Center q → E × E) :=
  let α := fun (u z : Center q) ↦
    components g p (d z).1 (d z).2 (fderiv ℝ d z u).1
  ∀ᶠ z in 𝓝 0, ∀ u v : Center q,
    fderiv ℝ (α v) z u - fderiv ℝ (α u) z v =
      ∑ j, ((u j).im * (v j).re - (u j).re * (v j).im)

def jetQ {n : ℕ} (g : Metrics r) (c : ℝ → M) (s : Disk n → ℝ → M) (F : Disk n → Disk n) :=
  (∃ roots : Fin (2*n) → ℂ, Function.Injective roots ∧ ∀ i, eigen F (roots i)) ∧
  ∃ (q : ℕ) (a : Fin q → ℝ) (β : Matrix (Fin q) (Fin q) ℝ)
    (j : Center q → Disk n) (G : Center q → Center q),
    let ρ := fun i ↦ Complex.exp ((2*Real.pi*a i : ℝ) * Complex.I)
    (∀ z, eigen F z → ‖z‖ = 1 → ∃ i, z = ρ i ∨ z = conj (ρ i)) ∧
    (∀ ν : Fin q → ℤ, (∑ i, (ν i).natAbs) ∈ Icc 1 4 → ∏ i, ρ i ^ (ν i) ≠ 1) ∧
    β.det ≠ 0 ∧ j 0 = 0 ∧ ContDiffAt ℝ 3 j 0 ∧ Function.Injective (fderiv ℝ j 0) ∧
    centerForm g (c 0) (vel (E:=E) (c 0) ∘ s ∘ j) ∧ ContDiffAt ℝ 3 G 0 ∧
    (∀ᶠ z in 𝓝 0, F (j z) = j (G z)) ∧
    GrassmannianEquidistribution.FlatJetThree (G - fun z i ↦
      Complex.exp ((2*Real.pi*(a i + ∑ l, β i l * ‖z l‖^2) : ℝ) * Complex.I) * z i)

def hyper (g : Metrics r) (n : ℕ) (c : ℝ → M) :=
  unitLine g c ∧ ∃ T > 0, Function.Periodic c T ∧
    ∃ (s : Disk n → ℝ → M) (F : Disk n → Disk n), sectionReturn g c T s F ∧ ∀ z, eigen F z → ‖z‖ ≠ 1

def weak (c d : ℝ → M) (l : Filter ℝ) :=
  Tendsto (lifted (E:=E) d) l (𝓝ˢ (range (lifted (E:=E) c)))

def tangentBranch (g : Metrics r) (c d : ℝ → M) (l : Filter ℝ) (v : E × E) :=
  ∃ a : ℝ → ℝ → M, a 0 = d ∧ ContDiffAt ℝ 1 (vel (E:=E) (d 0) ∘ a) 0 ∧
    deriv (vel (E:=E) (d 0) ∘ a) 0 = v ∧
    (∀ᶠ s in 𝓝 0, unitLine g (a s) ∧ weak (E:=E) c (a s) l ∧
      a s 0 ∈ (chartAt E (d 0)).source) ∧
    ∀ U : Set (TangentBundle IE M × TangentBundle IE M), IsOpen U →
      (∀ z, (z,z) ∈ U) → ∀ᶠ s in 𝓝 0, ∀ t : ℝ,
        (l = atTop ∧ 0 ≤ t ∨ l = atBot ∧ t ≤ 0) → (lifted (a s) t, lifted d t) ∈ U

def transverse (g : Metrics r) (n : ℕ) :=
  ∀ c b d, hyper g n c → hyper g n b → unitLine g d →
    weak (E:=E) c d atTop → weak (E:=E) b d atBot →
    ∀ v : E × E, fderiv ℝ (fun w : E × E ↦ components g (d 0) w.1 w.2 w.2)
      (vel (E:=E) (d 0) d) v = 0 →
    ∃ u w, tangentBranch g c d atTop u ∧ tangentBranch g b d atBot w ∧ v = u+w

def metricOpen (U : Set (Metrics r)) :=
  ∀ g ∈ U, ∃ (n k : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ),
    (k : WithTop ℕ∞) ≤ r ∧ 0 < ε ∧ (∀ i, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
    ∀ h : Metrics r, (∀ i, ∀ d ≤ k, ∀ x ∈ K i,
      ‖iteratedFDeriv ℝ d (components h (p i)) x -
       iteratedFDeriv ℝ d (components g (p i)) x‖ < ε) → h ∈ U

/-- GE-T2.11. Contreras C(i) with all iterates and weak intersections. -/
theorem genericAll
    (n : ℕ) (hn : 0 < n) (hd : finrank ℝ E = n+1) (hr : 4 ≤ r) (hr' : r ≤ ∞) :
    ∃ U : ℕ → Set (Metrics r), (∀ i, metricOpen (U i) ∧
      ∀ V : Set (Metrics r), metricOpen V → V.Nonempty → (U i ∩ V).Nonempty) ∧
      ∀ g ∈ ⋂ i, U i, transverse g n ∧ ∀ c, unitLine g c → ∀ T > 0, Function.Periodic c T →
        ∃ (s : Disk n → ℝ → M) (F : Disk n → Disk n), sectionReturn g c T s F ∧ jetQ g c s F := by sorry

/-- GE-X-greenLine. Disconjugate normal Jacobi system in parallel coordinates. -/
theorem greenLimits
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    (hd : finrank ℝ E = finrank ℝ B + 1) (hnormal : 0 < finrank ℝ B)
    (g : SmoothMetric E M) (c : ℝ → M) (hc : unitLine g c)
    (F : ∀ t, B →L[ℝ] TangentSpace IE (c t)) (K : ℝ → B →L[ℝ] B)
    (hframe : ∀ t : ℝ, ∀ p : M, c t ∈ (chartAt E p).source →
      let e := chartAt E p
      let x := e (c t)
      let v := deriv (e ∘ c) t
      let J := fun s u ↦ mfderiv IE IE e (c s) (F s u)
      let G := components g p
      ∃ A, christoffel G e.target A ∧ ∀ u : B,
        G x (J t u) v = 0 ∧ (∀ w, G x (J t u) (J t w) = ⟪u,w⟫) ∧
        HasDerivAt (fun s ↦ J s u) (-A x v (J t u)) t ∧
        J t (K t u) = fderiv ℝ A x (J t u) v v - fderiv ℝ A x v (J t u) v +
          A x (J t u) (A x v v) - A x v (A x (J t u) v))
    (T : JacobiMap B) (hid : ∀ s p, T s s p = p)
    (he : ∀ s t p, HasDerivAt (fun r ↦ T s r p) ((T s t p).2, -K t (T s t p).1) t)
    (hn : ∀ s t : ℝ, s ≠ t → ∀ p : B × B, p.1 = 0 → (T s t p).1 = 0 → p = 0) :
    ∃ (A : ℝ → ℝ → B →L[ℝ] B) (plus minus : ℝ → B →L[ℝ] B),
      (∀ s t, s ≠ t → symmetric (A s t) ∧ graphOf (A s t) = {p | (T s t p).1 = 0}) ∧
      (∀ s, Tendsto (A s) atTop (𝓝 (plus s)) ∧ Tendsto (A s) atBot (𝓝 (minus s))) ∧
      ∀ a ∈ ({plus,minus} : Set (ℝ → B →L[ℝ] B)), ∀ s t, symmetric (a s) ∧
        T s t '' graphOf (a s) = graphOf (a t) := by sorry

def largeInj (g : Metrics r) :=
  ∃ R > (1:ℝ), ∀ c d, unitLine g c → unitLine g d → c 0 = d 0 →
    ∀ s ∈ Ioc 0 R, ∀ t ∈ Ioc 0 R, c s = d t → c = d ∧ s = t

def curvatureAlong (g : Metrics r) (c : ℝ → M) (K : ℝ → ℝ) :=
  ∀ t : ℝ, let p := c t;
    let e := chartAt E p
    let x := e p
    let G := components g p
    ∃ A, christoffel G e.target A ∧ ∀ u v,
      G x (fderiv ℝ A x u v v - fderiv ℝ A x v u v +
        A x u (A x v v) - A x v (A x u v)) u =
        K t * (G x u u * G x v v - G x u v ^ 2)

abbrev PlaneMap := Space 2 →L[ℝ] Space 2
def transfer (g : Metrics r) (c : ℝ → M) (a b : ℝ) (L : PlaneMap) :=
  ∃ K, curvatureAlong g c K ∧ ∀ v : Space 2, ∃ y : ℝ → ℝ, ContDiff ℝ 2 y ∧
    (∀ t, deriv (deriv y) t + K t * y t = 0) ∧ y a = v 0 ∧ deriv y a = v 1 ∧
      y b = L v 0 ∧ deriv y b = L v 1

/-- GE-X-primeReturnPerturbation. Corollary 4.2 in parallel unit normal coordinates. -/
theorem perturbSegments
    (hdim : finrank ℝ E = 2) (hr : 4 ≤ r) (hr' : r ≤ ∞) (g : Metrics r) (hi : largeInj g)
    (U : Set (Metrics r)) (hU : Ctwo g U) :
    ∃ δ > (0:ℝ), ∀ (c : ℝ → M) (m : ℕ) (τ : ℝ), 0 < m → τ ∈ Icc (1/2:ℝ) 1 →
      unitLine g c → Function.Periodic c (m*τ) →
      (∀ t > 0, Function.Periodic c t → (m:ℝ)*τ ≤ t) →
      ∀ W : Set M, IsOpen W → range c ⊆ W →
      ∀ L B : Fin m → PlaneMap, (∀ i, transfer g c (i.val*τ) ((i.val+1:ℝ)*τ) (L i)) →
      (∀ i, (B i).toLinearMap.det = 1 ∧ ‖B i - L i‖ < δ) →
      ∃ h ∈ U, closure {x | h.inner x ≠ g.inner x} ⊆ W ∧ unitLine h c ∧
        ∀ i, transfer h c (i.val*τ) ((i.val+1:ℝ)*τ) (B i) := by sorry
end Perturbation

end GrassmannianYangyang.Drafts.Literature
