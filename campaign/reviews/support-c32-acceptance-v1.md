# Support · GE-C3.2 acceptance v1

2026-12-14. Independent acceptance reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. Task `task_04513133342a`, Dispatch `ctx_ae3edacd4dac`, session `orca_session_id:f5f46506-42df-42a5-a125-32ae7d355c4f` (assigning coordinator `orca_session_id:819fb1b8-bf0b-4721-adb1-0ca364e23fb9`). I authored nothing in `support` and made no proof contribution.

## Verdict

- `GE-C3.2` (`GrassmannianYangyang.conjugateMember`, provider `GrassmannianYangyang.Provider.conjugateMember`): **PASS, conditional on exactly the external stubs GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-morseIndex**. Not complete; not auditable while any of these stubs remains.

## Candidate and hashes

Reviewed candidate `c27c3390cae21f749f82a9844619f329f285a97e` (branch `formalize-thm11`). Working-tree copies of the node, frozen and provider files had no diff against it before I appended my Review log line (`git diff --stat c27c3390c -- <three files>` printed nothing).

```
commit c27c3390cae21f749f82a9844619f329f285a97e
sha256 c885f591c8d2d7ec564c7d5da59863f3d22db6171882b5de767c04db2f981a39  blueprint/nodes/GE-C3.2.md
sha256 4dc791a4ae178f220397a668aef88794a1d7b7dd5907c585b0efa7c4d415ab76  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateMember.lean
sha256 c362773433401931534ce93cc6214f396918079e0427fac73b8f94e153853031  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateMember.lean
sha256 5ff449137195e6090fb9591819318cf51fd148cb411419bdf69991ead6041fd4  campaign/evidence/support-c32-integration.json
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
sha256 f75aef7e406b953aa35994dd6c8540cd3234420f5243d73cbcee7475eb7536db  overleaf/sections/03-conjugate-points.tex
(computed by: campaign_ops.py receipt-hashes --commit c27c3390cae21f749f82a9844619f329f285a97e blueprint/nodes/GE-C3.2.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateMember.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateMember.lean campaign/evidence/support-c32-integration.json paper/sections/03-conjugate-points.tex overleaf/sections/03-conjugate-points.tex)
```

The node, frozen and provider hashes are the same as those recorded in `campaign/evidence/support-c32-integration.json` (which `file-hashes` records at `0a0d3b4f6`; at `c27c3390c` the only change is that evidence file).

## Mechanical receipts (re-run, not repeated beyond this)

