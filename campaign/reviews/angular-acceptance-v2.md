# angular acceptance review v2: GE-S4-short, GE-S4-first

## Identity and scope

- Reviewer: Dispatch `ctx_aa6c3ba623d5` (Task `task_55fd3f9dcb75`), agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance. The session's terminal variable is `structworker_3319927a-2a94-46d7-8942-89c687f6c439`, which is not a `term_…` handle, so the Review log lines use the Dispatch id.
- Independence: I wrote nothing in the angular package and no input to it. I made no proof contribution. The only Lean I wrote is the axiom probe file named below, which proves nothing.
- Candidate: `3a6bdb168870c7438185b9e98f165db014654747` on `formalize-thm11`. The checkout HEAD was `e52461d1b19f`. At HEAD the Lean files under review are identical to the candidate (`git diff --stat 3a6bdb168 -- formalization_Yangyang/GrassmannianYangyang/` shows only AbelMeans changes).
- Date: 2026-12-14.

## Hashes

From `campaign_ops.py receipt-hashes --commit 3a6bdb168870c7438185b9e98f165db014654747 ...`:

```
sha256 d78d34f2d728e77837869f3ccad34d455f81abd38f30a88cb3cc5b92c1ce074a  campaign/reviews/angular-short-first-integration.json
sha256 022498c068258eb641da4906a3be2464528154a19a564f7c5b2c3fe9ea7562b7  blueprint/nodes/GE-S4-short.md
sha256 faa8938912e87b7309da5746bccb188d62377dd1a3a7bb49a57312ed5f623359  blueprint/nodes/GE-S4-first.md
sha256 7e7c00b279c9aa49fa151325f856baec9be487deed080a56869282dbb5448474  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean
sha256 9255b206b638b58b726a32b1faab723553737869fc652773c30d7f294263652a  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ShortIdentity.lean
sha256 2a544432a3bc76338631b15d1ada86cd6dfdc2192b5cdcf6bca8e5fdd40b2ab8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean
sha256 d30a523952eab9b13cde118170381e5cdc6da1c5f6ecc6fbfe15b3b1ae2a0094  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularLowerBound.lean
sha256 b3325d112641d2754b32899fd23fb8aa784b3832ad6937266437bf5b13282280  formalization_Yangyang/GrassmannianYangyang/Library/Angular/TangentFrames.lean
```

All eight equal the values in the Task.

## Verdicts

| Node | Verdict | Conditional on |
| --- | --- | --- |
| GE-S4-short | **PASS** | GE-X-morseTracking only |
| GE-S4-first | **PASS** | GE-X-morseTracking only |

Both are accepted only as conditional on the external stub GE-X-morseTracking (`GrassmannianYangyang.externalMorseTracking`, Gouëzel–Shchur Thm 1.1). They are not complete and cannot be audited while the stub remains.

## Check 1: frozen statements against the source

Source: `paper/sections/04-currents.tex`, proof of prop:angular, lines 266-286 (the short-crossing identity eq:short-crossing) and 354-357 (the first inequality).

**GE-S4-short (`shortIdentity`)**

- Paper: P_s is the ν⊗ν mass of ordered pairs whose forward length-s segments cross transversely in their interiors, and P_s = s² i(C_g(ν), C_g(ν)), for 0 < s < inj_g(M)/3.
- Lean: `crossing` is `(ν.prod ν) {q | (hits s q.1 q.2).Nonempty}`. Here `hits` asks for times in `Ioo 0 s ×ˢ Ioo 0 s` (the interiors of both segments, ordered pair), the same base point (a crossing), and `0 < sine` (transversality: `sine = √(1 − ⟨·,·⟩²)` = |sin angle| for unit vectors at the same point). This is exactly P_s.
- The equality is `crossing = ofReal (s^2) * (currentIntersection action).2 D α α`. Here `α` is any current with `endpointCurrent … ν α`, and `D` is any measurable fundamental domain for the diagonal deck action on intersecting endpoint pairs. That is i(C_g(ν), C_g(ν)) in the project's frozen GE-D4-intersection and GE-D4-push interface.
- The bound s < inj/3 becomes the hypothesis `Short s`: 0 < s and some r > 3s such that two geodesic segments of length < r from one base point meet again only trivially. This is an injectivity-radius condition at scale r > 3s, which is the role inj/3 plays in the paper (bigon argument). It is satisfiable: the GE-S4-first provider builds `Short (r₀/4)` from `exists_short_from_normal`, so the statement is not vacuous.
- Hypotheses: χ < 0, `NoConjugatePoints g` (g ∈ N), ν finite, reversal-invariant (`hr`), flow-invariant (`hi`), π_*ν = dA_g (`hm`). The auxiliary hyperbolic disk cover `(h, o, e, p, hp, deck, boundary, action)` is the canonical currents interface already reviewed in angular-statement-v4. `hm` is not used by the provider (`have _ := hm`). That only makes the proof more general and is harmless.
- WARN items: `Real.sqrt` is applied to 1 − dot² with dot ∈ [−1, 1] for unit vectors, so it means |sin|. The only division is ‖z−w‖/√((1−|z|²)(1−|w|²)) with z, w in the open disk, so the denominator is positive. Lean's division-by-zero and sqrt conventions never apply. Confirmed as intended.
- Faithful.

