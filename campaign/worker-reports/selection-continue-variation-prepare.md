# Preparation Report: `selection-continue-variation-prepare`

- **Worker configuration**: `antigravity` / Gemini 4 Neon (Low) / `default`, role `worker_routine`, stage `prepare`, pool index 1
- **Task / Dispatch**: `task_0783d8650693` / `ctx_79ac167cef68` (source lead `task_c70209ce6078` / `ctx_b40b550fd859`, run `run_cef001381d97`)
- **Base commit**: `78f24972514fe5969dd3ea73a5482313421c7d57`
- **Target nodes**: `GE-S5-continue` (`e27389748487d30e…`), `GE-S5-moments` (`d3e57f3d7816a254…`)
- **Audited peer/consumer nodes**: `GE-S5-move` (`n1:000000007575dedd`, `statement-frozen`), `GE-S5-variation`, `GE-S5-log`, `GE-S5-uniform`, `GE-S5-penalty`
- **Primary source**: `paper/sections/05-selection.tex:97-177` (`paper/main.pdf` sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`)

---

## 1. Exact Lean Signatures & `statement_inputs` Needed to Freeze `GE-S5-continue` and `GE-S5-moments`

### 1.1 `GE-S5-continue`

- **Draft declaration** (`formalization_Yangyang/GrassmannianYangyang/Drafts/Selection.lean:35-50`):
  ```lean
  def SmoothFamily {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
      (h : E → SmoothMetric B M) :=
    ContMDiff ((𝓘(ℝ,E)).prod 𝓘(ℝ,B)) ((𝓘(ℝ,B)).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ∞
      (fun q : E × M ↦ TotalSpace.mk'
        (E := fun x : M ↦ TangentSpace 𝓘(ℝ,B) x →L[ℝ] TangentSpace 𝓘(ℝ,B) x →L[ℝ] ℝ)
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).inner q.2))

  theorem continuation
      (hg : g ∈ O) {x : M} (δ : FundamentalGroup M x) (hd : δ ≠ 1)
      (a : MarkedOrbit g) (ha : g.represents δ a) :
      ∃ U : Set (SmoothMetric B M), IsOpen U ∧ g ∈ U ∧ U ⊆ O ∧
        ∃ b : ∀ k : U, MarkedOrbit k.val,
          (∀ k : U, k.val.represents δ (b k)) ∧
          (∀ k : U, ∀ e : k.val = g, (e ▸ b k : MarkedOrbit g) = a) ∧
          Continuous (fun k ↦ (b k).period) ∧
          Continuous (fun k : U ↦ radial k.val g (b k).point) ∧
          ∀ (d : ℕ) (h : (Fin d → ℝ) → U), SmoothFamily (fun t ↦ (h t).val) →
            ContDiff ℝ ∞ (fun t ↦ (b (h t)).period) ∧
            ContMDiff 𝓘(ℝ, Fin d → ℝ) (𝓘(ℝ,B).tangent) ∞ (fun t ↦ (b (h t)).point.val)
  ```
- **Current `statement_inputs` in `blueprint/nodes/GE-S5-continue.md`**: `[GE-D5-class, GE-D2-return, GE-D1-region, GE-D1-metric, GE-D1-orbit]`.
- **Missing / mismatched `statement_inputs` to resolve before freeze**:
  1. **Missing `GE-D2-radial`** (already frozen in `Frozen/Geometry/Radial.lean`): required by `Continuous (fun k : U ↦ radial k.val g (b k).point)`.
  2. **Missing `GE-D1-sphere`** (already frozen): implicitly used by `(b k).point` and `radial`.
  3. **Oriented vs. unoriented `Represents`**: `Frozen/Paper/Represents.lean:26-27` defines `Represents g δ γ := g.represents δ γ ∨ g.represents δ⁻¹ γ`, whereas `Drafts/Selection.lean:43,45` uses `g.represents δ a` and `k.val.represents δ (b k)` directly (oriented monodromy from `GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass`, which `Frozen/Paper/Represents.lean` publicly imports). Either keep `g.represents` (strictly stronger for the local branch, since orientation is preserved along a continuous branch) or add `Represents` in the conclusion.
  4. **`SmoothFamily` helper**: Must be co-located in the frozen `GE-S5-continue` module (or inlined) since it is not yet a frozen definition.
  5. **Upstream `Periodic.lean` / `SmoothFamilies.lean` note**:
     - `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` (`formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53-56`) is 1-parameter (`C^1` in `s : ℝ`) for a `DiagonalSaddle` `SectionFamily`.
     - `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23-27`) tests openness of `U : Set (SmoothMetric B M)` via 1-parameter `IsSmoothMetricFamilyOn g univ`.
- **Freeze readiness**: Once `GE-D5-class` freezes (and `GE-D2-radial` / `GE-D1-sphere` are added to `statement_inputs`), **`GE-S5-continue` is immediately freezable**.

### 1.2 `GE-S5-moments`

- **Draft declaration** (`formalization_Yangyang/GrassmannianYangyang/Drafts/Selection.lean:117-123, 158-167`):
  ```lean
  -- Local abbreviations in Drafts/Selection.lean:
  -- E := EuclideanSpace ℝ (Fin m)
  -- metric g f t := Geodesics.family g f (fun i ↦ t i)
  -- exponent f t x := ∑ i, t i * f i x
  -- cost g D C w c f n t := w n * length D (C (metric g f t)) (c n)
  -- penalty g D C w c f n t := cost g D C w c f n t - (∫ x, Real.exp (exponent f t x) ∂A₀) - ‖t‖^2

  theorem moments
      (hd : Domain A D) (hc : ∀ h, NoConjugatePoints h → LiouvilleCurrent P h (C h))
      (hg : g ∈ O) (hdata : Data g (A := A) D C w c)
      (R : ℝ) (hr : 0 < R) (hb : ∀ t ∈ Metric.closedBall (0:E) R, metric g f t ∈ O)
      (t : ℕ → E) (ht : ∀ n, t n ∈ Metric.closedBall 0 R ∧
        IsMaxOn (penalty g D C w c f n) (Metric.closedBall 0 R) (t n))
      (a : ∀ n, MarkedOrbit (metric g f (t n)))
      (ha : ∀ n, ∃ δ, ClassLaw A δ (c n) ∧ Represents P (metric g f (t n)) (a n) δ) :
      let I := fun n i ↦ w n * ∫ u in (0:ℝ)..(a n).period,
        f i (baseProjection (metric g f (t n)) (geodesicFlow (metric g f (t n)) u (a n).point))
      (∀ᶠ n in atTop, ∀ i, I n i =
        (∫ x, f i x * Real.exp (exponent f (t n) x) ∂A₀) + 2 * t n i) ∧
      ∀ i, Tendsto (fun n ↦ I n i) atTop (𝓝 (∫ x, f i x ∂A₀))
  ```
- **Current `statement_inputs` in `blueprint/nodes/GE-S5-moments.md`**: `[GE-D1-area, GE-D5-class, GE-D5-conformal, GE-D1-region]`.
- **CRITICAL BLOCKER — Missing `statement_inputs` for `GE-S5-moments`**:
  - Freezing `GE-D5-class` and `GE-D5-conformal` is **NOT sufficient** to freeze `GE-S5-moments` with the `Drafts/Selection.lean` signature. The statement directly references unfrozen Section 4 currents API:
    - `GE-D4-length` (`Drafts.Currents.length`, `Drafts/Currents.lean:136`)
    - `GE-D4-curve` (`Drafts.Currents.ClassLaw`, `Drafts/Currents.lean:73-74`)
    - `GE-D4-L` (`Drafts.Currents.LiouvilleCurrent`, `Drafts/Currents.lean:133`)
    - `GE-D4-current` (`Law`, `Vague`, `Action`, `Model`, `Domain`, `Currents.Represents`, `Drafts/Currents.lean:30-95`)
  - Also missing from `statement_inputs` (already frozen): `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-base`, `GE-D1-flow`.
  - **Signature mismatch with `Frozen/Paper/ConformalFamily.lean:22-24`**: `GrassmannianYangyang.conformalFamily` requires `[NeZero m]` and takes `t : Fin m → ℝ`, whereas `Drafts/Selection.lean:117-119` omits `[NeZero m]` and uses `E := EuclideanSpace ℝ (Fin m)` via `fun i ↦ t i`.
  - **Namespace collision on `Represents`**: `Drafts/Selection.lean:162` uses `Drafts.Currents.Represents P (metric g f (t n)) (a n) δ` (for `δ : Γ`, the deck group of `Model A k`), NOT `GrassmannianYangyang.Represents` from `Frozen/Paper/Represents.lean` (which takes `δ : FundamentalGroup M o`).

---

## 2. Interface Compatibility: `GE-S5-continue` ↔ `GE-S5-move` Step 2

- **Frozen consumer** (`Frozen/Paper/OrbitPersistence.lean:21-32`, `GE-S5-move`):
  ```lean
  theorem orbitPersistence
      ... (r : SmoothMetric B M) :
      ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
        ∀ a : MarkedOrbit g.val, ∀ U : Set (ProbabilityMeasure (UnitSphere r)),
          U ∈ 𝓝 (referenceOrbit r g.val a) →
            ∀ᶠ h : interior {k : SmoothMetric B M | NoConjugatePoints k} in 𝓝 g,
              ∃ b : MarkedOrbit h.val, referenceOrbit r h.val b ∈ U
  ```
- **Compatibility assessment**: **Fully compatible** with `Drafts.Selection.continuation`, with two minor notes:
  1. **Nontrivial class (`δ ≠ 1`)**: `GE-S5-move` Step 1 (`blueprint/nodes/GE-S5-move.md:36-38`) uses `GE-S6-empty` (to make `χ(M) ≥ 0` vacuous) and `GE-S5-axis` to lift `a : MarkedOrbit g.val` to a nontrivial monodromy `δ : FundamentalGroup M x` (`δ ≠ 1`) satisfying `g.val.represents δ a`. This matches `continuation`'s hypotheses `(hg : g ∈ O) {x : M} (δ : FundamentalGroup M x) (hd : δ ≠ 1) (a : MarkedOrbit g) (ha : g.represents δ a)` directly.
  2. **Period continuity**: `continuation` exposes `Continuous (fun k ↦ (b k).period)` and `(e ▸ b k : MarkedOrbit g) = a` for `k.val = g`, directly matching Step 2's `T(h)` with `T(g) = T`.
  3. **Section point continuity in `UnitSphere r`**: `continuation` exposes `Continuous (fun k : U ↦ radial k.val g (b k).point)` in `UnitSphere g`, whereas Step 2/3 of `GE-S5-move` uses `y(h) = radial h r (b h).point` in the arbitrary reference sphere `UnitSphere r`. Because radial rescaling composes (`radial k.val r = radial g r ∘ radial k.val g`) and `radial g r` is continuous (`GE-D2-radial`), `UnitSphere g`-continuity immediately yields `UnitSphere r`-continuity, matching Step 2's explicit remark (*"A section in another fixed sphere can be transported once by GE-D2-radial"*).
  4. **No extra `χ(M) < 0` hypothesis needed**: `Drafts.Selection.continuation` takes `hg : g ∈ O` without an explicit `surfaceEuler B M < 0` hypothesis (which `hg` implies via `GE-S6-empty`). Keeping `continuation` without `surfaceEuler B M < 0` is strictly cleaner for `GE-S5-move`.

---

## 3. `statement_inputs` Gaps & Upstream API Signatures for `GE-S5-variation`, `GE-S5-log`, `GE-S5-uniform`, `GE-S5-penalty`

All four nodes in `Drafts/Selection.lean:126-155` share the same structural blocker as `GE-S5-moments`: their draft statements depend on the unfrozen Section 4 currents API (`Drafts/Currents.lean`), and their `blueprint/nodes/*.md` files omit several of these `statement_inputs`.

| Node | Draft Declaration (`Drafts/Selection.lean`) | Current `statement_inputs` | Missing `statement_inputs` |
| --- | --- | --- | --- |
| `GE-S5-variation` | `firstVariation` (L126–130) | `GE-D5-class`, `GE-D5-conformal`, `GE-D4-length`, `GE-D1-metric`, `GE-D1-region` | `GE-D4-curve`, `GE-D4-L`, `GE-D4-current` (`Model`, `Action`, `Domain`, `Law`, `Currents.Represents`), `GE-D1-orbit`, `GE-D1-base`, `GE-D1-flow` |
| `GE-S5-log` | `logComparison` (L133–137) | `GE-D5-conformal`, `GE-D4-length`, `GE-D4-curve` | `GE-D1-region`, `GE-D1-metric`, `GE-D4-L`, `GE-D4-current` (`Action`, `Domain`, `Law`) |
| `GE-S5-uniform` | `uniform` (L141–145) | `GE-D5-conformal`, `GE-D4-length`, `GE-D4-curve` | `GE-D1-region`, `GE-D1-metric`, `GE-D4-L`, `GE-D4-current` (`Action`, `Domain`, `Law`, `Vague`) |
| `GE-S5-penalty` | `maximizers` (L150–155) | `GE-D5-conformal`, `GE-D4-length`, `GE-D1-area`, `GE-D4-curve` | `GE-D1-region`, `GE-D1-metric`, `GE-D4-L`, `GE-D4-current` (`Action`, `Domain`, `Law`, `Vague`) |

### Key Upstream API Signatures

1. **`Frozen/Paper/ConformalFamily.lean:22-24`** (`GE-D5-conformal`, draft frozen):
   ```lean
   def conformalFamily {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯)
       (t : Fin m → ℝ) : SmoothMetric B M :=
     g.conformal (∑ i, t i • f i)
   ```
2. **`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean:73-75`** (upstream ingredient for `GE-S5-variation` and `GE-S5-log`):
   ```lean
   theorem SmoothMetric.conformal_traversal_length (u : Tests) (γ : g.flow.PeriodicTrajectory) :
       (g.conformal u).loopLength (g.traversal γ) =
         ENNReal.ofReal (γ.period * ∫ t in (0:ℝ)..1, Real.exp (u (g.traversal γ t)))
   ```
3. **`Drafts/Currents.lean`** (unfrozen Section 4 definitions consumed by all 4 nodes + `GE-S5-moments`):
   - `length (D : Set (Endpoints × Endpoints)) (C α : Law) := (π / 2) * intersection D α C` (L136)
   - `LiouvilleCurrent P g := Push P g (mass g)` (L133)
   - `ClassLaw A (a : Γ) (α : Law)` (L73–74)
   - `Vague (u : ℕ → Law) (α : Law)` (L54–56)
   - `Domain A (D : Set (Endpoints × Endpoints))` (L58–60)
   - `Model (A : Action Γ) (h : G)` (L86–95)

---

## 4. Recommended Freeze Route & Remaining Blockers

1. **Immediate next freeze (`GE-S5-continue`)**: Unblocked as soon as `GE-D5-class` freezes, after adding `GE-D2-radial` (and `GE-D1-sphere`) to `GE-S5-continue.md`'s `statement_inputs` and deciding whether to expose `g.represents` (matching `Drafts/Selection.lean:43,45` and `GE-S5-move` Step 1) or `Represents`.
2. **Blocked until Section 4 currents definitions freeze (`GE-S5-variation`, `GE-S5-log`, `GE-S5-uniform`, `GE-S5-penalty`, `GE-S5-moments`)**: All five require `GE-D4-length`, `GE-D4-curve`, `GE-D4-L`, and `GE-D4-current` to freeze (and their `statement_inputs` lists updated accordingly), plus reconciling `[NeZero m]` / `EuclideanSpace ℝ (Fin m)` with `Frozen/Paper/ConformalFamily.lean` and `Drafts.Currents.Represents` with `Frozen/Paper/Represents.lean`.
