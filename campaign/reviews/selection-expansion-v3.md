# selection-expansion-v3: independent expansion review of six GE-S5 nodes

- Reviewer: Dispatch `ctx_808f85e254ba` (Task `task_26641fbd52d9`), agent claude / model claude-opus-5-5 / effort medium, role reviewer, stage expansion. I authored nothing in the selection package and made no proof contribution.
- Scope: `expansion`. I checked whether each expanded proof is correct and whether a worker could formalize every step without reading the paper.
- Candidate commit: `ecfa6eea6bbb1797fa4cb8c1fdd5fbfc7438ea81`. The main checkout HEAD during the review was `852567141976eee1eacb3964bf3145ca760c5b2f`. The six node files at HEAD are byte-identical to the candidate blobs.
- Node sha256 values. Each one was computed with `git show ecfa6eea6bbb:blueprint/nodes/<ID>.md | shasum -a 256` and also with `shasum -a 256` on the working file. Both commands gave the same value, and it matches the value in the brief.
  - GE-S5-continue `7ba011b28cd4dadfec6e95059c7f84e9d8ab40a975fff4a6fd769de24850deaf`
  - GE-S5-log `55985b99b24e71b909e22eb1644dd8fcd490d02870956e460d13f81dbe30679c`
  - GE-S5-variation `f41b789d4d8c9c2ef3bd0306a07b7eb6520cc69befbb655681125a8e2cfc7b87`
  - GE-S5-limit `dcbcc912ca41c0b782ab15da6ebd81e0771d827964e1081b9ea5324723401b6d`
  - GE-S5-current `57a01c18dc470e2e52414370ae918b776368f7da50a1453d05554dd0920ce0ce`
  - GE-S5-penalty `d7b7c71f76bf497baf948f2f6931bda88724d9849749b7062b017c55aed417b7`

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S5-continue | **FAIL** (C1, C2) |
| GE-S5-log | PASS (nit N1) |
| GE-S5-variation | PASS (nit N2) |
| GE-S5-limit | **FAIL** (L1, L2) |
| GE-S5-current | **FAIL** (K1; nit N3) |
| GE-S5-penalty | PASS |

## Mechanical receipts

- `python3 .../check_blueprint.py --root ../blueprint --proof-layout GE-S5-continue GE-S5-log GE-S5-variation GE-S5-limit GE-S5-current GE-S5-penalty`, run from `formalization_Yangyang/`, printed `ok <ID>: Proof layout as the sketch gate requires` for all six nodes and exited 0. The layout gate is therefore not a finding.
- `check_blueprint.py --root ../blueprint --check-names` on the six node files exited 1. The Lean probe did not run (`NOTE no build output, so the Lean probe does not import ...`), so names were resolved only against sources. The checker reported these unresolved names:
  - continue: `TauCeti.MetricCInfty`. This is a scope namespace used in `open scoped TauCeti.MetricCInfty` in the frozen file, so it is not a real defect.
  - log: `MarkedOrbit.period_pos` (N1).
  - variation: `nhdsWithin_Iio_sup_nhdsWithin_Ioi` (N2).
  - current: `Measure.smul_prod` (N3).
  - limit and penalty: OK.
- I read the inputs' Lean statements and definition bodies directly from `formalization_Yangyang/GrassmannianYangyang/Frozen/**` and the `formalization/GrassmannianEquidistribution` definitions they wrap. I also ran `--review` for GE-L5.2, GE-D2-return, GE-D2-radial and GE-D5-class.

## GE-S5-continue: FAIL

Source `paper/sections/05-selection.tex:97-104`. Frozen statement `orbitContinuation`. The four-step route is sound in outline: a section return equation, a parameter-continuous IFT, monodromy persistence, and the smooth IFT along finite-dimensional families. The following checks passed:
- Step 3 matches the frozen API. `represents` is `HasMonodromy UniversalCover.proj δ (fun t ↦ g.traversal γ t.val)`. `traversal γ s = g.base (g.flow (s*γ.period) γ.point)`. `HasMonodromy.eventually_of_continuous` (`formalization/GrassmannianEquidistribution/Topology/Covering/Loop.lean:68`) has exactly the shape used: an `f : unitInterval → A → Y` that is jointly continuous and closes at `b`. `radial_base` gives `base_k = base_g ∘ radial(k,g)`.
- The initial match `(e ▸ b k) = a` follows from `radial_self`.
- GE-L5.2 (`uniqueNondegenerate`) indeed gives `NondegenerateReturn γ.point γ.period` for every marked orbit, with no χ<0 hypothesis.

