module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

open Bundle Real TauCeti
open scoped RealInnerProductSpace ComplexConjugate
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M]
  [IsManifold 𝓘(ℝ,E) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
local notation "IE" => 𝓘(ℝ,E)
local notation "Metrics" => (fun r ↦ ContMDiffRiemannianMetric IE r E (fun x : M ↦ TangentSpace IE x))
variable {r : WithTop ℕ∞}

local notation "Form" => E →L[ℝ] E →L[ℝ] ℝ
local notation "Coeff" => E →L[ℝ] E →L[ℝ] E
local notation "Space" => fun n : ℕ ↦ EuclideanSpace ℝ (Fin n)
local notation "PlaneMap" => Space 2 →L[ℝ] Space 2

/-- GE-X-primeReturnPerturbation. Corollary 4.2 in parallel unit normal coordinates. -/
theorem externalPerturbSegments
    (hdim : finrank ℝ E = 2) (hr : 4 ≤ r) (hr' : r ≤ ∞) (g : Metrics r)
    (U : Set (Metrics r)) :
    let components (g : Metrics r) (p : M) (x : E) : Form :=
      g.toNondegenerateMetric.chartMetric p x
    let Ctwo (g : Metrics r) (U : Set (Metrics r)) :=
      ∃ (n : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ), 0 < ε ∧
        (∀ i : Fin n, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
        ∀ h : Metrics r, (∀ i : Fin n, ∀ d : ℕ, d ≤ 2 → ∀ x : E, x ∈ K i →
          ‖iteratedFDeriv ℝ d (components h (p i)) x -
           iteratedFDeriv ℝ d (components g (p i)) x‖ < ε) → h ∈ U
    let christoffel (G : E → Form) (V : Set E) (A : E → Coeff) :=
      ∀ x : E, x ∈ V → ∀ u v w : E, 2 * G x (A x u v) w =
        fderiv ℝ G x u v w + fderiv ℝ G x v u w - fderiv ℝ G x w u v
    let unitLine (g : Metrics r) (c : ℝ → M) :=
      ContMDiff 𝓘(ℝ) IE 2 c ∧ ∀ t : ℝ, ∀ p : M, c t ∈ (chartAt E p).source →
        let e := chartAt E p
        let x := (e ∘ c) t
        let v := deriv (e ∘ c) t
        components g p x v v = 1 ∧ ∃ A : E → Coeff, christoffel (components g p) e.target A ∧
          deriv (deriv (e ∘ c)) t + A x v v = 0
    let largeInj (g : Metrics r) :=
      ∃ R : ℝ, 1 < R ∧ ∀ c d : ℝ → M, unitLine g c → unitLine g d → c 0 = d 0 →
        ∀ s t : ℝ, s ∈ Ioc 0 R → t ∈ Ioc 0 R → c s = d t → c = d ∧ s = t
    let curvatureAlong (g : Metrics r) (c : ℝ → M) (K : ℝ → ℝ) :=
      ∀ t : ℝ, let p := c t;
        let e := chartAt E p
        let x := e p
        let G := components g p
        ∃ A : E → Coeff, christoffel G e.target A ∧ ∀ u v : E,
          G x (fderiv ℝ A x u v v - fderiv ℝ A x v u v +
            A x u (A x v v) - A x v (A x u v)) u =
            K t * (G x u u * G x v v - G x u v ^ 2)
    let transfer (g : Metrics r) (c : ℝ → M) (a b : ℝ) (L : PlaneMap) :=
      ∃ K : ℝ → ℝ, curvatureAlong g c K ∧ ∀ v : Space 2, ∃ y : ℝ → ℝ, ContDiff ℝ 2 y ∧
        (∀ t : ℝ, deriv (deriv y) t + K t * y t = 0) ∧ y a = v 0 ∧ deriv y a = v 1 ∧
          y b = L v 0 ∧ deriv y b = L v 1
    largeInj g → Ctwo g U →
    ∃ δ : ℝ, 0 < δ ∧ ∀ (c : ℝ → M) (m : ℕ) (τ : ℝ), 0 < m → τ ∈ Icc (1/2:ℝ) 1 →
      unitLine g c → Function.Periodic c (m*τ) →
      (∀ t : ℝ, 0 < t → Function.Periodic c t → (m:ℝ)*τ ≤ t) →
      ∀ W : Set M, IsOpen W → range c ⊆ W →
      ∀ L B : Fin m → PlaneMap, (∀ i : Fin m, transfer g c (i.val*τ) ((i.val+1:ℝ)*τ) (L i)) →
      (∀ i : Fin m, (B i).toLinearMap.det = 1 ∧ ‖B i - L i‖ < δ) →
      ∃ h : Metrics r, h ∈ U ∧ closure {x | h.inner x ≠ g.inner x} ⊆ W ∧ unitLine h c ∧
        ∀ i : Fin m, transfer h c (i.val*τ) ((i.val+1:ℝ)*τ) (B i) := by sorry

end GrassmannianYangyang
