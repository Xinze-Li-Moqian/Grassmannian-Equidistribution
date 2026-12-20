module

public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Inv
public import Mathlib.Geometry.Manifold.IntegralCurve.ExistUnique

/-!
# Returning strips and linear Reeb motion on a band of tori

The arguments take place in a strip with two distinguished directions, flow time
and local transverse time. The transverse direction need only exist in the strip.
The surface geometry supplying the strip is separate from these lemmas.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped ContDiff

namespace Grassmannian.Surfaces.TorusBand

variable {Q : Type*}

section Recurrence

/-- Two arbitrarily small transverse returns can be chosen with linearly independent
time vectors. The data are the observed recurrence times and local inverse coordinates. -/
theorem two_returns (T u v : ℕ → ℝ) (hT : Tendsto T atTop atTop)
    (hu : Tendsto u atTop (𝓝 0)) (hv : Tendsto v atTop (𝓝 0))
    (hfree : ∀ n, 0 < T n - u n → v n ≠ 0) {δ : ℝ} (hδ : 0 < δ) :
    ∃ i j, 0 < T i - u i ∧ 0 < T j - u j ∧
      |-v i| < δ ∧ |-v j| < δ ∧
      (T i - u i) * (-v j) - (T j - u j) * (-v i) ≠ 0 := by
  let P n := T n - u n
  let q n := -v n
  have hP : Tendsto P atTop atTop := by
    simpa only [P, sub_eq_add_neg] using hT.atTop_add hu.neg
  have hq : Tendsto q atTop (𝓝 0) := by simpa only [q, neg_zero] using hv.neg
  have hpos := hP.eventually (eventually_gt_atTop 0)
  have hsmall : ∀ᶠ n in atTop, |q n| < δ :=
    hq.abs.eventually (gt_mem_nhds (by simpa using hδ))
  obtain ⟨i, hi, hsi⟩ := (hpos.and hsmall).exists
  have hni : q i / P i ≠ 0 := div_ne_zero (neg_ne_zero.mpr (hfree i hi)) hi.ne'
  obtain ⟨j, ⟨hj, hsj⟩, hsl⟩ :=
    ((hpos.and hsmall).and ((hq.div_atTop hP).eventually_ne hni.symm)).exists
  refine ⟨i, j, hi, hj, hsi, hsj, ?_⟩
  change P i * q j - P j * q i ≠ 0
  intro he
  apply hsl
  rw [div_eq_div_iff hj.ne' hi.ne']
  linarith

end Recurrence

section Lattice

/-- A time vector is a period whenever both its ends belong to the strip. -/
def StripPeriod (F : ℝ → ℝ → Q) (r p q : ℝ) : Prop :=
  ∀ t s : ℝ, |s| < r → |s + q| < r → F (t+p) (s+q) = F t s

variable {F : ℝ → ℝ → Q} {r p q u v : ℝ}

theorem StripPeriod.neg (h : StripPeriod F r p q) : StripPeriod F r (-p) (-q) := by
  intro t s h₀ h₁
  simpa using (h (t + -p) (s + -q) h₁ (by simpa using h₀)).symm

private theorem together {a b : ℝ} (ha : StripPeriod F r p u)
    (hb : StripPeriod F r q v) (hp : a = p + q) (hq : b = u + v)
    {x y : ℝ} (h₀ : |y| < r) (h₁ : |y+u| < r) (h₂ : |y+b| < r) :
    F (x+a) (y+b) = F x y := by
  rw [hp, hq, ← add_assoc, ← add_assoc]
  exact (hb _ _ h₁ (by rwa [add_assoc, ← hq])).trans (ha _ _ h₀ h₁)

/-- If the final point is in the strip, there is always an available next step.
This avoids extending the local transverse flow to arbitrary real times. -/
private theorem next_step {m n y : ℝ} (hm : 1 ≤ m) (hn : 0 ≤ n)
    (hu : |u| < r) (hv : |v| < r) (hy : |y| < r) (hend : |y+(m*u+n*v)| < r) :
    |y+u| < r ∨ |y+v| < r := by
  rw [abs_lt] at hu hv hy hend
  by_cases h : 0 ≤ y
  · by_cases hx : y+u < r
    · exact Or.inl (abs_lt.mpr ⟨by linarith, hx⟩)
    · right
      refine abs_lt.mpr ⟨by linarith, ?_⟩
      by_contra! hy'
      have hmu : u ≤ m*u := le_mul_of_one_le_left (by linarith) hm
      have hnv : 0 ≤ n*v := mul_nonneg hn (by linarith)
      linarith
  · by_cases hx : -r < y+u
    · exact Or.inl (abs_lt.mpr ⟨hx, by linarith⟩)
    · right
      refine abs_lt.mpr ⟨?_, by linarith⟩
      by_contra! hy'
      have hmu : m*u ≤ u := by
        have hmu' := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hm) (show u ≤ 0 by linarith)
        linarith
      have hnv : n*v ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hn (by linarith)
      linarith