Findings:

- **C1 (Step 1, frozen definition not followed).** Step 1 claims that `g.NondegenerateReturn a.point a.period` "ensures det(DP_g(0) − I) ≠ 0" for the step's own flow box Φ and its "linearized return map" DP_g(0). The Lean body does not say this directly. `NondegenerateReturn p T := ¬ g.HasMultiplier p T 1`, and `HasMultiplier p T z := ∃ e : FlowCoordinates g.flow p (ℝ×ℝ), g.ReturnChart T e ∧ Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z` (`formalization/.../Dynamics/Multipliers.lean:38-45`). `ReturnChart` requires `e.Regular (𝓘(ℝ,B)).tangent Subtype.val` and `DifferentiableAt ℝ (e.poincare T) 0`. To use nondegeneracy on Φ, the step must:
  - package Φ⁻¹ as a `FlowCoordinates g.flow a.point (ℝ × ℝ)` (an `OpenPartialHomeomorph` with `center` and the `time` straightening property);
  - prove `ReturnChart a.period` for it (regular slice/projection through the tangent-bundle embedding, and differentiability of `poincare`);
  - define DP_g(0) := `fderiv ℝ (e.poincare a.period) 0`;
  - use `Multiplier A 1 ↔ det(A − I) = 0` (complexified eigenvalue).

  The Step 2 transverse block D_u[u-component of F](g,T₀,0) is then `fderiv (e.poincare T₀) 0 − I`, because `poincare T y = project (φ T (slice y))`. None of this is stated. A worker would have to rediscover the `FlowCoordinates`/`ReturnChart` interface to make Step 1 and Step 2 meet the definition. The fix is local: state these items in Step 1. `hasMultiplier_iff` shows that any return chart works.
- **C2 (Step 2, unsupported analytic input).** Step 2 claims that, in the C^∞ metric topology, "(k,t,u) ↦ F(k,t,u) and its partial derivative D_{(t,u)}F are jointly continuous near (g,T₀,0)". The uniform-contraction IFT on a fixed ball depends on this. Continuity of the flow itself in the metric is available: `continuous_radialFlow`, `continuous_geodesic_from_reference` and `continuous_spray_from_reference` exist in `formalization/.../Section02/Lemma_2_1/RadialFlow.lean` and in `formalization_Yangyang/GrassmannianYangyang/Library/Measures/RadialFlow.lean`. Continuity in k of the *spatial derivative* of the flow (the linearized/variational flow) is not supplied by any input, library lemma or argument in the node. The adaptation pointers (`SectionFamily.periodic_continuation`, `isOpen_of_smooth_families`) belong to a different route, through smooth one-parameter families, which the steps never use. The step must do one of two things:
  - state and justify a lemma giving joint continuity of (k,t,v) ↦ Dφ^k_t(v) in `chartCkTopology k` for some k ≥ 2, through the variational equation;
  - or rewrite Step 2 along the existing smooth-family route and say how continuity in the C^∞ topology is recovered (for example sequential continuity through `smooth_metric_interpolation` / `isOpen_of_smooth_families`, together with a uniqueness radius that does not depend on k).

  As written, a worker cannot formalize Step 2 without inventing this infrastructure. Step 3's joint continuity of the base traversal on [0,1]×U₀ is covered by `continuous_geodesic_from_reference`, which should be cited there.

Open issues is "No extension ... needed". If C2 is resolved by a route the paper does not spell out (the paper only asserts continuity), record it there as `filled`.

## GE-S5-log: PASS

Source `paper/sections/05-selection.tex:143-154`, `eq:log-comparison`. Frozen statement `conformalLogComparison`. I checked each step against the frozen inputs:
- Step 1. `classMinimizer` (GE-S5-exist) gives `g_a.represents δ γ_a` with no conjugate-point hypothesis. By the body of `closedCurveCurrent`, `.2 γ α := ∃ δ', Represents g δ' γ ∧ classCurrent δ' α`, and `.1 = classCurrent` does not depend on the metric. The hypothesis at `g` therefore transfers to `.2 γ_a α` at `g_a` through `Or.inl`, exactly as claimed. `crofton` (GE-S4-crofton), applied with `g := g_a`, `h := hAux` and `NoConjugatePoints g_a` from `interior_subset`, gives `currentLength = γ_a.period`.
- Step 2. `conformalFamily g f s = g.conformal (∑ s i • f i)`. `conformal u` rescales by `exp(2u)`, and `conformal_add` gives `g_t = g_a.conformal u`. `conformal_traversal_length` (`formalization/.../Lemma_5_2/Length.lean:73`) has exactly the stated form `ofReal (γ.period * ∫₀¹ exp (u (traversal γ t)))`. Boundedness for `le_ciSup` comes from compactness, and the right-hand side `⨆ x, |∑ (t i − a i) * f i x|` matches K.
- Step 3. `minimizingPeriod` (GE-L5.1) needs `NoConjugatePoints g_t`, `g_t.represents δ γ_t` and a piecewise-C¹ competitor with monodromy δ. All three are supplied with the same δ on both sides. The logarithm and `abs_le` algebra is correct, with constant one.

