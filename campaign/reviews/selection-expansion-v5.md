# selection-expansion-v5: expansion re-review of GE-S5-continue, GE-S5-diagonal, GE-S5-limit, GE-S5-current

## Provenance

- Reviewer: Dispatch `ctx_7bce2a557c92` (Task `task_c7600de0d039`), Orca session `778ff561-6eb9-477a-836d-3ff0dde50fa6`. Agent claude, model claude-opus-5-5, effort medium. Role reviewer, stage expansion. `$ORCA_TERMINAL_HANDLE` is not a `term_…` handle in this session, so the Dispatch id is the identity in the Review log lines.
- Independence: I authored nothing in the selection package. I made no proof contribution, wrote no Lean and compiled nothing.
- Reviewed commit: `391998afb707141662a82aface21c29b60cfa156`. Main checkout HEAD: `3eafd0255a0e72e40da777ad8a386099d231a130`. `git diff 391998afb -- <the four node files>` is empty, so the working files equal the candidate blobs.
- Node hashes. Each value comes from `git show 391998afb:blueprint/nodes/<ID>.md | shasum -a 256`, and each matches the brief.
  - GE-S5-continue `58efb4e382b5aef44c1e63aa974bbdd1d88a0b311eeabfd9531acc5941520ea8`
  - GE-S5-diagonal `21ee294796f94a434f6984876bb5c57b74170a56f82e82a39819b6e8e4710acb`
  - GE-S5-limit `4e464902a256bdcc9f305e4d296a1eaa91cb5a9a21e19433d9b816ebdee8933b`
  - GE-S5-current `e2cc3aa615341c284a6da84f78f1ef79520aa06d2c41d9062cf181a2ece10906`
- Prior findings compared against: `campaign/reviews/selection-expansion-v3.md` (C1, C2, L1, L2, K1, N3) and `campaign/reviews/selection-expansion-v4.md` (D1–D6).

## Mechanical receipts

- From the project root, `check_blueprint.py --proof-layout GE-S5-continue GE-S5-diagonal GE-S5-limit GE-S5-current` printed `ok <ID>: Proof layout as the sketch gate requires` for all four nodes and exited 0. The layout is therefore not a finding.
- From `formalization_Yangyang/`, `check_blueprint.py --root ../blueprint --check-names` on the four node files printed `OK check-names: 4 file(s), 85 distinct name(s), 85 found in sources, 0 by Lean probe, 0 unresolved`.
- From `formalization_Yangyang/`, `check_blueprint.py --root ../blueprint --review` printed the statement (`[statement checked]`) for each of these nodes, and I read those printed statements: GE-S5-continue, GE-S5-diagonal, GE-S5-limit, GE-S5-current, GE-S4-radon, GE-S2-liouville, GE-L4.1, GE-S4-diskBoundary, GE-S4-domain, GE-S6-empty, GE-P4.3, GE-S4-density, GE-S4-pair, GE-S4-orbit and GE-S4-crofton. Run from the project root without `--root`, `--review` cannot find the modules. That is a matter of where the command is run, not a finding.
- I also read these Lean bodies and lemma statements directly:
  - `Dynamics/Multipliers.lean`: `ReturnChart`, `HasMultiplier`, `NondegenerateReturn`, `hasMultiplier_iff`.
  - `LinearAlgebra/Planar/Multipliers.lean`: `real_iff`, `multiplier_ofReal`.
  - `FlowCoordinates`, `FlowCoordinates.Regular` and `poincare`.
  - TauCeti `Riemannian/Topology.lean`: `continuousAt_iteratedFDeriv_chartMetric` at line 167, `chartCInftyTopology_le_chartC2Topology` at line 322, and the definition of `chartCInftyTopology` as `chartCkTopology ⊤`, which the scoped C^∞ metric notation of TauCeti selects (a scope, not a declaration).
  - `Geodesic/MetricDependence.lean`: `continuousAt_christoffel_chartMetric`, `continuous_metricSprayFlow` and `metricSprayFlow`.
  - `VectorField/Parameters.lean:122`: `continuous_flow_parameters`.
  - `Pullback/Parameter.lean:47`: `continuous_metric_family`.
  - `Library/Measures/RadialFlow.lean:75`: `continuous_geodesic_from_reference`.
  - `Geometry/Conformal.lean:53`: `continuous_conformal`.
  - `Geometry/Topology.lean:32`: `smoothMetric_completelyMetrizable`.
  - `Geometry/SmoothMetric.lean:53`: `base_reverse`.
  - `Paper/Admissible.lean`: `IsAdmissible`.
  - Frozen `UnnormalizedLiouville`, `GeodesicCurrent` and `ClosedCurveCurrent`.
  - Mathlib `Measure.ext_of_integral_eq_on_compactlySupported` (RieszMarkovKakutani/Real.lean:410) and `Measure.prod_smul_left` (Measure/Prod.lean:879).
  - TauCeti `Flow.PeriodicTrajectory`.

