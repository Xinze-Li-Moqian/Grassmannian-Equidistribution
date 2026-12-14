# Angular expansion review v1: GE-S4-bigon, GE-S4-jac, GE-S4-frame, GE-S4-diff

## Provenance

- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage expansion. Task `task_1090a38033a2`, Dispatch `ctx_703328e9863c`, Orca session `orca_session_id:5a1971d1-d85e-459a-9e86-6ff8b92149e3`. The review-log identity is the Dispatch `ctx_703328e9863c`.
- Independence: I authored nothing in the angular package and made no proof contribution. No Lean was written or compiled.
- Assigning lead: Task `task_fabe2c10b51b`, Dispatch `ctx_45ed61a6f73b`, Run `run_a31edc220654`.
- Reviewed candidate: commit `32cf2c08d4318f53e6020ed84d0b5d3759438557` on `formalize-thm11`. `git diff 32cf2c08… -- <node>` is empty for all four nodes in the working checkout, so the files I read are the candidate blobs.

Candidate blob hashes, from `git show 32cf2c08d4318f53e6020ed84d0b5d3759438557:<path> | shasum -a 256`:

| Node file | sha256 |
| --- | --- |
| `blueprint/nodes/GE-S4-bigon.md` | `680dbe259ee5d421e230f84ed69e78e3500a7c2378941b61616eab882dcf5590` |
| `blueprint/nodes/GE-S4-jac.md` | `34f9d2803f7312497717a4fdc71541997f3d73292f2731b0b61307a386b5d3b9` |
| `blueprint/nodes/GE-S4-frame.md` | `0846b1f65ce7f2daf262f6508b61208bc99fe31ae23bd009d5ec3bd69db3fa08` |
| `blueprint/nodes/GE-S4-diff.md` | `6291e923d067380eedf7e63d3cd120ae9528d274e7f0f05c8939e04277a1a3e1` |

These match the hashes in the Task.

## Mechanical gate

`check_blueprint.py --proof-layout GE-S4-bigon GE-S4-jac GE-S4-frame GE-S4-diff` exited 0, with `ok … Proof layout as the sketch gate requires` for all four nodes.

`check_blueprint.py --review <ID>` printed no statement for these nodes. It reported "module file(s) not found", because it resolves modules from the root rather than from `formalization_Yangyang/`. So I read the frozen statements directly from `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/{UniqueCrossing,CrossingJacobian,AngularFrameError,AngularDifferentiation}.lean`. I read the bodies of the frozen geometric wrappers from `Frozen/Geometry/*.lean`: `geodesicFlow g = g.flow`, `baseProjection g = g.base`, `reversal g = g.reverse`, `UnitSphere g = g.Sphere` and `area g = g.area`. I also read `UnitTangent.reversal`, whose second component is `-z.val.snd` (`formalization/…/UnitTangent/Reversal.lean:31-32`).

