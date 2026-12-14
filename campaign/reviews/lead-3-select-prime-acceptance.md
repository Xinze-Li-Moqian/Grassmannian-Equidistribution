# Acceptance review: GE-S3-select v1 (density)

- Reviewer: Dispatch `ctx_266e1feed8a4`, task `task_fee11d23f0df`, Orca session `orca_session_id:0136ab00-ea35-4e71-9b36-5300af998abf`; agent claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance. I authored nothing in the density package, made no proof contribution and wrote no scratch Lean.
- Date: 2026-12-14
- Candidate: `cac088e266dfe3bff6a477aa4097a8014bd8ce0d` (branch formalize-thm11, "Lead 3: publish GE-S3-select scoped integration manifest")
- Verdict: **GE-S3-select: PASS, conditional on external stubs GE-T2.11, GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-symplecticReturn.** It is not complete, and it must not be marked audited while any of these stubs remains.

## Receipts

The hashes below come from `campaign_ops.py receipt-hashes --commit cac088e266dfe3bff6a477aa4097a8014bd8ce0d ...`, run on the committed blobs:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S3-select.md | 5bf9659ae0d174423bc25c36018cf640ac06ce69dc38a2caa93acb69154d37bb |
| campaign/reviews/lead-3-select-prime-integration.json | 094f1428f21802886065f94309cea34a9a55eae53a264e29a556a29fbba71223 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelectPrimeMark.lean | d08a9b07e8268897add2f6af51bc25d0f34db043d2f846cf4dc10fdad8542f6e |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SelectPrimeMark.lean | 3212aa0271fe457cde849eab1b4d380f526c4e3f1ea503abe21b130072ef899b |
| formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SelectJetsContact.lean | ac7eb0f50ccdf7c5ee2785bbce51045ebf446b41bc6739641888c6b256233112 |
| formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SelectJetsFlowBox.lean | 72de3dd6f42e2f916d0a1d3452856ecc9f9f54abf49a9da488ea6b8726050e29 |
| formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SelectJetsRealization.lean | f2d106b2dcbec66a4ba777dc10e455dceb4bfd7a798d1fd54d43db996c4bad33 |
| formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SelectJetsTransverse.lean | d192a08c29b8ee60e15216c9037d252e8f46cabc3b4ea276b672a80fa2480395 |
| paper/sections/03-conjugate-points.tex | 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8 |
| campaign/reviews/density-expansion-selection-and-c2.md | 92eb68d0c65612320cd0866fbbca7ab4fc01ed15cac813356a830cd307ece037 |

- The node sha256 matches the brief. All six module hashes and the node hash equal the `file-hashes` entries of the integration manifest (schema `campaign-integration-manifest/v2`, verdict PASS, `failed: []`).
- The manifest's `file-hashes` check records commit `de59e3f5a`, but the manifest header names `830e6dc7a`. `git diff --stat de59e3f5a 830e6dc7a` touches only `blueprint/nodes/GE-L3-local.md` and `Frozen/Paper/LocalHyperbolicCycle.lean`. `git diff --stat 830e6dc7a cac088e26` adds only the manifest itself. My hashes at the candidate match the manifest, so this mismatch is harmless.
- I confirmed with `git status` that none of the reviewed node or module files has uncommitted changes in the checkout.

## Checker and conditional status

I ran `check_blueprint.py --root ../blueprint --lean GE-S3-select` from formalization_Yangyang. It exited 0, and the log is at `formalization_Yangyang/.lake/logs/select-prime-acceptance-lean.log`. It reports:

`OK   GE-S3-select: proved, conditional on external stub(s) GE-T2.11, GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); unused proof_inputs ['GE-L2.12', 'GE-T2.11']`

The two other warnings in that log are about constitutional launches unrelated to this node.

**The stub list matches the manifest's `conditional_on` exactly.** I traced each stub to a direct input that the proof actually uses by running `--lean` on those inputs:

| Input used in the proof | Stubs it inherits |
| --- | --- |
| GE-S1-generic (`genericBase`) | GE-X-liStaffa |
| GE-S3-selectJets (`selectGenericJets`) | GE-T2.11, GE-X-symplecticReturn |
| GE-S2-closed (`closedNoConjugate`) | GE-X-morseIndex |
| GE-L2.3 (`indexCriterion`) | GE-X-morseIndex |
| GE-C3.2 (`conjugateMember`) | GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-morseIndex |
| GE-S3-baire (`smoothBaire`) | none (proved) |

