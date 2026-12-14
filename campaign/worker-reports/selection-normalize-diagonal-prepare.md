# Preparation Report: `selection-normalize-diagonal-prepare`

- **Worker provenance**: agent `antigravity`, model `Gemini 4 Neon (Medium)`, effort `default`, role `worker_hard`, stage `prepare`, pool index `1` of `2`.
- **Execution IDs**: Task `task_4bdbfda1bd6a`, Dispatch `ctx_f208915892a9`, Orca session `orca_session_id:c690440a-0a54-4e5d-b8af-06cf873596a4`.
- **Assigning lead provenance**: Lead `selection` Task `task_c70209ce6078`, Dispatch `ctx_b40b550fd859` (paper Run `run_cef001381d97`).
- **Scope**: Bounded report-only API/source/dependency audit for `GE-S5-normalize`, `GE-P5.3`, `GE-S5-limit`, `GE-S5-diagonal`, `GE-S5-current`. No Lean edits, no proof/tactic blocks, no compiler experiments, no canonical/git writes.

## Versions and Input Hashes

- **Main checkout HEAD**: `78f24972514fe5969dd3ea73a5482313421c7d57`
- **Toolchain (`formalization_Yangyang/lean-toolchain`)**: `leanprover/lean4:v4.37.0-rc2`
- **Pinned dependencies (`formalization_Yangyang/lake-manifest.json`)**:
  - `GrassmannianEquidistribution`: path `../formalization`
  - `TauCeti`: `c7c4564a2d2b8569c6b0b754ab2de02515355909`
  - `mathlib`: `a7bad5ae42e320dcf36ebf887120108d5239c727`

| File | SHA-256 |
| --- | --- |
| `paper/sections/05-selection.tex` | `e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123` |
| `blueprint/nodes/GE-P5.3.md` | `e87c200d36ac02586acad1ff875c98524ab570b62adf385f119b51e4b57f8018` |
| `blueprint/nodes/GE-S5-normalize.md` | `f9c2002524a5b7559204b14697027879a887b0afe15a9f1798f3a48b43f98925` |
| `blueprint/nodes/GE-S5-limit.md` | `e043baaf3f54b92d200d138ea09927857f76acb0716bb8c3239a05a70fdd0c64` |
| `blueprint/nodes/GE-S5-diagonal.md` | `381552db12144dfb6d3068910723ce88ffd85500875a798e80c670356ab9075c` |
| `blueprint/nodes/GE-S5-current.md` | `6c00fc54657a8b512447dba21ff27e2b8be663dc360ffcf9da30b04962f2baa5` |
| `blueprint/nodes/GE-D4-mass.md` | `68be2e4d3ebf41ba468dafd94195edc4d86d30eec1986fa2bc1889ef3241162d` |
| `formalization_Yangyang/GrassmannianYangyang/Drafts/Selection.lean` | `3c2e85d210c21c43491bb4c6e2b116da4c71488b78533e2356818ec2337c70d9` |
| `formalization_Yangyang/GrassmannianYangyang/Drafts/Currents.lean` | `f9b177bb45bcc100540685f2e28f377fbab98fba19b4b9bee44627bb14781e8` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition53.lean` | `87ac0aa8d4583b24ca738d767f06dac322b98caff42b8bbcc3f1525ff6e3175d` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UnnormalizedLiouville.lean` | `55a618735ee158d2117a3dce81f78f0ab1e206684361077ebcfc213470df91e8` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean` | `95d7b4d3387ec6df2492790423d2d7db2ff71f363b2532cede1a34a7da8459ff` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeightedLimit.lean` | `6b42eba93d02d3575fd632385a460cb0cb3966e693d19c73ce1a8cc46f48e37b` |

---

## 1. Freezing `GE-S5-normalize` Once `GE-D4-mass` Freezes

### Current Blocker Status