**GE-S4-first (`angularLowerBound`)**

- Paper: i(C_g(ν), C_g(ν)) ≤ ∫_M ∬ |sin(θ−φ)| dν_x(θ) dν_x(φ) dA_g(x).
- Lean: ν_x is a Markov kernel `κ : Kernel M (UnitSphere g)` with `area.bind κ = ν` and κ x concentrated on the fibre over x. These three conditions characterise the conditional probabilities, and the bound is claimed for every such κ. `J = ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀`, where sine of two unit vectors at x is |sin(θ−φ)|. The conclusion is `(currentIntersection action).2 D α α ≤ ofReal J`, with the same hypotheses and cover interface as GE-S4-short. Here s is not a parameter, which is correct because the inequality has no s.
- Faithful.

Both frozen modules are unchanged since the v2 freeze `ae8dca9f0`. The only later diffs are `2e89c21bf` and `6e4cd661e`, which add the provider import and replace `by sorry` with the provider term. I read both diffs.

## Check 2: integration manifest

`campaign/reviews/angular-short-first-integration.json`: schema `campaign-integration-manifest/v2`, verdict PASS, `failed: []`, generated at commit `60e44e4a6`. Its `file-hashes` row was taken at `85232da0f` and lists the same sha256 for all four modules and both nodes as the candidate hashes above.

- PASS rows: status, node-gates, lean, fingerprints, importers, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes, config-pins.
- SKIP rows: integration-baseline (no separately pinned library) and consumer-uses (no declared consumer use among the checked nodes). Both skips are legitimate.
- `conditional_on` = {GE-S4-short: [GE-X-morseTracking], GE-S4-first: [GE-X-morseTracking]}, as required.
- config-pins is PASS (toolchain leanprover/lean4:v4.37.0-rc2, with TauCeti and mathlib pins agreeing).
- Recorded fingerprints: GE-S4-short `n1:0000000054f6bfc9` and GE-S4-first `n1:00000000e1ce3674`, each equal to the live value.
- Discrepancy (task text only, not a package defect): the Task quotes GE-S4-first's fingerprint as `n1:00000000fb2f5b77`. The node frontmatter at the candidate, the manifest and the checker all give `n1:00000000e1ce3674`. I treat the Task value as a typo.

## Check 3: providers are native and postdate the freeze

- `git log` at the candidate:
  - `Provider/Paper/ShortIdentity.lean` was first added in `57b4b301a` (2026-12-14 00:15 −0500).
  - `Provider/Paper/AngularLowerBound.lean` and `Library/Angular/TangentFrames.lean` were first added in `3eb505d40` (00:35 −0500).
  - All three come after the v2 freeze `ae8dca9f0` (2026-12-13 23:30 −0500).
- Imports: the providers import only `Frozen.*` input modules, Mathlib and TauCeti, and the one helper `Library.Angular.TangentFrames`.
  - ShortIdentity imports the frozen ActualCrossingIntersection, LinkedCrossingCriterion, TransverseDisintegration and UniqueCrossing.
  - AngularLowerBound imports the frozen AngularDifferentiation, CrossingFatou and ShortIdentity.
  - None of the three files imports or wraps anything from Section04. `grep` for `Section04`, `sorry`, `admit` and `axiom` in the three files gave no hits.
