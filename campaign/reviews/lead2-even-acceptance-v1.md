# Acceptance review: GE-S1-even (EvenTests), package main, v1

- Date: 2026-12-14
- Reviewer identity: `ctx_8665554846ba` (Dispatch). Orca task `task_6d439cf8452f`, session `orca_session_id:891c7f69-00bb-4242-81b0-98e858636798`.
- Actual agent / model / effort: claude / claude-opus-5-5 / medium (role reviewer, stage acceptance).
- Independence: I authored nothing in package main. The recorded authors are codex (Statement lead: frozen module and expansion 326da83d5) and antigravity (Lead 2: provider). The package went to a Claude reviewer per msg_afaf9096cd37 and msg_6958462ff480.
- Reviewed candidate commit: `860e9bc7d100830f5a1237d12e80e550a8b7ff88`. It is an ancestor of main HEAD 61949131f861 and of the checkout HEAD 470edc4a3a94.

## Verdict

**GE-S1-even: PASS (unconditional).** The integration manifest has `conditional_on {}`, `holes` PASS and `lean` `proved`. There are no external stubs.

## Hashes

Output of `campaign_ops.py receipt-hashes --commit 860e9bc7d100830f5a1237d12e80e550a8b7ff88 ...`, pasted from the command:

```
sha256 5c57b35bb09571c0fd59678704d8b534a002d193fbbca58cf6cac3d1b1616d53  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EvenTests.lean
sha256 22afdde1aabfa4a28427e7c74cac87fbca857622d5c8e54acc307b8dbaf216f9  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/EvenTests.lean
sha256 11e40f1ea95427d0e5ffea84fe1b4fa2323ee82b71b256e99e13db84fcb0bef3  blueprint/nodes/GE-S1-even.md
sha256 868557922388ceec75e9c431115a6f62fe03ddc69c9457d879d12fa92ee35d9a  campaign/reviews/lead2-even-integration-v1.json
```

These equal the hashes in the Task.

## Mechanical status (reused, not repeated)

- Manifest `campaign/reviews/lead2-even-integration-v1.json`: schema `campaign-integration-manifest/v2`, verdict PASS, `failed []`, `conditional_on {}`.
- The manifest checks passed: `lean` (GE-S1-even: `proved`), fingerprints, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes and config-pins.
- The manifest was generated at `d1d2c1df1`. `git diff --stat d1d2c1df1 860e9bc7d` touches only `GE-X-RHW.md`, `Frozen/Paper/ExternalRHW.lean` and the manifest itself. None of the reviewed files changed.
- `check_blueprint.py --check-names campaign/reviews/lead2-even-integration-v1.json`: `OK ... 0 name(s) resolved, 0 unresolved`.

## History and chronology (git log on the node, frozen and provider files)

- `b81978077`: the frozen statement was first committed, with `sorry`.
- `f40d35f3d`: the statement review was published (ctx_7f92fae9ca38, PASS).
- `4d9e18eb1` (10:11:22): freeze.
- `02194194d`: GE-T1.1 was dropped from the proof inputs. This is consistent with the hypothesis being projected convergence itself.
- `326da83d5` (10:11:53): expansion.
- `1e206929d` (10:17:32): the provider was first committed, after the freeze.
- `1451655e7` (10:20): the frozen module changed only by `import Provider.Paper.EvenTests` and `by sorry` → `Provider.evenTests g a h`. The statement text is byte-identical apart from that.
- The provider does not predate the freeze, so the history check passes.

## Source fidelity

The source is `paper/sections/01-introduction.tex:83-91`: "for φ∈C(S_gM) one takes H(x,[v])=(φ(x,v)+φ(x,−v))/2 in (eq:grassmannian)". The ingredients are `eq:grassmannian` (lines 36-42) and Λ_g from `eq:liouville`.

1. **Hypothesis.** The hypothesis is `ProjectedEquidistributed a (lineProjection g) (lineProbability g)`.
   - It unfolds (Projected.lean:23) to: for every H ∈ C(Y,ℝ), (∑_{j≤n} ∫_0^{T_j} H(q(φ_t γ_j))dt)/(∑_{j≤n} T_j) → ∫H dΛ.
   - This is exactly eq:grassmannian. MarkedOrbit is a periodic trajectory of the unit-speed geodesic flow, so T_j is the arclength ℓ_g(γ_j). Indexing from 0 instead of 1 changes nothing.
   - The statement does not assume genericity. It derives the S_gM statement from the line conclusion of Thm 1.1. That matches the source's "Indeed ... one takes H" and the node's "for each metric and sequence in Theorem 1.1", and it is no weaker.
2. **First conjunct.** It says the period-weighted `weightedProbability` of `symmetrizedOrbit (reversal g) (a i)` over `range (n+1)` tends weakly to `liouville g`.
   - `weightedProbability` is ∑ ofReal(T_i/∑T)·μ_i.
   - `symmetrizedOrbit` is the midpoint of the orbit probability and its reversal image.
   - Integrating a continuous f therefore gives (∑_j ∫_0^{T_j} (f+f∘R)/2)/∑T. These are the paper's cumulative laws counting both orientations with equal weight, and the convergence is weak convergence on S_gM. This is faithful.