- `GE-D4-mass` (`GrassmannianYangyang.unnormalizedLiouville` in `GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville`) is currently `statement-specified` on `main`, but has already passed independent statement review (`campaign/reviews/currents-mass-minimization-statement-v1.md`, verdict `pass`, 2026-12-14). Its candidate file `Frozen/Paper/UnnormalizedLiouville.lean:17-24` is already on disk with type `FiniteMeasure (UnitSphere g)` and body `(area g).mass • (liouville g).toFiniteMeasure`.
- `GE-D4-mass` is the **sole unfrozen `statement_input`** of `GE-S5-normalize`.

### Missing Direct `statement_inputs` in `blueprint/nodes/GE-S5-normalize.md`

Current `statement_inputs`: `[GE-D1-sym, GE-D1-liouville, GE-D4-mass, GE-D2-ref, GE-D1-metric]`.

To match the frozen Lean declaration's direct imports and symbol references (following the convention in `GE-P5.3.md` and `GE-D4-mass.md`), add the following **already-accepted** nodes to `GE-S5-normalize.md`'s `statement_inputs`:
- `GE-D1-orbit` (`GrassmannianYangyang.MarkedOrbit`, accepted) — directly named in `(a : ∀ n : ℕ, MarkedOrbit (h n))` and `(a n).period`.
- `GE-D1-sphere` (`GrassmannianYangyang.UnitSphere`, accepted) — directly named in `UnitSphere r` / `UnitSphere (h n)` (via `radial` and `unnormalizedLiouville`).
- `GE-D2-radial` (`GrassmannianYangyang.radial`, accepted) — directly named in `.map (radial (h n) r)` and `.map (radial g r)`.
- `GE-D1-reverse` (`GrassmannianYangyang.reversal`, accepted) — needed directly if using Form A below (`symmetrizedOrbit (reversal (h n)) (a n)`), omitted if using Form B (`referenceOrbit r (h n) (a n)`).

*(Note: `GE-D1-flow` is transitive via `MarkedOrbit`; `GE-D1-area` is transitive via `GE-D4-mass`.)*

### Design Alignment: `FiniteMeasure` Topology vs. `Drafts.Currents.Weak`

In `Drafts/Selection.lean:71-79`, `normalize` is written using raw `Measure`, `Drafts.Currents.mass`, and the custom predicate `Drafts.Currents.Weak`. By contrast, every frozen measure/limit interface in `GrassmannianYangyang` uses Mathlib's `FiniteMeasure` and `ProbabilityMeasure` with their standard weak topologies:
- `GE-D4-mass` (`Frozen/Paper/UnnormalizedLiouville.lean:17-24`): `unnormalizedLiouville g : FiniteMeasure (UnitSphere g)`
- `GE-S2-weak` (`Frozen/Paper/WeakLimits.lean:26-41`): `Tendsto μ atTop (𝓝 ν)` on `FiniteMeasure (UnitSphere r)`
- `GE-L2.1` (`Frozen/Paper/Lemma21.lean:28-52`): `Tendsto μ atTop (𝓝 ν)` on `FiniteMeasure (UnitSphere r)`
- `GE-P5.3` (`Frozen/Paper/Proposition53.lean:24-36`): `Tendsto (fun n ↦ referenceOrbit r (h n).val (a n)) atTop (𝓝 ((liouville g.val).map (radial g.val r)))` on `ProbabilityMeasure (UnitSphere r)`

*(Note: `Frozen/Paper/WeightedLimit.lean` is the §6 scalar Cesàro averaging theorem `weightedLimit` for Theorem 1.1 and is unrelated to the §5 measure normalization step.)*

### Proposed Exact Frozen Declaration Signature for `GE-S5-normalize`

**Recommended (Form A — pushes weighted symmetrized measure from `UnitSphere (h n)` to `UnitSphere r`, matching `GE-S5-limit` and `paper/sections/05-selection.tex:200-202`):**

