# Acceptance review: GE-T1.3 (Theorem 1.3, generic rigidity on C), lead2-t13-acceptance-v1

## Provenance

- Reviewer identity: `ctx_1748d69be424` (Dispatch). Task `task_dfdd36782ea0`; Orca session `orca_session_id:7bd0d894-0736-4376-bb8e-7a8afb659b16`; terminal handle `structworker_59284ca7-d316-4de9-b2ad-2829ffc3df6c`.
- Agent/model/effort: claude / claude-opus-5-5 / medium (as resolved in the task's configuration line), role reviewer, stage acceptance. Routed to Claude per decision msg_afaf9096cd37.
- Independence: I authored nothing in package main or in GE-T1.3's inputs. The recorded authors are codex/gpt-6.3-astra (ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193, ctx_8faa6c2760cb).
- Date: 2026-12-14.

## Candidate and hashes

Candidate commit `d3f49e070fbd14f852cc621a0e6528be2da61687`. Command: `campaign_ops.py receipt-hashes --commit d3f49e070fbd14f852cc621a0e6528be2da61687 <paths>`:

```
sha256 25ec82a0d8ebca27d0b14d7d9bf3d9f8169e080849c61992b4c515aa70a90772  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem13.lean
sha256 f1ec60cbe9b901b0ad90a1045542b998c86d9b9ffc42f58744dbdbd20e5e116f  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Theorem13.lean
sha256 f73131887f0cd7d237adc357738ef41f1e3ce0c2d7f1e3bfdccaf12c3528c105  blueprint/nodes/GE-T1.3.md
sha256 dcee94a9174ae5392ff9d3d09bdfa554397d1b2d7a57c6f1b40e285e159ab74b  campaign/reviews/lead2-t13-integration-v1.json
```

These equal the hashes in the Task. The working tree has no diff from the candidate in these three Lean and node files (checked with `git diff --stat d3f49e070 -- ...`; the output was empty). The integration manifest was generated at `912f94bbf745`. `git diff --stat 912f94bbf d3f49e070` shows that the only change between the two commits is the addition of the manifest itself. The manifest therefore describes the candidate's Lean and node bytes.

## Mechanical receipts (reused; not re-derived)

- `check_blueprint.py --root ../blueprint --lean GE-T1.3` (run from formalization_Yangyang, log `formalization_Yangyang/.lake/logs/t13-acceptance-lean.log`) exited 0 and printed:
  `OK   GE-T1.3: proved, conditional on external stub(s) GE-T2.10, GE-T2.11, GE-T2.8, GE-X-abbondandoloMajer, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-contrerasOliveira, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-swCriterion, GE-X-swOperator, GE-X-symplecticReturn, GE-X-whitneyApproximation, GE-X-whitneyEmbedding (proved modulo cited results frozen as `by sorry`; not complete)`
  The same run also printed two WARN lines. They say that constitutional launches ctx_84c95408af2d and ctx_f584031e5540 count for no index. Neither launch is a reviewer in GE-T1.3's log, whose statement passes are ctx_9b788ceac6d7 and ctx_848429e196ad. The manifest's node-gates check passed. These warnings are information only.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-T1.3.md`: `OK check-names: 1 file(s), 10 distinct name(s), 10 found in sources, 0 by Lean probe, 0 unresolved`.
- Integration manifest `campaign/reviews/lead2-t13-integration-v1.json` (schema campaign-integration-manifest/v2): verdict PASS with `failed: []`. It covers status, node gates, lean (`GE-T1.3: proved`), fingerprints (recorded = live = `n1:000000000fe2dab4`) and importers (GE-S6-C and GE-T1.1 keep their fingerprints). Its `conditional_on` list is exactly the 15 stubs above.

## Conditional on external stubs

GE-T1.3 is accepted as **conditional on exactly** these 15 external stubs, and not as complete: GE-T2.10, GE-T2.11, GE-T2.8, GE-X-abbondandoloMajer, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-contrerasOliveira, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-swCriterion, GE-X-swOperator, GE-X-symplecticReturn, GE-X-whitneyApproximation, GE-X-whitneyEmbedding.

Each stub is a `literature`-package node with `external: true` and `status: statement-frozen`, and each has a passing statement review in its log:
- GE-T2.8, GE-T2.10, GE-T2.11, blpExpansion, blpSmoothProjection, swCriterion and swOperator passed in literature-seven-statement-v2.md. GE-T2.11 had an earlier v1 fail, which v2 superseded.
- abbondandoloMajer, contrerasOliveira, liStaffa, whitneyApproximation and whitneyEmbedding passed in literature-eight-statement-v1.md.
- GE-X-liouville passed in GE-X-liouville-statement.md, and morseIndex passed in GE-X-morseIndex-statement.md.
- symplecticReturn passed in dynamics-symplectic-return-statement-v3.md, after fails in v1 and v2.

The checker confirms that no `sorry` other than these stubs is reachable. The stubs come in transitively through GE-P3.5. GE-T1.3's own provider holds no `sorry`.

## Statement fidelity (frozen `GrassmannianYangyang.theorem13`)

Source: overleaf/sections/01-introduction.tex:97-102 and paper/sections/01-introduction.tex:142-152. I read each frozen definition's body, or the library body behind its `abbrev`.

| Source element | Lean | Verdict |
| --- | --- | --- |
| C = metrics with conjugate points, as a subspace of Met^∞ | `↥{g : SmoothMetric B M \| NoConjugatePoints g}ᶜ`, with the subspace topology | matches |
| "residual subset of C" | `∀ᶠ g in residual (↥C)` | matches (meagre complement in C) |
| P_g = {m_g}, with P_g given by flow invariance, reversal invariance and normalized area marginal | `admissible g.val = {liouville g.val}`. `admissible` is `admissibleProbabilities g.flow g.reverse g.base g.areaProbability`, and `liouville` is the area/angular mixture | matches |
| every base-equidistributed sequence of closed geodesics | `∀ γ : ℕ → MarkedOrbit g.val, ProjectedEquidistributed γ (baseProjection) (areaProbability) → …` | matches. `ProjectedEquidistributed` is the cumulative arclength average over `range (n+1)` divided by the summed periods, for every `H : C(Z, ℝ)` |
| conclusion (eq:grassmannian) for every H ∈ C(G_1(M)) | `ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val)`, where `lineProbability = liouville.map line` | matches. The numerator integrates H at [γ̇] over each full marked period, and the denominator is the same total length |
| M closed, connected, smooth surface, not necessarily orientable | `finrank B = 2`, `IsManifold ∞`, compact, T2, second countable, connected, with no orientability assumption | matches |

The rigidity conclusion and the equidistribution conclusion sit under one residual filter, as in the source ("for such a metric"). The frozen statement is byte-identical to the dual-reviewed freeze: the fingerprint is unchanged, and the only change after the freeze, in c7b0ec9c2, is `by sorry` → `Provider.theorem13` plus the provider import. **Statement: PASS.**

## Proof route and exact cases cited

Provider `GrassmannianYangyang.Provider.theorem13`, compared with paper/sections/03-conjugate-points.tex:331-360 and the node's Steps 1–3:

1. **Empty C** (`by_cases hne`): if C is empty, `Eventually.of_forall` applies with elimination. This is correct and matches Step 1.
2. **Weak metric** (`exists_weak_metric`, a private helper): for compact, T2, second-countable Y, take a countable dense sequence `h` in `C(Y,ℝ)`, normalize it into the unit ball, and set d(u,v) = Σ 2^{-(j+1)} |∫g_j du − ∫g_j dv|.
   - Continuity follows from `continuous_tsum` with a summable bound, and nonnegativity, symmetry and the triangle inequality are standard.
   - Separation: d(u,v) = 0 gives agreement on every `g_j` and hence on every `h_j`. Density then gives agreement on all of `C(Y,ℝ)` through `Dense.equalizer`, using the continuity of f ↦ ∫f dμ from the helper. `FiniteMeasure.ext_of_forall_integral_eq` gives u = v.
   - Compactness of the reference sphere comes from `r.val.sphere_compact`.
   This matches Step 1.
3. **G_δ and density**: `(uniquenessGdelta r.val d hc hz hs ht).2.2` is exactly `IsGδ {h | admissible h = {liouville h}}`, which is the last clause of GE-S3-Gdelta as frozen. The provider pulls it back along `continuous_subtypeVal`, writes the result as `⋂₀ T` with T countable and each member open, and shows each member is dense via `proposition35.mono`. GE-P3.5 states exactly `Dense {g : ↥C | admissible g.val = {liouville g.val}}`. `countable_sInter_mem` together with `residual_of_dense_open` gives the residual statement. This is the paper's B_n / G_δ / density argument, and it matches Step 2.
4. **Projection**: `(projectUnique g.val hg γ hγ).2` is exactly the line-projected `ProjectedEquidistributed` conclusion of GE-S3-project, under the hypotheses `admissible g = {liouville g}` and base equidistribution. The paper's argument (subsequential limits satisfy the admissibility conditions, then push forward under (x,v) ↦ (x,[v])) lives inside GE-S3-project, which is an accepted node in the density package. This matches Step 3.

Each cited frozen input is applied at exactly the case it states. No property is attributed to a frozen definition beyond what its body or audited library lemmas give: `sphere_compact` and the topology and measurable instances on `UnitSphere` are existing library facts, and the module compiles. **Proof: PASS.**

## History and ordering

- Node frozen at `4d31009c1` (2026-12-13 16:21, the dual-review freeze).
- The frozen file was first written at `58be8bcaa` (statement only, `by sorry`).
- The provider was first committed at `03ea7094f` (2026-12-14 07:04), after the freeze. The provider does not predate the freeze.
- The expansion review main-T1.3-expansion-v1 (ctx_c4fe6d5d43f9, PASS) reviewed candidate `e8590fa72`, which predates the provider. It was published together with the provider link at `c7b0ec9c2`, one minute after the provider commit. The expansion therefore preceded the sketch and provider in substance. Only the publication commit is later.
- Status became formalized at `9e4482862`.

## API and quality

- Nit (non-blocking): `exists_weak_metric` and `continuous_integral_continuousMap` reprove a metrization of weak convergence on probability measures in about 100 lines. Mathlib's Lévy–Prokhorov metric on `ProbabilityMeasure` of a separable pseudo-metric space (`MeasureTheory.LevyProkhorov`) could probably supply d directly. The helpers are private, correct and well documented, so they leak no API.
- The assembly is short and is a direct transcription of the paper's closing argument. Docstrings name the source lines and the inputs.

## Verdicts

- **GE-T1.3: PASS** (acceptance), conditional on exactly the 15 external stubs listed above. It is not complete and not auditable while any stub remains.

## Not checked

- I did not independently re-review the source fidelity of the 15 literature stubs. I relied on their recorded statement-review passes.
- I did not re-review the internal proofs of GE-P3.5, GE-S3-Gdelta or GE-S3-project, which are accepted in package density. I checked only their frozen statements as used.
- I ran no full build and no axiom audit. The Lean state comes from the `--lean` receipt and the manifest's build.
- I did not judge the not-covered main nodes (GE-S1-*, GE-T1.1, GE-T1.4).