The union of these is exactly the eight listed stubs.

- The unused input GE-L2.12 inherits only GE-X-symplecticReturn, which already comes in through GE-S3-selectJets. Dropping the edge would therefore not change the label.
- Each of the eight stubs is `external: true` and `statement-frozen`, and the last statement-review verdict on each is pass:
  - GE-T2.11, GE-T2.8, GE-X-blpExpansion and GE-X-blpSmoothProjection: literature-seven-statement-v2.
  - GE-X-liStaffa: literature-eight-statement-v1.
  - GE-X-liouville: GE-X-liouville-statement.
  - GE-X-morseIndex: GE-X-morseIndex-statement.
  - GE-X-symplecticReturn: dynamics-symplectic-return-statement-v3.

  I did not repeat those source reviews.

**No new holes.** Running `grep -nE '\b(sorry|admit|axiom)\b'` over the frozen module, the provider and the four SelectJets helpers finds nothing (grep exit 1). This agrees with the manifest's `holes` PASS. The proof uses no `sorry` beyond the registered stubs, so neither the provider nor the link adds a hole.

## Chronology and freeze integrity

- The node was frozen at `cc6c1261a` (2026-12-13 20:12), after the statement review by ctx_139ee486ebd4. That review's verdict was committed earlier, at `776aafe4e`.
- The expansion review by ctx_aad9ef20ea61 (verdict commit `a0e037048`, 21:34) precedes the provider's first commit.
- The provider was first committed at `26fea2c4a` (21:54) and the helpers at `ee4f40a5c`. `git merge-base --is-ancestor` confirms that the freeze commit is an ancestor of both, so neither the provider nor the helpers predate the freeze.
- The link commit is `9daccda48`.
- `git diff cc6c1261a cac088e26` on the frozen module shows only two changes: the added `import GrassmannianYangyang.Provider.Paper.SelectPrimeMark`, and `by sorry` replaced by `Provider.selectPrimeMark U hu hn`. The statement is byte-identical, and the live fingerprint is `n1:0000000030ecbc6e` (manifest fingerprints check: recorded = live).

## Source fidelity

The source is paper/sections/03-conjugate-points.tex:208–227.

- The paper takes a nonempty relatively open U ⊂ C and chooses g₀ ∈ U in two residual sets: the one from Section 2 (generic jets and transversality) and the Li–Staffa one (a base-equidistributed sequence).
- By Cor. negative and (index) it obtains a periodic z and a test f with negative index (inventory item Unlabelled-P3-220, lines 220–222).
- It keeps the test fixed, so the inequality holds near (g₀, z) in the C² metric and initial-vector topologies. The interval may span several periods.

The frozen `selectPrimeMark` says this:

- It takes U open in `SmoothMetric B M` that contains some h with conjugate points. This is equivalent to the paper's hypothesis because C is open.
- It returns h ∈ U with `¬NoConjugatePoints h`, `GenericJets h` and `h.TransverseIntersections`.
- It returns a `MarkedOrbit` a with `a.period = minimalPeriod`, which is the prime mark the paper uses at line 229 ff.
- It returns a smooth compactly supported b : ℝ → ℝ with `normalIndex h a.point b < 0`. The support is not restricted to one period, which matches "may span several periods".
- It returns V ∈ 𝓝 a.point such that, eventually in the chart-C² neighbourhood filter of h, `normalIndex k (radial h k z) b < 0` for all z ∈ V. This is the product C² × initial-vector neighbourhood, with initial vectors transferred by the radial map.

The statement had already passed review, and I found nothing that contradicts that verdict.

## Proof route: step-by-step comparison with the node and the expansion

1. **Residual intersection inside U ∩ C.**
   - The provider sets C to the complement of `{NoConjugatePoints}`, which is open by `closedNoConjugate.isOpen_compl` (GE-S2-closed).
   - It sets W 0 = P, the `genericBase` set (`∀ᶠ … residual, ∃ γ, ProjectedEquidistributed …`), W 1 = Q, the `selectGenericJets` set (`GenericJets ∧ TransverseIntersections`, residual), and W n = univ for n ≥ 2.
   - Conjunct `.2.2` of `smoothBaire (U ∩ C) _ hn W hW` gives `(U ∩ C ∩ ⋂ W).Nonempty`.
   - Each frozen input states exactly the case used: `smoothBaire` takes an open nonempty set and residual W n, and `hn` is literally the nonemptiness of U ∩ C. This matches Step 1 and the approved expansion. **PASS.**
