# Acceptance review: GE-L2.9 (lead2-l29-acceptance-v1)

## Identity and scope

- Reviewer: Dispatch `ctx_a23e8456010b` (Orca task `task_b326cc8d0b1b`, session `orca_session_id:e06ab11c-ac0a-4810-8507-7b7e79c3973c`), configured as claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the fourier package and made no proof contribution.
- Scope: acceptance for GE-L2.9 (`GrassmannianYangyang.analyticRules`), package fourier.
- Candidate commit: `b04145e6480572e4357233eeaddd4eb12e4932e5`. It adds only the integration manifest on top of `38e682212`. The node file, the frozen module and the provider are byte-identical between the candidate and main HEAD `7e9d85eb6` (`git diff --quiet` succeeds).
- Date: 2026-12-14.

## Hashes

Computed by `campaign_ops.py receipt-hashes --commit b04145e6480572e4357233eeaddd4eb12e4932e5 ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-L2.9.md | 0f788e319ba3128701c52ae4ccf0b47b5b272e51e799960a66e54a4883afb1e7 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRules.lean | 12a7a8a4d0a7c2b1d0a75a23e9eca8e7379b5c5f6764452cac04d2f6462e6ee8 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticRules.lean | 177e084b0ab5f510a45d8754016340eef523f31fa714110c09dc59e4da2f19c6 |
| campaign/reviews/lead2-l29-integration-v1.json | 23d6cb6daf764a1772930be29b2f772f37a0e1b413d9882396a9abca3d5003c2 |
| overleaf/sections/02-preliminaries.tex | b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376 |
| paper/sections/02-preliminaries.tex | d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99 |
| blueprint/nodes/GE-X-swOperator.md | a633af13dae84bc2aa9318326a58e83ba2f8970142304297af0ee45cf6c0673b |
| blueprint/nodes/GE-X-swCriterion.md | a4910dd09b05c10ab0292c8b5b91a4b5dd27970af003ea4e08af9c7a5d353eb6 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWaveOperator.lean | 541176b1746166c7cc2a9b3da03c12e9d2f15c813ad087684cbf6f4b152c4f55 |

The manifest sha256 matches the value given in the Task.

## Commands I ran

- From `formalization_Yangyang/`: `check_blueprint.py --root ../blueprint --lean GE-L2.9` exited 0. The log is at `formalization_Yangyang/.lake/logs/l29-accept-lean.log`. It printed: `OK   GE-L2.9: proved, conditional on external stub(s) GE-X-swCriterion, GE-X-swOperator (proved modulo cited results frozen as `by sorry`; not complete); unused proof_inputs ['GE-X-swCriterion']`. The only other output was two WARN lines about other launches' constitutional indices, which are unrelated to this node.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-L2.9.md` printed: `OK check-names: 1 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved`.
- `git log` on the node, frozen and provider files, plus `git show 38e682212` on the frozen module.

## Verdict

**GE-L2.9: PASS, conditional on external stubs GE-X-swCriterion and GE-X-swOperator.** It is not complete, and it must not be audited while either stub remains.

## Findings, clause by clause

### Clause 1: Fourier sequence criterion (overleaf 260-276, paper 252-253)

The Lean statement reads `(p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ` for p ∈ Ω and ξ ≠ 0. `analyticWaveFront` is defined (GE-D2-wave) as `chartAnalyticWaveFrontSet`, which is the set of `{q.1 ∈ Ω ∧ q.2 ≠ 0 ∧ ¬IsAnalyticDirection u q.1 q.2}`. So in Lean this clause holds by definition.

`IsAnalyticDirection` has every ingredient of the source:
- an open W ∋ p on which every v N restricts to u;
- a uniformly supported family, meaning common compact support K together with a uniform order and constant, which is boundedness in E′;
- an open cone Γ ∋ ξ closed under positive dilation;
- a single C > 0 with ‖η‖^N ‖û_N(η)‖ ≤ C(C(N+1))^N for all N ≥ 1, using `cutoffFourier`, whose phase is the negative phase e^{−i⟨x,η⟩}.