```lean
theorem normalizeWeightedOrbits
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [Nonempty M]
    (r g : SmoothMetric B M)
    (h : ℕ → SmoothMetric B M) (a : ∀ n : ℕ, MarkedOrbit (h n))
    (w : ℕ → ℝ) (hw : ∀ n : ℕ, 0 < w n)
    (hl : Tendsto
      (fun n : ℕ ↦
        (Real.toNNReal (w n * (a n).period) •
          (symmetrizedOrbit (reversal (h n)) (a n)).toFiniteMeasure).map
          (radial (h n) r))
      atTop (𝓝 ((unnormalizedLiouville g).map (radial g r)))) :
    Tendsto (fun n : ℕ ↦ referenceOrbit r (h n) (a n)) atTop
      (𝓝 ((liouville g).map (radial g r)))
```

**Equivalent alternative (Form B — scaled directly on `UnitSphere r` via `referenceOrbit`, avoiding `GE-D1-reverse`):**
Replace the `hl` sequence term with `Real.toNNReal (w n * (a n).period) • (referenceOrbit r (h n) (a n)).toFiniteMeasure`. Form A is recommended because `GE-S5-limit` works with finite measures `ν_m` on `UnitSphere (h_m)` pushed forward via `.map (radial (h_m) r)`, so Form A plugs directly into `GE-S5-limit` without an extra `FiniteMeasure.map_smul` rewrite at the consumer site, and it directly uses `GE-D1-sym`.

**Typeclass note**: Using `[Nonempty M]` instead of `[ConnectedSpace M]` matches `GE-D4-mass` (`unnormalizedLiouville`) and `GE-D1-liouville` (`liouville`) directly, while remaining automatically satisfied by `GE-P5.3`'s `[ConnectedSpace M]`.

---

## 2. Exact `statement_inputs` Gaps for `GE-S5-current`, `GE-S5-diagonal`, `GE-S5-limit`

All three nodes are currently `statement-specified` and blocked from freezing by unfrozen Section 4/5 definitions (`GE-D4-push`, `GE-D4-L`, `GE-D4-intersection`, `GE-D4-length`, `GE-D4-curve`, `GE-D5-class`, plus `GE-D4-mass` awaiting freeze publication). Below are the exact missing `statement_inputs` in each node's frontmatter relative to its mathematical statement, `Drafts/Selection.lean`, and the frozen `GrassmannianYangyang` interfaces.

### 2.1 `GE-S5-current` (`blueprint/nodes/GE-S5-current.md`)

- **Current `statement_inputs`**: `[GE-D4-L, GE-D4-length, GE-D4-curve]` (all 3 currently `statement-specified`).
- **Missing `statement_inputs`**:
  - `GE-D1-metric` (accepted) — `SmoothMetric B M` for `g` and `h`.
  - `GE-D1-region` (accepted) — `NoConjugatePoints` / `O = interior {NoConjugatePoints}` (`g ∈ O`, `∀ h ∈ N`).
  - `GE-D4-current` (`statement-frozen`, `GrassmannianYangyang.geodesicCurrents`) — vague convergence `w_n c_n → C_g` on `BoundaryPairs`.
  - `GE-D4-chi` (accepted, `surfaceEuler`) — standing assumption `χ(M) < 0` if stated without taking an external model parameter, or `GE-S4-hyp` (`statement-frozen`, `auxiliaryHyperbolicModel`) if parameterized by the auxiliary hyperbolic disk model.
  - `GE-D4-intersection` (`statement-specified`) — needed if `GE-S5-current` takes a Borel transversal `D` as in `Drafts/Selection.lean:82,90,104-105` (otherwise transitive through `GE-D4-length` if `length` hides `D`).
- **Interface note**: `Drafts/Selection.lean:84-91,104-105` takes `(C : SmoothMetric B M → Law) (hc : ∀ h, NoConjugatePoints h → LiouvilleCurrent P h (C h))` as hypotheses. Once `GE-D4-L` and `GE-D4-length` freeze, `GE-S5-current` must align with `GE-D4-current`'s `BoundaryPairs` and `GE-S4-hyp`'s `FundamentalGroup M x₀` action rather than `Drafts/Currents.lean`'s abstract `Action Γ`.

