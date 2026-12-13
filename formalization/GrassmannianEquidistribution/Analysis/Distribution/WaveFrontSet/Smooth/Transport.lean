module

public import GrassmannianEquidistribution.Analysis.Distribution.Transport
public import TauCeti.Analysis.Distribution.WaveFrontSet.EllipticRegularity
import TauCeti.Analysis.Calculus.ContDiff.Bounds

/-!
# Transport and the smooth wave front set

In Euclidean coordinates Tau Ceti represents covectors by the real inner product.
The principal symbol of a vector field X at (x, ξ) is therefore ⟪X x, ξ⟫.
The analytic characteristic inclusion has its own proof in Analytic/VectorField.
-/

public section

open LineDeriv TopologicalSpace
open scoped Distributions RealInnerProductSpace ContDiff

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] {Ω : Opens E} {u : 𝓓'(Ω, ℂ)}

omit [FiniteDimensional ℝ E] in
/-- Moving repeated derivatives onto the cutoff. Tau Ceti normalizes the plane
wave as exp(-2πi⟪x, ξ⟫), so each derivative contributes a factor of 2π. -/
theorem localFourier_cutoff_derivatives {v : E} (hu : ∂_{v} u = 0)
    (φ : 𝓓(Ω, ℂ)) (ξ : E) (k : ℕ) :
    u.localFourier (∂^{fun _ : Fin k ↦ v} φ) ξ =
      (2 * Real.pi * Complex.I * ⟪v, ξ⟫ : ℂ) ^ k * u.localFourier φ ξ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [iteratedLineDerivOp_succ_left, pow_succ', mul_assoc, ← ih]
    have h := Distribution.localFourier_lineDerivOp u v (∂^{fun _ : Fin k ↦ v} φ) ξ
    rw [hu, Distribution.localFourier_zero] at h
    exact (sub_eq_zero.mp h.symm).symm

omit [FiniteDimensional ℝ E] in
/-- The growth exponent m is chosen before the number k of cutoff derivatives.
Only the constant may depend on k and the direction v. -/
theorem localFourier_uniform_order (u : 𝓓'(Ω, ℂ)) (φ : 𝓓(Ω, ℂ)) :
    ∃ m : ℕ, ∀ (v : E) (k : ℕ), ∃ C : ℝ, ∀ ξ : E,
      ‖u.localFourier (∂^{fun _ : Fin k ↦ v} φ) ξ‖ ≤ C * (1 + ‖ξ‖) ^ m := by
  let K : Compacts E := ⟨tsupport φ, φ.hasCompactSupport⟩
  obtain ⟨m, A, _, hA⟩ := u.exists_forall_norm_localFourier_le (K := K) φ.tsupport_subset
  refine ⟨m, fun v k ↦ ?_⟩
  have hs : tsupport (∂^{fun _ : Fin k ↦ v} φ : 𝓓(Ω, ℂ)) ⊆ tsupport φ := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [iteratedLineDerivOp_succ_left]
      exact (TestFunction.tsupport_lineDerivOp_subset _ _).trans ih
  let ψ : 𝓓(Ω, ℂ) := ∂^{fun _ : Fin k ↦ v} φ
  obtain ⟨B, _, hB⟩ := ψ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff
    (ψ.contDiff.of_le (m := m) (by exact_mod_cast le_top))
  exact ⟨A * B, hA ψ hs B hB⟩

/-- For X(x) = ∑ᵢ aᵢ(x) vᵢ and Xu = 0, every smooth wave front covector annihilates X.
The coefficients multiply the derivatives, as in the transport equation. -/
theorem inner_eq_zero_of_transport {ι : Type*} [Fintype ι]
    (v : ι → E) {a : ι → E → ℝ} (ha : ∀ i, ContDiff ℝ ∞ (a i))
    (hu : (∑ i, Distribution.smulLeftCLM (ha i) (∂_{v i} u)) = 0)
    {x ξ : E} (h : (x, ξ) ∈ u.waveFrontSet) :
    ⟪∑ i, a i x • v i, ξ⟫ = 0 := by
  have hw := Distribution.waveFrontSet_subset_waveFrontSet_sum_smul_smulLeftCLM_iteratedLineDerivOp_union
    Finset.univ (fun _ ↦ 1) ha (k := fun _ ↦ 1) (fun i ↦ ![v i]) (M := 1)
    (fun _ _ ↦ le_rfl) u h
  simp only [iteratedLineDerivOp_one, Matrix.cons_val_fin_one, one_smul, hu,
    Distribution.waveFrontSet_zero, Set.empty_union] at hw
  have hs := (TauCeti.mem_characteristicSet_iff.mp hw).2
  simp [TauCeti.principalSymbol_def, TauCeti.constCoeffPrincipalSymbol_def] at hs
  rw [sum_inner]
  simp only [real_inner_smul_left]
  exact_mod_cast hs

/-- A constant transport direction is orthogonal to every singular frequency. -/
theorem inner_eq_zero_of_lineDeriv_eq_zero {v : E} (hu : ∂_{v} u = 0)
    {x ξ : E} (h : (x, ξ) ∈ u.waveFrontSet) : ⟪v, ξ⟫ = 0 := by
  simpa using inner_eq_zero_of_transport (fun _ : Unit ↦ v)
    (a := fun _ _ ↦ 1) (fun _ ↦ contDiff_const) (by simpa using hu) h

/-- The planar model from the notes. Coordinate 0 is horizontal. -/
theorem waveFrontSet_horizontal {U : Opens (EuclideanSpace ℝ (Fin 2))} {T : 𝓓'(U, ℂ)}
    (hT : ∂_{EuclideanSpace.single (0 : Fin 2) (1 : ℝ)} T = 0) :
    T.waveFrontSet ⊆ {p | p.2 ≠ 0 ∧ p.2 0 = 0} := by
  rintro ⟨x, ξ⟩ h
  refine ⟨(Distribution.mem_waveFrontSet_iff.mp h).2.1, ?_⟩
  simpa [EuclideanSpace.inner_single_left] using inner_eq_zero_of_lineDeriv_eq_zero hT h

/-- The estimate on the whole closed cone, for every cutoff and decay order.
The vertex is included in this bound even though it is excluded from the wave front set. -/
theorem rapidDecay_of_lineDeriv_eq_zero {v : E} (hu : ∂_{v} u = 0)
    (φ : 𝓓(Ω, ℂ)) {c : ℝ} (hc : 0 < c) (N : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ ξ : E, c * ‖ξ‖ ≤ |⟪v, ξ⟫| →
      (1 + ‖ξ‖) ^ N * ‖u.localFourier φ ξ‖ ≤ C := by
  refine Distribution.exists_forall_one_add_norm_pow_mul_norm_localFourier_le_of_disjoint
    (T := u) (φ := φ) (V := {ξ : E | c * ‖ξ‖ ≤ |⟪v, ξ⟫|})
    (isClosed_le (by fun_prop) (by fun_prop)) ?_ ?_ N
  · intro t _ ξ hξ
    change c * ‖ξ‖ ≤ |⟪v, ξ⟫| at hξ
    change c * ‖t • ξ‖ ≤ |⟪v, t • ξ⟫|
    rw [norm_smul, Real.norm_eq_abs, real_inner_smul_right, abs_mul, mul_left_comm]
    exact mul_le_mul_of_nonneg_left hξ (abs_nonneg t)
  · apply Set.disjoint_left.mpr
    rintro ⟨x, ξ⟩ hξ h
    have hn := (Distribution.mem_waveFrontSet_iff.mp h).2.1
    have hle : c * ‖ξ‖ ≤ |⟪v, ξ⟫| := hξ.2
    rw [inner_eq_zero_of_lineDeriv_eq_zero hu h, abs_zero] at hle
    exact (mul_pos hc (norm_pos_iff.mpr hn)).not_ge hle

end GrassmannianEquidistribution

open Distribution

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

theorem SolvesSmoothTransport.characteristic {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {X : E → E}
    {z ξ : E} (h : SolvesSmoothTransport u X) (hw : (z, ξ) ∈ u.waveFrontSet) :
    ⟪X z, ξ⟫ = 0 := by
  obtain ⟨n, v, a, ha, he, hu⟩ := h
  have hz := (mem_waveFrontSet_iff.mp hw).1
  obtain ⟨b, hb, hba, hu'⟩ := localize_transport ha hu hz
  rw [he z hz]
  simp_rw [fun i ↦ (hba i).eq_of_nhds]
  exact inner_eq_zero_of_transport v hb hu' hw

end GrassmannianEquidistribution.Microlocal