Nit N1: `MarkedOrbit.period_pos` does not resolve as a full name. Dot-notation `γ.period_pos` works because `MarkedOrbit` unfolds to `Flow.PeriodicTrajectory`. Write it as `γ.period_pos`. This does not affect correctness.

## GE-S5-variation: PASS

Source `paper/sections/05-selection.tex:105-116`, `eq:length-variation`. Frozen statement `conformalLengthVariation`.
- Step 1 instantiates `orbitContinuation` at `g_t`. Its continuous radial transport is `radial k g_t`, which is what Step 3 uses.
- `g_s = g_t.conformal(s•f_i)` follows from `conformal_add` and `Function.update`.
- The hypotheses on `L` (an eventual equality for every `Cs`, and eventual existence of `Cs`) are used correctly.
- Step 2 uses `classMinimizer` for the orientation ε ∈ {δ, δ⁻¹} of the tested curve, with `Represents` through `Or.inl`/`Or.inr` and `crofton` for the period. This is consistent with the frozen bodies, since `classCurrent` is symmetric under δ ↔ δ⁻¹ (`b^m = δ ∨ b^m = δ⁻¹`).
- Step 3's two-sided envelope gives lower(s) ≤ (L(s)−L(0))/s ≤ upper(s) for s>0, with the reversed inequalities for s<0. The Taylor bounds and the squeeze argument are correct. The joint continuity of (s,u) ↦ g_s.traversal γ_s(u) is exactly `continuous_geodesic_from_reference` with reference metric `g_t`. That name resolves (`formalization_Yangyang/GrassmannianYangyang/Library/Measures/RadialFlow.lean:75`); the node cites it by module path.
- Step 4 changes variables to the unnormalized period integral, which matches the frozen conclusion.

This node inherits C1/C2 only through its use of the frozen `orbitContinuation` *statement*. That use is legitimate, so it is not a finding against this node.

Nit N2: `nhdsWithin_Iio_sup_nhdsWithin_Ioi` is not a Mathlib name. The current lemma is `nhdsLT_sup_nhdsGT` (`Mathlib/Topology/Order/LeftRight.lean:123`).

## GE-S5-limit: FAIL

Source `paper/sections/05-selection.tex:195-200`. Frozen statement `diagonalMeasureLimit`. The following checks passed:
- Steps 1, 2 and 4 are correct against the frozen inputs. `lemma21WeakLimitsClosedGraph r` part 1 has exactly the conjugated-flow, reversal and base clauses used.
- Step 4's sub-subsequence argument is sound.
- L4.1's first clause (`endpointCurrentContinuity`) has the form used, but it *assumes* `(endpointCurrent g p hp).2.2 ν β`.

Findings:

- **L1 (Step 3, existence of the endpoint current of ν_* is uncited).** Step 3 says "there is a measure β satisfying `(endpointCurrent g p hp).2.2 ν_* β` (via the transverse disintegration of invariant finite measures ...)". No input supports this. The body of `endpointCurrent` requires an explicit transverse measure τ on `C(ℝ, disk)`, a measurable `ends` map and the lifted-measure identity, so existence is a real theorem. It is the first clause of GE-S4-radon (`endpointCurrentRadon`), which is not among the node's proof inputs. That theorem also needs `deck`/`boundary`/π₁-`action` data satisfying the deck relations for the *given* `e`. The frozen `diagonalMeasureLimit` provides only a generic `Γ` and `action : Γ →* (E ≃ₜ E)`, without these relations. The step must:
  - add GE-S4-radon (or another existence source) to the proof inputs;
  - supply the reduction that produces deck/boundary/action data for the given `e`, `p` (the boundary extension of the deck group), or else cite an existence statement that does not need them.
