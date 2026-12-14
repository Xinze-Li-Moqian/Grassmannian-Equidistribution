# Acceptance review: GE-S3-saturate (analytic-saturate-acceptance-v1)

## Provenance

- Reviewer: Dispatch `ctx_d4d5f34d8519` (Task `task_665d7d964266`, Orca session `orca_session_id:ee0b5c13-cf11-4221-a73c-02ef38b3ae5b`), claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the analytic package. I made no proof contribution and wrote no proof scratch or compiler experiments.
- Date: 2026-12-14.
- Candidate: `63f10f6cb3d9c4d9db4fa1976323794d0c9c82f4` (Record GE-S3-saturate scoped integration evidence). The main checkout HEAD at review time was `d9d94e997` ("Record GE-S3-continue acceptance decision"). `git diff --stat 63f10f6cb d9d94e99` over the node, frozen and provider files is empty, so the reviewed bytes are the same at both commits.

## Hashes

From `campaign_ops.py receipt-hashes --commit 63f10f6cb3d9c4d9db4fa1976323794d0c9c82f4 ...`:

```
sha256 1a25b27ac5dee02995e4977edb90f1300cfcefb38ceb71356f043dab3e8a63de  blueprint/nodes/GE-S3-saturate.md
sha256 0d6033ae2156cf0e46af876f16d058f98e3226289c59112a5a24c4960e96f502  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Saturation.lean
sha256 97ed2c5182013f37aa19069c79bf93f4e8866ef278477945e2de3253950d77d1  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Saturation.lean
sha256 43b6880b918e46cdddc400658ea89af01ccbad06c83081f674d551837707c90c  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Saturation/FlowTest.lean
sha256 5cd191e2405dc769c702d402c89d24fc682a1bf425c5297a1779c0aba63f2590  campaign/evidence/analytic-saturate-integration.json
sha256 1bd9c7d7548d691e85a874996a735da3b38b942a67beabc251d1970dd392b531  campaign/reviews/analytic-saturate-expansion-v1.md
sha256 a34c60e4bb364309aac89c1a11451fe8160e1e761e83c8564a2bb3d705819fae  blueprint/nodes/GE-X-liouville.md
sha256 0f1ae84c894d50892733947dafc2dbc5b1445b54cc06ed0e07e8495374bde565  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
```

The node hash matches the brief (`1a25b27ac5dee029…`). The integration manifest hash matches the brief (`5cd191e2…2590`).

## Mechanical receipts (executed)

- `check_blueprint.py --root ../blueprint --lean GE-S3-saturate`, run from the formalization_Yangyang folder: exit 0. The log is `formalization_Yangyang/.lake/logs/acc-saturate/lean.log`. The relevant line is `OK   GE-S3-saturate: proved, conditional on external stub(s) GE-X-liouville (proved modulo cited results frozen as `by sorry`; not complete)`. The other WARN lines concern other nodes and launches.
- `check_blueprint.py --root ../blueprint --check-names` on the expansion review, the integration manifest and the node: the node reports `OK` (19 resolved), the manifest `OK`, and the expansion review `FAIL ... 1 of 21 name(s) unresolved: atBot (line 52); atBot (line 59)`. See Finding N1.
- `campaign_ops.py check-receipt campaign/evidence/analytic-saturate-integration.json`: 14 hash claims, 0 mismatches, 14 unchecked. These are bare hashes without a path, such as the paper PDF.
- `campaign_ops.py check-receipt campaign/reviews/analytic-saturate-expansion-v1.md`: 2 claims, 0 mismatches.
- The integration manifest (v2, verdict PASS, commit `2446aa84`) records `conditional_on: {GE-S3-saturate: [GE-X-liouville]}`. Its fingerprint check gives recorded = live = `n1:000000007a321d88`. Its freeze-to-current check shows only "imports its provider" and "body links the provider". Its import closure is the frozen statement inputs plus the provider.

## Chronology (git log of node, frozen and provider files)