This matches eq. (analytic-cutoff) and SW Prop. B.2. The source states the criterion as a characterization of Hörmander's WF_A. Lean takes it as the definition, so the link to Hörmander's WF_A is carried by GE-X-swCriterion. Step 1 says this openly, and that is why GE-X-swCriterion stays in the conditional list even though Lean does not use it. The statement review already accepted this design (GE-D2-wave, fourier-rules-statement-v1). **No finding.**

### Clause 2: no covectors over an open set implies analytic (overleaf 278-279, paper 256-257)

The Lean statement is pointwise: if p ∈ Ω and (p, ξ) ∉ WF for every ξ, then `HasAnalyticRepresentative u p`. That means some open V ∋ p inside Ω carries an analytic f with u φ = ∫ φ f for every real test φ supported in V.

- Applying this at each point of an open set gives the source statement, because "analytic there" is a local property.
- The Lean hypothesis covers a single point, so the Lean result is at least as strong as the source.
- Step 2 explains how the local representatives glue (they agree as distributions, so they agree pointwise by continuity). That gluing is not formalized, but the frozen statement does not need it.

**No finding.** One non-blocking remark: the frozen form is the pointwise version.

### Clause 3: pullback (overleaf 279-282)

The Lean hypothesis is `restrictCLM u = compCLMOfOpenPartialHomeomorph e … w` on U ⊆ Ω, which says u|_U = e^*w. The conclusion is that (p, ξ) ∈ WF(u) if and only if (e p, (D e⁻¹(e p))^† ξ) ∈ WF(w).

Check against the source with f = e: (x, (D_x f)^* η) ∈ WF(f^*w) exactly when (f x, η) ∈ WF(w). Setting ξ = (De_p)^* η gives η = (De_p)^{-*} ξ = (D e⁻¹(e p))^* ξ, so the two directions agree.

On hypotheses:
- Lean asks for e and its inverse to be smooth, and analytic only at p and at e p. That is weaker than the source's analytic diffeomorphism, so the Lean result is stronger.
- Restricting to a chart is the project-wide way of reading manifold statements, set by GE-D2-wave and the conventions.

**No finding.**

### Clause 4: characteristic set (overleaf 282-284, paper 254-256)

The operator is written as P = Σ_i a_i ∂_{v_i}, where each v_i is a word of constant directions of length at most m and each a_i is analytic on a neighborhood of Ω.

- Pu = 0 is encoded through the transpose: for every φ there is a family ψ_i = (−∂)^{v_i}(a_i φ) with Σ_i u(ψ_i) = 0. Here `foldl (fun f d x ↦ -fderiv ℝ f x d)` applies the negated directional derivatives one at a time, which is the correct formal adjoint.
- Such ψ_i always exist as test functions, so stating the hypothesis existentially restricts nothing.
- The conclusion is Σ_{|v_i|=m} a_i(p) Π_{d∈v_i} i⟨ξ, d⟩ = 0. That is the order-m principal symbol under the negative Fourier phase. Its zero set does not depend on the i^m factor.
- If all words are shorter than m, the symbol is identically zero and the conclusion holds trivially. This is consistent with reading P as an operator of order m.
- Words of constant directions with analytic coefficients cover every linear differential operator with analytic coefficients in a chart (expand in a basis).

**No finding.**

## Proof route against Proof Steps 1-4

The provider body is:

```
refine ⟨analyticLocal u, analyticMap u, fun m n a v ha hPu p ξ hwf ↦ ?_⟩
... rcases externalWaveOperator Ω u 0 m n a v ha hw0 p ξ hwf with hzero | hsym
· exact absurd hzero (not_mem_analyticWaveFront_zero p ξ)
· exact hsym
```

