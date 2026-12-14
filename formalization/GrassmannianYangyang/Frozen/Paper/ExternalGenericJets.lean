module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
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
local notation "Disk" => fun n : ℕ ↦ Fin (2*n) → ℝ
local notation "Center" => fun q : ℕ ↦ Fin q → ℂ

/-- Contreras C(i) for all metric regularities and dimensions, with third-order truncation. -/
theorem externalGenericJets
    (n : ℕ) (hn : 0 < n) (hd : finrank ℝ E = n+1) (hr : 4 ≤ r) (hr' : r ≤ ∞) :
    let components (g : Metrics r) (p : M) (x : E) : Form :=
      g.toNondegenerateMetric.chartMetric p x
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
    let vel (p : M) (c : ℝ → M) : E × E :=
      ((chartAt E p) (c 0), deriv (chartAt E p ∘ c) 0)
    let shift (c : ℝ → M) (s : ℝ) (t : ℝ) := c (t+s)
    let lifted (c : ℝ → M) (t : ℝ) : TangentBundle IE M :=
      ⟨c t, mfderiv 𝓘(ℝ) IE c t 1⟩
    let sectionReturn {n : ℕ} (g : Metrics r) (c : ℝ → M) (T : ℝ)
        (s : Disk n → ℝ → M) (F : Disk n → Disk n) :=
      let p := c 0
      let chart := fun z : Disk n × ℝ ↦ vel p (shift (s z.1) z.2)
      s 0 = c ∧ Function.Injective (fderiv ℝ chart 0) ∧ F 0 = 0 ∧
      ∃ τ : Disk n → ℝ, τ 0 = T ∧ ContDiffAt ℝ 3 F 0 ∧ ContDiffAt ℝ 3 τ 0 ∧
        ContDiffAt ℝ 3 chart 0 ∧ ∀ᶠ z in 𝓝 0, unitLine g (s z) ∧
          s z 0 ∈ (chartAt E p).source ∧ s (F z) = shift (s z) (τ z)
    let eigen {n : ℕ} (F : Disk n → Disk n) (z : ℂ) :=
      let L := fderiv ℝ F 0
      ∃ a b : Disk n, (a ≠ 0 ∨ b ≠ 0) ∧ L a = z.re • a - z.im • b ∧ L b = z.im • a + z.re • b
    let centerForm {q : ℕ} (g : Metrics r) (p : M) (d : Center q → E × E) :=
      let α := fun (u z : Center q) ↦
        components g p (d z).1 (d z).2 (fderiv ℝ d z u).1
      ∀ᶠ z in 𝓝 0, ∀ u v : Center q,
        fderiv ℝ (α v) z u - fderiv ℝ (α u) z v =
          ∑ j, ((u j).im * (v j).re - (u j).re * (v j).im)
    let jetQ {n : ℕ} (g : Metrics r) (c : ℝ → M) (s : Disk n → ℝ → M) (F : Disk n → Disk n) :=
      (∃ roots : Fin (2*n) → ℂ, Function.Injective roots ∧ ∀ i : Fin (2*n), eigen F (roots i)) ∧
      ∃ (q : ℕ) (a : Fin q → ℝ) (β : Matrix (Fin q) (Fin q) ℝ)
        (j : Center q → Disk n) (G : Center q → Center q),
        let ρ := fun i ↦ Complex.exp ((2*Real.pi*a i : ℝ) * Complex.I)
        (∀ z : ℂ, eigen F z → ‖z‖ = 1 → ∃ i : Fin q, z = ρ i ∨ z = conj (ρ i)) ∧
        (∀ ν : Fin q → ℤ, (∑ i, (ν i).natAbs) ∈ Icc 1 4 → ∏ i, ρ i ^ (ν i) ≠ 1) ∧
        β.det ≠ 0 ∧ j 0 = 0 ∧ ContDiffAt ℝ 3 j 0 ∧ Function.Injective (fderiv ℝ j 0) ∧
        centerForm g (c 0) (vel (c 0) ∘ s ∘ j) ∧ ContDiffAt ℝ 3 G 0 ∧
        GrassmannianEquidistribution.FlatJetThree (F ∘ j - j ∘ G) ∧
        GrassmannianEquidistribution.FlatJetThree (G - fun z i ↦
          Complex.exp ((2*Real.pi*(a i + ∑ l, β i l * ‖z l‖^2) : ℝ) * Complex.I) * z i)
    let hyper (g : Metrics r) (n : ℕ) (c : ℝ → M) :=
      unitLine g c ∧ ∃ T : ℝ, 0 < T ∧ Function.Periodic c T ∧
        ∃ (s : Disk n → ℝ → M) (F : Disk n → Disk n), sectionReturn g c T s F ∧ ∀ z : ℂ, eigen F z → ‖z‖ ≠ 1
    let weak (c d : ℝ → M) (l : Filter ℝ) :=
      Tendsto (lifted d) l (𝓝ˢ (range (lifted c)))
    let tangentBranch (g : Metrics r) (c d : ℝ → M) (l : Filter ℝ) (v : E × E) :=
      ∃ a : ℝ → ℝ → M, a 0 = d ∧ ContDiffAt ℝ 1 (vel (d 0) ∘ a) 0 ∧
        deriv (vel (d 0) ∘ a) 0 = v ∧
        (∀ᶠ s in 𝓝 0, unitLine g (a s) ∧ weak c (a s) l ∧
          a s 0 ∈ (chartAt E (d 0)).source) ∧
        ∀ U : Set (TangentBundle IE M × TangentBundle IE M), IsOpen U →
          (∀ z : TangentBundle IE M, (z,z) ∈ U) → ∀ᶠ s in 𝓝 0, ∀ t : ℝ,
            (l = atTop ∧ 0 ≤ t ∨ l = atBot ∧ t ≤ 0) → (lifted (a s) t, lifted d t) ∈ U
    let transverse (g : Metrics r) (n : ℕ) :=
      ∀ c b d : ℝ → M, hyper g n c → hyper g n b → unitLine g d →
        weak c d atTop → weak b d atBot →
        ∀ v : E × E, fderiv ℝ (fun w : E × E ↦ components g (d 0) w.1 w.2 w.2)
          (vel (d 0) d) v = 0 →
        ∃ u w : E × E, tangentBranch g c d atTop u ∧ tangentBranch g b d atBot w ∧ v = u+w
    let metricOpen (U : Set (Metrics r)) :=
      ∀ g : Metrics r, g ∈ U → ∃ (n k : ℕ) (p : Fin n → M) (K : Fin n → Set E) (ε : ℝ),
        (k : WithTop ℕ∞) ≤ r ∧ 0 < ε ∧ (∀ i : Fin n, IsCompact (K i) ∧ K i ⊆ (chartAt E (p i)).target) ∧
        ∀ h : Metrics r, (∀ i : Fin n, ∀ d : ℕ, d ≤ k → ∀ x : E, x ∈ K i →
          ‖iteratedFDeriv ℝ d (components h (p i)) x -
           iteratedFDeriv ℝ d (components g (p i)) x‖ < ε) → h ∈ U
    ∃ U : ℕ → Set (Metrics r), (∀ i : ℕ, metricOpen (U i) ∧
      ∀ V : Set (Metrics r), metricOpen V → V.Nonempty → (U i ∩ V).Nonempty) ∧
      ∀ g : Metrics r, g ∈ ⋂ i, U i → transverse g n ∧ ∀ c : ℝ → M, unitLine g c →
        ∀ T : ℝ, 0 < T → Function.Periodic c T →
          ∃ (s : Disk n → ℝ → M) (F : Disk n → Disk n), sectionReturn g c T s F ∧
            jetQ g c s F := by sorry

end GrassmannianYangyang