### 2.2 `GE-S5-diagonal` (`blueprint/nodes/GE-S5-diagonal.md`)

- **Current `statement_inputs`**: `[GE-D4-L, GE-D4-push, GE-D1-area, GE-D1-sym, GE-D4-curve, GE-D2-radial]` (`GE-D4-L`, `GE-D4-push`, `GE-D4-curve` currently `statement-specified`; `GE-D1-area`, `GE-D1-sym`, `GE-D2-radial` accepted).
- **Missing `statement_inputs`**:
  - `GE-D1-metric` (accepted) — `SmoothMetric B M` (`g`, `h_m`, `h_m → g`).
  - `GE-D1-region` (accepted) — `NoConjugatePoints` / `O = interior {NoConjugatePoints}` (`g ∈ O`, `h_m ∈ O`).
  - `GE-D1-orbit` (accepted) — `MarkedOrbit (h m)` for the selected marked geodesics `γ_m`.
  - `GE-D1-base` (accepted) — `baseProjection (h m)` for `π_* ν_m ⇀ dA_g`.
  - `GE-D1-sphere` (accepted) — `UnitSphere (h m)`.
  - `GE-D1-reverse` (accepted) — `reversal (h m)` (if weighted symmetrized measure is written via `symmetrizedOrbit (reversal (h m)) (a m)`), or `GE-D2-ref` (accepted) if written via `referenceOrbit (h m) (h m) (a m)` as in `Drafts/Selection.lean:72`.
  - `GE-D4-current` (`statement-frozen`) — vague convergence `𝒞_{h_m}(ν_m) → C_g` on `BoundaryPairs`.
  - `GE-D4-length` (`statement-specified`) — required if `GE-S5-diagonal` takes `Data g D C w c` as a hypothesis (`Drafts/Selection.lean:107-115`); alternatively, if `GE-S5-diagonal` is stated existentially calling `GE-S5-current` inside its proof (matching `proof_inputs: [GE-S5-moments, GE-S4-orbit, GE-S5-current]`), then `GE-D4-chi` (accepted) is needed instead of `GE-D4-length`.
- **Unused input note**: `GE-D2-radial` is currently listed in `GE-S5-diagonal.md`, but neither `paper/sections/05-selection.tex:179-193` nor `Drafts/Selection.lean:110-115` uses `radial` in the diagonal step (footpoint projection lands in `M` directly, and `𝒞_{h_m}(ν_m)` uses the actual `h_m`-measure before radial transport).
- **Interface note**: Replace `Drafts/Selection.lean:114`'s custom `Weak ... A₀` with Mathlib's `FiniteMeasure M` convergence `Tendsto (fun m ↦ (ν m).map (baseProjection (h m))) atTop (𝓝 (area g))`.

### 2.3 `GE-S5-limit` (`blueprint/nodes/GE-S5-limit.md`)

- **Current `statement_inputs`**: `[GE-D4-L, GE-D4-push, GE-D4-mass, GE-D2-radial]` (`GE-D4-L`, `GE-D4-push`, `GE-D4-mass` currently `statement-specified`; `GE-D2-radial` accepted).
- **Missing `statement_inputs`**:
  - `GE-D1-metric` (accepted) — `SmoothMetric B M` (`r`, `g`, `h_n`, `h_n → g`).
  - `GE-D1-region` (accepted) — `NoConjugatePoints` / `O` (`g ∈ O`, `h_n ∈ O`, or `NoConjugatePoints` for `g` and `h_n`).
  - `GE-D1-sphere` (accepted) — `UnitSphere (h n)` and `UnitSphere r`.
  - `GE-D1-base` (accepted) — `baseProjection (h n)` in `π_* ν_n ⇀ dA_g`.
  - `GE-D1-area` (accepted) — `area g` in `π_* ν_n ⇀ dA_g`.
  - `GE-D1-flow` (accepted) — `geodesicFlow (h n)` for flow invariance of `ν_n`.
  - `GE-D1-reverse` (accepted) — `reversal (h n)` for reversal invariance of `ν_n`.
  - `GE-D4-current` (`statement-frozen`) — vague convergence `α_n → C_g`.
