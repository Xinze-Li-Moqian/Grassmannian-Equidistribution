# Acceptance review: GE-S4-actual (currents, Lead 5)

- Reviewer: Dispatch ctx_7d137dcfb9fb, Task task_369f87818f7e, agent claude / model claude-opus-5-5 / effort medium, role reviewer, stage acceptance. Orca session `orca_session_id:e8423b6f-28f0-4ddc-b266-283b9c2ce0ba`. I authored nothing in the currents package.
- Date: 2026-12-14
- Candidate: f4056eda786c12e48e24a12cd4e441083372be19 (on formalize-thm11, contained in main HEAD `364c90825c9caf050199d3b1fc0a3f82368307d1`). The candidate itself adds only the manifest. The manifest was generated at b500e1b0167d4052ad6a7d30407cea3176df8c4b. `git diff f4056eda786c HEAD` is empty for the node, frozen, provider and support files, and the working tree is clean for them.
- Verdict: **GE-S4-actual PASS, conditional on external stub GE-X-morseTracking only** (not complete, not audited).

## Hashes

From `campaign_ops.py receipt-hashes --commit f4056eda786c12e48e24a12cd4e441083372be19 ...`:

| File | sha256 |
| --- | --- |
| campaign/reviews/currents-actual-integration.json | 4a507498c97d626b884467e0d5ba05fd8f374cae452e9abe2aac0ffb2c453027 |
| blueprint/nodes/GE-S4-actual.md | 772701ebe79291d3c54ff2a22619da2b83d35266ce32e7379d2a81554fdba503 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ActualCrossingIntersection.lean | 76c613b0ed2ea1ed1e3ab93faf3255fb09aef17ae34c274e8e479db941d08708 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ActualCrossingIntersection.lean | 9d273a282ee99b5562e22470b45d9b5dc1011a76a7a1d951bc273ca80e02d1f5 |
| formalization_Yangyang/GrassmannianYangyang/Library/Measures/LinkedDeckFreeness.lean | 736075af947f0fbab6f4244ffc590ec1fdf841b4a6532b4e3e05f2bc233376b8 |

Four of these match the Task brief. The brief gives the provider hash as `9d273a282ee99b5562e22470b5d9b5dc1011a76a7a1d951bc273ca80e02d1f5`, which has only 63 hex digits. It drops a `4` after `…b562e22470`. The committed blob hashes to the value in the table, which is also the value in the manifest's `file-hashes` row. I count this as a transcription error in the brief, not a mismatch in the candidate.

## (1) Frozen statement fidelity to paper/sections/04-currents.tex:119-125

Source: "For the pairing pull a fundamental domain on linked endpoint pairs back to pairs of actual lines. This is again a fundamental domain, by equivariance and freeness of the action on linked pairs. For a common metric every such pair crosses exactly once, even when several lines have the same endpoints. Thus the actual crossing point may equally well be used to choose the domain."

The frozen `GrassmannianYangyang.actualCrossingIntersection` states the following, for a metric g with `NoConjugatePoints g` and an auxiliary metric h whose lift to the universal cover is identified, through `e : UniversalCover o ≃ₜ disk`, with the Poincaré disk distance `2 arsinh(|z-w|/sqrt((1-|z|²)(1-|w|²)))`. It assumes a covering p, deck/boundary/action homomorphisms with the compatibility hypotheses, a Borel domain D (a measurable subset of linked that meets each diagonal orbit of a linked pair exactly once), a Borel section W of p, and currents `α`, `β` represented by invariant `ν₁`, `ν₂` through oriented transverse laws `τ₁`, `τ₂` with measurable endpoint maps (`τᵢ.map endsᵢ = α`, `β`, and a.e. correct endpoints). Under these assumptions:

- the set crossings of pairs of actual lifted g-geodesics (paths c in the disk with `p ∘ c = baseProjection ∘ geodesicFlow · v`) with correct endpoints, linked endpoint pairs and a common point in W is measurable;
- `(currentIntersection action).2 D α β = (τ₁.prod τ₂) crossings`.

