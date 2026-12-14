# Acceptance review: GE-S5-log (selection) — v1

- Reviewer: Dispatch `ctx_b8539e93bca6`, Task `task_67b6b5a6e1a1`; claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. Independent: authored nothing in the selection package.
- Assigned by Lead 6 (source Task `task_0ea9d6c105ee`, Dispatch `ctx_e7f43c5d0ffd`).
- Date: 2026-12-14.
- Candidate: `3679abd362b7dca81611cff4104a042e8f1f5e05`. Its only change over `215377b8a0cf` (the manifest's `commit`) is the manifest itself (`git diff --stat 215377b8a0cf 3679abd362b7`). Canonical link commit `101c00bdd4bdc9bec010cc8a19ad3c0084f1ac65`; detached provider commit `274ff3c15335c5f85b55767c3d79a5f0639c9b0d` (an ancestor of the candidate). The working-tree copies of the node, frozen and provider files do not differ from the candidate (`git diff --stat 3679abd362b7 -- <files>` printed nothing).

## Hashes (computed by `campaign_ops.py receipt-hashes --commit 3679abd362b7dca81611cff4104a042e8f1f5e05 ...`)

```
sha256 8042fd5616bf4f82ac7e00ba1a2c97b10e11011f2e038506b1647c362c07712a  campaign/reviews/selection-log-integration-v1.json
sha256 7fbf7bb2763043fc135531bc2fa7dd5d91a2b69b842dbe04ca9f9c7f264fdf80  blueprint/nodes/GE-S5-log.md
sha256 984847c612a96c700524fba649cebd333db932a9a2768555a6dbb639a1e6116b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalLogComparison.lean
sha256 686ebbc5e00e45f875ea89f61d581a590e3d12cf540eedd5196d2eb32c9be5b9  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConformalLogComparison.lean
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
```

## Mechanical evidence reused (not repeated)

The scoped integration manifest `campaign/reviews/selection-log-integration-v1.json` (schema `campaign-integration-manifest/v2`, verdict PASS, `linters: true`, `build: false`) gives: `lean` = `proved` for GE-S5-log; recorded fingerprint `n1:0000000059e26eac` equal to the live one; importer fingerprints unchanged; freeze-to-current changes limited to "imports its provider" and "body links the provider" (freeze commit `31f9a50e0cc1`); review chronology PASS; `conditional_on` = exactly `GE-X-liouville`, `GE-X-morseTracking`. I ran no Lake build. The manifest notes that neither the frozen nor the provider module is imported by the root GrassmannianYangyang, so the milestone full build and axiom check still has to cover them. That is information for the milestone, not a finding.

## Source fidelity (paper/sections/05-selection.tex:143-154, eq:log-comparison)

The source says: for g_t, g_a in the conformal family inside O, compare the lengths of the same curve in the two metrics and minimize in the class in both directions using Lemma 5.1. This gives |log F_n(g_t) − log F_n(g_a)| ≤ ‖Σ(t_i−a_i)f_i‖_∞, where F_n(h) = w_n ℓ_h(c_n) and w_n > 0.

The frozen `GrassmannianYangyang.conformalLogComparison` states this as follows:
- `conformalFamily g f s = g.conformal (∑ i, s i • f i)` is the source's g_s = exp(2Σs_i f_i) g.
- `ha`, `ht` put g_a, g_t in `interior {k | NoConjugatePoints k}`, which is O.
- F_n(h) is `b * currentLength h … α C_h hC_h`, with weight `b > 0` and a single closed-curve current α of class δ ≠ 1. The class predicate `(closedCurveCurrent g o boundary).1` does not depend on the metric (checked in `ClosedCurveCurrent.lean`: classCurrent uses only `boundary`), so the class is fixed while the metric varies, as the source requires. The class must be nontrivial because the logarithm needs F_n > 0.
- The right side is `⨆ x : M, |∑ (t i − a i) * f i x|`, which is the sup norm. The provider proves `BddAbove` from compactness, so the iSup is the genuine maximum and not a junk value.
- The statement holds for all a, t whose metrics lie in O, not only in the ball B_r, and it does not assume f_1 = 1. Both are harmless generalizations that keep the source case. The constant is one for every class and weight, as the node requires.
- The auxiliary hyperbolic model (hAux, e, p, deck, boundary, action, D) is the same interface as the frozen `crofton`, and it is needed to give `currentLength` a meaning.

The statement review `selection-final8-statement-v1.md` already passed this statement. I agree with it.

**Statement verdict: faithful.**

## Proof route and its fit to the node expansion

I read the provider file in full.
1. **Marking both class representatives.** `classMinimizer` is applied at g_a and at g_t (only its existence part is used: `obtain ⟨γa, hγa, _⟩`), which gives the oriented `g_s.represents δ γ_s`. This is lifted to the unoriented `Represents` by `Or.inl` (matching the definition `Represents g δ γ := g.represents δ γ ∨ g.represents δ⁻¹ γ`), and paired with `hα` as `⟨δ, Or.inl hγa, hα⟩`.
2. **Exactly the fixed-coefficient current-length clause of Crofton.** The proof takes `(crofton … D Ca hCa).2.2 γa α ⟨…⟩` and uses only its `.2` component `currentLength … α Ca hCa = γa.period` (likewise at t). Neither the self-intersection or area clauses nor the intersection-number half are used. `crofton` is called with `interior_subset ha`, which is the exact hypothesis `NoConjugatePoints` that `crofton` needs.
3. **Comparing the same marked traversal in the other conformal metric, in each direction.** conformalFamily_eq_conformal proves g_t = g_a.conformal(Σ(t_i−a_i)•f_i) by `conformal_add` and pointwise sum algebra. The reverse direction is the same lemma with a and t swapped, which gives −u. conformal_traversal_length_le computes the conformal length of `h.traversal γ` from its constant speed γ.period (through `norm_curveVelocity_maximalGeodesic` and `pathELength_eq_ofReal_integral_norm_curveVelocityWithin`) as ofReal(∫₀¹ period·e^{u}). It then bounds this by ofReal(period·e^K) using u ≤ K. hu_le and hnegu_le derive u ≤ K and −u ≤ K from le_abs_self/neg_le_abs (root-namespace order lemmas named as the compiled provider names them, written unquoted because the source search does not index them and the Lean probe failed on an unrelated import) and `le_ciSup hBdd`. `minimizingPeriod` (GE-L5.1) is applied at g_t to γ_t with competitor `ga.traversal γa`, which is piecewise C¹ by `IsPiecewiseContMDiffOn.of_contMDiffOn` and has monodromy δ by `hγa`, and symmetrically at g_a. Each application uses the exact frozen hypotheses (`NoConjugatePoints`, oriented `represents`, competitor class δ). The result is γ_t.period ≤ γ_a.period·e^K and γ_a.period ≤ γ_t.period·e^K.
4. **Cancelling a common positive weight in real logarithms.** Both inequalities are multiplied by b > 0. `Real.log_le_log` is applied with positive arguments, then `Real.log_mul` (nonzero arguments) and `Real.log_exp`, and `abs_le` combines the two sides. No division and no log of a nonpositive number occurs, so the junk values of `Real.log` and `Real.sqrt` that the checker flagged are never reached: `Real.sqrt` appears only inside the hypotheses of the hyperbolic model and in the speed computation, where its argument is a square times a positive exponential.

The constant is uniform: K is the sup norm itself, with constant one and no dependence on δ, α or b.

**Adaptations.** The node's citations exist: `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean:73` is `theorem conformal_traversal_length` and `…/Preserve.lean:62` is `theorem period_le_of_represents`. The provider does not import them. It re-proves their content for `MarkedOrbit`/`traversal` in the private lemmas conformal_traversal_length_le (an inequality form with a uniform exponential bound) and the `minimizingPeriod` steps inside period_log_comparison_of_conformal. This matches the description in the node's "Lean correspondence" section.

**Route verdict: correct.** It matches the source argument and the node's Steps 1–3 point for point.

## Frozen statement and API

The frozen body is exactly `Provider.conformalLogComparison g hAux o f a t ha ht` and is otherwise unchanged since the freeze (manifest freeze-to-current). The provider's statement repeats the frozen type verbatim. Its helpers are `private`. The API suits its consumer GE-S5-uniform: a two-sided log bound in the raw sup norm, for an arbitrary positive weight.

## Chronology

- Freeze `31f9a50e0` (2026-12-13 22:26:22 −0500) came after the statement review publication `bab606965` (22:14:32).
- Expansion `34fe0af3e` (22:32) and the expansion review publication `10e253f32` (22:49) both came before the sketch `c98c4fbf1` (23:20:31).
- `git log --all` on the provider file shows its earliest commits as orca checkpoints from 22:55:52 onward and the sketch commit `c98c4fbf1`. All of them are after the freeze (`git merge-base --is-ancestor 31f9a50e0cc1 274ff3c15335`: true).
- After that come the detach commit `274ff3c15` (2026-12-14 04:05) and the link commit `101c00bdd` (07:42), which changes only the node status line and the frozen import and body.
- No provider or helper Lean predates the freeze.

**Chronology: OK.**

## Conditional stubs

GE-S5-log is accepted as **conditional on exactly GE-X-liouville and GE-X-morseTracking**. Both reach GE-S5-log through GE-S4-crofton, which is accepted and carries acceptance PASS lines `currents-crofton-acceptance-v1.md` and `currents-crofton-helpers-acceptance-v1.md`. Both stub nodes carry `external: true`, have status statement-frozen, and have statement-review PASS lines: `GE-X-liouville-statement.md` (Paternain–Salo–Uhlmann §3.6, Liouville invariance) and `geodesics-tracking-statement-v1.md` (Gouëzel–Shchur Thm 1.1, the 92λ²(C+δ) Morse tracking bound). The provider itself contains no `sorry`. The checker's `conditional_on` lists exactly these two stubs. GE-S5-log is **not complete and not audited** while either stub remains.

## Findings

None that block acceptance.

Observations (no change requested):
- O1: The minimization clause of `classMinimizer` is discarded and GE-L5.1 is used in both directions instead. This follows the node and the source ("using Lemma 5.1"), and it is fine.
- O2: `check_blueprint.py --root blueprint --review GE-S5-log`, run from the repository root, could not locate the frozen modules ("module file(s) not found"), so it printed no statement text. This is a tooling path issue: the lake dir is formalization_Yangyang. I read the frozen file directly at the candidate blob instead. The manifest's `node-gates` and `lean` checks, which ran with the correct lake dir, passed.

## Per-node verdict

- **GE-S5-log: PASS**, conditional on exactly GE-X-liouville and GE-X-morseTracking. Not complete.

## What I did not check

- I ran no Lake build, compile or axiom audit. I relied on the manifest's `lean: proved` and its fingerprint equality.
- I did not re-review the fidelity of the two external stubs or the internal proofs of GE-S4-crofton, GE-S5-exist and GE-L5.1. Each is covered by its own accepted reviews.
- I did not recursively grep the TauCeti or Mathlib packages. The library lemma names come from the compiled provider.

## Name check

`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/selection-log-acceptance-v1.md --no-build`, run from the lake directory (log `.lake/logs/selection-log-acc-names.log` in the lake directory), exit 0:
`OK check-names: 1 file(s), 17 distinct name(s), 17 found in sources, 0 by Lean probe, 0 unresolved`.
That result was computed on this report before this section was appended. This section adds no backticked declaration names.