- Proof route:
  - **short**: The proof first restricts the deck action. It applies `transverseDisintegration` (GE-S4-lift) for injectivity and boundedness, builds countable sheets and a Borel section W, and applies `actualCrossingIntersection` (GE-S4-actual) to express i over W. It then shows `(lift ⊗ lift)(LW) = s²·…` (`lift_prod_lift_LW`, using GE-S4-bigon and GE-S4-linked) and `(lift ⊗ lift)(LW) = crossing` (`lift_prod_lift_eq_crossing`, by a countable disjoint sheet decomposition and injectivity of the projection on LW). This is the paper's argument: unique crossing, lift at the crossing, disintegrate along lines, length-s windows. The orientation and endpoint bookkeeping happens inside the frozen inputs.
  - **first**: The proof builds `Short (r₀/4)` and a measurable short parallel-transport witness `T` (TangentFrames and the grid-normal lemmas). It then takes `shortIdentity` (P_s = s² i), `crossingFatou` (P_s ≤ s² liminf of the kernel integral) and `angularDifferentiation` (the limit equals ofReal J), and cancels the factor s² ≠ 0, ≠ ∞. This is "divide the short-crossing estimate by s²", exactly the paper's route.
- The cited frozen inputs are used at the exact case stated: the same `g h χ hg o ν hr hi hm` and cover data, with `Short s` passed through.

## Check 4: checker and axioms

- `check_blueprint.py --root ../blueprint --lean GE-S4-short GE-S4-first --no-build` (run from formalization_Yangyang, log `formalization_Yangyang/.lake/logs/angular-acceptance-v2/lean.out`) exited with code 0 and printed:
  ```
  OK   GE-S4-short: proved, conditional on external stub(s) GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete)
  OK   GE-S4-first: proved, conditional on external stub(s) GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete)
  ```
  The other WARN lines concern other nodes or launches, plus the divByZero/Real.sqrt confirmation that Check 1 settles.
- Axiom probe: I ran one Lean process, `lake env lean .lake/logs/angular-acceptance-v2/Probe.lean`, which exited with code 0 (output in `probe.out`). It reported `[propext, sorryAx, Classical.choice, Quot.sound]` for each of `GrassmannianYangyang.shortIdentity`, `GrassmannianYangyang.angularLowerBound`, `GrassmannianYangyang.Provider.shortIdentity` and `GrassmannianYangyang.Provider.angularLowerBound`.
- Tracing where `sorryAx` comes from: a probe that walks the environment for constants whose bodies directly contain `sorryAx` found nothing. Under the module system the provider bodies are not exported to a non-module importer, so that walk is inconclusive. Instead I scanned all 52 project modules in the providers' import closure, as listed in the manifest's import-closure row, at the candidate blob. The only `sorry` is `Frozen/Paper/ExternalMorseTracking.lean:22` (`... ≤ 92*L^2*(C+δ) := by sorry`). The only other hit was the word "admit" in a docstring at `Provider/Paper/UniqueCrossing.lean:100`. Together with the checker line, this shows `sorryAx` comes only from GE-X-morseTracking.
- The stub GE-X-morseTracking is `external: true`. Its node statement quotes Gouëzel–Shchur arXiv 1810.04579 Thm 1.1 with hypotheses (δ-hyperbolic in the Gromov-product sense, (λ, C)-quasi-geodesic on [a, b], bound 92λ²(C+δ)), and its frozen body matches that statement. I did not re-verify the stub against the arXiv PDF; it has its own statement review.

## Check 5: check-names

The `check-names` result for this report is given in my delivery messages; it was run on the final bytes of this file.

## Findings

No blocking findings.

- N1 (nit, stale prose): the Lean correspondence paragraphs of both nodes say "`sorryAx` solely from the three statement-frozen `currents` (proof) inputs". GE-S4-actual, GE-S4-lift and GE-S4-linked are now accepted and proved, and the checker attributes `sorryAx` only to GE-X-morseTracking. The coordinator may want to refresh that sentence. It does not change either statement.
- N2 (nit): `Provider/Paper/ShortIdentity.lean` has 1431 lines, above the 1000-line guideline (manifest quality warning). This is a candidate for splitting later.
- N3 (nit): `hm` is unused in `Provider.shortIdentity`. This is harmless.
- N4 (task text): the GE-S4-first fingerprint quoted in the Task (`n1:00000000fb2f5b77`) does not match the recorded and live `n1:00000000e1ce3674`.

## Not checked

- No full build or global audit, and no `remote_verify.py`.
- I relied on the existing oleans for the probe and did not rebuild modules.
- I did not re-review the statements of input nodes (GE-S4-actual, GE-S4-lift, GE-S4-linked, GE-S4-bigon, GE-S4-fatou, GE-S4-diff) beyond how they are used here.
- I did not check line by line the measure-theoretic details inside `lift_prod_lift_LW`, `measurableSet_LW` and the TangentFrames grid-gluing lemmas. Their correctness rests on the kernel check, which the checker's `proved` status and the axiom probe cover.
- I did not check the stub against the external PDF.
