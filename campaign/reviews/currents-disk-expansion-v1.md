# Currents · Poincaré disk model v1 — expansion review

2026-12-13. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_41d43b654e26`, Dispatch `ctx_6fa366994eec`, session `orca_session_id:4216ed14-97b0-4f02-bfef-a83299d0168d`, terminal `structworker_24a49cea-52ea-480b-b646-e724324d511f`, assigning lead Run `run_9f77944b8d22` (source lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`). Authored nothing in package `currents`; no proof contribution, no scratch, no Lake builds or compiler runs.

## Per-node verdict

- `GE-S4-disk` (`GrassmannianYangyang.hyperbolicDiskModel`, interface v1): **PASS**

## Candidate receipt

Pasted from `campaign_ops.py receipt-hashes --commit 6899a6e95d972b3cee2396385a8ae06054c7c4b2 blueprint/nodes/GE-S4-disk.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean`:

```
commit 6899a6e95d972b3cee2396385a8ae06054c7c4b2
sha256 38f67b85b43531beb131e86e7ad39a15a29216824162978a1f916cf9cf9a6ff1  blueprint/nodes/GE-S4-disk.md
sha256 87fd91dfeb6010d831450b2b0163048bd971cf6812bf133cc48a2603be65cb89  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean
(computed by: campaign_ops.py receipt-hashes --commit 6899a6e95d972b3cee2396385a8ae06054c7c4b2 blueprint/nodes/GE-S4-disk.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean)
```

Working-tree copies of `blueprint/nodes/GE-S4-disk.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean` matched `6899a6e95d972b3cee2396385a8ae06054c7c4b2` (`git diff 6899a6e95d972b3cee2396385a8ae06054c7c4b2 -- ...` empty) before appending the verdict line. The frozen statement (`lean_fingerprint: n1:000000004e2f09dc`) is unchanged.

## Mechanical checks (executed)

- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-disk`: exit 0, `ok GE-S4-disk: Proof layout as the sketch gate requires` (matching `formalization_Yangyang/.lake/logs/currents-disk-children-proof-layout.log`).
- Per the no-Lake-build constraint, `check_blueprint.py --review` and `--check-names` (which invoke Lake/Lean probes) were not executed. Instead, the frozen Lean statement (`HyperbolicDiskModel.lean`) and every cited pinned TauCeti/Mathlib declaration (`Covering/CartanHadamard.lean`, `Geodesic/Gauss/Polar/ConstantCurvature.lean`, `Geodesic/Gauss/Polar/Jacobian.lean`, `VectorBundle/CovariantDerivative/Curvature/Sectional/Basic.lean`, `Analysis/SpecialFunctions/Trigonometric/Curvature/Basic.lean`, `Riemannian/Distance.lean`, and `Mathlib/Geometry/Manifold/Riemannian/PathELength.lean`) were inspected directly in source.

## Source correspondence and Open issues check

- `GE-S4-disk` is a project-internal proof child (`source: none`, `variant: project`, `statement_inputs: []`, `proof_inputs: []`) of `GE-S4-hyp` (its sole consumer), split out from Steps 2–3 of `GE-S4-hyp`'s independently passed expansion (`campaign/reviews/currents-hyperbolic-model-expansion-v1.md`).
- `Open issues` records `- [note] Created by the coordinator on the currents lead request msg_174faf662a81; sole consumer GE-S4-hyp.`. There are no unlogged source gaps or open doubts.

## Finding-by-finding review

### Step 1: Identify the surface with one tangent plane — PASS

- **Basepoint existence:** `[SimplyConnectedSpace N]` provides `Nonempty N` (via `PathConnectedSpace`, as in `CartanHadamard.lean:201`).
- **Exact match with `TauCeti.Manifold.cartanHadamardDiffeomorph`** (`Covering/CartanHadamard.lean:159-165`): takes `{E} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]`, `{I : ModelWithCorners ℝ E H} [I.Boundaryless]`, `{M} [EMetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [RiemannianBundle ...] [IsContMDiffRiemannianBundle I ∞ E ...] [IsRiemannianManifold I M] [CompleteSpace M] [SimplyConnectedSpace M]`, and `hK : ∀ x u w, LinearIndependent ℝ ![u, w] → sectionalCurvature ... x u w ≤ 0`. All typeclasses are supplied by `hyperbolicDiskModel` (`I = 𝓘(ℝ, B)` is boundaryless, `MetricSpace N` gives `EMetricSpace N`), and `hK : HasConstantSectionalCurvature ... (-1)` (`Sectional/Basic.lean:263-265`) gives `sectionalCurvature = -1 ≤ 0` on every linearly independent tangent pair.
- **Forward map and plane identification:** `coe_cartanHadamardDiffeomorph` (`CartanHadamard.lean:169-174`) identifies the forward map as `riemannianExp 𝓘(ℝ, B) N o` on all of `TangentSpace 𝓘(ℝ, B) o`. Since `finrank ℝ (TangentSpace 𝓘(ℝ, B) o) = finrank ℝ B = 2` (from `Fact (finrank ℝ B = 2)`), an orthonormal basis identifies `TangentSpace 𝓘(ℝ, B) o` linearly and isometrically (hence smoothly) with `ℂ` over `ℝ`.

### Step 2: Compute the exponential metric off the origin — PASS

- **Full exponential domain:** `[CompleteSpace N]` gives `expDomain 𝓘(ℝ, B) N o = univ` via `expDomain_eq_univ_of_completeSpace o` (used directly in `CartanHadamard.lean:121`).
- **Exact match with `TauCeti.Manifold.polarJacobian_of_inner_eq_zero_of_hasSectionalCurvatureAt`** (`Geodesic/Gauss/Polar/ConstantCurvature.lean:45-50`): requires `r • v ∈ expDomain I M p`, `∀ t ∈ Icc 0 1, HasSectionalCurvatureAt ... (exp_p (t • (r • v))) κ`, `‖v‖ = 1`, and `⟪v, w⟫_ℝ = 0`. All hypotheses match (`HasConstantSectionalCurvature.hasSectionalCurvatureAt`, `Sectional/Basic.lean:276-281`, gives `κ = -1` at every point). It yields `polarJacobian o v_θ w_θ r = |curvatureSine (-1) r| * ‖w_θ‖`.
- **Model sine at `κ = -1`:** By `curvatureSine_of_neg` (`Trigonometric/Curvature/Basic.lean:70-72`), `curvatureSine (-1) r = sinh (√1 * r) / √1 = sinh r`, which is positive for `r > 0`; with `‖w_θ‖ = 1` and `polarJacobian_eq_norm` (`Polar/Jacobian.lean:67-69`), `‖d(exp_o)_{r v_θ}(r w_θ)‖ = sinh r`.
- **Exact match with `TauCeti.Manifold.inner_mfderiv_riemannianExp_polar`** (`Polar/Jacobian.lean:122-129`): gives `⟪d(exp_o)_{r v}(a • v + b • (r • w)), d(exp_o)_{r v}(c • v + d • (r • w))⟫_ℝ = a * c + polarJacobian o v w r ^ 2 * b * d = a * c + sinh(r) ^ 2 * b * d`, i.e., pullback metric `dr² + sinh²(r) dθ²`.

### Step 3: Transfer the length element to the whole disk — PASS

- **Origin regularity of the radial map:** Writing `ψ(z) = f(|z|²) z` with `f(s) = 2 ∫_0^1 (1 - s t²)⁻¹ dt` for `s < 1`:
  - For `ρ = |z| ∈ (0, 1)` and `s = ρ²`, substituting `u = ρ t` gives `f(ρ²) = (2/ρ) ∫_0^ρ (1 - u²)⁻¹ du = 2 artanh(ρ)/ρ`, so `ψ(ρ e^{iθ}) = (2 artanh ρ) v_θ`; at `z = 0`, `f(0) = 2` and `ψ(0) = 0`.
  - For every `n ≥ 0`, `∂_s^n (1 - s t²)⁻¹ = n! t^{2n} (1 - s t²)^{-(n+1)}`. On any compact `[a, b] ⊂ (-∞, 1)` and `t ∈ [0, 1]`, `1 - s t² ≥ min(1, 1 - b) > 0`, so all `s`-derivatives are continuous and uniformly bounded on `[a, b] × [0, 1]`. Hence `f` is `C^∞` on `(-∞, 1)`, and since `z ↦ |z|²` is `C^∞` on `ℂ` with values in `[0, 1)` on the open unit disk `𝔻`, `ψ` is `C^∞` on `𝔻` (including at `0`).
- **Diffeomorphism property:** `ρ ↦ 2 artanh ρ` is strictly increasing from `[0, 1)` onto `[0, ∞)`, so `ψ : 𝔻 → ℂ` is bijective. For `z ≠ 0`, `dψ_z` is diagonal in the orthonormal polar frame `(∂_ρ, ρ⁻¹ ∂_θ)` with positive eigenvalues `2/(1 - ρ²)` and `2 artanh(ρ)/ρ`; at `z = 0`, the product rule on `f(|z|²) z` gives `dψ_0 = f(0) · Id = 2 · Id`. Thus `dψ_z` is invertible everywhere on `𝔻`, so `ψ⁻¹` is smooth by the inverse function theorem. Composing with the linear isometry and `exp_o` yields a smooth diffeomorphism `Φ : 𝔻 ≃ N` with inverse homeomorphism (and diffeomorphism) `e : N ≃ₜ 𝔻`.
- **Length element on all of `𝔻`:** For `0 < ρ < 1` and `r = 2 artanh ρ`, `dr = 2 dρ / (1 - ρ²)` and `sinh r = 2ρ / (1 - ρ²)`, so `dr² + sinh²(r) dθ² = 4(dρ² + ρ² dθ²)/(1 - ρ²)² = 4|dz|²/(1 - |z|²)²`, giving length element `2|dz|/(1 - |z|²)`. Continuity of both metric tensors at `0` extends the identity to `z = 0` (matching `dΦ_0 = 2 · ι`).
- **Path-length transfer:** `Manifold.riemannianEDist 𝓘(ℝ, B) x y` (`Mathlib/Geometry/Manifold/Riemannian/PathELength.lean:208-209`, with `[0, 1]` characterization in `riemannianEDist_le_pathELength` / `exists_lt_of_riemannianEDist_lt`) is the infimum of `∫⁻ t in Icc 0 1, ‖mfderiv% γ t 1‖ₑ` over `C¹` paths `γ`. Because `Φ` and `e` are `C^∞` (hence `C¹`) mutually inverse diffeomorphisms between the open submanifold `𝔻 ⊂ ℂ` and `N`, composition with `Φ` and `e` gives a bijection between `C¹` paths in `N` and `C¹` paths in `𝔻`, and by the chain rule `‖dγ_t(1)‖_N = 2|γ̃'(t)|/(1 - |γ̃(t)|²)` for `γ̃ = e ∘ γ`, preserving `pathELength` exactly.

### Step 4: Compute distances from zero and move the first endpoint there — PASS

- **Radial distance via Cartan–Hadamard:** For any `w ∈ 𝔻` and `v = ι(ψ(w)) ∈ T_o N`, `‖v‖ = 2 artanh |w|` (including `w = 0`, where `v = 0` gives the constant path of length `0`). The radial geodesic `γ(t) = exp_o(t • v)` on `[0, 1]` has `IsGeodesicCurveOn 𝓘(ℝ, B) γ (Icc 0 1)` (as in `CartanHadamard.lean:242-245`), constant speed `‖v‖`, hence `pathELength 𝓘(ℝ, B) γ 0 1 = ENNReal.ofReal ‖v‖`. Applying `TauCeti.Manifold.cartanHadamard_pathELength_eq_edist` (`CartanHadamard.lean:250-255`) gives `pathELength 𝓘(ℝ, B) γ 0 1 = edist o (Φ w)`, which equals `Manifold.riemannianEDist 𝓘(ℝ, B) (Φ 0) (Φ w)` by `[IsRiemannianManifold 𝓘(ℝ, B) N]` (`IsRiemannianManifold.out`).
- **Möbius invariance:** For `a, z ∈ 𝔻`, `|a||z| < 1` keeps `1 - \bar a z ≠ 0`. Direct algebra confirms `m_{-a}(m_a(z)) = z`, `1 - |m_a(z)|² = (1 - |a|²)(1 - |z|²)/|1 - \bar a z|² > 0` (so `m_a` maps `𝔻` onto `𝔻`), and `m_a'(z) = (1 - |a|²)/(1 - \bar a z)²`. Dividing `2|m_a'(z)|` by `1 - |m_a(z)|²` cancels `(1 - |a|²)/|1 - \bar a z|²`, yielding `2|m_a'(z)|/(1 - |m_a(z)|²) = 2/(1 - |z|²)`. Since `m_a` and `m_{-a}` are smooth inverse diffeomorphisms of `𝔻`, they preserve `C¹` path lengths and hence the infimum (transferred extended distance). Setting `a = z` gives `m_z(z) = 0` and distance `ENNReal.ofReal (2 * artanh |m_z(w)|)` from `z` to `w`.

### Step 5: Express the distance in the frozen form — PASS

- For `u = |m_z(w)| = |z - w| / |1 - \bar z w| ∈ [0, 1)`, Step 4's identity gives `1 - u² = (1 - |z|²)(1 - |w|²)/|1 - \bar z w|² > 0`, hence `u / √(1 - u²) = |z - w| / √((1 - |z|²)(1 - |w|²))` (with all denominators strictly positive).
- On `[0, 1)`, `sinh(artanh u) = tanh(artanh u) / √(1 - tanh²(artanh u)) = u / √(1 - u²)`, so `artanh u = arsinh(u / √(1 - u²))`. Since the argument is nonnegative, `ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))` matches `HyperbolicDiskModel.lean:34-35` verbatim for the single homeomorphism `e` of Step 3.

### Non-blocking formalization notes

- **N-1 (Step 4 `edist` bridge):** `cartanHadamard_pathELength_eq_edist` produces `edist o (Φ w)`; rewriting to `Manifold.riemannianEDist 𝓘(ℝ, B) o (Φ w)` uses `IsRiemannianManifold.out` from `[IsRiemannianManifold 𝓘(ℝ, B) N]`.
- **N-2 (Step 1–2 `expDomain` bridge):** `polarJacobian_of_inner_eq_zero_of_hasSectionalCurvatureAt` and `inner_mfderiv_riemannianExp_polar` take `r • v ∈ expDomain 𝓘(ℝ, B) N o`, supplied by `expDomain_eq_univ_of_completeSpace o` from `[CompleteSpace N]`.

## Not checked

- No Lake build, shared cache write, `#check` probe, `check_blueprint.py --review`, `check_blueprint.py --check-names`, or Lean elaboration was executed.
- Consumer `GE-S4-hyp` and sibling `GE-S4-diskBoundary` were not reviewed in this assignment.
