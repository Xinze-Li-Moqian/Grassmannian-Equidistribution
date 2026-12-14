module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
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

/-- GE-X-greenLine. Disconjugate normal Jacobi system in parallel coordinates. -/
theorem externalGreenLimits
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    (hd : finrank ℝ E = finrank ℝ B + 1) (hnormal : 0 < finrank ℝ B)
    (g : SmoothMetric E M) (c : ℝ → M)
    (F : ∀ t : ℝ, B →L[ℝ] TangentSpace IE (c t)) (K : ℝ → B →L[ℝ] B)
    (T : ℝ → ℝ → ((B × B) ≃L[ℝ] (B × B))) :
    let components (g : SmoothMetric E M) (p : M) (x : E) : Form :=
      g.toNondegenerateMetric.chartMetric p x
    let christoffel (G : E → Form) (V : Set E) (A : E → Coeff) :=
      ∀ x : E, x ∈ V → ∀ u v w : E, 2 * G x (A x u v) w =
        fderiv ℝ G x u v w + fderiv ℝ G x v u w - fderiv ℝ G x w u v
    let unitLine (g : SmoothMetric E M) (c : ℝ → M) :=
      ContMDiff 𝓘(ℝ) IE 2 c ∧ ∀ t : ℝ, ∀ p : M, c t ∈ (chartAt E p).source →
        let e := chartAt E p
        let x := (e ∘ c) t
        let v := deriv (e ∘ c) t
        components g p x v v = 1 ∧ ∃ A : E → Coeff, christoffel (components g p) e.target A ∧
          deriv (deriv (e ∘ c)) t + A x v v = 0
    let symmetric := fun a : B →L[ℝ] B ↦ ∀ x y : B, ⟪a x,y⟫ = ⟪x,a y⟫
    let graphOf := fun a : B →L[ℝ] B ↦ {p : B × B | p.2 = a p.1}
    unitLine g c →
    ( ∀ t : ℝ, ∀ p : M, c t ∈ (chartAt E p).source →
      let e := chartAt E p
      let x := e (c t)
      let v := deriv (e ∘ c) t
      let J := fun s u ↦ mfderiv IE IE e (c s) (F s u)
      let G := components g p
      ∃ A : E → Coeff, christoffel G e.target A ∧ ∀ u : B,
        G x (J t u) v = 0 ∧ (∀ w : B, G x (J t u) (J t w) = ⟪u,w⟫) ∧
        HasDerivAt (fun s ↦ J s u) (-A x v (J t u)) t ∧
        J t (K t u) = fderiv ℝ A x (J t u) v v - fderiv ℝ A x v (J t u) v +
          A x (J t u) (A x v v) - A x v (A x (J t u) v))
    → (∀ (s : ℝ) (p : B × B), T s s p = p) →
    (∀ (s t : ℝ) (p : B × B), HasDerivAt (fun r ↦ T s r p) ((T s t p).2, -K t (T s t p).1) t)
    → (∀ s t : ℝ, s ≠ t → ∀ p : B × B, p.1 = 0 → (T s t p).1 = 0 → p = 0) →
    ∃ (A : ℝ → ℝ → B →L[ℝ] B) (plus minus : ℝ → B →L[ℝ] B),
      (∀ s t : ℝ, s ≠ t → symmetric (A s t) ∧ graphOf (A s t) = {p | (T s t p).1 = 0}) ∧
      (∀ s : ℝ, Tendsto (A s) atTop (𝓝 (plus s)) ∧ Tendsto (A s) atBot (𝓝 (minus s))) ∧
      ∀ a : ℝ → B →L[ℝ] B, a ∈ ({plus,minus} : Set (ℝ → B →L[ℝ] B)) → ∀ s t : ℝ, symmetric (a s) ∧
        T s t '' graphOf (a s) = graphOf (a t) := by sorry

end GrassmannianYangyang
