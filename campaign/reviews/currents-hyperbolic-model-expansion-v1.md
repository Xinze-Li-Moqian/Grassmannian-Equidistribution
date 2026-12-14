# Currents · Hyperbolic model v1 — expansion review

2026-12-13. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_28364e6a0c0b`, Dispatch `ctx_5515baebf83f`, session `orca_session_id:c56cd328-9172-45ca-9a9d-667a1f33e0ca`, terminal `structworker_09149a6e-3562-438d-ad1d-cf2650b93906`, assigning lead Run `run_9f77944b8d22` (source lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`). Authored nothing in package `currents`; no proof contribution, no scratch, no Lake builds or compiler runs.

## Per-node verdict

- `GE-S4-hyp` (`GrassmannianYangyang.auxiliaryHyperbolicModel`, interface v1): **PASS**

## Candidate receipt

Pasted from `campaign_ops.py receipt-hashes --commit 865eff5966ebc8631151433d29f8ecf8099e3d61 blueprint/nodes/GE-S4-hyp.md`:

```
commit 865eff5966ebc8631151433d29f8ecf8099e3d61
sha256 496ddf2fee4ea481fc3df3c8f95dae3443a87dae9c026721e2e30ca2f24618e8  blueprint/nodes/GE-S4-hyp.md
(computed by: campaign_ops.py receipt-hashes --commit 865eff5966ebc8631151433d29f8ecf8099e3d61 blueprint/nodes/GE-S4-hyp.md)
```

Working-tree copy of `blueprint/nodes/GE-S4-hyp.md` matched `865eff5966ebc8631151433d29f8ecf8099e3d61` (`git diff 865eff5966ebc8631151433d29f8ecf8099e3d61 -- blueprint/nodes/GE-S4-hyp.md` empty) before appending the verdict line.

## Mechanical checks (executed)

- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-hyp`: exit 0, `ok GE-S4-hyp: Proof layout as the sketch gate requires`.
- Per the no-Lake-build constraint, `check_blueprint.py --review` and `--check-names` (which invoke Lake/Lean probes) were not executed. Instead, the frozen Lean statements and definition bodies (`AuxiliaryHyperbolicModel.lean`, `GaussBonnet.lean`, `SmoothMetric.lean`, `SurfaceEuler.lean`, `Area.lean`, `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean`, `.../Measures/Borel.lean`) and every named TauCeti/Mathlib declaration were inspected directly in source.

## Source passages and Open issues check

- `overleaf/sections/04-currents.tex:3-6` and `paper/sections/04-currents.tex:9-13` fix an auxiliary hyperbolic metric and identify the ideal boundary of $\widetilde M$ with a circle without constructing them.
- `GE-S4-hyp.md` Open issues properly records `[filled]` for this source gap (curvature normalization, Poincaré disk distance, single boundary extension, and deck-action properties) and `[note]` flagging the two substantial proof assemblies (complete simply connected disk identification and closed-disk extension) as potential internal proof children.

## Finding-by-finding review

### Step 1: Gauss–Bonnet and area normalization — PASS

- **Initial smooth metric:** `TauCeti.nonempty_contMDiffRiemannianMetric` (`TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Existence.lean:85`) applies to the tangent bundle of `M` (`FiniteDimensional ℝ B`, `T2Space M`, `CompactSpace M → SigmaCompactSpace M`, `IsManifold 𝓘(ℝ, B) ∞ M`), yielding `g : SmoothMetric B M` (unfolding to `ContMDiffRiemannianMetric 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)`).
- **Exact match with frozen `GE-S6-GB` (`GrassmannianYangyang.gaussBonnet`):** `GaussBonnet.lean:20-28` takes the exact same typeclass hypotheses as `auxiliaryHyperbolicModel` and concludes `(∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) = 2 * Real.pi * (surfaceEuler B M : ℝ)`. With `hχ : surfaceEuler B M < 0`, the right-hand side is strictly negative.
- **Area measure and `WithMetric` transport:** Unfolding `area g` (`Area.lean:17`, `Borel.lean:68-71`) gives `⟨riemannianVolume 𝓘(ℝ, B) M, inferInstance⟩` for `letI : RiemannianBundle _ := ⟨g.toRiemannianMetric⟩` and `letI := g.continuous_metric` (proof-irrelevant `IsContinuousRiemannianBundle`, defeq to `instIsContinuousRiemannianBundle g.toContinuousRiemannianMetric`). Multiplying by `2` (`integral_div`) and applying `TauCeti.WithMetric.integral_comp_ofWithMetric g g.scalarCurvature` (`VolumeDensity/WithMetric.lean:80`; requires `LindelofSpace M`, immediate from `CompactSpace M` or `SecondCountableTopology M`) yields `∫ x, g.scalarCurvature x.ofWithMetric ∂riemannianVolume 𝓘(ℝ, B) (WithMetric g) < 0`.
- **Uniformization:** `Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale` (`Hyperbolic/ClosedSurface.lean:247-251`) requires `[T3Space M]` (from `CompactSpace` + `T2Space`), `[PreconnectedSpace M]` (from `ConnectedSpace`), `[CompactSpace M]`, `[𝓘(ℝ, B).Boundaryless]`, `finrank ℝ B = 2` (from `Fact.out`), and the negative total scalar curvature inequality. It returns `G : HyperbolicMetric` with `h := G.metric : SmoothMetric B M`. By `G.scalarCurvature_metric_of_finrank_eq_two` (`Hyperbolic.lean:125`) and `G.hasConstantSectionalCurvature` (`Hyperbolic.lean:131`), `h.scalarCurvature x = -2` for all `x : M` and sectional curvature is `-1`.

### Step 2: Polar Jacobi calculation — PASS

- **Pullback metric and completeness upstairs:** `h.universalCover x₀` (`Covering/Universal.lean:67`) makes `proj` a local Riemannian isometry (`isLocalRiemannianIsometry_universalCoverProj`, line 93), preserving sectional curvature (`sectionalCurvature_universalCover`, line 172), so sectional curvature upstairs is `-1`. Completeness of `G` downstairs (`G.complete`) gives geodesic completeness at `x₀` (`completeSpace_iff_isGeodesicallyCompleteAt`), and `h.completeSpace_universalCover x₀` (`Covering/Universal.lean:131`) gives `CompleteSpace (UniversalCover x₀)`.
- **Cartan–Hadamard:** On the complete, simply connected universal cover of sectional curvature `-1 ≤ 0`, `TauCeti.Manifold.cartanHadamardDiffeomorph` (`Covering/CartanHadamard.lean:69`) identifies `exp_o : T_o \widetilde M ≃ \widetilde M` as a smooth diffeomorphism with `expDomain = univ`.
- **Polar metric and Jacobi ODE:** In an orthonormal basis `(u₁, u₂)` of `T_o \widetilde M` with `v_θ = cos θ u₁ + sin θ u₂` and `w_θ = -sin θ u₁ + cos θ u₂`, Gauss lemma (`inner_mfderiv_riemannianExp_polar`, `Geodesic/Gauss/Polar/Jacobian.lean:122`) gives `‖∂_r X‖ = 1` and `∂_r X ⊥ ∂_θ X`. In the parallel-transport frame of `w_θ` along the radial geodesic, the normal Jacobi field `J(r) = d(exp_o)_{r v_θ}(r w_θ)` has scalar coefficient `j` satisfying `j'' - j = 0`, `j(0) = 0`, `j'(0) = 1`. The integrating factors `(e^{-r}(j' + j))' = e^{-r}(j'' - j) = 0` and `(e^r(j' - j))' = e^r(j'' - j) = 0` give `j' + j = e^r` and `j' - j = e^{-r}`, hence `j(r) = (e^r - e^{-r})/2 = \sinh r` and pullback metric `dr² + \sinh²(r)\,dθ²`.
- **Non-blocking note (N-1):** TauCeti also provides `polarJacobian_of_inner_eq_zero_of_hasSectionalCurvatureAt` (`Geodesic/Gauss/Polar/ConstantCurvature.lean:45`), which directly yields `polarJacobian o v_θ w_θ r = |curvatureSine (-1) r| * ‖w_θ‖ = \sinh r` for `r > 0` without manually solving the ODE. Both routes are valid.

### Step 3: Global disk identification and distance — PASS

