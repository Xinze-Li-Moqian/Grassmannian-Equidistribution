# angular expansion review v2: GE-S4-max, GE-S4-fatou, GE-S4-first

- Reviewer: Dispatch `ctx_0c63ab00f792`, Task `task_b2252afbf830` (claude / claude-opus-5-5 / medium, role reviewer, stage expansion). I authored nothing in package angular.
- Assigning lead: Task `task_fabe2c10b51b` / Dispatch `ctx_45ed61a6f73b`, Run `run_a31edc220654`.
- Candidate commit: `24c9e677beb00c56e8eafcc67df20aff72525c9b` (formalize-thm11). The working tree matches the candidate for all three node files (`git diff 24c9e677 -- <nodes>` is empty).
- Candidate blob sha256, from `git show 24c9e677…:<path> | shasum -a 256`:
  - `blueprint/nodes/GE-S4-max.md`: 859f44a84d78b67768706f5a351c12e0e0040381657cbfcc621698e6efd8328e
  - `blueprint/nodes/GE-S4-fatou.md`: ce09f154f5c1b321a85a52edcb407cd46f60f17d9037a093b2437d23dc0bf026
  - `blueprint/nodes/GE-S4-first.md`: 4abec6cdf04b48df121a1d5c3ff3d7efde9b700c4ba9f86adce01125c87e2526
- Layout gate: `check_blueprint.py --proof-layout GE-S4-max GE-S4-fatou GE-S4-first` printed `ok … Proof layout as the sketch gate requires` for all three nodes.

- Name check: `check_blueprint.py --check-names campaign/reviews/angular-expansion-v2.md`, run from `formalization_Yangyang/` so that the lake source roots resolve. It printed `OK check-names: 1 file(s), 49 distinct name(s), 49 found in sources, 0 by Lean probe, 0 unresolved`. Run from the repository root it finds no lake sources and reports every name unresolved.

## Verdicts

| Node | Verdict | Blocking findings |
| --- | --- | --- |
| GE-S4-max | **FAIL** | M1 |
| GE-S4-fatou | **PASS** | none (F1–F3 are non-blocking) |
| GE-S4-first | **FAIL** | R1, R2 |

## Sources read

- Frozen targets: `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/{AngularMaximum,CrossingFatou,AngularLowerBound}.lean`.
- Frozen proof inputs: `SineSeries.lean`, `Disintegration.lean`, `CrossingJacobian.lean`, `ShortIdentity.lean`, `AngularDifferentiation.lean` (same directory).
- Frozen definitions: `Frozen/Geometry/{AngularLaw,Reversal,Admissible,AreaProbability,GeodesicFlow}.lean`, `Frozen/Paper/UnnormalizedLiouville.lean`. Their bodies: `GrassmannianEquidistribution.SmoothMetric.{liouville, admissible, areaProbability}` and `mixture` (`formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Mixture.lean:30`).
- Paper: `paper/sections/04-currents.tex:316-370`.
- Cited declarations: I confirmed by grep that each exists at the pinned paths, and read the statements where they bear on a step. In `formalization/`: `UnitTangent.framedLaw_eq` (AngularLaw.lean:53), `UnitTangent.exists_angleMeasure` (AngularCoordinates.lean:59), `angularMeasure_eq_haar` (Analysis/Fourier/Angular/Moments.lean:115), `UnitTangent.measurable_absoluteSine` (AbsoluteSine.lean:64), `SmoothMetric.area_ne_zero`, `SmoothMetric.disintegrate_admissible`. In TauCeti at `c7c4564a2d2b8569c6b0b754ab2de02515355909`: `injectivityRadius_pos`, `isNormalDomain_ball_of_lt_injectivityRadiusAt`, `riemannianLog`, `TauCeti.exists_isLocalFrameOn_orthonormal`, `isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection`, `exists_riemannianExp_eq_and_norm_eq_dist`, `dist_le_toReal_pathELength`, `MetricSpace.ofRiemannianMetric`.