- **Steps 1 and 2:** both come from the frozen GE-S2-WF-local (`analyticLocal`). Its two conjuncts match the first two conjuncts of GE-L2.9 symbol for symbol, so each cited input states exactly the case used. GE-X-swCriterion appears in Step 1 only as the bridge to the source convention, and Lean does not use it (see above).
- **Step 3:** `analyticMap` (GE-S2-WF-map) has exactly the shape of the third conjunct.
- **Step 4:** `externalWaveOperator` (GE-X-swOperator) is applied with w = 0.
  - `hw0` turns Σ u(ψ_i) = 0 into `0.complexPairing φ = Σ u(ψ_i)`.
  - The alternative (p, ξ) ∈ WF(0) is ruled out by the private lemma `not_mem_analyticWaveFront_zero`. Its witness is the zero family on the compact ball closedBall(p, r/2) ⊆ Ω, with W = Ω, a complex cutoff χ, the punctured cone {η ≠ 0}, and C = 1. The bound reduces to 0 ≤ 1·(N+1)^N.
  - This is exactly what Step 4 describes.

The provider contains no `sorry`. Its only stub dependency is GE-X-swOperator, and the checker confirms the conditional status.

**Non-blocking nit (N1):** the `## Proof` Outline says "Rewrite the cutoff and chart arguments of `Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` and `Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback`". The actual provider does not rewrite these reference declarations. It assembles the frozen inputs `analyticLocal` and `analyticMap` directly, as the `## Lean correspondence` section says correctly. The Outline sentence could be brought in line with that section in a later editorial pass. It does not affect correctness.

## Chronology

- The independent statement review (ctx_250e214686f5, fourier-rules-statement-v1) was published in `8a2d61bc2` (2026-12-13 21:52). The freeze followed in `ad30b54e9` (21:58).
- The expansion was committed in `d50674f78` (2026-12-14 01:21).
- The provider was first committed in `e453ad8b5` (02:58), after the freeze.
- The frozen module changed after the freeze only in `38e682212`. That commit added `import GrassmannianYangyang.Provider.Paper.AnalyticRules` and replaced `by sorry` with `Provider.analyticRules u`; the statement text is unchanged. This agrees with the manifest's freeze-to-current row ("imports its provider", "body links the provider").
- The fingerprint `n1:0000000080bbf842` is unchanged (manifest row and `--lean` OK).

No provider or helper predates the freeze. **No finding.**

## Conditional stub closure

Stubs: **GE-X-swCriterion** (`GrassmannianYangyang.externalWaveCriterion`, SW Prop. B.1/B.2 pp. 32-33) and **GE-X-swOperator** (`GrassmannianYangyang.externalWaveOperator`, SW Appendix C pp. 34-35).

- Both are `external` literature nodes that are statement-frozen. Both have a statement-review PASS (ctx_29d951274ecd, literature-seven-statement-v2), and both are direct proof inputs of GE-L2.9.
- **GE-X-swOperator:** I re-read the frozen Lean statement. It says that if Pu = w in the transposed-word form, then (p, ξ) ∈ WF(u) implies (p, ξ) ∈ WF(w) or σ_m(p, ξ) = 0. That is WF_a(u) ⊆ WF_a(f) ∪ char(P) in a chart, which matches the quoted source.
- **GE-X-swCriterion:** I also re-read its frozen Lean statement. The Gaussian-localized test with bound C e^{−δ|η|} is equivalent to a bounded sequence with common support K, uniform order m, agreement on W, a cone and C(C(n+1))^n, with the (2π)^{−d/2} normalization. It is stated for an H-valued linear functional and matches Prop. B.1/B.2 as quoted.
- The conditional list GE-X-swCriterion, GE-X-swOperator is exactly what `--lean` reports and what the manifest records. The provider and the frozen module contain no other `sorry`. GE-X-swCriterion is unused in Lean but is legitimately in the list, because it carries the source-fidelity bridge.

## Not checked

- I did not rebuild the modules or run a fresh axiom check. I relied on the manifest's build and lint rows (`lean: proved`) and on my own `--lean` run.
- I did not re-verify the SW PDF text against the literature stubs. I relied on their statement review and on the quotations in their nodes.
- I did not re-review the inner proofs of GE-S2-WF-local and GE-S2-WF-map; both nodes are already accepted.
- I did not check the GE-S3-positive consumer.