- **Radial diffeomorphism and pullback length element:** Writing `z = ρ e^{iθ}` and `r = 2 artanh ρ`, the radial map `ψ : openDisk → T_o \widetilde M` given by `z ↦ (2 artanh |z| / |z|)(Re z u₁ + Im z u₂)` is a smooth diffeomorphism (since `2 artanh ρ / ρ = 2 ∑_{k≥0} ρ^{2k}/(2k+1)` is a smooth function of `|z|²` with value `2` at `0`, and its inverse uses `tanh(r/2)/r`). Composing with `exp_o` gives a smooth diffeomorphism `Φ : openDisk → UniversalCover x₀` with inverse `e : UniversalCover x₀ ≃ₜ openDisk`. For `0 < ρ < 1`, `dr = 2 dρ / (1 - ρ²)` and `\sinh r = 2ρ / (1 - ρ²)`, giving `dr² + \sinh²(r)\,dθ² = 4|dz|² / (1 - |z|²)²` and length element `2|dz| / (1 - |z|²)`, extending to `0` by continuity (and `dΦ_0 = 2·Id`).
- **Radial distance from `0`:** The radial segment `t ↦ t w` has length `2 artanh |w|`. For any `C¹` competitor `γ : [0, 1] → openDisk` from `0` to `w`, `t ↦ |γ(t)|` is Lipschitz (hence absolutely continuous) and satisfies `|(d/dt)|γ(t)|| ≤ |γ'(t)|` a.e. (including a.e. on `{γ = 0}`, where `|γ|` has a minimum `0`), giving `pathELength ≥ 2 artanh |w|`.
- **Non-blocking nit (N-2):** Step 3 writes "radius of a smooth path is absolutely continuous", whereas `Manifold.riemannianEDist` (`Mathlib/Geometry/Manifold/Riemannian/PathELength.lean:208`) quantifies over `CMDiff 1 γ` (`C¹` paths). The Lipschitz/AC bound holds verbatim for `C¹` paths; moreover `TauCeti.Manifold.cartanHadamard_pathELength_eq_edist` (`CartanHadamard.lean:77`) already gives `d(o, exp_o(v)) = ‖v‖ = 2 artanh |w|` directly.
- **Möbius transitivity and frozen `diskDistance`:** For `|a| < 1`, `m_a(z) = (z - a)/(1 - \bar a z)` has smooth inverse `m_{-a}` (`|a||z| < 1` keeps denominators nonzero), sends `a` to `0`, and satisfies `m_a'(z) = (1 - |a|²)/(1 - \bar a z)²` and `1 - |m_a(z)|² = (1 - |a|²)(1 - |z|²)/|1 - \bar a z|²`, preserving `2|dz|/(1 - |z|²)` and hence `riemannianEDist`. Thus `d(z, w) = 2 artanh |m_z(w)|`. For `u = |m_z(w)| ∈ [0, 1)`, `u / √(1 - u²) = |z - w| / √((1 - |z|²)(1 - |w|²))`, and `arsinh(u / √(1 - u²)) = artanh(u)`, matching `diskDistance` in `AuxiliaryHyperbolicModel.lean:39-40` exactly; finiteness and nonnegativity yield the `ENNReal.ofReal` equality.

### Step 4: Full closed-disk and boundary extension — PASS

- **Deck isometries:** Each deck map `a • ·` is a homeomorphism commuting with the local diffeomorphism `proj`, hence a smooth diffeomorphism satisfying `dq ∘ d(a • ·) = dq`, hence a Riemannian isometry of `h.universalCover x₀`. This simultaneously proves the `riemannianEDist`-invariance conjunct (`AuxiliaryHyperbolicModel.lean:53-55`) and shows each conjugate `F = e ∘ (a • ·) ∘ e⁻¹` preserves `diskDistance` on `openDisk`.
- **Classification of disk isometries:** Setting `a₀ = F(0)` and `G = m_{a₀} ∘ F`, `G(0) = 0` and Step 3's radial formula give `|G(z)| = |z|`; the two-point formula then gives `|G(z) - G(w)| = |z - w|`; polarization gives preservation of real Euclidean inner products. For fixed `r ∈ (0, 1)`, `(G(r)/r, G(ir)/r)` is an orthonormal `ℝ`-basis of `ℂ`, so `G` is the restriction of the orthogonal `ℝ`-linear map `L` carrying `(1, i)` to this basis (both determinants `±1` permitted, covering orientation-reversing deck elements).
- **Closed-disk extension and homomorphism laws:** `L` extends to a homeomorphism of `closedDisk` preserving `unitCircle`. By `1 - |m_{-a₀}(z)|² = (1 - |a₀|²)(1 - |z|²)/|1 + \bar a₀ z|²` and `|1 + \bar a₀ z| ≥ 1 - |a₀| > 0` for `|z| ≤ 1`, `m_{-a₀}` (with inverse `m_{a₀}`) extends to a homeomorphism of `closedDisk` preserving `unitCircle`. Hence `F` extends to `closedDisk ≃ₜ closedDisk` preserving `unitCircle`. Density of `openDisk` in Hausdorff `closedDisk` yields uniqueness of the extension, giving the group homomorphism laws for `action : FundamentalGroup M x₀ →* (closedDisk ≃ₜ closedDisk)` (matching left-action variance with `Homeomorph.mul_apply`) and by restriction `boundary : FundamentalGroup M x₀ →* (unitCircle ≃ₜ unitCircle)` compatible with `e`.

### Step 5: Freeness, proper discontinuity, and cocompactness — PASS