## GE-S4-max: FAIL

The statement matches the source. eq:angular-fourier corresponds to conjunct 1, the bound to conjunct 2, and the rigidity to conjuncts 3 and 4.

**M1 (blocking): Step 1 attributes a uniqueness conclusion to GE-S2-disint that its frozen statement does not give.** Step 1 says that applying `disintegrationAdmissible` yields "uniqueness up to `A₀`-null sets". It then uses this to transfer reversal invariance from the constructed kernel `κ₀` to the given kernel `κ`. Step 5 (←) uses the same uniqueness again to identify `κ` with `angularLaw g`. The frozen `GrassmannianYangyang.disintegrationAdmissible` (Frozen/Paper/Disintegration.lean) is purely existential: `∃ κ, IsMarkovKernel κ ∧ bind = μ ∧ (integral formula) ∧ (∀ᵐ x, reversal-invariant ∧ fibre-supported)`. It contains no uniqueness clause, and `Library/Measures/Disintegration.lean` has none either. The target quantifies over an arbitrary `κ` given by `hk, hd, hf`, so reversal invariance of that `κ` (needed for the odd modes in Step 4) and Step 5 (←) both depend on a uniqueness argument the node does not supply. This is the "citation covers a neighbouring case" failure the brief names.
*Required fix:* add the reduction explicitly. For any Markov `κ'` with `A₀.bind κ' = ν` and `∀ᵐ x ∂A₀, ∀ᵐ z ∂κ' x, p z = x`, show `A₀ ⊗ₘ κ' = ν.map (fun z ↦ (p z, z))`: on rectangles, `∫_U κ' x V dA₀ = ∫ κ' x (V ∩ p⁻¹' U) dA₀ = ν (V ∩ p⁻¹' U)`, by fibre support. Then two such kernels have equal `compProd`. Conclude `κ =ᵐ[A₀] κ'` with Mathlib's `ProbabilityTheory.condKernel_compProd` (`(μ ⊗ₘ κ).condKernel =ᵐ[μ] κ`, Mathlib/Probability/Kernel/Disintegration/Unique.lean:127), applied to both kernels; `S` is standard Borel by `sphereStandardBorel`. Reversal invariance of `κ` also follows directly: `A₀.bind (fun x ↦ (κ x).map R) = ν.map R = ν`, the pushed kernel is fibre-supported because `p ∘ R = p`, and uniqueness finishes. Alternatively, add a uniqueness lemma as a proof input.

**M2 (non-blocking, fix with M1): Step 5 cites the wrong source for `unnormalizedLiouville g = A₀.bind angularLaw`.** It cites "`SmoothMetric.disintegrate_admissible` / `GE-S2-disint` applied to `liouville g`". That lemma gives a bind with `fiberKernel`, not with `angularLaw`, and GE-S2-disint is existential. The identity actually holds by definition: `liouville = mixture areaProbability angular`, whose body is `(areaProbability).bind (fun x ↦ angular x)`, combined with `areaProbability = mass⁻¹ • area` and the scaling in `unnormalizedLiouville`. `angularLaw` is a `C(M, ProbabilityMeasure _)`, so the bind is measurable. Step 5 (←) also needs `angularLaw g x` to be supported on `p⁻¹' {x}`; cite `UnitTangent.angularLaw_projection`, which `liouville_base` uses.