- **Interface note**: State `ν : ∀ n, FiniteMeasure (UnitSphere (h n))`, base hypothesis `Tendsto (fun n ↦ (ν n).map (baseProjection (h n))) atTop (𝓝 (area g))` in `FiniteMeasure M`, and conclusion `Tendsto (fun n ↦ (ν n).map (radial (h n) r)) atTop (𝓝 ((unnormalizedLiouville g).map (radial g r)))` in `FiniteMeasure (UnitSphere r)`. This aligns directly with `GE-D4-mass`, `GE-S2-weak`, `GE-L2.1`, and `GE-S5-normalize`.

---

## 3. Lean API Signatures, Route, and Obstacles for `GE-S5-normalize` and `GE-P5.3`

### 3.1 Relevant Exact Lean API Signatures (Pinned Environment)

1. **`GrassmannianYangyang.proposition53`** (`Frozen/Paper/Proposition53.lean:24-36`, `statement-frozen`, constitutional):
   ```lean
   theorem proposition53
       {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
       [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
       {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
       [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
       [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
       (hχ : surfaceEuler B M < 0) (r : SmoothMetric B M) :
       ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
         ∃ (h : ℕ → interior {g : SmoothMetric B M | NoConjugatePoints g})
           (a : ∀ n : ℕ, MarkedOrbit (h n).val),
           Tendsto h atTop (𝓝 g) ∧
           Tendsto (fun n : ℕ ↦ referenceOrbit r (h n).val (a n)) atTop
             (𝓝 ((liouville g.val).map (radial g.val r)))
   ```
2. **`GrassmannianYangyang.unnormalizedLiouville`** (`Frozen/Paper/UnnormalizedLiouville.lean:17-24`, `GE-D4-mass`):
   `def unnormalizedLiouville ... [Nonempty M] (g : SmoothMetric B M) : FiniteMeasure (UnitSphere g) := (area g).mass • (liouville g).toFiniteMeasure`
3. **`GrassmannianYangyang.referenceOrbit`** (`Frozen/Geometry/ReferenceOrbit.lean:20-26`, `GE-D2-ref`):
   `abbrev referenceOrbit ... (r g : SmoothMetric B M) (a : MarkedOrbit g) : ProbabilityMeasure (UnitSphere r) := r.referenceOrbit g a`
   (unfolds via `formalization/.../Measures/ReferenceOrbit.lean:24-26` to `(symmetrizedOrbit g.reverse γ).map (g.radial r)`).
4. **`GrassmannianYangyang.weakLimitsInvariant`** (`Frozen/Paper/WeakLimits.lean:26-41`, accepted, `GE-S2-weak`; also first conjunct of `GrassmannianYangyang.lemma21WeakLimitsClosedGraph` in `Frozen/Paper/Lemma21.lean:28-45`, accepted, `GE-L2.1`):
   Given `ha : Tendsto a atTop (𝓝 g)` and `hμ : Tendsto μ atTop (𝓝 ν)` in `FiniteMeasure (UnitSphere r)`, yields `Tendsto (fun j ↦ (μ j).map (baseProjection r)) atTop (𝓝 (ν.map (baseProjection r)))`, preservation of conjugated geodesic-flow invariance, and preservation of reversal invariance.