This is the source's claim. The pairing computed on the pulled-back endpoint domain equals the transverse product mass of pairs selected by their actual crossing point lying in a base fundamental domain. No endpoint injectivity is assumed, and several lines may share endpoints, as the source allows. The statement review ctx_1fb1504e6d65 passed it before the freeze, and I agree. On the checker's WARN about divByZero and `Real.sqrt`: for z, w in the open disk, `(1-|z|²)(1-|w|²) > 0`, so the square root is positive and Lean's `x/0 = 0` convention never applies. This is the intended Lean meaning. Vacuity: the hypotheses are the standard data of a closed hyperbolic-type surface with a uniformized auxiliary metric. Nothing in them is contradictory, and D, W and the laws are universally quantified, not existentially smuggled. No finding.

## (2) Integration manifest

I read `campaign/reviews/currents-actual-integration.json` (schema `campaign-integration-manifest/v2`, verdict PASS, commit `b500e1b0…`, `failed: []`). Every non-skipped row is PASS: status, node-gates, lean (proved), fingerprints (`n1:0000000046748c5b` recorded = live), importers (GE-P4.3, GE-S4-first, GE-S4-short and GE-S5-limit keep their fingerprints), freeze-to-current (the only module changes are "imports its provider" and "body links the provider"), review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality (one warning: the provider is 1213 lines, over 1000), joint-import, holes (no hits) and config-pins (toolchain `leanprover/lean4:v4.37.0-rc2`, pins agree). Two rows are SKIP: integration-baseline (no separately pinned library) and consumer-uses. conditional_on = `{"GE-S4-actual": ["GE-X-morseTracking"]}`, as required. I checked `git show b500e1b016` directly: the frozen file diff is only the provider import plus `by sorry` → `Provider.actualCrossingIntersection g h hg o`.

## (3) Native proof, Steps 1-4, chronology, no Section04

History (`git log` at the candidate):
- Frozen at b835bcb222 (2026-12-13 22:53, after statement review c15ae6dfbe). Expansion passed at e877d1d083 (23:15).
- Provider and `Library/Measures/LinkedDeckFreeness.lean` were both first committed in `9024d5bfe1` (2026-12-14 02:34), after the freeze. Linked in b500e1b016 (02:36).

Imports: neither file imports a Section04 module, and the string "Section04" does not occur in either file. The provider imports frozen LinkedCrossingCriterion and TransverseDisintegration, the new support module, and Mathlib. The manifest's transitive provider_project_imports list contains no Section04 module.

How the proof follows the passed expansion:
- **Step 1.** isClosed_isLine proves actual lines closed, as the image of an intersection of closed equality sets under `isClosedMap_fst_of_compactSpace` using g.sphere_compact. `measurableSet_hasLimitAtTop/AtBot` use the rational Cauchy criterion. measurableSet_hasEnds handles agreement with a supplied measurable endpoint map through integer evaluations. The full-measure good supports come from hinit_ae and hends_ae inside mkCoreData.
- **Step 2.** range_ne_of_linked shows that linked good paths have distinct ranges. unique_crossing_point_of_linked applies the frozen `GrassmannianYangyang.linkedCrossingCriterion` (exact case: two lifted g-geodesics, distinct ranges, correct ends) to get existence and uniqueness of the crossing parameters. isClosed_hit, measurableSet_crossing_slice and measurableSet_crossings give measurability through the `[-n,n]²` partition.
- **Step 3.** mkCoreData applies the frozen `GrassmannianYangyang.transverseDisintegration` to get the deck maps `T δ` on centered paths with `τ.map (T δ) = τ`. build_invariant_core intersects with the countably many deck preimages (`GrassmannianYangyang.Library.LinkedDeck.countable_fundamentalGroup`, from a discrete fiber in a second-countable cover) to get an invariant full-measure core. ends_equivariant_of_shift gives endpoint equivariance through the continuous extension to the closed disk. core_B_to_A shows that exactly one deck element moves a pair into the pullback of D, using freeness (`GrassmannianYangyang.Library.LinkedDeck.action_free_on_linked`). core_A_to_B does the same for the crossing transversal through W, using unique crossing and freeness on the disk. measure_eq_of_transversals is the countable-partition mass comparison.
- **Step 4.** hprod_map uses `MeasureTheory.Measure.map_prod_map` (sigma-finiteness of `τᵢ` from the transverse predicate) to identify `(α.prod β) D` with `(τ₁.prod τ₂)` of the pullback of D. The null complement of the core is restored by `MeasureTheory.measure_congr`.

The argument is correct and follows the expansion. Lean checks the exact cases of the frozen inputs used.