3. **Second conjunct.** For every f ∈ C(S,ℝ) there is an F ∈ C(Y,ℝ) with F∘q = (f+f∘R)/2 and ∫F dΛ = ∫f dm_g.
   - q is surjective (`line_surjective`), so F is unique. The existential is therefore equivalent to the node's "its line-space descendant has integral ∫f dm_g". This is faithful.
4. **Frozen definitions behind the properties used.**
   - `lineProbability g` is `g.grassmannianProbability`, which is `g.liouville.map g.line` (Liouville.lean:42). This matches "Λ_g is the image of Liouville probability".
   - `liouville` is the mixture of normalized area with the angular law, matching dm_g = dA/A·dθ/2π.
   - `reversal` is fibre negation, and `lineProjection` forgets orientation.
   - Each property the proof attributes to these definitions follows from their bodies: `line_reverse`, `line_eq_iff`, `reverse_involutive` and `liouville_reverse` (through `angularLaw_reverse`).
5. **Conventions.** The surface conventions hold: `finrank B = 2` with compact, T2, connected and second-countable M, and no orientability assumption. `Nonempty M` for `lineProbability` comes from `ConnectedSpace`.

No package-internal frozen children exist. The proof inputs are empty, and the provider helpers are `private` lemmas with no frozen surface.

## Mathematical route and API (provider read in full)

- **`descend_even_test`.** It shows f⁺ is constant on q-fibres using `line_eq_iff` (same vector or reverse) and involutivity. q is a quotient map because it is a closed continuous surjection from a compact space (`sphere_compact`). F is induced by `Classical.choose` and is continuous by `IsQuotientMap.continuous_iff`. Then ∫F dΛ = ∫f⁺ dm_g by `integral_map_probability`, which equals ∫f dm_g by `liouville_reverse`. This matches node Steps 1-2.
- **`period_mul_integral_symmetrizedOrbit_eq`.** It shows T·∫f d(symmetrizedOrbit) = ∫_0^T F(q(φ_t x))dt. It goes through `integral_midpointProbability`, `symmetrizedOrbit_map` (q∘R = q) and `period_mul_integral_projection`. This matches Step 3.
- **`evenTests`.** It uses `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`. Bounded continuous tests on a compact space are continuous maps. It applies the hypothesis at F, rewrites the limit with the second conjunct, and identifies the sequence termwise through `integral_weightedProbability`. This matches Step 3, and the route is correct.
- **API.** The theorem reuses library declarations and does not duplicate them. It has no new public surface beyond the frozen target, and its hypotheses are minimal.

## Findings

Neither finding blocks acceptance.

- **F1 (nit, node clarity).** The node's `## Lean correspondence` still opens "Partial. The cited declarations cover ingredients only." while its last bullet names the provider that proves the target. The coordinator could update the lead-in when it integrates. This does not change the statement, so it does not affect the freeze.
- **F2 (tooling observation, not a defect of this package).** `check_blueprint.py --check-names campaign/reviews/main-lineapplications-statement-v1.md`, the earlier statement review cited in the Review log, reports `FAIL ... 14 of 14 name(s) unresolved`.
  - The same run printed "NOTE no build output, so the Lean probe does not import" for this checkout.
  - I checked the names by `git grep` at the candidate commit. `halfTurn`, `evenTests`, `diskLimit`, `framedLaw_eq`, `integral_liouville`, `line_reverse`, `weightedProbability`, `symmetrizedOrbit_map`, `line_eq_iff`, `frameAtPoint` and `map_weightedProbability` are all declared in `formalization/` or `formalization_Yangyang/`. `Measure.real` is Mathlib.
  - So this is an artifact of the environment, not an unresolved name. A rerun from a built checkout would confirm it mechanically.
  - This report shows the same thing. `check_blueprint.py --check-names campaign/reviews/lead2-even-acceptance-v1.md` reported `FAIL check-names: 1 file(s), 31 distinct name(s), 1 found in sources, 0 by Lean probe, 30 unresolved` in this unbuilt checkout.
  - Every name it lists is either quoted from the provider and library files read above at the candidate commit (`Provider/Paper/EvenTests.lean`, `Orbital.lean`, `Projected.lean`, `Liouville.lean`, `SmoothMetric.lean`, `WeightedProbability.lean`), is one of the F2 names above, or is Mathlib (`ConnectedSpace`, `IsQuotientMap.continuous_iff`, `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`). That the full set compiles is shown by the manifest's `lean`/`joint-import` PASS, not by this tool run.

## Not checked

- No compile or axiom audit was rerun. I relied on the manifest's `lean`, `holes` and `quality` checks. The full build and axiom check stay with `remote_verify.py`.
- I did not re-verify the audited inputs GE-D1-* beyond the definition bodies quoted above.
- I did not check the paper's further consequence, "periodic directions are dense in S_gM". It is not part of this node.
- I did not review the other main nodes (GE-S1-curves, -disk, -frame, -generic, -smooth, GE-T1.1, -T1.3, -T1.4).