- From `formalization_Yangyang/`, `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/selection-expansion-v5.md` printed `OK check-names: 1 file(s), 63 distinct name(s), 63 found in sources, 0 by Lean probe, 0 unresolved` for this report.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S5-continue | **PASS** (C1 and C2 resolved; nits N1, N2) |
| GE-S5-diagonal | **PASS** (D1–D6 resolved) |
| GE-S5-limit | **PASS** (L1 and L2 resolved; nit N3; one re-check note) |
| GE-S5-current | **FAIL** (K1 resolved in structure; new finding K2 is blocking; K3 should be fixed; N3 of v3 resolved; nit N4) |

## GE-S5-continue: PASS

**C1 is resolved.** Step 1 now builds `e : FlowCoordinates g.flow a.point (ℝ × ℝ)` from a smooth flow box Φ. It checks both conjuncts of `ReturnChart`:
- `Regular` needs `MDifferentiableAt` of `val ∘ slice`, plus an `F : TM → ℝ×ℝ` that is differentiable at `p` with `project =ᶠ F ∘ val`. Both are supplied by "restriction of a smooth chart around z₀ ∈ TM".
- `DifferentiableAt (e.poincare T) 0` holds because `poincare T y = project (φ T (slice y))`.

`hasMultiplier_iff` (the hypothesis `g.flow T p = p` is supplied by the closing property) turns `¬HasMultiplier p T 1` into `¬Multiplier (fderiv (e.poincare T) 0) 1`. Then `multiplier_ofReal` and `real_iff` give `¬HasEigenvalue 1`. On ℝ×ℝ this makes `DP − I` injective, hence a `ContinuousLinearEquiv`. Step 2 identifies the transverse block `D_u F₂ = fderiv (e.poincare T₀) 0 − id` directly from the `poincare` body, and gets `∂_t F₁ = 1` from `e.time`. This is correct.

**C2 is resolved.** Step 2 now supplies the missing metric-continuity of the linearized flow:
- Item 1: `continuousAt_christoffel_chartMetric` already gives continuity of Γ from the 1-jet. One more derivative needs the 2-jet, which `continuousAt_iteratedFDeriv_chartMetric` gives at `m ≤ 2` in `chartCkTopology 2`.
- Item 2: the derivative flow is the flow of the tangent-lifted spray on T(TM). That flow is a complete global smooth flow. So `continuous_flow_parameters` (which needs a jointly continuous family of vector fields, integral curves, and smoothness for each parameter) applies verbatim on the manifold T(TM). The Grönwall/chart route named alongside it also works.
- `chartCInftyTopology ≤ chartC2Topology` correctly transfers continuity to the finer C^∞ topology. That topology is the one `SmoothMetric` carries under that scoped notation, which settles the v3 "not checked" item.
- The uniform-contraction IFT is correct. The Newton map has Lipschitz constant ½ on a closed ball, `‖A₀⁻¹F(k,T₀,0)‖ ≤ ρ/2` makes the ball invariant, and the continuity estimate is the standard one.
- Step 3 now cites `continuous_geodesic_from_reference`. The Open issues entries are `[filled]`.

