# fourier: GE-S2-WF-local acceptance review (v1)

## Identity and scope

- Reviewer: Dispatch `ctx_fe6e621ee994`, Task `task_8ed8cd7a736a`, Orca session `orca_session_id:35dc22dd-0419-4423-b320-3893df72d4e8`; claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. I authored nothing in the fourier package.
- Assigning lead: Lead 7 (review Run `run:run_725f39f66e37`). Paper coordinator Run `run:run_cef001381d97`.
- Candidate: `6b51ff012eaf4df7fb577d0245927855a059a7c6` on `formalize-thm11` (its own change is only the integration manifest).
- Target: GE-S2-WF-local (step, formalized, interface v1, unconditional, layer paper). Not conditional on any external stub (manifest `conditional_on: {}`).
- Date: 2026-12-14.

## Hashes (from `campaign_ops.py receipt-hashes --commit 6b51ff012eaf4df7fb577d0245927855a059a7c6 ...`)

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S2-WF-local.md | 1834bac29801ffcfdb41bb0903da57a73d40b887e3c30ae0b306ee3e600bb503 |
| blueprint/nodes/GE-D2-wave.md | 5b953086cf2ba6bce874d620e549c3ee289d75668622cf15d9e91272a25c567d |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticLocal.lean | a45f6c8bf61df53ded9c6fe14aa663bceaefcd88d211a7f8e1b33374cf8597d9 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticLocal.lean | df43c2a3c3dff70bd4d349cb3493f2ffd2b2999f6e58912e093230a67d140bd4 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticWaveFront.lean | 370027379c8e5b59aae2b9b87688b58881b1eee50c8ef7eca29bf2d01b02cdcc |
| formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean | b55e1f846e3657d7c5cef97722b634928b5a7147e81c17eac5a8ca186a0d0e5e |
| overleaf/sections/02-preliminaries.tex | b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376 |
| paper/sections/02-preliminaries.tex | d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99 |
| campaign/reviews/fourier-wf-local-integration.json | 0099dd3bf0002384adc6cc458f33b7de079d3d91609c439639577e979629ec2c |
| campaign/reviews/fourier-wavefront-statement-v1.md | 8fa36ee6fc9abbf91558505568f589126a22b477d8318bfdd0f8dc2cea68d7cc |

Fingerprint: recorded and live `n1:00000000afc50d26` (integration manifest, `fingerprints` PASS).

## Mechanical state (reused, not repeated)

- `check_blueprint.py --root ../blueprint --lean GE-S2-WF-local`, run from `formalization_Yangyang`: exit 0, `OK   GE-S2-WF-local: proved` (log `formalization_Yangyang/.lake/logs/acc-wf-local-lean.log`). Run from the repository root, the same command could not find the modules ("module file(s) not found"), because the lake directory is nested. That is a matter of how the command is invoked, not a defect in the package.
- Integration manifest `campaign/reviews/fourier-wf-local-integration.json`: verdict PASS. Every check is PASS or SKIP, including holes, quality, joint-import, freeze-to-current, provider-chronology and config-pins. I did not rerun these checks.

## Source fidelity

Source: `overleaf/sections/02-preliminaries.tex:260-277` (lem:analytic-wavefront) and `paper/sections/02-preliminaries.tex:249-258`.

Frozen statement `GrassmannianYangyang.analyticLocal`:
```
(∀ p ξ, p ∈ Ω → ξ ≠ 0 → ((p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ)) ∧
∀ p, p ∈ Ω → (∀ ξ, (p, ξ) ∉ analyticWaveFront u) → HasAnalyticRepresentative u p
```

1. **Bounded-sequence criterion (source lines 263-272).** `IsAnalyticDirection` (upstream `Analytic/Basic.lean:57`) requires the following data and conditions:
   - an open `W ≤ Ω` containing `p`, which is the fixed neighborhood;
   - a sequence `v` with `UniformlySupported v K`, meaning a common compact support inside the chart and one finite order with a single constant, which is the boundedness in ℰ′;
   - `restrictCLM (v n) = restrictCLM u` on `W`, which is agreement with `u`;
   - a cutoff `χ ≡ 1` near `K`;
   - an open cone `Γ ∋ ξ`, closed under positive scaling;
   - one `C > 0` such that `‖η‖^N ‖cutoffFourier (v N) χ η‖ ≤ C (C (N+1))^N` for all `N ≥ 1` and `η ∈ Γ`.

   This is exactly eq:analytic-cutoff with C independent of N and ξ. The "iff with Hörmander's WF_A" in the source is handled by taking the SW B.2 criterion as the definition (GE-D2-wave, an accepted project adaptation; the comparison with Hörmander is deferred to GE-X-swCriterion). So conjunct 1 holds by unfolding the definition, and the provider proves it by `change … ; tauto`. This is faithful to the documented convention and adds no content beyond it, which is consistent with how the node and the statement review describe it. **Match.**