Name check on this report: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/angular-expansion-v1.md`, run from `formalization_Yangyang/`, gives `FAIL check-names: 1 file(s), 61 distinct name(s), 60 found in sources, 0 by Lean probe, 1 unresolved`. The unresolved name is `le_liminf_iff'`. It has no source declaration line because `@[to_dual le_liminf_iff' …]` on `limsup_le_iff'` generates it (pinned Mathlib `Order/LiminfLimsup.lean:684-687`). The Lean probe that could confirm it failed on an unrelated import (`TauCeti.Analysis.Calculus.TangentCon…`; log `formalization_Yangyang/.lake/blueprint-check/report-names-7_0p_yam/report-names.log`). So this name is confirmed by source inspection only, not by elaboration. GE-S4-jac Step 5 cites the same name as `Filter.le_liminf_iff'`. Run from the repository root without `--root`, the checker resolves 0 of 61 names, because it does not see the `formalization_Yangyang` Lake project.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S4-bigon | PASS |
| GE-S4-jac | PASS |
| GE-S4-frame | PASS |
| GE-S4-diff | PASS |

Every finding below is non-blocking. Each one is a citation or wording correction that a formalizer can make without changing the argument. I recommend the lead fix B1, F1 and D1 in the node text before or during the sketch stage.

## GE-S4-bigon (`uniqueCrossing`)

I compared the proof with `UniqueCrossing.lean`. The conclusion has four parts: an embedding for `segment z`, an embedding for `segment w`, `(hits s z w).Subsingleton`, and the lifts clause with `∃!` homeomorphism. The proof uses `Short s` (radial injectivity on `(0, r)` with `r > 3s`) as the frozen statement gives it.

- **Step 1** (embedding): correct. The shift `v₀ := Φ(-s) v` puts both times in `[s, 2s] ⊂ (0, r)`, because `0 < s` and `2s < 3s < r`. `Flow.map_add` gives `Φ (t+s) v₀ = Φ t v`. `Short s` with `z = w = v₀` gives `t = u`. Then `Continuous.isClosedEmbedding` applies, with `Icc` compact and `M` being `T2Space`. This also covers the closed endpoints the frozen statement requires.
- **Step 2** (subsingleton): correct. If `c = a`, Step 1 gives `d = b`, and the symmetric case works the same way. If neither coordinate agrees, the oriented states `u₁` and `v₁` are well chosen. If `c < a`, `Φ (a-c) (reverse (Φ a z)) = reverse (Φ c z)` holds by `flow_reverse` and `map_add`, and its base equals `p (Φ c z)` by `base_reverse` (`rfl`). `Short s` then gives `u₁ = v₁`, and involutivity gives `u₀ = v₀` or `u₀ = reverse v₀`. Since reversal negates `snd` and the vectors are unit, `dot u₀ v₀ = ±1`, so `sine = 0`. This contradicts transversality at `(a, b)`. The `τᵢ < s < r` bounds hold.
- **Step 3** (pointed deck homeomorphism): correct. The API names exist at the pins: `IsCoveringMap.isLocalHomeomorph` (Mathlib `Topology/Covering/Basic.lean:342`), `ChartedSpace.locallyPathConnectedSpace`, `IsLocalHomeomorph.locallyPathConnectedSpace` (TauCeti), `IsCoveringMap.existsUnique_continuousMap_lifts` (`Topology/Homotopy/Lifting.lean:501`) and `IsCoveringMap.eq_of_comp_eq`. `X` is preconnected because `SimplyConnectedSpace` gives `PathConnectedSpace`.
- **Step 4** (paired lifts): correct. Both segments are lifted from the common point `x₀`. For any `(c', d')`, Step 3 gives a deck map `e` with `e x₀ = c' a = d' b`. Uniqueness of lifts on the preconnected `Icc` gives `e ∘ c = c'` and `e ∘ d = d'`. For uniqueness of `e`, evaluating at `a` forces `e₁ x₀ = x'`. This matches the frozen `∃ c d, lifts c d ∧ ∀ c' d', lifts c' d' → ∃! e, …`.
- **Source correspondence**: paper lines 266–272 argue with bigons in a normal ball. The frozen `Short` already packages the injectivity those lines use. Removing the normal-ball argument is a legitimate restructuring, and the `[note]` records it.

Findings:

- **B1 (minor, citation).** Step 4 says `Icc 0 s` is contractible, "hence SimplyConnectedSpace and LocallyPathConnectedSpace". Contractibility does not imply local path-connectedness. Simple connectivity does follow, via the instance `SimplyConnectedSpace.ofContractible` (`AlgebraicTopology/FundamentalGroupoid/SimplyConnected.lean:82`). Local path-connectedness needs `Convex.locallyPathConnectedSpace`, at pinned Mathlib `Topology/Algebra/Module/LocallyConvex.lean:109`, applied to the convex set `Icc 0 s`. The step already says the set is convex, so the reduction is present and only the stated inference is wrong. Correct the sentence.
- **B2 (bookkeeping).** `proof_inputs: [GE-S4-min]` is unused, and the `[note]` says so. The coordinator should either drop the edge or keep it on purpose. This is not a correctness issue.

## GE-S4-jac (`crossingJacobian`)

I compared the proof with `CrossingJacobian.lean`. The conclusion is the `ℝ≥0∞` indicator `≤ liminf` over `𝓝[>] 0` of the nested `lintegral`s of `ofReal (kernel …)`. It quantifies over all `T` satisfying `Transport`, and `d` is the frozen sInf of forward travel times.