The construction matches the frozen statement: open `U ⊆ O`, `Represents`, the initial match through `radial_self`, the exact hit equation, continuity of the period and of `radial k g (b k).point`, and C^∞ along smooth families.

Nits (not blocking):
- **N1.** Step 1 writes `a.closes`. The `Flow.PeriodicTrajectory` field is `apply_period`.
- **N2.** Step 2 builds `b k : MarkedOrbit k` without mentioning the structure field `exists_apply_ne`. The proof is immediate: unit-speed geodesics are not constant, so `k.flow t z ≠ z` for small `t ≠ 0`. It should still be stated. `period_pos` is covered by `T(k) ≥ T₀ − ρ > 0`.

## GE-S5-diagonal: PASS

- **D1 is resolved.** `SmoothMetric.continuous_conformal` takes `f : P → Tests` with `(p,x) ↦ f p x` C^∞ and concludes `Continuous (t ↦ g.conformal (f t))`. Step 2.1 supplies exactly this for `u(t) = Σ t_j φ_j`. `conformal_zero` gives `g` at `t = 0`.
- **D2 is resolved.**
  - `liouvilleMemAdmissible g_t : liouville g_t ∈ admissible g_t`. `admissible` is `admissibleProbabilities g.flow g.reverse g.base …`, so `IsAdmissible` supplies `flowInvariant` and `reversalInvariant`.
  - `unnormalizedLiouville g := (area g).mass • (liouville g).toFiniteMeasure`, so `Measure.map_smul` transfers the invariance. This is the same computation as `Provider/Paper/Proposition53.lean` `unnormalizedLiouville_invariance`.
  - `endpointCurrentRadon` is frozen. Its hypothesis list (`g h`, `NoConjugatePoints g`, `o e p hp hpe hdist deck boundary action` and the three deck relations) is identical to the data in the `diagonalSelection` signature. Its second clause gives existence and membership in `(geodesicCurrents action).1`, as used.
- **D3 is resolved.** `proof_inputs` = [GE-S5-moments, GE-S5-penalty, GE-S5-exist, GE-S4-orbit, GE-S4-crofton, GE-S4-radon, GE-S2-liouville], which is exactly the set of cited nodes. GE-S5-current is no longer declared.
- **D4 is resolved.** `smoothMetric_completelyMetrizable` rewrites `chartCInftyTopology` to `frameTopology` and concludes `IsCompletelyMetrizableSpace (SmoothMetric B M)`. The `change` in its proof shows this is the topology `SmoothMetric` carries. Complete metrizability implies first countability.
- **D5 is resolved.** `base_reverse : g.base (g.reverse z) = g.base z := rfl`, and `period_mul_integral_projection` is now fully qualified.
- **D6 is resolved.** Open issues has one `[rewritten]` entry (the U_m basis) and two `[filled]` entries (conformal continuity; Liouville-current existence and metric-independent `F`).

Steps 3 and 4 have not changed in substance since v4, which passed them.

## GE-S5-limit: PASS

- **L1 is resolved.** The frozen `diagonalMeasureLimit` has a generic `Γ` and `action : Γ →* (E ≃ₜ E)`, with no deck data. Step 3.1 reconstructs that data:
  - `GE-S6-empty` (`0 ≤ χ → interior = ∅`) gives χ<0 by contraposition from `hg`.
  - Deck transformations are isometries of `hAux.universalCover o`, which the frozen file's `RiemannianBundle` instance on `UniversalCover o` uses. Through `hdist`, this gives a hom `π₁ →* Perm disk` that preserves the Poincaré distance `d`. That is the exact hypothesis of the second clause of `poincareDiskBoundary`, which returns `deck` and `boundary` with the extension and restriction identities in the same form as `endpointCurrentRadon` needs.
  - `action₀` is induced from `boundary`. The construction is implemented as `inducedEndpointAction` (Proposition53 provider).
  - `intersectionFundamentalDomain` supplies `D`.
  - `endpointCurrentRadon` (frozen; its second clause is used for ν_* and for `unnormalizedLiouville g`, with invariance read off `hC`) then gives β, and `β, C ∈ (geodesicCurrents action₀).1`, which includes `Regular`.
