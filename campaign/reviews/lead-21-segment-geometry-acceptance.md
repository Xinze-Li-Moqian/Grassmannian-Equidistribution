# Acceptance review: GE-X-morse-SegmentGeometry

- Verdict: **PASS** (unconditional; the integration manifest records `conditional_on: {}`)
- Date: 2026-12-14
- Reviewer: ctx_313a699af6ec (Orca Task task_f2d7d6e46b9a, Dispatch ctx_313a699af6ec; claude / claude-opus-5-5 / effort medium; role reviewer, stage acceptance). Fresh session; authored nothing in the literature package.
- Assigning lead: Lead 21, Task task_7024792c7886 / Dispatch ctx_2e6c5c14b7e6, Run run_0d34d7a25a20.
- Reviewed candidate: cd8889e4db88106e0afe65b53ba66b8bb2814c68 (Verify scoped integration for GE-X-morse-SegmentGeometry); linked formalized commit 34784d9b8ae2122ab01fdb52b1a893bd4c637f98. `git diff --stat 34784d9b8ae2 cd8889e4db88` touches only the integration manifest.

## Candidate blob hashes

```
commit cd8889e4db88106e0afe65b53ba66b8bb2814c68
sha256 57d4542b988a53a65e45bea2b3a925a506246df259c958b482cec8d86372b826  blueprint/nodes/GE-X-morse-SegmentGeometry.md
sha256 a287651c15087330007fe705c52dd20c6bd34e2a1081e796f36de1be9c1b1fef  blueprint/nodes/GE-X-morse-SegmentBetween.md
sha256 e08bd59bc8f0427229e27d1b2af43e8827ddca62418624c78b86c241dcd1a68b  blueprint/nodes/GE-X-morse-SegmentMap.md
sha256 3723759068cb03db81c33b1acb694842b910ce4acccc581d6deaa53d27aac6fd  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentGeometry.lean
sha256 0c9aa29d5e455564ec81b7bc1233a3e136c10ad62c8cbe945f8834c8b61ccc95  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/SegmentGeometry.lean
sha256 ec118084ecc65515da06d47c6f030c51c418681c3f627c0ca5cfc4facfb742b2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentBetween.lean
sha256 705e42b8bb62debc1886717ee7a27c09e96950723369cd57e7780d27c980f9e2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentMap.lean
sha256 a227efbfcb8830223c0ab5a63ef9aea26c33d25f85f5a0cf4b381960d8c086dd  campaign/reviews/literature-integration-GE-X-morse-SegmentGeometry.json
(computed by: campaign_ops.py receipt-hashes --commit cd8889e4db88106e0afe65b53ba66b8bb2814c68 <the eight paths above>)
```

The node, frozen-module and provider hashes equal those recorded in the integration manifest's `file-hashes` check. Local AFP copy used for source comparison: `.lake/logs/lead8-Isometries.thy`, sha256 f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952 (`shasum -a 256`, untracked working file).

## Mechanical evidence reused (not repeated)

Integration manifest (sha256 a227efbf…, verdict PASS, at commit 34784d9b8ae2): `lean` reports `GE-X-morse-SegmentGeometry: proved`; fingerprint recorded = live = `n1:0000000090d315ad`; `holes`, `quality` (linters), `joint-import`, `import-closure`, `freeze-to-current` (frozen module changes only "imports its provider", "body links the provider"), `provider-chronology` (provider first added 1e129562cc19, after freeze abe62537f40c) and `review-chronology` all PASS; `conditional_on` is empty. I ran no Lean invocation.

## Findings

### 1. Source fidelity of the frozen statement: PASS

Compared conjunct by conjunct against *Isometries.thy* (local copy):