private theorem repeat_step (h : StripPeriod F r p u) (hu : |u| < r) (m : ℕ) :
    StripPeriod F r (m*p) (m*u) := by
  induction m with
  | zero =>
    intro x y _ _
    simp
  | succ m ih =>
    intro x y h₀ h₂
    have h₁ : |y+u| < r := by
      have h := next_step (m := (↑(m+1 : ℕ) : ℝ)) (n := 0)
        (by push_cast; linarith [Nat.cast_nonneg (α := ℝ) m]) le_rfl hu hu h₀
        (by simpa only [zero_mul, add_zero] using h₂)
      exact h.elim id id
    exact together h ih (by push_cast; ring) (by push_cast; ring) h₀ h₁ h₂

private theorem nat_period (ha : StripPeriod F r p u) (hb : StripPeriod F r q v)
    (hu : |u| < r) (hv : |v| < r) (m n : ℕ) :
    StripPeriod F r (m*p+n*q) (m*u+n*v) := by
  induction m generalizing n with
  | zero => simpa using repeat_step hb hv n
  | succ m ih =>
    induction n with
    | zero => simpa using repeat_step ha hu (m+1)
    | succ n jh =>
      intro x y h₀ h₂
      have hm : (1 : ℝ) ≤ ↑(m+1 : ℕ) := by
        push_cast
        linarith [Nat.cast_nonneg (α := ℝ) m]
      rcases next_step hm (Nat.cast_nonneg (α := ℝ) (n+1)) hu hv h₀ h₂ with h₁ | h₁
      · exact together ha (ih (n+1)) (by push_cast; ring) (by push_cast; ring) h₀ h₁ h₂
      · exact together hb jh (by push_cast; ring) (by push_cast; ring) h₀ h₁ h₂

/-- Every integer combination is a period on the common domain. -/
theorem StripPeriod.lattice (ha : StripPeriod F r p u) (hb : StripPeriod F r q v)
    (hu : |u| < r) (hv : |v| < r) (m n : ℤ) :
    StripPeriod F r (m*p+n*q) (m*u+n*v) := by
  have hnu : |-u| < r := by simpa using hu
  have hnv : |-v| < r := by simpa using hv
  cases m with
  | ofNat m =>
    cases n with
    | ofNat n => simpa only [Int.cast_negSucc, Int.ofNat_eq_natCast, Int.cast_natCast, neg_mul, mul_neg] using nat_period ha hb hu hv m n
    | negSucc n => simpa only [Int.cast_negSucc, Int.ofNat_eq_natCast, Int.cast_natCast, neg_mul, mul_neg] using nat_period ha hb.neg hu hnv m (n+1)
  | negSucc m =>
    cases n with
    | ofNat n => simpa only [Int.cast_negSucc, Int.ofNat_eq_natCast, Int.cast_natCast, neg_mul, mul_neg] using nat_period ha.neg hb hnu hv (m+1) n
    | negSucc n => simpa only [Int.cast_negSucc, Int.ofNat_eq_natCast, Int.cast_natCast, neg_mul, mul_neg] using nat_period ha.neg hb.neg hnu hnv (m+1) (n+1)

end Lattice

section Glue

variable {F : ℝ → ℝ → Q} {r p q u v : ℝ}

/-- Periodization on the universal cover of the angular torus. It only evaluates
the original strip on the (bounded) unit square. -/
def band (F : ℝ → ℝ → Q) (p q u v x y : ℝ) : Q :=
  F (Int.fract x * p + Int.fract y * q) (Int.fract x * u + Int.fract y * v)

theorem band_periodic (x y : ℝ) (m n : ℤ) :
    band F p q u v (x+m) (y+n) = band F p q u v x y := by
  simp only [band, Int.fract_add_intCast]