5. **Mathlib `FiniteMeasure` normalization & map APIs** (`Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean:470-624`, `FiniteMeasure.lean:903-958`):
   - `FiniteMeasure.tendsto_normalize_of_tendsto {μs : γ → FiniteMeasure Ω} (μs_lim : Tendsto μs F (𝓝 μ)) (nonzero : μ ≠ 0) : Tendsto (fun i ↦ (μs i).normalize) F (𝓝 μ.normalize)`
   - `FiniteMeasure.tendsto_of_tendsto_normalize_testAgainstNN_of_tendsto_mass (μs_lim : Tendsto (fun i ↦ (μs i).normalize) F (𝓝 μ.normalize)) (mass_lim : Tendsto (fun i ↦ (μs i).mass) F (𝓝 μ.mass)) : Tendsto μs F (𝓝 μ)`
   - `FiniteMeasure.map_smul {f : Ω → Ω'} (c : ℝ≥0) {ν : FiniteMeasure Ω} (hf : AEMeasurable f ν) : (c • ν).map f = c • (ν.map f)`
   - `FiniteMeasure.toMeasure_normalize_eq_of_ne_zero (nonzero : μ ≠ 0) : (μ.normalize : Measure Ω) = μ.mass⁻¹ • μ`
   - `ProbabilityMeasure.toFiniteMeasure_normalize_eq_self (μ : ProbabilityMeasure Ω) : μ.toFiniteMeasure.normalize = μ`
6. **Existing `formalization/` (`GrassmannianEquidistribution`) helpers reusable in §5**:
   - `SmoothMetric.area_ne_zero` (`Paper/Definitions/Measures/Borel.lean:80`): `g.area ≠ 0` (given `[Nonempty M]`).
   - `symmetrizedOrbit_flow`, `symmetrizedOrbit_reversal`, `period_mul_integral_projection` (`Paper/Definitions/Measures/Orbital.lean:59-93`): flow/reversal invariance of `symmetrizedOrbit` and exact identity `γ.period * ∫ z, H z ∂((symmetrizedOrbit R γ).map q) = ∫ t in (0:ℝ)..γ.period, H (q (φ t γ.point))`.
   - `SmoothMetric.angularEnergy_bound` (`Paper/Section04/Proposition_4_3/AreaBound.lean:86-95`): rigidity clause `2 / π * (g.area : Measure M).real univ ≤ g.angularEnergy κ → ν = g.unnormalizedLiouville`.
   - `Continuous.exists_contMDiff_approx` (used in `Paper/Section02/SmoothTests/Proof.lean:47`): uniform smooth approximation of `C(M, ℝ)`.

### 3.2 Proof Route for `GE-S5-normalize` (Once Frozen)

1. Rewrite the weighted sequence `ν n := (Real.toNNReal (w n * (a n).period) • (symmetrizedOrbit (reversal (h n)) (a n)).toFiniteMeasure).map (radial (h n) r)` using `FiniteMeasure.map_smul` (with `(radial (h n) r).continuous.measurable.aemeasurable`) and `(μ.toFiniteMeasure).map f = (μ.map f).toFiniteMeasure` to `c n • (referenceOrbit r (h n) (a n)).toFiniteMeasure`, where `c n := Real.toNNReal (w n * (a n).period) ≠ 0` (from `hw n : 0 < w n` and `(a n).period_pos`).
2. Similarly rewrite the limit `L := (unnormalizedLiouville g).map (radial g r)` to `(area g).mass • ((liouville g).map (radial g r)).toFiniteMeasure`.
3. Establish `Nonempty (UnitSphere r)` via `(liouville r).nonempty` (required as a typeclass instance by `FiniteMeasure.normalize`, `ProbabilityMeasure.lean:471`).
4. Establish `L ≠ 0` from `g.area_ne_zero` (`FiniteMeasure.mass_ne_zero_iff`) and `((liouville g).map (radial g r)).toFiniteMeasure.mass = 1`.
5. Apply `FiniteMeasure.tendsto_normalize_of_tendsto hl hL_ne_zero` to get `Tendsto (fun n ↦ (ν n).normalize) atTop (𝓝 L.normalize)`.
6. Apply the scalar-cancellation identity `(c • μ.toFiniteMeasure).normalize = μ` (for `c : ℝ≥0`, `c ≠ 0`) to both `ν n` and `L`, yielding `Tendsto (fun n ↦ referenceOrbit r (h n) (a n)) atTop (𝓝 ((liouville g).map (radial g r)))`.

**Obstacles for `GE-S5-normalize`**: None mathematically; only the minor Lean details in steps 3 and 6 (`Nonempty (UnitSphere r)` via `(liouville r).nonempty`, and the 5-line scalar-normalization helper). Crucially, as an implication lemma, `GE-S5-normalize` does **not** use `GE-S5-limit` or any external stub in its own proof.