**Checked and correct.**
- Step 1 normalization, including the same null sets for `areaProbability` and `area` (`areaProbability_ae`).
- Step 2: the frame computation `dot z w = cos(θ-φ)` and `cos(2k(θ-φ)) = (ψ z^{2k} · star(ψ w^{2k})).re`. The instantiation of `sineSeries` at `t = θ-φ` with its uniform summable majorant. Iterated dominated convergence. `(c · star c).re = ‖c‖²`. This gives conjunct 1 for every orthonormal pair `(e, f)` over `x`, as the Lean statement quantifies.
- Step 3: the bound and measurability route.
- Step 4: the odd-mode argument (`ψ ∘ reversal = -ψ`). Vanishing of all positive moments is exactly the hypothesis of `angularMeasure_eq_haar`; the remark about negative modes is redundant but harmless. `exists_angleMeasure` gives the pulled-back `ρ`.
- Step 4 (←) needs `angular x` to be expressed as `framedLaw` of some frame before `framedLaw_eq` can move it to the `(e, f)` frame. That is a one-line bridge.
- Nit: `measurable_absoluteSine` is about `absoluteSine`, which puts the cast on the other argument. The frozen `√(1 - dot z w ^ 2)` equals it by symmetry of the inner product; the provider needs that bridge lemma (also used in GE-S4-fatou Step 1).

## GE-S4-fatou: PASS

The statement matches eq:fatou (paper 316-323), with `crossing` taken as the ordered `ν⊗ν` mass of interior transverse hits.

**Checked.**
- Step 2: sequence extraction realizing `liminf` along `𝓝[>] 0` in `ℝ≥0∞`. The `L < ⊤` case works because `L + ofReal(1/(n+1)) > L`. `Tendsto ε atTop (𝓝[>] 0)` transfers the pointwise `liminf` from `crossingJacobian`. Fatou (`lintegral_liminf_le`) with measurable integrands.
- `crossingJacobian`'s frozen statement gives exactly the pointwise inequality used, with the same `Short`/`Transport` hypotheses and the same `kernel` and `hits` lets.
- Step 3: Tonelli and the two independent applications of `hi`, each by `lintegral_map` in one variable with the other fixed. `volume (Ioo 0 s)² = ofReal (s²)`.
- Step 4: the `ofReal`/lintegral conversion uses boundedness by `1/(πδ²)` on a finite measure. `liminf` commutes with multiplication by `c ∉ {0, ⊤}` through an order isomorphism, using eventual equality on `𝓝[>] 0`.
- Step 1 openness of `H`: the implicit-function argument is correct. The `t₁` column is `-Φ a₀ z₀` because `∂_x exp_x⁻¹ y = -Id` on the diagonal, the connection term vanishes at `v = 0`, and the determinant is `±sine ≠ 0`.

**F1 (non-blocking):** Step 1 gets continuity of `d` "as in GE-S4-frame Step 1" (`d = dist`, via Hopf–Rinow). GE-S4-frame is not a proof input of GE-S4-fatou, so the provider cannot import that fact. The pointer goes to a complete, formalizable argument, so this is not blocking. Recommended: export `d = dist` as a shared lemma or node used by GE-S4-frame, GE-S4-fatou and GE-S4-first (see R2).

**F2 (non-blocking):** Step 1 points to "GE-S4-jac Step 3" for the derivative columns. That is a proof step, not part of the frozen `crossingJacobian` statement. The step restates the columns itself, so it can be formalized as written.

**F3 (nit):** the `sine`/`absoluteSine` bridge, as in GE-S4-max.

## GE-S4-first: FAIL

The statement `i(C_g(ν), C_g(ν)) ≤ J` matches paper 354-357.

- Step 3 is correct. The frozen `shortIdentity`, `crossingFatou` and `angularDifferentiation` have syntactically identical `dot`, `sine`, `Short`, `Transport`, `kernel` and `total` lets and the same disk-model hypotheses as the target. `IsFiniteMeasure ν.toMeasure` is automatic. The `Tendsto` composes with `ofReal`, and the cancellation of `ofReal (s²) ∉ {0, ⊤}` is valid.
- Step 1 (`Short s` from `injectivityRadius_pos` and normal-ball injectivity) is correct. It implicitly uses `injectivityRadius ≤ injectivityRadiusAt x`, which holds by definition as an infimum.