theorem fraction_small (h : |u| + |v| < r) (x y : ℝ) :
    |Int.fract x * u + Int.fract y * v| < r := by
  apply lt_of_le_of_lt (abs_add_le _ _) _
  rw [abs_mul, abs_mul, abs_of_nonneg (Int.fract_nonneg x),
    abs_of_nonneg (Int.fract_nonneg y)]
  exact lt_of_le_of_lt (add_le_add
    (mul_le_of_le_one_left (abs_nonneg _) (Int.fract_lt_one x).le)
    (mul_le_of_le_one_left (abs_nonneg _) (Int.fract_lt_one y).le)) h

/-- On the whole strip the periodization is identical to the smooth original.
In particular, the discontinuities of the fractional-part functions disappear. -/
theorem band_eq (ha : StripPeriod F r p u) (hb : StripPeriod F r q v)
    (h : |u| + |v| < r) {x y : ℝ} (hs : |x*u+y*v| < r) :
    band F p q u v x y = F (x*p+y*q) (x*u+y*v) := by
  have h₁ : ∀ a b : ℝ, Int.fract x*a + Int.fract y*b +
      (↑⌊x⌋*a + ↑⌊y⌋*b) = x*a + y*b := by
    intro a b
    simp only [Int.fract]
    ring
  have h₂ := ha.lattice hb (by linarith [abs_nonneg v]) (by linarith [abs_nonneg u])
    ⌊x⌋ ⌊y⌋ (Int.fract x*p + Int.fract y*q) _ (fraction_small h x y) (by rwa [h₁])
  rw [h₁, h₁] at h₂
  exact h₂.symm

/-- Local lift of the angular coordinates by any *fixed* pair of integers that
puts the transverse coordinate back into the strip. -/
theorem band_shift_eq (ha : StripPeriod F r p u) (hb : StripPeriod F r q v)
    (h : |u| + |v| < r) {x y : ℝ} {m n : ℤ}
    (hs : |(x-m)*u+(y-n)*v| < r) :
    band F p q u v x y = F ((x-m)*p+(y-n)*q) ((x-m)*u+(y-n)*v) := by
  simpa using (band_periodic (F := F) (p := p) (q := q) (u := u) (v := v)
    (x-m) (y-n) m n).trans (band_eq ha hb h hs)

/-- Intertwining the complete flow, without differentiating across any seams. -/
theorem band_flow (ha : StripPeriod F r p u) (hb : StripPeriod F r q v)
    (h : |u| + |v| < r) (φ : ℝ → Q → Q)
    (hflow : ∀ t s a : ℝ, |s| < r → F (t+a) s = φ a (F t s))
    {ω₁ ω₂ : ℝ} (hω : ω₁*p+ω₂*q = 1) (hk : ω₁*u+ω₂*v = 0)
    (x y a : ℝ) :
    band F p q u v (x+a*ω₁) (y+a*ω₂) = φ a (band F p q u v x y) := by
  have h₁ : (x+a*ω₁-↑⌊x⌋)*u + (y+a*ω₂-↑⌊y⌋)*v =
      Int.fract x*u + Int.fract y*v := by
    simp only [Int.fract]
    linarith [congrArg (fun z : ℝ => a*z) hk]
  have h₂ : (x+a*ω₁-↑⌊x⌋)*p + (y+a*ω₂-↑⌊y⌋)*q =
      Int.fract x*p + Int.fract y*q + a := by
    simp only [Int.fract]
    linarith [congrArg (fun z : ℝ => a*z) hω]
  rw [band_shift_eq ha hb h (m := ⌊x⌋) (n := ⌊y⌋) (by rw [h₁]; exact fraction_small h x y),
    h₂, h₁]
  exact hflow _ _ a (fraction_small h x y)

/-- The seed orbit has no nonzero signed return. -/
def FreeSeed (F : ℝ → ℝ → Q) : Prop := ∀ a, F a 0 = F 0 0 → a = 0

theorem no_vertical (hb : StripPeriod F r q v) (h : |u| + |v| < r)
    (hdet : p*v-q*u ≠ 0) (hf : FreeSeed F) : v ≠ 0 := by
  intro hv
  subst v
  have hr : 0 < r := by linarith [abs_nonneg u, abs_nonneg (0:ℝ)]
  have hq := hf q (by simpa using hb 0 0 (by simpa using hr) (by simpa using hr))
  simp [hq] at hdet