### 3.3 Expansion Route and Obstacles for `GE-P5.3` (`proposition53`)

**Step order (route matching `paper/sections/05-selection.tex:127-203`)**:
1. Obtain a basepoint `x₀ : M` (from `[ConnectedSpace M]`) and invoke `GE-S4-hyp` (`auxiliaryHyperbolicModel x₀ hχ`) to fix one auxiliary hyperbolic disk model, deck group `Γ = FundamentalGroup M x₀`, boundary action on `BoundaryPairs`, Borel transversal `D` (`GE-D4-intersection` / `GE-S4-domain`), and Liouville current family `C_h` (`GE-D4-L` / `GE-S4-radon`).
2. Invoke `GE-S5-current` at `g.val ∈ O` to fix positive weights `w : ℕ → ℝ` and closed-curve currents `c : ℕ → Law` with `w_n c_n → C_g` vaguely and `w_n ℓ_h(c_n) → ℓ_h(C_g)` for all `h ∈ N`.
3. Invoke `GE-S5-diagonal` to obtain strictly increasing `i : ℕ → ℕ`, metrics `h : ℕ → SmoothMetric B M` with `h m ∈ O` and `Tendsto h atTop (𝓝 g.val)`, and marked `h m`-geodesics `a m : MarkedOrbit (h m)` such that the weighted symmetrized measures `ν m` satisfy `Tendsto (fun m ↦ (ν m).map (baseProjection (h m))) atTop (𝓝 (area g.val))` and `𝒞_{h m}(ν m) = w_{i m} c_{i m} → C_g` vaguely. Lift `h` to `ℕ → interior {NoConjugatePoints}` with `Tendsto h atTop (𝓝 g)` via `tendsto_subtype_rng`.
4. Invoke `GE-S5-limit` (which uses `GE-L2.1`/`GE-S2-weak`, `GE-L4.1`, `GE-P4.3`, and weak subsequential compactness on `UnitSphere r`) to deduce `Tendsto (fun m ↦ (ν m).map (radial (h m) r)) atTop (𝓝 ((unnormalizedLiouville g.val).map (radial g.val r)))`.
5. Invoke `GE-S5-normalize` to cancel `w_{i m} (a m).period` and conclude `Tendsto (fun m ↦ referenceOrbit r (h m).val (a m)) atTop (𝓝 ((liouville g.val).map (radial g.val r)))`.

**Key mathematical and blueprint/Lean obstacles**:
1. **Blueprint `proof_inputs` gap on `GE-P5.3` (and `GE-S5-normalize`/`GE-S5-limit`)**:
   - `GE-P5.3.md` currently lists only `proof_inputs: [GE-S5-normalize]`, while `GE-S5-normalize.md` lists `proof_inputs: [GE-S5-limit]` and `GE-S5-limit.md` lists `proof_inputs: [GE-S5-diagonal, GE-L2.1, GE-L4.1, GE-P4.3]`.
   - Because `GE-S5-normalize` and `GE-S5-limit` are implication lemmas (taking `(h, a, w)` or `(h, ν, α)` as inputs), `GE-P5.3` cannot be proved from `GE-S5-normalize` alone: `GE-P5.3`'s expansion must explicitly wire `[GE-S4-hyp, GE-S5-current, GE-S5-diagonal, GE-S5-limit, GE-S5-normalize]` (and `GE-S5-normalize`'s own `proof_inputs` should be empty if kept as an implication). `GE-P5.3` has difficulty `research` (≥ `hard`), so its expansion requires an independent expansion review before sketching/proof launch.