**R1 (blocking): Step 2(d), the existence of the continuous curve `v : ℝ → S` required by `Transport`, is not a formalizable step.** `Transport` requires `∀ t : ℝ, p (v t) = p (Φ t z) ∧ dot (v t) (Φ t z) = dot w z` for all real `t`, not only `t ∈ [0, L]`. The node defines `v` on `[0, L]` using the local 90° rotation `J i`. Outside `[0, L]` it lists alternatives without choosing one: "using `TauCeti.Manifold.IsNormalDomain` or continuous global extension …, e.g. by pulling back the oriented rank-1 orthogonal complement bundle … or simply using the Levi-Civita parallel transport ODE". None is carried out or tied to a declaration.
- `IsNormalDomain` does not produce such a field.
- `M` is not assumed orientable, so there is no global `J`.
- The pinned TauCeti has no general parallel transport along curves; only `radialParallel*` inside normal domains exists.

The needed fact is a continuous unit normal field `N : ℝ → S` along `t ↦ Φ t z` with `N 0 = J i z`. It is true, but it is the actual content of this step and is left unproved. A worker cannot formalize (d) without designing the argument.
*Required fix:* commit to one construction and cite its tools. Two options:
- (a) The unit normals `{(u, n) : n ⊥ u}` form a 2-sheeted covering of `S`. Lift the path `t ↦ Φ t z` using Mathlib's covering-map path lifting (`IsCoveringMap.exists_path_lifts`/`liftPath`, after proving the covering property from the local frames).
- (b) Cover `[-n, n]` by finitely many frame neighbourhoods and glue `±J i` with signs fixed by connectedness, then let `n → ∞` by consistency.

Then define `v t := c • Φ t z + s • N t` on all of `ℝ`. Connectedness gives `N = J i ∘ Φ · z` on `[0, L]`, so `v L = T_W (x, w)`. Step 2 should also state that `v` is defined by this single formula, not "by the same formula on `[0, L]`" plus a separate extension.

**R2 (blocking with R1, small): Step 2 uses `d (p w) x = dist (p w) x` without justification or reference.** Three claims depend on it: openness of `W` and measurability of `T`, `0 < d` whenever `p w ≠ x`, and `‖riemannianLog …‖ = d`. The proof is in GE-S4-frame Step 1, which is not a proof input here and is not cited. Fix: cite it, or better, use the shared `d = dist` lemma recommended under F1.

**Other checks in Step 2.**
- The ball–frame bookkeeping is sound: a common frame on each ball of radius `r_cov`, relative orientation constant on connected balls, and `(dot w (J z)) • J (Φ L z)` unchanged under `J ↦ -J`.
- So is the continuity of `T_W` on `W`, from smoothness of the local inverse of `(proj, exp)` and joint continuity of `Φ`.
- Item (a) `d (p w) (p (Φ t z)) ≤ t` follows directly from the definition of `d` as an infimum.
- Connectedness of `Metric.ball` (a length space) is used but not stated. Nit.

## Not checked

- No Lean was compiled; the Task said none was needed, and no proof experiments were run.
- I did not re-verify the full proofs of the input nodes (GE-S4-jac, GE-S4-short, GE-S4-diff, GE-S4-frame), only their frozen statements and the steps cited.
- I did not check that each Mathlib lemma name cited as a tactic-level tool (`hasSum_integral_of_dominated_convergence`, `lintegral_liminf_le`, `StronglyMeasurable.integral_kernel_prod_right`) has exactly that name at the pinned Mathlib. The names I suggest were checked by grep: `condKernel_compProd` (Unique.lean:127), `IsCoveringMap.exists_path_lifts` (Topology/Homotopy/Lifting.lean:220), `ENNReal.liminf_const_mul_of_ne_top` (Order/Filter/ENNReal.lean:192). The node's own name ENNReal.liminf_const_mul (Fatou Step 4; written here without backticks so that check-names does not count it) does not exist under that exact name, but its listed alternative, the `OrderIso.mulLeft₀` route, works. The TauCeti and project declarations listed above were checked by grep.
