# selection-expansion-v4: expansion review of GE-S5-moments, GE-S5-diagonal, GE-S5-uniform

## Provenance

- Reviewer: Dispatch `ctx_4a8fd70c09f9` (Task `task_91bce8c85497`), Orca session `f6c6206f-766d-40a4-a767-234ba77049a6`; agent claude / model claude-opus-5-5 / effort medium; role reviewer, stage expansion.
- Independence: I authored nothing in the selection package and made no proof contribution. No Lean was written or compiled.
- Reviewed commit: `53a8a0b8700add54e47cd4f146a86f88cdaced61` (main checkout HEAD at review time).
- Node hashes, from `git show 53a8a0b8700a:blueprint/nodes/<ID>.md | shasum -a 256`. The working-tree files hash to the same values.
  - GE-S5-moments `1727f88daef59a9df59437a5782d0eaf07775481bebb2f1e8d043fa3b08d08ca`
  - GE-S5-diagonal `f8bfcb7ed52a2c8e04a9453819d5ba8c3dd761f7e521cb3a2d7948fa5761dfb9`
  - GE-S5-uniform `4b9a081a58f0e8c6481fdccd85b16a0d139d90939b5781711057bffe2c346c24`
  All three match the brief.
- Source: `paper/sections/05-selection.tex`, lines 105-193.

## Mechanical check

`python3 .../check_blueprint.py --root ../blueprint --proof-layout GE-S5-moments GE-S5-diagonal GE-S5-uniform` (run from `formalization_Yangyang/`) printed:

```
ok GE-S5-moments: Proof layout as the sketch gate requires
ok GE-S5-diagonal: Proof layout as the sketch gate requires
ok GE-S5-uniform: Proof layout as the sketch gate requires
```

`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/selection-expansion-v4.md` printed `OK check-names: 1 file(s), 37 distinct name(s), 37 found in sources, 0 by Lean probe, 0 unresolved`.

`--review` exited 0 with `[statement checked]` for all three targets. I read the frozen statements from the source files `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/{SimultaneousMoments,DiagonalSelection,UniformLengthConvergence}.lean`. I also read the Lean bodies or statements of these inputs: `penaltyMaximizers`, `conformalLengthVariation`, `conformalLogComparison`, `fixedCurveCurrentSequence`, `orbitalCurrent`, `crofton`, `classMinimizer`, `endpointCurrentRadon`, `conformalFamily`, `closedCurveCurrent`, `Represents`, `liouvilleCurrent`, `endpointCurrent`, `symmetrizedOrbit` and `MarkedOrbit`.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S5-moments | **PASS** |
| GE-S5-diagonal | **FAIL** (findings D1, D2, D3, D6 must be fixed; D4 and D5 should be) |
| GE-S5-uniform | **PASS** (fix metadata finding U1 before the sketch) |

## GE-S5-moments: PASS

The proof matches the paper (eq:moments, 05-selection.tex:157-177). It also matches the frozen statement step by step.

- **Step 1.** `penaltyMaximizers` has exactly the hypotheses of `simultaneousMoments` up to `F` and its two `F`-hypotheses, and the same `K` and `Q` lets. Its second conjunct, applied to `t` with `∀ n, t n ∈ K ∧ IsMaxOn (Q n) K (t n)`, gives `Tendsto t atTop (𝓝 0)` and `∀ᶠ n, ‖t n‖ < R`. Correct.
- **Step 2.1.** `conformalLengthVariation` is stated at `t : Fin m → ℝ` with `ht : conformalFamily g f t ∈ interior …`; this is supplied by `hBall (t n)`. It requires `δ ≠ 1`, `(closedCurveCurrent g o boundary).1 δ α.val`, `γ : MarkedOrbit (conformalFamily g f t)` with `Represents`, and an `L` that eventually equals `currentLength` along `Function.update t i (t i + s)` for every Liouville current, together with eventual existence of such currents. Setting `L s := (w n)⁻¹ F n (u s)` satisfies the first condition on `|s| ≤ R − ‖t n‖`, because `u s ∈ K` there and `w n > 0`. The second condition comes from the existence hypothesis on `K`. The derivative `∫ u in 0..γ.period, f i (baseProjection … (geodesicFlow … u γ.point))` is exactly `I n i / w n`. Correct. A formalizer must identify `WithLp.ofLp (EuclideanSpace update)` with `Function.update (ofLp t) i …`; this is bookkeeping, not a gap.
- **Step 2.2.** The domination is uniform for `|s| ≤ 1` because `M` is compact, the `f_j` are continuous and `area g` is a `FiniteMeasure`. `hasDerivAt_integral_of_dominated_loc_of_deriv_le` applies. Correct.
- **Step 2.3.** `‖u‖² = Σ u_j²` in `EuclideanSpace`, with derivative `2 (t n) i`. Correct.
- **Step 3.** `u s ∈ K` near 0, so `IsMaxOn (Q n) K (t n)` makes `s ↦ Q n (u s)` attain a local maximum at 0. Fermat's theorem then gives the identity. Correct.
- **Step 4.** `t n ∈ K` gives the uniform bound. Dominated convergence on the finite measure, plus `2 (t n) i → 0` and `Tendsto.congr'`, gives the limit. Correct.