- **L2 is resolved.** Frozen `geodesicCurrents action` has `.2 = induced (μ ↦ (f ↦ ∫ f dμ))`, which does not depend on `action`. So L4.1's limit β and the hypothesis limit C live in the same topology as the frozen `diagonalMeasureLimit` hypothesis. Convergence in an induced Pi topology gives convergence of each coordinate in ℝ, and `tendsto_nhds_unique` then equates the integrals. `Measure.ext_of_integral_eq_on_compactlySupported` needs `[μ.Regular] [ν.Regular]` and equality over `C_c(X, ℝ)`. The node's argument that E is locally compact T2 is correct: E is a compact set minus the closed image of the diagonal.
- GE-L4.1 (`endpointCurrentContinuity`, first clause) is applied with `gSeq = h ∘ n_j` and `μ j = ν_{n_j}`. The invariance hypotheses come from the `endpointCurrent` body, and the radial-transport limit comes from Step 2(1). This matches the frozen statement, which has the same generic `Γ`/`action`.
- The GE-P4.3 rigidity clause has hypotheses: ν reversal- and flow-invariant, `ν.map pBase = area g`, `α ∈ (geodesicCurrents action).1` with `endpointCurrent … ν α` and `liouvilleCurrent g … α`. Its conclusion is `ν = unnormalizedLiouville g`. Step 3.4 supplies each hypothesis. `proof_inputs` lists every cited node.

Nit and note:
- **N3 (nit).** The claim that deck transformations are isometries of `hAux.universalCover o` for `riemannianEDist` is stated without a citation. The existing library fact is the `deckIsometry` lemma used at `Provider/Paper/AuxiliaryHyperbolicModel.lean:264` (`(hp.deckIsometry hlocal a).riemannianEDist_eq`). Cite it.
- **Re-check note.** GE-P4.3 is `statement-specified`. I checked its current `--review` print, which may change before it freezes. GE-S4-diskBoundary still needs its statement review recorded, as the node's own `[note]` says. If either statement changes, re-check Step 3.

## GE-S5-current: FAIL

**K1, structure.** The split on `ConnectedSpace (OrientationCover 𝓘(ℝ,B) M)` is explicit now. The nonorientable branch uses the frozen statements:
- `orientationCoverCurveDensity` carries the instance `[ConnectedSpace Cover]` and the coset hypothesis on `b`. Both are supplied.
- `orientationCoverIntersection` gives `pairing α β ≠ ⊤` and joint `Continuous` on `Downstairs × Downstairs`.

`Dhat := D ∪ (action b × action b) '' D` is a valid upstairs domain. `range j` has index 2 and is therefore normal, so for `a = b·j(γ) ∉ range j` the element `b·a` lies in `range j`. GE-S4-domain gives `≠ ⊤` for every pair of currents under the frozen deck hypotheses of `fixedCurveCurrentSequence`. Step 2 is correct with `Measure.prod_smul_left`, which resolves v3 N3.