- `check_blueprint.py --root ../blueprint --lean GE-C3.2` (from `formalization_Yangyang`, log `formalization_Yangyang/.lake/logs/c32-acc-lean.log`): exit 0, `OK   GE-C3.2: proved, conditional on external stub(s) GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete)`. It also printed two unrelated launch-index WARN lines about constitutional launches ctx_84c95408af2d and ctx_f584031e5540.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/evidence/support-c32-integration.json ../blueprint/nodes/GE-C3.2.md` (from `formalization_Yangyang`, log `formalization_Yangyang/.lake/logs/c32-acc-names.log`): exit 0, `OK check-names: 2 file(s), 9 distinct name(s), 9 found in sources, 0 by Lean probe, 0 unresolved`. Tooling note, not a finding: run from the repository root with `--root blueprint`, the same command reported all 9 names unresolved (`0 found in sources`). The name search depends on the working directory, so it must be run from the lake directory.
- `campaign_ops.py check-receipt campaign/evidence/support-c32-integration.json`: `12 hash claims, 0 mismatches, 12 unchecked`. The JSON format is not parsed line by line. I checked the three package-file hashes by hand against the receipt above, and they match.
- `campaign_ops.py check-receipt campaign/reviews/support-first-statement-v1.md`: `15 hash claims, 0 mismatches, 5 unchecked`. The unchecked lines are uncommitted `.lake/logs` print logs.

## Finding-by-finding comparison

### 1. Source fidelity of the frozen statement: PASS

Source: `paper/sections/03-conjugate-points.tex:68-72` (= overleaf `:67-71`): "If $g\in\mathcal C$ admits a base-equidistributed sequence of closed geodesics, then one member of the sequence has conjugate points along its complete geodesic."

- $g\in\mathcal C$: `paper/sections/01-introduction.tex:131-136` defines $\mathcal C=\Met^\infty(M)\setminus\mathcal N$, where $\mathcal N$ is the set of metrics with no conjugate points. The Lean hypothesis is `hg : ¬ NoConjugatePoints g`, where `NoConjugatePoints g` is the abbrev of `g.noConjugatePoints`, and `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:118-121` gives this as `∀ z : g.Sphere, ¬ HasConjugatePoints I (fun t ↦ g.base (g.flow t z))`. That is exactly "g has conjugate points on some complete geodesic", with `g : SmoothMetric B M` playing the role of $\Met^\infty(M)$.
- "base-equidistributed sequence of closed geodesics": `paper/sections/01-introduction.tex:55-57` defines it by (eq:grassmannian) tested on functions of $x$ only, with the right side equal to normalized area. The Lean hypothesis is `γ : ℕ → MarkedOrbit g` with `he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)`. These are the audited GE-D1-orbit, GE-D1-projected, GE-D1-base and GE-D1-normal definitions, which give period-weighted cumulative averages of the orbit measures pushed to M and converging weakly to normalized area. Each traversal carries its full marked period, as in the source.
- Conclusion: `∃ n, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point))`. This is a member of the given sequence with conjugate points on the full real-parameter geodesic through its marked point, as in "along its complete geodesic".
- Ambient hypotheses: M is a closed (compact, T2, second countable), connected, smooth surface (`finrank ℝ B = 2`), with no orientability assumption. This matches the Conventions and the source, where the corollary is stated for all closed surfaces.
- The frozen statement is unchanged since the freeze. `git diff b34143cae c27c3390c` on the frozen module shows only the provider import and the replacement of `by sorry` with `Provider.conjugateMember g γ hg he`. The statement review (ctx_c12f887f4da6) was published before the freeze (1f0716c6e precedes b34143cae).

### 2. Steps 1-3 match the Lean proof: PASS

- Step 1: `by_contra` on `∃ z, HasConjugatePoints …`, then `hg fun z hz ↦ hnone ⟨z, hz⟩`. This is the negation of the universal `NoConjugatePoints`, as the node says. `admissibleClusters g γ he` is destructured into `⟨⟨μ, hcluster⟩, hadm_all⟩`, and `hadm_all μ hcluster` applies the universal clause to the same witness, giving `μ ∈ admissible g`. The frozen GE-S3-cluster statement has exactly this shape, `(∃ ν, cluster ν) ∧ ∀ ν, cluster ν → ν ∈ admissible g`.
- Step 2: `supportInclusion g μ hadm hz : z ∈ (μ : Measure S).support`. The frozen GE-L3.1 states `{z | HasConjugatePoints …} ⊆ (μ : Measure S).support` under `μ ∈ admissible g`, which is the exact case used.
- Step 3: `conjugateHit g μ γ hcluster ⟨z, hsupp, hz⟩`. In the frozen GE-S3-hit, the `avg`/`cluster` `let`s match GE-S3-cluster's character for character: `Finset.range (n+1)`, weights `(γ i).period`, and `symmetrizedOrbit (reversal g) (γ i)`. The term elaborates without coercion, which confirms the node's claim that the averages agree term by term. The conclusion is literally the target's.
- Proof inputs: GE-D1-admissible, GE-D1-reverse and GE-D1-sym were added at b179da60f. They enter only through the types of the cluster and hit statements (`admissible g`, `reversal g`, `symmetrizedOrbit`), so they are proof inputs and not statement inputs. That is the correct placement.

### 3. Mathematical route versus the source: PASS

The paper argues by contradiction. If no member had conjugate points, the averages would be supported on the closed set of non-conjugate directions, any weak limit would inherit this, and Lemma 3.1 would be contradicted. The blueprint argues directly instead: Lemma 3.1 puts a conjugate direction z in supp μ, and GE-S3-hit turns that into a member of the sequence. This is the contrapositive of the same argument. The "closed set / weak limit keeps the support restriction" step (openness of the conjugate locus plus the portmanteau argument) is packaged in GE-S3-hit, which is accepted. Nothing in the source argument is lost. The decomposition is sensible: a three-line combinator over three frozen lemmas.

### 4. Reuse rule: PASS

The provider imports only `Frozen.Geometry.*` (statement definitions) and `Frozen.Paper.{SupportInclusion, AdmissibleClusters, ConjugateHit}`. It has no `Paper.Section03.*` or `ExternalInputs.*` import, and no `GrassmannianEquidistribution.*` proof module beyond what the frozen modules re-export. The Outline's mention of `GrassmannianEquidistribution.corollary32` / `ExternalInputs.negative` is a pointer to legacy names; both resolve (check-names OK), and neither is imported.

### 5. Exact conditional stub closure: PASS

The checker reports the transitive stubs as exactly GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville and GE-X-morseIndex. The `holes` check of the integration manifest found no other `sorry`, `admit` or `axiom` in the package's modules. Each stub node is `external: true`, `package: literature`, `status: statement-frozen`, and has a source-facing statement review on record: ctx_29d951274ecd (literature-seven-statement-v2) for GE-T2.8, GE-X-blpExpansion and GE-X-blpSmoothProjection; ctx_9fbe9b5a20d1 for GE-X-liouville; ctx_3014a426f9a7 for GE-X-morseIndex. These stubs reach GE-C3.2 only through the accepted GE-L3.1 and GE-S3-hit, and not through this node's own provider. I did not re-derive their fidelity to BLP or PSU (see below).

### 6. History and chronology: PASS

`git log` on the node, frozen and provider files gives this order: statement candidate efb52328b, then review published 1f0716c6e, then freeze b34143cae (2026-12-13 20:29), then expansion 841f3487c, then provider first added e019e682f (2026-12-14 05:40), then link/formalized b179da60f, then integration c27c3390c. The provider is first committed after the freeze. No package-only helper file exists.

### 7. Clarity nits (non-blocking)

- Step 3 calls the index `j`, while the statement and the Lean code use `n`.
- The Lean-correspondence paragraph's "importing only the frozen geometry definitions and the three frozen proof inputs" is accurate for direct imports. The transitive provider closure (listed in the manifest) is much larger, as expected.

## What I did not check

- I did not independently review the source fidelity of the five external stubs against BLP (arXiv 2301.07391v3) or PSU; I relied on their recorded statement reviews.
- I did not re-review the accepted inputs GE-L3.1, GE-S3-cluster and GE-S3-hit beyond confirming that their frozen statements give the exact cases used.
- I did no full build or axiom audit (`remote_verify.py`). The frozen and provider modules are not reached from the `GrassmannianYangyang` root (integration `import-closure` note).
- I did not separately re-print the elaborated type with `--review`. The statement is byte-identical to the reviewed frozen one, apart from the proof term.