- `3a88d8768c` (2026-12-13 22:03): freeze after the statement review at `b63d19f4b5`.
- `0f015d90a9` and `fbd4a0bfba` (12-14 05:14): proof_inputs set to `[GE-S2-liouville]`, and reuse documented.
- `b5b882136d` (05:49): expansion review PASS published.
- `fafd657941` (06:02): native provider added.
- `99fb96508a` (06:04): frozen stub linked, status formalized.

The provider and helper Lean postdate both the freeze and the expansion PASS. **PASS.**

## Source fidelity

Source: `paper/sections/03-conjugate-points.tex:168-174`, proof of `prop:analytic`. The source says "It is analytic on the flow saturation of this neighborhood, since flow maps are analytic and preserve u as a distribution. Invariance is therefore a pointwise identity there. Write c for the value on Γ. Both W^s(Γ) and W^u(Γ) lie in the saturation, and u=c on them by convergence to Γ in forward and backward time, respectively."

The frozen `GrassmannianYangyang.saturation` takes the following inputs:

- a distribution `u`, through `(verticalModes g o u).1`, which by the frozen body of `verticalModes` (GE-D2-mode) is exactly `IsDistribution o u`;
- `WeakFirstIntegral o u` (that is, Xu=0);
- an open `V` containing the orbit of `a.point`;
- an analytic local representative `f` on `V` (`RegularOn` = `RepresentsOn` w.r.t. Liouville plus `AnalyticAt` in every analytic angular frame).

It concludes the existence of `F` that is `RegularOn` the saturation `W = ⋃ t, Φ t '' V`, with `z ∈ W ∧ F z = f a.point` for every `z` that `Approaches` the orbit along `atTop` or `atBot`.

- "Analytic near Γ" corresponds to `V` open, `orbit ⊆ V`, and `RegularOn u V f`. This is faithful.
- "Analytic on the flow saturation" corresponds to `RegularOn u W F`. This is faithful.
- "W^s(Γ), W^u(Γ)" is read as approach to the orbit as a set in forward or backward time. That is the weak (center-) stable and unstable sets of Γ. The node says "both weak manifolds", which matches.
- "u=c on them" is `z ∈ W ∧ F z = f a.point`, with c = f(a.point) the orbit value. This is faithful.
- The Lean statement is mildly more general than the source: any weak first integral rather than the specific u of `eq:positive-modes`. This matches the node's "for any invariant distribution" and loses no hypothesis that the consumer needs.

The node statement and conventions match the source. An independent statement review already passed them (ctx_ad524123e1b0). **PASS.**

## Steps 1–4 correspondence

- **Step 1, test transport and flow invariance.** `FlowTest.lean` contains `smoothTest_comp_flow`. `testNull_flow_diff_quotient` shows that the difference quotient minus `flowDerivative` is `TestNull`, using uniform convergence of chart derivatives by the mean-value route and compactness. `global_flow_invariance` proves `t ↦ u(ψ∘Φ_t)` has derivative `u(Xψ_s)=0` at every `s`, by linearity `hdist.1/.2.1`, sequential continuity `hdist.2.2` and `hWFI`. It then concludes by `is_const_of_deriv_eq_zero`. `analytic_timeMap` proves analyticity of the chart time map by propagating local analytic motion (`analyticAt_nearby`, `overlap`, `analyticAt_of_transition`) along the connected line `ℝ`. This matches the node's "local analytic dependence … composed over a finite time segment". **Matches.**
- **Step 2, transport of the representative.** `regularOn_translate` gives analyticity of `f∘Φ(-t)` on `Φ t '' V` by composing with `analytic_timeMap`. Representation comes from `u ψ = u (ψ∘Φ_t)` and the support pullback `tsupport (ψ∘Φ_t) = Φ_t⁻¹' tsupport ψ`. Change of variables uses `liouvilleMemAdmissible g` with `.flowInvariant (-t)`, from GE-S2-liouville, the declared proof input. The cited input is used in exactly this case. **Matches.**
- **Step 3, gluing.** `eq_on_overlap` multiplies by the conjugate of `h₁ z − h₂ z`, which is the node's constant-phase rotation. It takes a nonnegative chart bump inside the open set where the real part is positive and uses `g.liouville_open_pos` (open sets have positive measure) to reach a contradiction. `F` is defined by choice on `W` and is independent of the choice by `hF_eq`. `representsOn_union_translates` covers `tsupport ψ` by finitely many bump positivity sets, normalises by `G = Σ χ`, and splits ψ into pieces supported in translates. This is the node's subordinate partition. Pointwise invariance `hF_inv` and `F a.point = f a.point` follow. **Matches.**
- **Step 4, convergence to the orbit as a set.** This applies `GrassmannianEquidistribution.Approaches.value` from the non-Paper library `Dynamics/Flow/Asymptotic.lean` once for `atTop` and once for `atBot`. Its hypotheses are `W` open, flow-invariant (`hW_inv`), containing `a.point`, `F` continuous on `W` and invariant. I read its body: an eventual-membership plus NeBot contradiction, with no phase choice. **Matches.**