/-- Integer combinations of the two shifts detect every possible rational slope. -/
theorem slope_irrational (ha : StripPeriod F r p u) (hb : StripPeriod F r q v)
    (h : |u| + |v| < r) (hdet : p*v-q*u ≠ 0) (hf : FreeSeed F) :
    Irrational (-u/v) := by
  have hv := no_vertical hb h hdet hf
  rintro ⟨w, hw⟩
  have hd : (w.den : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr w.den_pos.ne'
  rw [Rat.cast_def, div_eq_div_iff hd hv] at hw
  have he : (w.den : ℝ)*u + (w.num : ℝ)*v = 0 := by linarith
  have hp := ha.lattice hb (by linarith [abs_nonneg v]) (by linarith [abs_nonneg u])
    (↑w.den) w.num
  rw [Int.cast_natCast, he] at hp
  have hr : 0 < r := by linarith [abs_nonneg u, abs_nonneg v]
  have ht := hf _ (by simpa using hp 0 0 (by simpa using hr) (by simpa using hr))
  apply mul_ne_zero hd hdet
  linarith [congrArg (fun z : ℝ => v*z) ht, congrArg (fun z : ℝ => q*z) he]

end Glue

section Transverse

open scoped Manifold

variable [TopologicalSpace Q] [T2Space Q]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  [ChartedSpace H Q] [IsManifold I 1 Q] [BoundarylessManifold I Q]

private theorem overlap_unique {γ γ' : ℝ → Q} {Y : (x : Q) → TangentSpace I x}
    {S : Set ℝ} (ho : IsOpen S) (hp : IsPreconnected S)
    (hy : ∀ t ∈ S, CMDiffAt 1 (fun x => (⟨x, Y x⟩ : TangentBundle I Q)) (γ t))
    (hγ : ∀ t ∈ S, IsMIntegralCurveAt γ Y t)
    (hγ' : ∀ t ∈ S, IsMIntegralCurveAt γ' Y t)
    {t₀ : ℝ} (h₀ : t₀ ∈ S) (he : γ t₀ = γ' t₀) :
    EqOn γ γ' S := by
  let A := {t | t ∈ S ∧ γ t = γ' t}
  let B := {t | t ∈ S ∧ γ t ≠ γ' t}
  have ha : IsOpen A := by
    apply isOpen_iff_mem_nhds.mpr
    rintro t ⟨ht, heq⟩
    have h := isMIntegralCurveAt_eventuallyEq_of_contMDiffAt_boundaryless
      (hy t ht) (hγ t ht) (hγ' t ht) heq
    exact (eventually_mem_set.mpr (ho.mem_nhds ht)).and h
  have hb : IsOpen B := by
    apply isOpen_iff_mem_nhds.mpr
    rintro t ⟨ht, hne⟩
    have h : ContinuousAt (fun x => (γ x, γ' x)) t :=
      (hγ t ht).continuousAt.prodMk_nhds (hγ' t ht).continuousAt
    have hu : IsOpen {x : Q × Q | x.1 ≠ x.2} := isOpen_ne_fun continuous_fst continuous_snd
    exact (eventually_mem_set.mpr (ho.mem_nhds ht)).and
      (h.eventually (hu.eventually_mem hne))
  have hd : Disjoint A B := Set.disjoint_left.mpr (fun _ hx hy => hy.2 hx.2)
  have hc : S ⊆ A ∪ B := by
    intro t ht
    exact (eq_or_ne (γ t) (γ' t)).imp (fun h => ⟨ht, h⟩) (fun h => ⟨ht, h⟩)
  have hsub := hp.subset_left_of_subset_union ha hb hd hc ⟨t₀, h₀, h₀, he⟩
  exact fun _ ht => (hsub ht).2

/-- A single return gives a period on the whole common transverse interval.
Only the vector field along this part of the strip is assumed to be C¹. -/
theorem period_of_single_return {F : ℝ → ℝ → Q} {r p q : ℝ}
    (φ : ℝ → Q → Q) (Y : (x : Q) → TangentSpace I x)
    (hflow : ∀ t s a : ℝ, |s| < r → F (t+a) s = φ a (F t s))
    (hy : ∀ t s, |s| < r →
      CMDiffAt 1 (fun x => (⟨x, Y x⟩ : TangentBundle I Q)) (F t s))
    (hcurve : ∀ t s, |s| < r → IsMIntegralCurveAt (F t) Y s)
    (hq : |q| < r) (hret : F p 0 = F 0 (-q)) :
    StripPeriod F r p q := by
  intro t s hs hs'
  let S := Ioo (max (-r) (-r-q)) (min r (r-q))
  have heS (x : ℝ) : x ∈ S ↔ |x| < r ∧ |x+q| < r := by
    simp only [S, mem_Ioo, max_lt_iff, lt_min_iff, abs_lt]
    constructor
    · rintro ⟨⟨_, _⟩, _, _⟩
      constructor <;> constructor <;> linarith
    · rintro ⟨⟨_, _⟩, _, _⟩
      constructor <;> constructor <;> linarith
  let γ := F (t+p) ∘ (· + q)
  have h₀ : |(0:ℝ)| < r := by rw [abs_zero]; linarith [abs_nonneg q]
  have hn : |-q| < r := by rwa [abs_neg]
  have he : γ (-q) = F t (-q) := by
    dsimp [γ]
    rw [neg_add_cancel, add_comm t p, hflow _ _ _ h₀, hret, ← hflow _ _ _ hn, zero_add]
  have hleft (x : ℝ) (hx : x ∈ S) : IsMIntegralCurveAt γ Y x := by
    simpa only [add_sub_cancel_right, γ] using
      (hcurve (t+p) (x+q) ((heS x).mp hx).2).comp_add q
  have hright (x : ℝ) (hx : x ∈ S) : IsMIntegralCurveAt (F t) Y x :=
    hcurve t x ((heS x).mp hx).1
  have hm : -q ∈ S := (heS _).mpr ⟨hn, by rwa [neg_add_cancel]⟩
  exact overlap_unique isOpen_Ioo isPreconnected_Ioo
    (fun x hx => hy (t+p) (x+q) ((heS x).mp hx).2)
    hleft hright hm he ((heS s).mpr ⟨hs, hs'⟩)

end Transverse

section Contact

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {χ : Q → Q → E} {α : Q → E →L[ℝ] ℝ}
  {F : ℝ → ℝ → ℝ → Q} {J : Set ℝ} {r : ℝ}

/-- The input equality α = dt + s dc in local coordinates at each image point.
Here χ z is any fixed coordinate chart centred at z and α z is the contact
covector expressed in that chart. Coordinates on the domain are (c,t,s). -/
def ContactStrip (χ : Q → Q → E) (α : Q → E →L[ℝ] ℝ)
    (F : ℝ → ℝ → ℝ → Q) (J : Set ℝ) (r : ℝ) : Prop :=
  ∀ c ∈ J, ∀ t s : ℝ, |s| < r →
    ∃ A : (ℝ × ℝ × ℝ) →L[ℝ] E,
      HasFDerivAt (fun z : ℝ × ℝ × ℝ => χ (F c t s) (F z.1 z.2.1 z.2.2)) A (c,t,s) ∧
      ∀ v, α (F c t s) (A v) = v.2.1 + s*v.1

/-- Evaluation of a covector on the velocity of a curve in the chosen chart. -/
def velocity (χ : Q → Q → E) (α : Q → E →L[ℝ] ℝ)
    (γ : ℝ → Q) (x : ℝ) : ℝ :=
  α (γ x) (deriv (fun y => χ (γ x) (γ y)) x)

theorem velocity_congr {γ γ' : ℝ → Q} {x : ℝ} (h : γ =ᶠ[𝓝 x] γ') :
    velocity χ α γ x = velocity χ α γ' x := by
  unfold velocity
  rw [h.self_of_nhds]
  have hd := (h.fun_comp (χ (γ' x))).deriv_eq
  exact congrArg (α (γ' x)) hd

theorem ContactStrip.curve (h : ContactStrip χ α F J r)
    {C T S : ℝ → ℝ} {x c' t' s' : ℝ} (hc : C x ∈ J) (hs : |S x| < r)
    (hC : HasDerivAt C c' x) (hT : HasDerivAt T t' x) (hS : HasDerivAt S s' x) :
    velocity χ α (fun y => F (C y) (T y) (S y)) x = t' + S x * c' := by
  obtain ⟨A, hA, hα⟩ := h _ hc (T x) _ hs
  have hd : HasDerivAt (fun y => χ (F (C x) (T x) (S x)) (F (C y) (T y) (S y)))
      (A (c',t',s')) x := HasFDerivAt.comp_hasDerivAt x
      (f := fun t => (C t,T t,S t))
      (l := fun z : ℝ × ℝ × ℝ => χ (F (C x) (T x) (S x)) (F z.1 z.2.1 z.2.2))
      (l' := A) hA (hC.prodMk (hT.prodMk hS))
  unfold velocity
  rw [hd.deriv]
  exact hα _

/-- Comparing the two curves F(c,p(c),0) and F(c,0,-u(c)) is enough.
There is no need to extend the period relation to large transverse shifts. -/
theorem single_return_deriv (h : ContactStrip χ α F J r)
    {p u : ℝ → ℝ} {c : ℝ} (hc : c ∈ J) (hs : |u c| < r)
    (hp : DifferentiableAt ℝ p c) (hu : DifferentiableAt ℝ u c)
    (hret : ∀ᶠ y in 𝓝 c, F y (p y) 0 = F y 0 (-u y)) :
    HasDerivAt p (-u c) c := by
  have h₀ : |(0:ℝ)| < r := by rw [abs_zero]; linarith [abs_nonneg (u c)]
  have h₁ : |(-u) c| < r := by simpa using hs
  have hL := h.curve (C := id) (S := fun _ => 0) hc h₀
    (hasDerivAt_id c) hp.hasDerivAt (hasDerivAt_const c 0)
  have hR := h.curve (C := id) (T := fun _ => 0) hc h₁
    (hasDerivAt_id c) (hasDerivAt_const c 0) hu.hasDerivAt.neg
  have he : (fun y => F y (p y) 0) =ᶠ[𝓝 c] (fun y => F y 0 (-u y)) := hret
  apply hp.hasDerivAt.congr_deriv
  simpa using (hL.symm.trans (velocity_congr (χ := χ) (α := α) he)).trans hR

end Contact

section Grid

/-- Intrinsic data derived from two smooth returns to a regular strip. -/
structure Grid (F : ℝ → ℝ → ℝ → Q) (J : Set ℝ) (r : ℝ)
    (p q u v : ℝ → ℝ) : Prop where
  small : ∀ c ∈ J, |u c| + |v c| < r
  independent : ∀ c ∈ J, p c*v c - q c*u c ≠ 0
  free : ∀ c ∈ J, FreeSeed (F c)
  first : ∀ c ∈ J, StripPeriod (F c) r (p c) (u c)
  second : ∀ c ∈ J, StripPeriod (F c) r (q c) (v c)
  dp : ∀ c ∈ J, HasDerivAt p (-u c) c
  dq : ∀ c ∈ J, HasDerivAt q (-v c) c
  su : ∀ c ∈ J, ContDiffAt ℝ ∞ u c
  sv : ∀ c ∈ J, ContDiffAt ℝ ∞ v c
  sp : ∀ c ∈ J, ContDiffAt ℝ ∞ p c
  sq : ∀ c ∈ J, ContDiffAt ℝ ∞ q c

variable {F : ℝ → ℝ → ℝ → Q} {J : Set ℝ} {r : ℝ} {p q u v : ℝ → ℝ}

open scoped Manifold in
/-- Producing the grid from the two seed recurrences. The local field Y is only
assumed differentiable along the image of the strip. -/
theorem grid_of_returns [TopologicalSpace Q] [T2Space Q]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
    [ChartedSpace H Q] [IsManifold I 1 Q] [BoundarylessManifold I Q]
    {χ : Q → Q → E} {α : Q → E →L[ℝ] ℝ} (hcontact : ContactStrip χ α F J r)
    (φ : ℝ → Q → Q) (Y : (x : Q) → TangentSpace I x) (ho : IsOpen J)
    (hflow : ∀ c ∈ J, ∀ t s a : ℝ, |s| < r → F c (t+a) s = φ a (F c t s))
    (hy : ∀ c ∈ J, ∀ t s, |s| < r →
      CMDiffAt 1 (fun x => (⟨x, Y x⟩ : TangentBundle I Q)) (F c t s))
    (hcurve : ∀ c ∈ J, ∀ t s, |s| < r → IsMIntegralCurveAt (F c t) Y s)
    (hf : ∀ c ∈ J, FreeSeed (F c))
    (hs : ∀ c ∈ J, |u c| + |v c| < r)
    (hi : ∀ c ∈ J, p c*v c-q c*u c ≠ 0)
    (ha : ∀ c ∈ J, F c (p c) 0 = F c 0 (-u c))
    (hb : ∀ c ∈ J, F c (q c) 0 = F c 0 (-v c))
    (hp : ∀ c ∈ J, ContDiffAt ℝ ∞ p c) (hq : ∀ c ∈ J, ContDiffAt ℝ ∞ q c)
    (hu : ∀ c ∈ J, ContDiffAt ℝ ∞ u c) (hv : ∀ c ∈ J, ContDiffAt ℝ ∞ v c) :
    Grid F J r p q u v := by
  have hs₁ : ∀ c ∈ J, |u c| < r := fun c hc => by linarith [hs c hc, abs_nonneg (v c)]
  have hs₂ : ∀ c ∈ J, |v c| < r := fun c hc => by linarith [hs c hc, abs_nonneg (u c)]
  refine ⟨hs, hi, hf, ?_, ?_, ?_, ?_, hu, hv, hp, hq⟩
  · exact fun c hc => period_of_single_return φ Y (hflow c hc) (hy c hc)
      (hcurve c hc) (hs₁ c hc) (ha c hc)
  · exact fun c hc => period_of_single_return φ Y (hflow c hc) (hy c hc)
      (hcurve c hc) (hs₂ c hc) (hb c hc)
  · exact fun c hc => single_return_deriv hcontact hc (hs₁ c hc)
      ((hp c hc).differentiableAt (by simp)) ((hu c hc).differentiableAt (by simp))
      ((ho.eventually_mem hc).mono ha)
  · exact fun c hc => single_return_deriv hcontact hc (hs₂ c hc)
      ((hq c hc).differentiableAt (by simp)) ((hv c hc).differentiableAt (by simp))
      ((ho.eventually_mem hc).mono hb)

theorem Grid.ne_zero (g : Grid F J r p q u v) {c : ℝ} (hc : c ∈ J) :
    v c ≠ 0 :=
  no_vertical (g.second c hc) (g.small c hc) (g.independent c hc) (g.free c hc)

theorem Grid.irrational (g : Grid F J r p q u v) {c : ℝ} (hc : c ∈ J) :
    Irrational (-u c / v c) :=
  slope_irrational (g.first c hc) (g.second c hc) (g.small c hc)
    (g.independent c hc) (g.free c hc)

private theorem irr_constant {f : ℝ → ℝ} (hp : IsPreconnected J) (hf : ContinuousOn f J)
    (hI : ∀ x ∈ J, Irrational (f x)) {x y} (hx : x ∈ J) (hy : y ∈ J) :
    f x = f y := by
  have hle (a b) (ha : a ∈ J) (hb : b ∈ J) : f a ≤ f b := by
    by_contra! hl
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn hl
    obtain ⟨z, hz, he⟩ := hp.intermediate_value hb ha hf ⟨hr.le, hr'.le⟩
    exact hI z hz ⟨r, he.symm⟩
  exact le_antisymm (hle x y hx hy) (hle y x hy hx)

/-- The irrational direction is constant. The contact equation then makes the
normalizing scalar constant as well. -/
theorem Grid.fixed_direction (g : Grid F J r p q u v)
    (ho : IsOpen J) (hp : IsPreconnected J) {c₀ : ℝ} (h₀ : c₀ ∈ J) :
    ∃ ℓ R : ℝ, Irrational ℓ ∧ R ≠ 0 ∧
      ∀ c ∈ J, u c + ℓ*v c = 0 ∧ p c + ℓ*q c = R := by
  let ℓ := -u c₀ / v c₀
  have hu : ContinuousOn u J := fun x hx => (g.su x hx).continuousAt.continuousWithinAt
  have hv : ContinuousOn v J := fun x hx => (g.sv x hx).continuousAt.continuousWithinAt
  have hslope : ContinuousOn (fun x => -u x / v x) J :=
    hu.neg.div hv (fun _ hx => g.ne_zero hx)
  have hrow (x : ℝ) (hx : x ∈ J) : u x + ℓ*v x = 0 := by
    have he : ℓ = -u x / v x := irr_constant hp hslope (fun _ hy => g.irrational hy) h₀ hx
    have := (eq_div_iff (g.ne_zero hx)).mp he
    linarith
  let d := fun x => p x + ℓ*q x
  have hd (x : ℝ) (hx : x ∈ J) : HasDerivAt d 0 x := by
    apply ((g.dp x hx).fun_add ((g.dq x hx).const_mul ℓ)).congr_deriv
    linarith [hrow x hx]
  have hconst : ∀ c ∈ J, d c = d c₀ := fun _ hc =>
    ho.is_const_of_deriv_eq_zero hp
      (fun x hx => (hd x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => (hd x hx).deriv) hc h₀
  refine ⟨ℓ, d c₀, g.irrational h₀, ?_, fun c hc => ⟨hrow _ hc, hconst c hc⟩⟩
  intro he
  change p c₀ + ℓ*q c₀ = 0 at he
  apply g.independent c₀ h₀
  linarith [congrArg (fun z : ℝ => v c₀*z) he,
    congrArg (fun z : ℝ => q c₀*z) (hrow c₀ h₀)]

end Grid

section AffineAction

variable {F : ℝ → ℝ → ℝ → Q} {J : Set ℝ} {r : ℝ} {p q u v : ℝ → ℝ}

/-- Affine contact action coordinate. On the chosen chart the second period
becomes q(c₀)+i and the first period becomes p(c₀)−ℓi. -/
structure Parameters (J : Set ℝ) (p q u v : ℝ → ℝ) (c₀ ℓ R : ℝ)
    (κ : ℝ → ℝ) (δ : ℝ) : Prop where
  pos : 0 < δ
  irrational : Irrational ℓ
  ne : R ≠ 0
  center : κ 0 = c₀
  layer : ∀ i, |i| < δ → κ i ∈ J
  smooth : ∀ i, |i| < δ → ContDiffAt ℝ ∞ κ i
  left : ∀ i, |i| < δ → ∀ᶠ c in 𝓝 (κ i), κ (q c - q c₀) = c
  fst : ∀ i, |i| < δ → p (κ i) = p c₀ - ℓ*i
  snd : ∀ i, |i| < δ → q (κ i) = q c₀ + i
  time : ∀ i, |i| < δ → R⁻¹*p (κ i) + (ℓ/R)*q (κ i) = 1
  transverse : ∀ i, |i| < δ → R⁻¹*u (κ i) + (ℓ/R)*v (κ i) = 0

theorem Grid.affine (g : Grid F J r p q u v)
    (ho : IsOpen J) (hp : IsPreconnected J) {c₀ : ℝ} (h₀ : c₀ ∈ J) :
    ∃ ℓ R κ δ, Parameters J p q u v c₀ ℓ R κ δ := by
  obtain ⟨ℓ, R, hi, hR, hrows⟩ := g.fixed_direction ho hp h₀
  let f := fun c => q c - q c₀
  have hf (c) (hc : c ∈ J) : ContDiffAt ℝ ∞ f c := (g.sq c hc).sub contDiffAt_const
  have hd (c) (hc : c ∈ J) := ((g.dq c hc).sub_const (q c₀)).hasFDerivAt_equiv
    (neg_ne_zero.mpr (g.ne_zero hc))
  have h0 : f c₀ = 0 := sub_self _
  let e := (hf c₀ h₀).toOpenPartialHomeomorph f (hd c₀ h₀) (by simp)
  have hs : c₀ ∈ e.source := (hf c₀ h₀).mem_toOpenPartialHomeomorph_source (hd _ h₀) (by simp)
  have hz : (0:ℝ) ∈ e.target := h0 ▸ e.map_source hs
  have hcenter : e.symm 0 = c₀ := by rw [← h0]; exact e.left_inv hs
  have hnear : ∀ᶠ i in 𝓝 (0:ℝ), i ∈ e.target ∧ e.symm i ∈ J :=
    (e.open_target.eventually_mem hz).and <| (e.symm.continuousAt hz).eventually
      (ho.eventually_mem (hcenter.symm ▸ h₀))
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff_ball.mp hnear
  have hnear' (i : ℝ) (h : |i| < δ) : i ∈ e.target ∧ e.symm i ∈ J :=
    hball i (by simpa [Metric.mem_ball, Real.dist_eq] using h)
  have hq (i) (h : |i| < δ) : q (e.symm i) = q c₀ + i := by
    have he : q (e.symm i) - q c₀ = i := e.right_inv (hnear' i h).1
    linarith
  refine ⟨ℓ, R, e.symm, δ, hδ, hi, hR, hcenter, fun i h => (hnear' i h).2,
    ?_, ?_, ?_, hq, ?_, ?_⟩
  · intro i h
    obtain ⟨ht, hj⟩ := hnear' i h
    exact e.contDiffAt_symm ht (hd _ hj) (hf _ hj)
  · intro i h
    exact (e.open_source.eventually_mem (e.map_target (hnear' i h).1)).mono
      (fun _ hc => e.left_inv hc)
  · intro i h
    have he := (hrows _ (hnear' i h).2).2
    rw [hq i h] at he
    linarith [(hrows _ h₀).2]
  · intro i h
    field_simp
    linarith [(hrows _ (hnear' i h).2).2]
  · intro i h
    field_simp
    linarith [(hrows _ (hnear' i h).2).1]

end AffineAction

end Grassmannian.Surfaces.TorusBand