- **K2 (blocking): `c n ∈ (geodesicCurrents action).1` is not justified in the nonorientable branch.** The frozen `orientationCoverCurveDensity` returns `down : ℕ → Measure E` with `closedCurveCurrent h o boundary .1 (j (γ n)) (down n)`. It does not say that `down n` is a geodesic current. The step must therefore prove `(down n).Regular` and Γ-invariance.
  - Invariance is argued correctly: `hact` gives `action a ∘ translate = translate ∘ (a · _)`.
  - Regularity is justified only by "proper discontinuity of the deck action makes `range translate` discrete in E (hence `down n` finite on compacts …)". Discreteness does not imply finiteness on compact sets; that needs a closed discrete, locally finite orbit. The step also uses proper discontinuity of the boundary-pair action on E, which no input supplies (the inputs give properness on the disk, through the covering). As written, a worker cannot formalize this, and the implication stated is false in general.
  - Fix: use the route already used in GE-S5-diagonal Step 4.1 and GE-S5-limit. `closedCurveCurrent.1` does not depend on the metric, so:
    1. `classMinimizer g (j (γ n))` gives γ' with `Represents g _ γ'`, hence `(closedCurveCurrent g o boundary).2 γ' (down n)`.
    2. `orbitalCurrent` at `g` (with `NoConjugatePoints g` from `interior_subset`) gives `endpointCurrent g … (T • symmetrizedOrbit …) (down n)`. The reversal and flow invariance of that measure can be read off the `endpointCurrent` body.
    3. The second clause of `endpointCurrentRadon g hAux …` gives `down n ∈ (geodesicCurrents action).1`.

    Add GE-S5-exist, GE-S4-orbit and GE-S4-radon to `proof_inputs`. Alternatively, prove local finiteness explicitly, for example from the first clause of GE-S4-radon together with properness of the deck action on the disk.
- **K3 (should fix before the sketch; not counted toward FAIL): the orientable branch has no formalizable target.** Steps 1 and 3 send the orientable case to GE-S4-Bonahon through a one-sentence "transfer via lifted transverse boxes and finite partitions of unity". GE-S4-Bonahon is `statement-specified`, has no Lean target, and is stated for transverse measures on P(S). Its own Conventions say the project application ("Pass to invariant endpoint measures and extract a sequence in GE-S4-density. Compare … in GE-S4-pair") is internal to the currents package. GE-S4-density Steps 1–2 already carry out exactly this transfer and extraction for the oriented cover. GE-S5-current repeats it in less detail and would need it formalized a second time. Recommended fix: the currents package exposes the oriented-case statements, closed oriented M with a hyperbolic `hAux`, density and continuous finite pairing on `geodesicCurrents action`, in the Lean shapes this node uses. That could be a new frozen node that GE-S4-density's Steps 1–2 also consume, or a widening of GE-S4-density and GE-S4-pair to both orientations. GE-S5-current's orientable branch would then cite it. Under the current plan the node's own `[note]` applies: the orientable branch cannot be checked against Lean until the stub is registered.
- **N4 (nit).** The circumcenter argument for `j(γ n) ≠ 1` is valid but unnecessary. In `closedCurveCurrent`, `Primitive b0` includes `∀ b' n, b'^n = b0 → n = 1`. If `b0^m = 1` with `m > 0`, then `b0^(m+1) = b0`, which forces `m = 0`. So `δ ≠ 1` follows from the definition. Note also that the frozen density and pair statements fix `o := projection x`. Since `o` is a variable of `fixedCurveCurrentSequence`, choose `x` with `hx : projection x = o` and `subst`. That should be said in one line.

## What I did not check

- I compiled nothing, ran no `--lean` fingerprints and did no proof experiments. The Lean name probe did not run, so names were resolved in sources only.
- I did not check the exact signatures of the Mathlib lemmas cited only by name in GE-S5-continue Steps 2 and 4 (`ContractingWith.fixedPoint`, the finite-dimensional C^∞ implicit function theorem) or in GE-S5-limit Step 1 (compactness of mass-bounded finite measures on a compact metrizable space).
- I did not judge the internal proofs of any input, or the correctness of the input statements themselves. GE-P4.3 and GE-S4-Bonahon are not frozen (see above).
- I did not check the `overleaf/` source lines cited in the front matter, only `paper/sections/05-selection.tex` as quoted in the nodes and the prior reviews.