2. **"Absence over an open set implies analyticity there" (source lines 274-275; paper 255-256).** Conjunct 2 is the pointwise version: an empty fiber at `p ∈ Ω` gives an open `V ∋ p`, `V ⊆ Ω`, and `f` analytic on `V` with `u φ = ∫ φ • f` for real tests supported in `V`. Applied at every point of an open set with no covectors, it gives local analytic representatives everywhere there. Distributional analyticity is a local property, so this is the source claim. It is at least as strong, since its hypothesis is only the fiber over a single point. **Match.**
3. **Out of scope here.** The pullback formula (source lines 276-277) belongs to GE-S2-WF-map. The characteristic-set fact belongs to GE-S2-WF-X. Neither is claimed by this node. **Correct decomposition.**
4. **Conventions.** Analytic wavefront statements use the negative Fourier phase, `ξ ≠ 0` is built into the definition, and the setting is a real chart `Ω ⊆ E`. All of these agree with GE-D2-wave. **Match.**

## Proof route and API

- **Provider route.** `Provider/Paper/AnalyticLocal.lean` follows the node's three steps:
  - Step 1 is unfolding the definition.
  - Step 2 goes through `IsAnalyticDirection.isMicrolocallySmoothAt`, `exists_nhds_forall_decay_of_forall_isMicrolocallySmoothAt`, `exists_eqOn_one_tsupport_subset` and `exists_contDiff_apply_eq_integral_of_forall_decay` to a smooth representative `f` on `W`.
  - Step 3 goes through `exists_common_cutoffs`, `localFourier_eq_fourier` and `analyticAt_of_fourier_sequence` to `AnalyticAt ℝ f p`, then shrinks the neighborhood to `V = Ω ∩ W ∩ {AnalyticAt f}`.

  Each cited input is used in the exact case the node describes. In particular, `exists_common_cutoffs` receives `∀ ξ, (p, ξ) ∉ chartAnalyticWaveFrontSet u`, and this is definitionally the hypothesis about `analyticWaveFront` because `analyticWaveFront u := chartAnalyticWaveFrontSet u` in the frozen GE-D2-wave body. The mathematics is the standard argument: compactness of the cosphere gives uniform cutoffs, and factorial Fourier bounds on the localized smooth function give analyticity. **Correct.**
- **Owner reuse rule `msg_54c1f3f45341`.** The rule is recorded in `campaign/events.jsonl` as "rewrite or adapt them into the new project". The provider does not call `hasAnalyticRepresentative_of_no_waveFront`. Instead it reproduces that proof (`SingularSupport.lean:39-63`) step for step, with renamed hypotheses, against the frozen `analyticWaveFront`, and adds an explicit derivation of conjunct 1. This counts as adapting directly, not linking or wrapping. **Compliant.** As an observation, the adaptation is close to verbatim. That is what the rule permits, but the Lean contributes no new mathematics beyond the upstream proof.
- **API.** The frozen statement uses the upstream predicates `IsAnalyticDirection` and `HasAnalyticRepresentative`, which consumers GE-L2.9, GE-S3-clear and GE-S3-cone can use directly. The instance arguments `[MeasurableSpace E] [BorelSpace E]` are required by `HasAnalyticRepresentative`'s integral. **Sensible.**

## Chronology

From `git log` of the node, frozen and provider files:
- statement review published at `fa229faf5`;
- freeze at `fbd99af5c` (2026-12-13T20:36);
- provider first committed at `153a4ed75` (2026-12-14T00:19), and `git merge-base --is-ancestor fbd99af5cfe7 153a4ed759c6` succeeded;
- frozen-module change after the freeze only at `4030f2d34`: it adds the provider import and replaces the body with `Provider.analyticLocal u` (3+/1−).

The provider does not predate the freeze. **Pass.**

## Findings

1. **(minor, non-blocking; affects cited evidence, not this node)** Running `check_blueprint.py --check-names` on the cited statement review `campaign/reviews/fourier-wavefront-statement-v1.md` from `formalization_Yangyang` gives `FAIL check-names: 1 file(s), 13 distinct name(s), 11 found in sources, 0 by Lean probe, 2 unresolved`.
   - `Distribution.lineDerivOp` (line 47, GE-S2-WF-X context): the declaration is `LineDeriv.lineDerivOp` (Mathlib `Analysis/Distribution/DerivNotation.lean`).
   - `MeasureTheory.volume` (line 77, GE-S2-WF-local context): the declaration is `MeasureTheory.MeasureSpace.volume`, which is exported as `volume`.

   The Lean probe itself failed to import (`TauCeti.Analysis.Calculus.TangentCon…`), so these were resolved only by a source search. Both names refer to real objects under slightly wrong qualified names. Neither changes the statement analysis. I suggest a one-line erratum in a later revision of that report.
2. **(observation)** The integration manifest notes that the frozen and provider modules are not reached from the root `GrassmannianYangyang.lean`. Coverage of these modules therefore depends on the milestone full build and axiom check.

No blocking findings.

## Verdict

- **GE-S2-WF-local: PASS** (unconditional).

## Not checked

- I did not rebuild the modules or run the axiom audit. I relied on `--lean: proved` and the manifest's holes and quality checks.
- I did not re-derive the upstream lemmas used in Steps 2-3 (`exists_common_cutoffs`, `analyticAt_of_fourier_sequence`, …) beyond their statements as used.
- I did not check the SW Proposition B.2 text itself (no copy in the checkout). I relied on the source TeX and the accepted GE-D2-wave convention.
- I did not review the Hörmander-equivalence comparison (GE-X-swCriterion).