`proof_inputs` (`GE-S5-variation`, `GE-S5-penalty`) match exactly the inputs the proof cites. The paper's step "differentiating there" has no gap that needs an Open issues entry. No findings.

## GE-S5-diagonal: FAIL

Steps 3 and 4.1 are correct. I checked Step 4.1 against the `endpointCurrent` body: scaling `ν` by `Real.toNNReal w` and `τ` by `ENNReal.ofReal w` preserves `SigmaFinite`, the `lifted` restriction identity, the a.e. clauses, reversal and flow invariance, and `τ.map ends`. `Real.toNNReal (w·T) = toNNReal w · toNNReal T` because `w ≥ 0`. The step from `(closedCurveCurrent g …).1` plus `Represents (h m) …` to `(closedCurveCurrent (h m) …).2` is valid because the first component of `closedCurveCurrent` does not mention the metric. The weak-convergence argument in Step 4.2 (mass bound from `φ_0 ≡ 1`, a 3ε density argument, `FiniteMeasure.tendsto_iff_forall_integral_tendsto`) is correct. The findings below are in Steps 1-2 and in the metadata.

- **D1 (blocking). Continuity of the conformal family is unjustified.** Step 2 begins: "Since `t ↦ conformalFamily(g, f^{(m)}, t)` is continuous into `SmoothMetric B M` … there exists `R_m > 0`…". The step gives no justification or input for this. No frozen node states it, and I found no such lemma in TauCeti or in `formalization/`; `conformalFamily` is `g.conformal (∑ i, t i • f i)`, and `SmoothMetric` carries the chart C^∞ topology. This continuity is exactly what places the per-stage ball inside `U_m`, so the diagonal limit `h_m → g` depends on it. A worker cannot formalize it from the node. Either add an input (a lemma node for continuity of `t ↦ g.conformal (∑ tᵢ fᵢ)` in the C^∞ chart topology) or expand the argument, and record it in Open issues as `filled`. The paper does not prove this either.
- **D2 (blocking). The existence of Liouville currents at `g_t` is not reduced to a valid input.** `simultaneousMoments` and `penaltyMaximizers` need `∀ t ∈ K, ∃ Ct, liouvilleCurrent (conformalFamily g f t) p hp Ct.val`. The diagonal statement has no such hypothesis, so the proof must produce it. Step 2 cites [GE-S4-radon] (`endpointCurrentRadon`). That input:
  - (a) has status `statement-specified`, not frozen;
  - (b) is not in `proof_inputs`;
  - (c) gives an endpoint current only for a `ν : FiniteMeasure (UnitSphere g)` with `ν.map (reversal g) = ν` and `∀ t, ν.map (geodesicFlow g t) = ν`. `liouvilleCurrent h p hp := (endpointCurrent h p hp).2.2 (unnormalizedLiouville h)`, but the step never shows that `unnormalizedLiouville g_t` satisfies the reversal and flow invariance (Liouville's theorem, presumably via GE-X-liouville or GE-S2-liouville). It cites nothing for them.

  The citation therefore covers only a neighbouring case, and the reduction is missing. The well-definedness of `F` uses `crofton` plus `classMinimizer` (`currentLength … (c n) Ct hCt = γ.period` for every `Ct`). That part is correct once existence is in place, but those inputs are undeclared as well (D3).
- **D3 (blocking, dependency integrity). `proof_inputs` do not match the cited inputs.** Declared: `[GE-S5-moments, GE-S4-orbit, GE-S5-current]`. Cited in the proof but undeclared: GE-S5-penalty (existence clause, Step 2), GE-S5-exist (`classMinimizer`), GE-S4-crofton and GE-S4-radon. GE-S5-current (`fixedCurveCurrentSequence`) is declared but never used: `w`, `δ` and `c` and their properties are hypotheses of `diagonalSelection`. The undeclared inputs are missing from the brief's input table, and staleness tracking cannot see them.
- **D4 (should fix). The first-countability argument is only a sketch.** Step 1 derives `FirstCountableTopology (SmoothMetric B M)` from a prose description of the chart topology. The cited `Bundle.ContMDiffRiemannianMetric.chartCkTopology_eq_induced_ofLE` exists (`TauCeti/Geometry/Manifold/VectorBundle/Riemannian/ChartSectionTopology.lean:240`). However, it only identifies `chartCkTopology k` with a topology induced from `frameTopology I k e U hU`. The step does not establish, or cite anything for, the claim that `frameTopology` at `k = ⊤` with a finite atlas is first countable. Expand this, or record it as `filled` together with D1.
- **D5 (nit). Unqualified lemma names in Step 4.2.** `period_mul_integral_projection` is `GrassmannianEquidistribution.period_mul_integral_projection` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:86`). It applies because `GrassmannianYangyang.symmetrizedOrbit` is an abbrev of the `GrassmannianEquidistribution` definition. Its hypothesis `∀ y, q (R y) = q y`, with `q = baseProjection (h m)` and `R = reversal (h m)`, should cite the lemma or definition that provides it.
- **D6 (blocking per the expansion standard). Open issues is empty, although the proof fills and rewrites source gaps.** The paper takes D1, the existence of Liouville currents at `g_t`, and the metric-independent well-definedness of `F_n` for granted. It also states the shrinking with "first m seminorms … less than 1/m", which the node rewrites as a countable neighbourhood basis `U_m`. Under the blueprint README ("Expanded proof"), each of these must appear in Open issues as `filled` or `rewritten`.

## GE-S5-uniform: PASS

The proof matches 05-selection.tex:143-156 and the frozen `uniformLengthConvergence`, including the extra `ContinuousOn (F n) K` conjunct.

- **Step 1.** `classMinimizer` has no hypothesis on the metric; at `g_t` it gives `g_t.represents δ_n γ`, hence `Represents`. Together with metric independence of `closedCurveCurrent.1`, this gives `.2 γ (c n)`. `crofton` at `g_t` (`NoConjugatePoints` from `interior_subset ∘ hBall`) gives `currentLength … = γ.period > 0`. `conformalLogComparison` with `b = w n`, `a` and `t` (with `ha` and `ht` from `hBall`) gives the sup bound exactly in the form used. The bound `⨆ x, |Σ (tᵢ−aᵢ) fᵢ x| ≤ M_f ‖t−a‖` is valid: `PiLp.norm_apply_le`, `ciSup_le` (`M` is nonempty since it is connected) and boundedness of the continuous `fᵢ` on compact `M`.
- **Step 2.** Bounded above because the sequence converges, then exponentiate, then apply the mean value theorem to `exp`. Correct.
- **Step 3.** The pointwise limit follows directly from the length-limit hypothesis at `h = g_t` with the same `C_t`. The Lipschitz bound passes to the limit. Correct.
- **Step 4.** Finite δ-net on the compact ball. Correct.

Findings:

- **U1 (metadata, fix before the sketch; not a mathematical gap).** The proof cites GE-S5-exist and GE-S4-crofton. Both are frozen and their statements cover the exact case used, but neither is in `proof_inputs` (`[GE-S5-log, GE-S5-current]`). GE-S5-current is declared but unused, since `w`, `δ` and `c` are hypotheses. GE-S5-penalty's precedent of declaring GE-S4-crofton suggests the lead should declare them here too.
- **U2 (nit).** Step 2 says "Taking `C_0 = C_g` (`hCg`)". This needs `conformalFamily g f 0 = g`, which the node does not prove. The step is unnecessary: use `C_0` from the existence hypothesis at `t = 0` and the length-limit hypothesis at `h = conformalFamily g f 0`, exactly as Step 3 does for general `t`.

## What I did not check

- I did not compile anything. Lemma names were checked by grep only: `chartCkTopology_eq_induced_ofLE` (exists), `period_mul_integral_projection` (exists, other namespace) and `exists_contMDiff_approx` (used in `formalization/`). I did not check the exact signatures of Mathlib lemmas named in the steps (`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `tendsto_integral_of_dominated_convergence`, `FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `IsLocalMax.hasDerivAt_eq_zero`).
- I did not judge the correctness of the input statements themselves (variation, log comparison, penalty, orbit current, Crofton), only that they cover the case used.
- I did not check whether `frameTopology` at `⊤` is first countable (see D4).
- I did not look at the other nodes, the campaign state or the scheduling.