| Conjunct | AFP lemma (line) | Correspondence |
| --- | --- | --- |
| `IsCompact G` | *geodesic_segment_topology* (661), `shows "compact G"` | Exact; AFP assumes `geodesic_segment G`, the frozen statement the stronger-named `SegmentBetween G x y`, which is the same notion with endpoints fixed. |
| `x ∈ G ∧ y ∈ G` | *geodesic_segment_endpoints* (313) | Exact (AFP's extra `G ≠ {}` follows). |
| `dist u v = \|dist x u - dist x v\|` | *dist_along_geodesic_wrt_endpoint* (528): `dist u v = abs(dist u x - dist v x)` | Exact up to `dist_comm`. |
| `∃ H ⊆ G, SegmentBetween H u v` | *geodesic_subsegment_exists* (615) | Exact, including orientation from the first point to the second (Conventions). |

`SegmentBetween`/`SegmentMap` (frozen, statement-reviewed) faithfully encode AFP *geodesic_segment_between* (line 251): `g 0 = x`, `g (dist x y) = y`, `isometry_on {0..dist x y} g` (as `dist (c s) (c t) = |s - t|` on `Icc 0 (dist x y)`), `G = g ` {0..dist x y}`. The statement review ctx_a7e4307ee4ca (wave 3) already passed this statement; the frozen statement is unchanged since the freeze.

Nit (non-blocking, attribution only): the `source:` header and Step 1 cite *geodesic_segment_dist* (line 335, `dist x a + dist a y = dist x y`) for the endpoint-coordinate identity, but the conjunct actually stated is *dist_along_geodesic_wrt_endpoint* (line 528); *geodesic_segment_dist* is not literally a conjunct. The node's `[filled]` Open-issues item and Step 1 name line 528 explicitly, so the reader is not misled. No change requested for acceptance.

Gouëzel–Shchur arXiv:1810.04579: these are elementary geodesic-segment facts used as background in that paper; I did not re-read the arXiv text for them (unchecked, not needed since the AFP lemmas are the stated source).

### 2. Proof inputs and frozen definitions: PASS

`proof_inputs: [GE-X-morse-SegmentMap]` is correct and necessary: the provider unfolds `SegmentBetween` (statement input) to `SegmentMap`. Each property used follows from the Lean bodies: `hc.1 : c 0 = x`, `hc.2.1 : c (dist x y) = y`, `hc.2.2` the isometry identity on `Icc 0 (dist x y)`; `G = c '' Icc 0 (dist x y)` from `SegmentBetween`'s body (consumed by `rfl` patterns).

### 3. Mathematical route (Proof section vs provider): PASS

I checked each step of the expanded Proof section against the provider:

- Continuity: `Metric.continuousOn_iff` with δ = ε, using `dist (c t) (c s) = |t - s| = dist t s`. Correct; compactness by `isCompact_Icc.image_of_continuousOn`.
- Endpoints: parameters `0` and `dist x y` lie in `Icc 0 (dist x y)` by `dist_nonneg`. Correct.
- `segmentMap_dist_left`: `dist x (c t) = |0 - t| = t` for `t ≥ 0`. Correct; gives `dist u v = |s - t| = |dist x u - dist x v|`.
- Subsegments: for `s ≤ t`, `c' r = c (s + r)` on `[0, t - s]`, range check `0 ≤ s + r ≤ t ≤ dist x y`; for `t ≤ s`, `c' r = c (s - r)` on `[0, s - t]`, range check `0 ≤ t ≤ s - r ≤ s`. Endpoint and isometry identities are verified correctly, and `H ⊆ G` by reparametrization. The degenerate case `s = t` is covered. This replaces AFP's Hilbert-choice *geodesic_segment_param* route with a direct one, which is a sound and simpler decomposition.

The prose Proof section matches the Lean proof step for step.

### 4. Public API and attribution: PASS

The exported lemmas `isCompact_of_segmentBetween`, `left_mem_of_segmentBetween`, `right_mem_of_segmentBetween`, `dist_eq_abs_sub_of_segmentBetween` and `exists_subsegment_of_segmentBetween` each carry one fact and a docstring naming the AFP lemma, and they follow Mathlib naming conventions (`_of_` hypothesis form). Technical helpers are `private`. The bundled `segmentGeometry` is a thin conjunction of them. The module docstring credits Gouëzel's AFP *Isometries.thy* (all five lemmas) and Gouëzel–Shchur. The frozen module's body is the one-line provider call. Minor nit: AFP has the theory in *Gromov_Hyperbolicity*, and the module docstring names both *Morse_Gromov_Theorem* and *Gromov_Hyperbolicity / Isometries.thy*, which is acceptable.

### 5. History / chronology: PASS

`git log` of the node, frozen and provider files up to the candidate: statement 291ce0483 → review publication 0681feb39 → freeze abe62537f → expansion 7ab7d3528 → provider 1e129562c → link 34784d9b8. The provider does not predate the freeze (`git merge-base --is-ancestor abe62537f40c 1e129562cc19` succeeded). `git diff abe62537f40c 34784d9b8` on the frozen module only adds the provider import and replaces the body with the provider call. The statement is unchanged.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-X-morse-SegmentGeometry | **PASS** (unconditional) |

## Not checked

- I ran no Lean compile, no full build and no axiom audit. I relied on the integration manifest for `proved`, holes, linters and fingerprints. The full build and axiom check (remote_verify.py) remain the coordinator's.
- I did not re-read the arXiv:1810.04579 text (see Finding 1).
- The live AFP mirror at GitHub was not fetched; I compared only against the local Lead 8 copy (hash above).
- Per the Task, I did not append a Review-log line to the node; the coordinator publishes it. The proposed line is:
  `- 2026-12-14 | reviewer: ctx_313a699af6ec | scope: acceptance | verdict: pass | campaign/reviews/lead-21-segment-geometry-acceptance.md`

## Name check

I ran the name check on this report from `formalization_Yangyang/` with `timeout 1800`: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-21-segment-geometry-acceptance.md --import GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry GrassmannianYangyang.Library.Hyperbolic.SegmentGeometry`. Result: `OK check-names: 1 file(s), 12 distinct name(s), 12 found in sources, 0 by Lean probe, 0 unresolved` (exit 0). Log: `formalization_Yangyang/.lake/logs/lead21-segment-geometry-acceptance-checknames.log`. The first run, from the repository root without the imports, left 21 names unresolved. Isabelle lemma names written as code spans caused part of that, and the source scan found nothing from that directory. I changed the Isabelle names to italics and reran. Before the run, `pgrep -x lean | wc -l` reported 1.