**Finding F1 (non-blocking, metadata/API).** `check_blueprint.py --lean` reports `unused proof_inputs ['GE-S4-domain', 'GE-S4-radon']`. Expansion Step 3 cites freeness on linked pairs "by the auxiliary crossing point argument of GE-S4-domain". The provider instead reproves it natively in `GrassmannianYangyang.Library.LinkedDeck.action_free_on_linked` (a Klein-model cross-ratio argument). Step 4's local-finiteness remark, which is where GE-S4-radon would enter, turns out to be unnecessary in Lean because `MeasureTheory.Measure.map_prod_map` needs only sigma-finiteness of the laws. The proof stays native and correct. The lead may want to trim proof_inputs or record the reason. The duplication of freeness with GE-S4-domain is a mild API redundancy. Also, the support module sits under `Library/Measures` but its content is mostly hyperbolic geometry of linked pairs. That is a naming nit.

**Finding F2 (non-blocking, quality).** The provider is 1213 lines, over the 1000-line guideline (quality warning in the manifest).

## (4) Checker and axioms

`check_blueprint.py --root ../blueprint --lean GE-S4-actual --no-build` (run from formalization_Yangyang; log `formalization_Yangyang/.lake/logs/review-actual-acc/lean.out`, exit 0):

```
OK   GE-S4-actual: proved, conditional on external stub(s) GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete); unused proof_inputs ['GE-S4-domain', 'GE-S4-radon']
WARN GE-S4-actual: reviewer confirms intended Lean meaning of divByZero, Real.sqrt (see --review GE-S4-actual)
```

(The other lines in the log are WARNs about launch-configuration indices for other reviews. They do not concern this node.)

Axiom check: one `lake env lean` on a scratch file with `#print axioms`, log `formalization_Yangyang/.lake/logs/review-actual-acc/axioms.out`, exit 0:

```
'GrassmannianYangyang.actualCrossingIntersection' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
'GrassmannianYangyang.Provider.actualCrossingIntersection' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
```

Where the sorryAx comes from: I searched each of the 29 project modules in the manifest's provider_project_imports closure, plus the frozen and provider modules (31 files), for sorry, admit or a top-level axiom, one targeted file at a time. Only `Frozen/Paper/ExternalMorseTracking.lean` has a hit, the `by sorry` body of `GrassmannianYangyang.externalMorseTracking` (GE-X-morseTracking). This matches the checker's conditional label. I did not search the Mathlib or TauCeti packages, per the resource rule. The checker and the full audit cover them.

External stub GE-X-morseTracking (`external: true`, statement-frozen, statement review ctx_5a844ccc4a16 PASS): its frozen statement is Gouëzel–Shchur arXiv 1810.04579 Thm 1.1, the quantitative Morse lemma with bound `92 L² (C+δ)`. It is formulated for a Gromov-product δ-hyperbolic metric space, an `(L,C)`-quasi-geodesic f on `[a,b]` and a geodesic segment c from `f a` to `f b`. That is the cited result with its hypotheses. The Hausdorff distance is finite because both images are bounded, so Mathlib's `Metric.hausdorffDist` convention does not trivialize it.

## (5) check-names

Command run from formalization_Yangyang on this report's final bytes (log formalization_Yangyang/.lake/logs/review-actual-acc/check-names.out, exit 0): check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/currents-actual-acceptance-v1.md --import GrassmannianYangyang.Frozen.Paper.ActualCrossingIntersection GrassmannianYangyang.Frozen.Paper.ExternalMorseTracking GrassmannianYangyang.Library.Measures.LinkedDeckFreeness

```
OK check-names: 1 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved
```

Private provider lemma names and local hypothesis names are written above without code formatting, because they cannot be resolved as public declarations.

## Not checked

- I did not run a full build or a global audit, and I did not rebuild the modules. The axiom check used the existing oleans (Frozen olean dated 02:35, provider olean 02:31, both after the provider's last change). The manifest's `build: true` covers compilation.
- I did not search the external packages (Mathlib, TauCeti, GrassmannianEquidistribution) for holes.
- I did not re-review the source fidelity of the inputs GE-S4-linked, GE-S4-lift, GE-S4-domain and GE-S4-radon (each accepted under its own reviews) beyond the exact cases used here.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-S4-actual | PASS, conditional on external stub GE-X-morseTracking only (not complete) |