- **No-hit case**: the bound `0 ≤ _` is trivial. Correct.
- **Step 1**: the local inverse `L` of `(proj, exp)` at the zero section comes from `isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection` and Mathlib's `localInverse_*`. The bound `0 ≤ d y₁ y₂ ≤ ‖L(y₁, y₂).snd‖` is correct. The set is bounded below by 0, and `riemannianExp_smul` together with `velocity_lift` shows that `‖w₀‖` belongs to it. If `w₀ = 0`, time 0 is a witness. The two-sided limit `d → 0` follows from continuity of `L` at `(x, x)`, with `L(x, x) = 0ₓ`.
- **Step 2**: the continuity of `T` at `(p w₀, w₀)` is correct, and it is the right repair of the paper's tacit smoothness of parallel transport. The witness curves `Vₙ` keep a constant `dot` against `Φ t zₙ`, and the times satisfy `ℓₙ → 0`. Every cluster value therefore lies in a level set of the unit circle in `T_{p w₀}M` with at most two points. Connectedness of `Vₙ '' Icc 0 ℓₙ` together with `Vₙ 0 = wₙ → w₀` traps the endpoint near `w₀`. The local identity `p (T x' w') = x'` follows directly from both `Transport` branches once `d < r_T`. Using `d x x = 0` is valid because `{t ≥ 0 | …}` contains 0.
- **Step 3**: the differential `(ξ, η) ↦ (ξ, ξ + η)` inverts to `(ξ₁, ξ₂ - ξ₁)`. The vertical derivative of `F` at 0 is therefore `-k₁u + k₂v`, which matches the paper's "columns `−γ̇_v`, `γ̇_w`". The comparison between the varying fibre norm and the fixed `g_x` norm, with constants `C₁ C₂ ≤ C`, is sound and stays within the frozen `d` through Step 1.
- **Step 4**: `vol(A⁻¹(D_{ε/C})) = |det A|⁻¹ π(ε/C)² = π(ε/C)²/J`, with the disk transported through `Complex.measurableEquivRealProd`. Correct. The basis gives `|det A| = J`.
- **Step 5**: on `E_ε`, `d < C‖A k‖₂ < ε`, the sine is at least `λJ`, and `E_ε ⊆ V ⊆ (0, s)²`. The minorant has lintegral `ofReal(λJ/(πε²)) · ofReal(π(ε/C)²/J) = ofReal(λ/C²)`. Monotonicity of `lintegral` needs no measurability of the true integrand. `lintegral_prod` and `prod_restrict` are applied only to the measurable indicator, in the same `(t₁ outer, t₂ inner)` order as the frozen statement. `le_liminf_iff'` exists as the `to_dual` of `limsup_le_iff'` (`Order/LiminfLimsup.lean:684-690`). Correct.

There are no findings. The two `[filled]` entries correctly record the departures from the source: continuity of `T` replaces smooth transport, and a linear ellipse minorant replaces the nonlinear change of variables.

## GE-S4-frame (`angularFrameError`)

I compared the proof with `AngularFrameError.lean`. The conclusion has four parts: (1) a uniform ball-mass bound `|∫ ball ε x · dA₀ − 1| ≤ C ε²`; (2) a finite frame partition with margin `r` and the cover property `x ∈ tsupport φ i → d x y < r → y ∈ U i`; (3) the pointwise bound `|angular − sine(T)| ≤ C d`, where `angular` uses the frame at `p z` for `z` and the frame at `p w` for `w`; and (4) the uniform integrated error over all finite `ρ` with `ρ.map p = A₀`. Here `A₀ = area g`, which is `riemannianVolume`.

- **Step 1** (`d = dist`): correct. One direction comes from `dist_le_toReal_pathELength` along the unit-speed geodesic. The other comes from `exists_riemannianExp_eq_and_norm_eq_dist` after normalizing `v`. The metric is `TauCeti.MetricSpace.ofRiemannianMetric` (`Distance.lean:636`), and its topology is definitionally the manifold topology, as the docstring states.
- **Step 2**: the bounds are Günther from above curvature and Bishop from below Ricci, with the dimension-2 model volumes `2π(1−cos √Λε)/Λ` and `2π(cosh √Λε − 1)/Λ`. The elementary inequalities are true: `1 − cos u ≥ u²/2 − u⁴/24` for all `u`, and `cosh u − 1 ≤ u²/2 + u⁴/12` for `|u| ≤ 1`. They give `1 − Λε²/12 ≤ · ≤ 1 + Λε²/6`. This is the uniform version of the paper's normal-coordinate expansion, and the `[filled]` entry records it. The Ricci hypothesis `(n−1)κ` with `n = 2` and `κ = −Λ` is set correctly. All cited TauCeti names exist at the pins.
- **Step 3**: the orthonormal frames come from `TauCeti.exists_isLocalFrameOn_orthonormal`, with a subordinate smooth partition of unity and collars `K i` built by cthickening a compact set inside an open one. Taking `r = min(r_cov, r_T)` gives the frozen cover property. Correct.
- **Step 4**: correct, and it is the substantive repair of the paper's "parallel transport changes the angle by `O(ε)`". The frame coordinates `(a, b)` of the geodesic velocity satisfy the rotation ODE with rate `ω_i(γ')`, bounded by `M_i` on `K i`. The witness curve `v` has a constant tangential component `c`, and the normal component `s` is continuous with `s² = 1 − c²`. On a connected interval `s` is therefore constant, including when `c² = 1`. Hence `v`'s frame coordinates are a fixed rotation-scaling of `(a, b)`, and their total change is at most `M_i L`. The identification `sine z y = |z_e y_f − z_f y_e|` (Lagrange identity in an orthonormal basis of unit vectors) and the reverse triangle inequality complete the step. The curve stays in `K i` because `d(p z, γ t) ≤ L − t`, by the reversed segment.
- **Step 5**: the pointwise bound is weighted by the partition and summed. The `integral_map` transfer uses `ρ.map p = A₀`, and the ball mass is at most 2. The choice of `ε_δ` is arithmetically correct. The resulting bound is uniform in `ρ`, as the frozen `∀ᶠ ε, ∀ ρ` order requires.

Findings:

- **F1 (minor, measurability route).** Step 5 asserts that `kernel T ε` and the masked `ball · F` are "jointly Borel measurable" without giving a route. This affects the frozen dependent-cast `dot`, and hence `sine`, on `S × S`. Because Bochner integrals of non-integrable functions are 0, the step needs this fact. The route is short: `{(z, w) | z.val.proj = w.val.proj}` is closed; `dot` is continuous on it by `ContinuousAt.inner_bundle` and equals 0 off it; such a function is Borel. Then compose with the measurable `uncurry T` from `Transport`. Add one sentence. The same lemma serves `energy` in GE-S4-diff.
- **F2 (minor, citation).** Step 1(b) uses `expDomain = univ` "by compactness" without naming the completeness or Hopf–Rinow lemma at the pins. A formalizer will need that name. Add it if it is known.

## GE-S4-diff (`angularDifferentiation`)

I compared the proof with `AngularDifferentiation.lean`. The goal is `Tendsto (total ν T) (𝓝[>] 0) (𝓝 (energy κ))`, where `energy κ = ∫x ∫z ∫w sine dκx dκx dA₀`. The theorem takes `Disintegration ν κ` (Markov, `A₀.bind κ = ν`, a.e. fibre support) as a hypothesis.

- **Step 1**: the fourth conjunct of GE-S4-frame, applied with `ρ = ν`, gives the difference `→ 0`. Choosing `ε₁ < r` with ball mass in `[1/2, 3/2]` is valid. Correct.
- **Step 2**: the masked coordinates `ζ i` are Borel. The identity `ang i = |Im(ζ_z conj ζ_w)| = angular i` holds when both base points lie in `U i`. The energy splits over `i` by the Lagrange identity at `x ∈ U i` for a.e. `x` and `κ x`-a.e. fibre. Correct.
- **Step 3**: the sine series matches the frozen `sineSeries` coefficients `(4/π)/(4(n+1)²−1)` and the uniform majorant `b`. The fibre integrals factor as `Re(c(x) conj c(y))`, and both displayed expansions are correct.
- **Step 4**: the Vitali route checks out against the pinned signature `Vitali.vitaliFamily … (h : ∀ x, ∃ᶠ r in 𝓝[>] 0, μ (closedBall x (3r)) ≤ C μ (closedBall x r))` (`Covering/Vitali.lean:458-461`). The constant 27 follows from `(3/2)π(3ε)² ≤ 27 · (1/2)πε²`, and "eventually" implies "frequently". Closed balls belong to `setsAt` because their interior is nonempty. `ae_tendsto_average`, `tendsto_filterAt_iff` and the null spheres together turn the `ball` kernel average into the closed-ball average. Correct. This step replaces the paper's chart-based "Lebesgue differentiation" with the intrinsic metric version, and the `[filled]` entry records it.
- **Step 5**: dominated convergence along the countably generated `𝓝[>] 0` with bound 2, then Tannery's theorem with the bound `2 A₀(univ) b m`. Correct.

Findings:

- **D1 (minor, missing step).** Step 3 says "Applying `Measure.integral_bind` twice" produces `∫x ∫y ball(x, y) φ i x ∫z ∫w ang dκy dκx`. Unfolding `ν = A₀.bind κ` twice actually gives `∫x ∫z∈κx ∫y ∫w∈κy`. Reaching the displayed order also needs a Fubini swap of `z` and `y`, for example `integral_integral_swap` on the bounded integrand over `κ x ⊗ A₀`. In addition, "for every `(x, y)` with …" should read "for `A₀ ⊗ A₀`-a.e. `(x, y)`", because `p w = y` holds `κ y`-a.e. only for `A₀`-a.e. `y`. Both are routine, but write them in.
- **D2 (bookkeeping).** `GE-S2-disint` and the flow and reversal invariance hypotheses are unused, and the `[note]` records this. This is not a correctness issue.

## Not checked

- No Lean was elaborated. API existence was checked by `grep` on the pinned sources in `formalization_Yangyang/.lake/packages/{mathlib,TauCeti}` and `formalization/`. I confirmed these names: the covering-lift names, `Convex.contractibleSpace`, `Convex.locallyPathConnectedSpace`, `Vitali.vitaliFamily`, `VitaliFamily.ae_tendsto_average`, `VitaliFamily.tendsto_filterAt_iff`, TauCeti `integral_bind`, `hasSum_integral_of_dominated_convergence`, `tendsto_tsum_of_dominated_convergence`, `tendsto_integral_filter_of_dominated_convergence`, Günther, Bishop–Ricci, `modelBallVolume_two_dim_of_{pos,neg}`, `riemannianVolume_sphere_eq_zero_of_completeSpace`, `exists_isLocalFrameOn_orthonormal`, `IsMetricCompatible.hasDerivAt_inner_alongCurve`, `MetricSpace.ofRiemannianMetric`, `exists_riemannianExp_eq_and_norm_eq_dist`, `dist_le_toReal_pathELength`, `injectivityRadius_pos`, `isNormalDomain_ball_of_lt_injectivityRadiusAt`, `exists_bound_abs_ricciTensor_unit_of_isCompact`, `hasSectionalCurvatureAt_scalarCurvature_div_two`, `continuous_scalarCurvature`, `StronglyMeasurable.integral_kernel` and `le_liminf_iff'`.
- I did not re-check exact hypothesis lists line by line beyond the signatures quoted in `campaign/worker-reports/angular-prep-bigon-jac.md` and `campaign/worker-reports/angular-prep-frame-diff.md`. This applies in particular to Günther's injectivity hypothesis and to the TauCeti variable-base exponential API.
- I did not check the `GrassmannianEquidistribution.Surface.spin` and `covariant_frame` API cited only in the prep report. The GE-S4-frame node defines the spin coefficients inline.
- The consumers (GE-S4-short, GE-S4-fatou, GE-S4-first) and the statement-level fidelity of the frozen declarations are out of scope. Earlier statement reviews already passed the statements.