2. **Conjugate member and prime phase.**
   - `conjugateMember h γ hhC hγ` gives n with `HasConjugatePoints h (t ↦ baseProjection h (geodesicFlow h t (γ n).point))`.
   - a := `(γ n).primitive`. The provider rewrites with `Flow.PeriodicTrajectory.point_primitive`, so the initial point, and with it the conjugate-points property, is preserved. `period_primitive` gives `a.period = minimalPeriod a.point`. This is the phase-preserving primitive choice of Step 2.
   - The first conjunct of `indexCriterion` (`conjugate g z ↔ negative g z`) at (h, a.point) gives b with `ContDiff ℝ ∞ b`, `HasCompactSupport b` and `normalIndex h a.point b < 0`. The b lives on all of ℝ, and its support is kept. **PASS.**
3. **Product C² neighbourhood with the same test.**
   - The second conjunct of `indexCriterion`, at (h, a.point, b), gives `∀ᶠ p in 𝓝 (h, a.point)`, `normalIndex p.1 (radial h p.1 p.2) b < 0`, under the topology `chartC2Topology` on the metric factor.
   - `mem_nhds_prod_iff` extracts a rectangle K × V. V is the sphere neighbourhood, and K gives the eventual quantifier in `@nhds G (chartCkTopology 2) h`.
   - The provider uses `chartCkTopology 2` while the input uses `chartC2Topology` (an `abbrev` in TauCeti Riemannian/Topology.lean:309). The checker reports the module as proved, so the two elaborate to the same thing.
   - The same b is transferred to nearby k through `radial h k z`, exactly as in the frozen claim. **PASS.**

The API is sensible. The provider is 55 lines, uses only frozen inputs, and introduces no new definitions or instances. The SelectJets helpers belong to the accepted child GE-S3-selectJets and are reached only through its provider. I found no issue with clarity or quality; the manifest's single file-length lint warning is on SelectJetsFlowBox.lean, which is not in this node's own proof.

## Graph dependencies compared with actual proof dependencies

| proof_inputs entry | Used in the provider? |
| --- | --- |
| GE-S3-baire | used: `smoothBaire` |
| GE-S1-generic | used: `genericBase` |
| GE-C3.2 | used: `conjugateMember` |
| GE-L2.3 | used: `indexCriterion` .1 and .2.1 |
| GE-S2-closed | used: `closedNoConjugate` |
| GE-S3-selectJets | used: `selectGenericJets` |
| GE-D1-base, GE-D1-projected, GE-D1-normal, GE-D1-jacobi | used: definitions `baseProjection`, `ProjectedEquidistributed`, `areaProbability`, `HasConjugatePoints` |
| GE-T2.11 | **not used directly.** It is inherited through GE-S3-selectJets, which is the registered Contreras chart-to-flow child mentioned in the node's Open issues |
| GE-L2.12 | **not used**, directly or in the label |

## Findings

- **F1 (nit, non-blocking).** GE-L2.12 and GE-T2.11 are listed as proof inputs but the proof does not use them directly. GE-T2.11 still reaches the proof through GE-S3-selectJets, and GE-L2.12 adds no stub of its own. Removing both edges, or annotating them, would make the graph match the proof. Neither choice changes the conditional label or the fingerprint.
- **F2 (informational).** The manifest's `file-hashes` commit (`de59e3f5a`) differs from its header commit (`830e6dc7a`). As explained under Receipts, the intervening commits do not touch the files reviewed here.
- `config-pins` passed in the manifest; the only note is the `../formalization` path dependency. No standing path-package disposition was needed.

## Not checked

- I did not run a full build, `remote_verify.py` or an independent axiom print. I relied on the checker's `--lean` result and the manifest's `lean`, `holes` and `joint-import` checks.
- I did not re-review the source fidelity of the eight external stubs; I relied on their recorded statement-review passes.
- I did not inspect the internals of the SelectJets helper modules, which belong to the accepted GE-S3-selectJets.
- I did not compile anything myself.
- I did not read the upstream definitions of `Flow.PeriodicTrajectory.primitive`, `point_primitive` and `period_primitive` beyond their names and the use the provider makes of them.

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S3-select | **PASS**, conditional on exactly GE-T2.11, GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-symplecticReturn. Not complete, and not to be audited while any stub remains. |