2. **Upstream Section 4/5 freeze dependencies**:
   - `GE-S5-current`, `GE-S5-diagonal`, and `GE-S5-limit` cannot freeze until `GE-D4-push`, `GE-D4-L`, `GE-D4-intersection`, `GE-D4-length`, `GE-D4-curve`, `GE-D5-class` (and `GE-D4-mass`) are frozen.
   - `GE-S5-limit` additionally requires `GE-L4.1` and `GE-P4.3` to freeze before its proof; `GE-S5-diagonal` requires `GE-S5-moments`, `GE-S4-orbit`, `GE-S5-current`.
3. **Interface reconciliation between `Drafts/Currents.lean` and frozen `GE-S4-hyp` / `GE-D4-current`**:
   - Frozen `GE-S4-hyp` (`AuxiliaryHyperbolicModel.lean`) uses `FundamentalGroup M x₀`, `UniversalCover x₀`, `Metric.ball 0 1`, `Metric.sphere 0 1`, and `boundary : FundamentalGroup M x₀ →* (unitCircle ≃ₜ unitCircle)`.
   - Frozen `GE-D4-current` (`GeodesicCurrent.lean`) defines `geodesicCurrents` via `μ.Regular` and `TopologicalSpace.induced (fun μ (f : _ →C_c ℝ) ↦ ∫ x, f x ∂μ) inferInstance` on `BoundaryPairs`.
   - `Drafts/Currents.lean` uses an abstract `Action Γ`, `Model A h`, `IsLocallyFiniteMeasure`, and custom `Vague`/`Weak`. Freezing `GE-D4-push`, `GE-D4-L`, `GE-D4-intersection`, `GE-D4-length`, `GE-D4-curve` on top of the frozen `GE-S4-hyp` and `GE-D4-current` interfaces is a prerequisite for clean freezing of `GE-S5-current`, `GE-S5-diagonal`, `GE-S5-limit`.
4. **Finite-measure subsequential compactness in `GE-S5-limit`**:
   - `UnitSphere r` is compact and metrizable (`sphere_compact`, `sphereMetrizable`). Rather than proving a standalone bounded-mass Prokhorov theorem for `FiniteMeasure`, one can use `(ν_m).mass = ((ν_m).map (baseProjection (h_m))).mass → (area g).mass > 0`, normalize `ν_m` for large `m` into the compact space `ProbabilityMeasure (UnitSphere r)`, extract a convergent subsequence of probabilities, and lift back to `FiniteMeasure (UnitSphere r)` via `FiniteMeasure.tendsto_of_tendsto_normalize_testAgainstNN_of_tendsto_mass` (`ProbabilityMeasure.lean:596-598`).
5. **Smooth topology neighborhood basis & dense smooth tests in `GE-S5-diagonal`**:
   - Shrinking the conformal ball `B_{r_m} ⊆ ℝ^m` so `h_m → g` smoothly requires a countable neighborhood basis at `g` in `SmoothMetric B M` (`chartCkTopology ⊤`), and choosing a countable uniformly dense smooth family starting with `1` combines separability of `C(M, ℝ)` (`CompactSpace M`, `SecondCountableTopology M`) with `Continuous.exists_contMDiff_approx` (`SmoothTests/Proof.lean:47`).

---

## Remaining Blockers and Next Step

- **Immediate blocker for `GE-S5-normalize`**: `GE-D4-mass` freeze publication by the coordinator (review already passed), plus adding the missing accepted direct `statement_inputs` (`GE-D1-orbit`, `GE-D1-sphere`, `GE-D2-radial`, and `GE-D1-reverse` for Form A) to `GE-S5-normalize.md` and obtaining its independent statement review.
- **Blockers for `GE-S5-current`, `GE-S5-diagonal`, `GE-S5-limit`, and `GE-P5.3` expansion**: Freezing of `GE-D4-push`, `GE-D4-L`, `GE-D4-intersection`, `GE-D4-length`, `GE-D4-curve`, `GE-D5-class` (and `GE-L4.1`, `GE-P4.3`, `GE-S5-moments`, `GE-S4-orbit` for downstream proofs), plus updating `GE-P5.3.md`'s `proof_inputs` during its reviewed expansion.
- **Session status**: Report delivered; remaining open (`--keep-open`) waiting for a fresh gated launch.