- **Freeness:** Immediate from `TauCeti.UniversalCover`'s `IsCancelSMul` (`UniversalCover/Action.lean:117`).
- **Proper discontinuity:** For compact `K ⊂ UniversalCover x₀`, if infinitely many distinct `a_n` satisfy `a_n x_n = y_n` with `x_n, y_n ∈ K`, passing to a convergent subsequence `x_{n_k} → x ∈ K`, `y_{n_k} → y ∈ K` gives `q(x) = q(y)`. Taking a connected evenly covered neighborhood `U` of `q(x)` with sheets `V_x ∋ x`, `V_y ∋ y`, for large `k` we have `x_{n_k} ∈ V_x`, `y_{n_k} ∈ V_y`, so `a_{n_k}(V_x) = V_y` (connected components of `q⁻¹(U)`) and `a_{n_k}|_{V_x} = (q|_{V_y})⁻¹ ∘ q|_{V_x}`, making all large `a_{n_k}` agree on `V_x` and hence globally (by freeness or uniqueness of lifts on the connected cover), contradiction.
  - **Non-blocking note (N-3):** Sequential compactness of `K` uses metrizability/first-countability of `UniversalCover x₀`, which is already established by Step 3 (`e : UniversalCover x₀ ≃ₜ openDisk`) and by `MetricSpace.ofRiemannianMetric`.
- **Cocompactness:** Compact Hausdorff `M` is regular (`T3Space M`), so finitely many open sets `U_i` cover `M` with each compact `closure U_i` contained in a connected evenly covered neighborhood `W_i`. Surjectivity of `proj` (`proj_surjective_of_preconnectedSpace`, `UniversalCover/Action.lean:168`) supplies a sheet `V_i` over each `W_i` and continuous local inverse `s_i : W_i → V_i`. Then `K = ⋃_i s_i(closure U_i)` is compact and satisfies `proj '' K = univ`, so fiber transitivity (`proj_eq_iff_mem_orbit`, `UniversalCover/Action.lean:130`) sends every point of `UniversalCover x₀` into `K` by some deck element.

## Substantive proof children classification

No missing frozen proof child blocks the expansion PASS (the proof is complete and self-contained at the expansion level, and `GE-S4-hyp.md` Open issues explicitly notes that internal proof children would need coordinator statements and freeze gates before use in a sketch). If the lead decomposes `GE-S4-hyp` into internal proof children before sketching, the two substantive assemblies are:

1. **Poincaré disk identification of a complete simply connected hyperbolic surface** (Steps 2–3; nonconstitutional internal child, package `currents`, no independent source, consumer `GE-S4-hyp`):
   - *Natural-language contract:* Given a smooth, boundaryless, connected, Hausdorff, 2-dimensional Riemannian manifold `(N, h̃)` that is metrically complete, simply connected, and of constant sectional curvature `-1`, together with a basepoint `o ∈ N` (instantiated with `N = UniversalCover x₀`, `h̃ = h.universalCover x₀`, `o = basepointLift x₀`), there exists a homeomorphism (smooth diffeomorphism) `e : N ≃ₜ Metric.ball (0 : ℂ) 1` such that for all `x, y ∈ N`, `Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (2 * Real.arsinh (‖(e x).val - (e y).val‖ / √((1 - ‖(e x).val‖²) * (1 - ‖(e y).val‖²))))`.
2. **Closed-disk and boundary-circle extension of Poincaré disk isometries** (Step 4; nonconstitutional internal child, package `currents`, no independent source, consumer `GE-S4-hyp`):
   - *Natural-language contract:* Every bijection `F : Metric.ball (0 : ℂ) 1 → Metric.ball (0 : ℂ) 1` preserving `diskDistance` has the form `m_{-a} ∘ L` for `a = F(0) ∈ Metric.ball 0 1` and an `ℝ`-linear orthogonal map `L : ℂ → ℂ` (allowing both determinants `±1`), hence extends uniquely to a homeomorphism `Metric.closedBall (0 : ℂ) 1 ≃ₜ Metric.closedBall (0 : ℂ) 1` preserving `Metric.sphere (0 : ℂ) 1` setwise; consequently, any left action of a group `Γ` on `Metric.ball (0 : ℂ) 1` by `diskDistance`-isometries extends uniquely to group homomorphisms `action : Γ →* (closedDisk ≃ₜ closedDisk)` and `boundary : Γ →* (unitCircle ≃ₜ unitCircle)` compatible with the inclusions `openDisk ↪ closedDisk` and `unitCircle ↪ closedDisk`.

Steps 1 (Gauss–Bonnet + conformal uniformization glue) and 5 (universal-cover deck-action topology) are routine/standard assemblies that do not require separate frozen proof children.

## Not checked

- No Lake build, cache fetch, `#check` probe, or Lean elaboration was executed.
- The external stub `GE-S6-GB` (`GrassmannianYangyang.gaussBonnet`) was checked only at its frozen statement, not proved or audited.
- `paper/main.pdf` was not compared against `paper/sections/04-currents.tex` and `overleaf/sections/04-currents.tex`.