- **L2 (Step 3, "T2Space" claim is false for the frozen topology).** Step 3 concludes β = C from "the vague topology on Radon measures ... is Hausdorff (`T2Space`)". The topology `(geodesicCurrents action).2` is `TopologicalSpace.induced (fun μ f ↦ ∫ x, f x ∂μ)` on *all* of `Measure E`, and that is not T2. For example, `∞ • δ_x` and `0` have the same Bochner integrals. Uniqueness of the limit holds only after showing that β and C are Radon (`Measure.Regular`, finite on compacts), so that integrals of compactly supported functions determine them. The Radon property of both β and the Liouville endpoint current C is the second clause of GE-S4-radon, with the same deck-data caveat as L1. The step must state this reduction and the measure-determination lemma it uses.

## GE-S5-current: FAIL

Source `paper/sections/05-selection.tex:127-141`, `eq:approx-current` and `eq:length-limit`. Frozen statement `fixedCurveCurrentSequence`. The following checks passed:
- Step 2's homogeneity matches the `currentIntersection` body `(α.val.prod β.val) D.val`, with `currentLength = π/2 · toReal`. `ENNReal.toReal_mul` needs no finiteness, so the `≠ ⊤` remark is unnecessary but harmless.
- Step 3's limit argument is correct, given a pairing that is continuous in its first argument on `(geodesicCurrents action).1`.

Findings:

- **K1 (Steps 1 and 3 cite specified statements that cover only a neighbouring case).** The only density and continuity inputs cited are GE-S4-density and GE-S4-pair. Both are statement-specified, with no frozen Lean. Their Statements as written cover the *nonorientable descent*:
  - GE-S4-density: "For each current α on nonorientable M, the projected individual curves satisfy (w_n/2)c_n→α".
  - GE-S4-pair: "i_up(Jα,Jβ)=2i_down(α,β), so joint continuity ... descend".

  Step 1 asserts that GE-S4-density handles "both orientable surfaces via Bonahon's density theorem and nonorientable surfaces". The orientable case comes from GE-S4-Bonahon, which is stated for transverse measures on P(S) and needs the transfer to `geodesicCurrents action` on E with the induced vague topology. That stub is not a proof input of this node, and no step supplies the transfer. The same gap applies to Step 3: joint continuity of the real pairing `((currentIntersection action).2 D α β).toReal` in the orientable case. The fix is one of:
  - have the currents package widen the GE-S4-density / GE-S4-pair statements to both orientations, in the exact Lean shapes this node relies on (`δ n ≠ 1 ∧ (closedCurveCurrent g o boundary).1 (δ n) (c n).val`, `Tendsto (ENNReal.ofReal (w n) • (c n).val) → Cg.val` in `(geodesicCurrents action).2`, and continuity of the real pairing on `(geodesicCurrents action).1`), before they are frozen;
  - or add GE-S4-Bonahon to the proof inputs together with the transfer argument.

  Because those inputs are not frozen, this node's Lean-level claims about them cannot yet be checked against a frozen statement. Re-check them when GE-S4-density and GE-S4-pair freeze.

Nit N3: `Measure.smul_prod` is not a Mathlib name. Use `Measure.prod_smul_left` (`Mathlib/MeasureTheory/Measure/Prod.lean:879`).

## GE-S5-penalty: PASS

Source `paper/sections/05-selection.tex:158-170`, `eq:penalty` and the unlabelled Q display. Frozen statement `penaltyMaximizers`.
- Step 1 builds `L` independently of the choice of `Ct` through `tendsto_nhds_unique`. It then applies `uniformLengthConvergence`, which is now statement-frozen with the identical R / `hR` / `hBall` / `F` / `L` hypotheses and the conclusion `ContinuousOn (F n) K ∧ TendstoUniformlyOn F L atTop K`.
- Step 3 uses the conformal clause of `currentLengthBound` with `h := g_t = g.conformal (∑ t i • f i)`. That clause needs `NoConjugatePoints g` and `NoConjugatePoints h`, both supplied, and `h = g.conformal f` holds by definition. Step 3 uses the area clause of `crofton` at `g` for Q(0) = 0.
- Step 4's ε-argument is correct, including the strict inequalities and the specialization ε = R.

## Not checked

- I did not compile anything or run `--lean` fingerprints, and I made no proof experiments.
- The Lean name probe did not run (no build output), so name resolution comes from sources only.
- I did not check the internal proofs of the inputs. Specified inputs (GE-P4.3, GE-S4-density, GE-S4-pair) were judged against their Statement text only.
- I did not check whether the `TauCeti.MetricCInfty` topology on `SmoothMetric` coincides with `chartCkTopology ⊤`, as used by the existing continuity lemmas. Any fix of C2 that reuses those lemmas must check this.
- I did not check the overleaf/ source lines cited in the front matter; I checked `paper/sections/05-selection.tex` only.