The mathematical route is correct. I found no gap.

## Reuse rule

The provider imports the frozen statement inputs, `GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible` (GE-S2-liouville), `...Saturation.FlowTest`, and the Mathlib bump function module. FlowTest imports `Frozen.Paper.VerticalModes`, `GrassmannianEquidistribution.Dynamics.Flow.AnalyticMotion`, `...Surface.Overlap` and Mathlib calculus modules. Neither file contains Section03, sorry, admit, axiom or native_decide (grep of the two provider files).

A narrow grep over `formalization/GrassmannianEquidistribution/{Dynamics,Geometry,Analysis,Paper/Definitions}` found one import of a `Paper.Section*` module: `Paper/Definitions/Fourier/ModeDensity.lean` imports `Paper.Section02...`. That module is not imported by any of this node's frozen inputs or its provider. It is imported only by unrelated frozen modules (AbelMeans, Gap, TransportModes, Abel, LowModes, Szego, PositiveModes). The adaptations of `analyticValue_flow` and `constant_at_homoclinic` are native reimplementations, not imports. **PASS.**

## Conditional stub closure

The `--lean` check reports exactly `conditional on external stub(s) GE-X-liouville`. The path is GE-S3-saturate → GE-S2-liouville (proof input, accepted, itself conditional on GE-X-liouville) → GE-X-liouville (`external: true`, statement-frozen, statement review PASS by ctx_9fbe9b5a20d1).

Its frozen `externalLiouville B M : GrassmannianEquidistribution.External.Liouville B M := by sorry` unfolds to the following: if M carries an orientation, then for every smooth metric g, time t and continuous real F on the unit sphere bundle, `liouvilleIntegral g (F ∘ g.flow t) = liouvilleIntegral g F`. This is Liouville's theorem specialised to closed oriented surfaces, as quoted from PSU §3.6. No other `sorry` is in the provider closure. **Accepted as conditional on exactly GE-X-liouville. It is not complete and not auditable while that stub remains.**

## Findings

- **N1 (non-blocking, evidence tooling).** `check-names` on the cited expansion review `campaign/reviews/analytic-saturate-expansion-v1.md` reports `atBot` unresolved at lines 52 and 59. The name is Mathlib's `Filter.atBot`, used under `open Filter` in the frozen statement, which compiles (`--lean` reports proved). The source scan misses it because Mathlib generates `atBot` from `atTop` via `@[to_dual]` (`Mathlib/Order/Filter/AtTopBot/Defs.lean:43`), so no `def atBot` exists in source. The Lean fallback probe failed with an import clash: `import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt'`. Its log is under `formalization_Yangyang/.lake/blueprint-check/report-names-wjxh3xgq/`. The name is real, and this is a checker false negative, not a fabricated name. I am recording it as a skill issue.
- No mathematical, fidelity, API or chronology findings.

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S3-saturate | **PASS**, conditional on external stub GE-X-liouville (not complete) |

## Not checked

- I did not compile or rebuild anything. I relied on `--lean` and on the integration manifest's lean, fingerprint and import-closure checks.
- I did not run the full build or axiom check (`remote_verify.py`).
- I did not re-review the source fidelity of GE-X-liouville against the PSU PDF. I relied on its passed statement review and read only its frozen Lean body.
- I did not read the internal lemmas of FlowTest lines 34–500 line by line. I read their statements and the main theorems that use them.
- I did not audit the other analytic nodes.
