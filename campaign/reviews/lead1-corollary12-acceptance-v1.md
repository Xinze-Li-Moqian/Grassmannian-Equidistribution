# GE-C1.2 v1 acceptance review

Verdict: **PASS** for GE-C1.2 (Corollary 1.2, smooth closing at the exact vector), conditional on the 17 external stubs listed below and not complete. The pass also depends on GE-T1.1 being accepted; see Finding 6.

## Identity and provenance

- Reviewer: Claude (`claude-opus-5-5`, effort medium), role reviewer, stage acceptance. Task `task_262af024df8a`, Dispatch `ctx_4df7713e1219`. I am an independent session and authored nothing in the closing package.
- Assigning lead: Lead 1 (source Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`, Run `run_9f77944b8d22`).
- Reviewed candidate: `e72f9e6131aa16530e3fa234dc64f15283c19151` on `formalize-thm11`. None of the reviewed files below differ from it in the working tree.

## Reviewed bytes

Output of `campaign_ops.py receipt-hashes --commit e72f9e6131aa16530e3fa234dc64f15283c19151 ...`:

```text
commit e72f9e6131aa16530e3fa234dc64f15283c19151
sha256 fa6b35fc822a16822ce21bdfca3c69bdc167d1958d3ae21e735f52ab3e271c89  blueprint/nodes/GE-C1.2.md
sha256 ac384524bd7f668a0f729b21d2699735df6bddd39033c0f038991f1011793af4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Corollary12.lean
sha256 40d4fdcd0baf35d7cfa6da3f5489d421cf03b7b66834248c75fb97a3c2a34305  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Corollary12.lean
sha256 7938c4928417b058aff28339e4d986a28a8b6f1728f5540afe814a7d637519c7  campaign/reviews/lead1-corollary12-link-v1.md
sha256 d9ef050bf2475eb83a02bceb0f40af4f05dc48376d1c3b8ee141ac9949d48836  campaign/reviews/lead1-corollary12-integration.json
sha256 f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex
sha256 22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734  audit/CLOSING_LEMMA.md
```

The provider hash matches the one recorded in the linkage request (`40d4fdcd…`). The node and frozen-module hashes differ from the request's `9db26d890` values (`778b4f7d…` and `2ada294c…`). That is expected: the linkage commit `64bc384d3` added the provider import, the provider body and the status change after the request was written.

## Findings

1. **Statement fidelity.** Compared with overleaf/sections/01-introduction.tex:48–58:
   - The surface hypotheses are `finrank ℝ B = 2`, a compact Hausdorff second-countable connected smooth manifold, and no orientability assumption.
   - `g : SmoothMetric B M` is $g\in\mathrm{Met}^\infty(M)$ and `z : UnitSphere g` is $(x,v)\in S_gM$.
   - The conclusion gives `k : ℕ → SmoothMetric`, with `Tendsto k atTop (𝓝 g)` in the all-orders chart topology ($g_j\to g$ in $C^\infty$).
   - It gives `0 < T j` and `(k j).inner x v v = 1`.
   - It gives a unit vector `u : UnitSphere (k j)` with `u.val = z.val` and `geodesicFlow (k j) (T j) u = u`. This is exactly $\varphi^{g_j}_{T_j}(x,v)=(x,v)$, with the same footpoint and velocity in the same tangent bundle.

   The statement is faithful. The two constitutional statement reviews passed before the freeze. Between the freeze `4d31009c15c0` and the candidate, the frozen module changed only by the private provider import and by `by sorry` becoming `Provider.corollary12 g z`. The statement text is unchanged, as `git diff` shows.

2. **Periodicity after flowing each marked vector.** `densePeriodicMetrics` writes a point of the orbit as `geodesicFlow h t p`. It then uses `Flow.apply_comm` and `PeriodicTrajectory.apply_period`. `MarkedOrbit` is `(geodesicFlow g).PeriodicTrajectory`, which has the fields `period_pos` and `apply_period`; I checked this in TauCeti `Dynamics/Flow/ClosedOrbit.lean:320`. This proves $\varphi_T(\varphi_t p)=\varphi_t p$ with the mark's positive period. Correct.

3. **Density of periodic vectors through the line projection.** The union of projected orbits is dense by the density clause of the frozen `theorem11`. That union is contained in `lineProjection h '' P_h`, so `Dense.mono` applies. `denseDirections` is then used in its exact frozen form: density of the image of $P_h$ under `lineProjection` implies density of $P_h$. Correct.
   - The route differs from the audit, and the difference is legitimate. audit/CLOSING_LEMMA.md:41–48 derives density from Liouville full support plus equidistribution and time reversal. The provider uses the density clause, which is part of the source Theorem 1.1 ("tangent-line lifts of closed geodesics are dense") and part of its frozen statement.
   - The time-reversal step is inside GE-S1-directions, which has passed its own statement and acceptance reviews.

4. **Baire intersection.** `smoothBaire U hu hn (fun _ ↦ R) (fun _ ↦ hR)` is used with the constant family $W_n=R$. Here `hR` is the residual-filter statement of `theorem11`, so membership in `residual G` holds by definition. Taking the index-0 member of the intersection gives an element of $R\cap U$. So $\{h : P_h \text{ dense}\}$ meets every nonempty open set, which is the hypothesis of `approximatePeriodicMarks` exactly. Correct. This matches audit lines 50–51: smooth metrics form a Baire space.

5. **Common tail and exact return at the original vector.**
   - `approximatePeriodicMarks g _ z` gives $h_n\to g$, marks $w_n\in S_{h_n}M$ with $w_n\to z$ in $TM$, and $T_n>0$ with $\varphi^{h_n}_{T_n}w_n=w_n$.
   - `realizeTangentJet` is applied to `z.val`, using `g.unit_ne_zero z` for $v\neq0$. It returns diffeomorphisms $F_n$ with chartwise $C^\infty$ convergence to the identity, and eventually `tangentMap F_n z = w_n`.
   - One shift `tail n = n + N` is composed into all four sequences: metrics, marks, diffeomorphisms and periods. Convergence of $h$ and $w$ transfers through `Tendsto.comp` with `tendsto_add_atTop_nat`. The chart conditions transfer through `htail.eventually` for both the eventually-maps-to clause and each uniform $k$-th derivative clause.
   - The tangent equality now holds at every index (`hN (n+N) (le_add_left)`). The period hypothesis is `ht (tail n)`.
   - `k n` is the TauCeti pullback `(h' n).pullback (F' n) …`. `ContMDiffRiemannianMetric.pullback_inner` gives the pullback identity `hp` that GE-S1-pullback expects.
   - `pullbackPeriodicMarks` returns $k_n\to g$, $(k_n)_x(v,v)=1$, and a unit vector equal to `z.val` that returns at time `T' n`. The positive period comes from `(ht (tail n)).1`.

   This is the audit's construction (lines 53–87) with the explicit bump-function diffeomorphism factored into GE-S1-jet. Correct.

6. **Frozen inputs: exact cases.** Each cited frozen input is used in exactly its frozen form:
   - `theorem11`: the residual clause and the density clause.
   - `smoothBaire`: the third conjunct.
   - `denseDirections`, `approximatePeriodicMarks`, `realizeTangentJet`, `pullbackPeriodicMarks`.
   - The definitions GE-D1-orbit, GE-D1-line, GE-D1-lines, GE-D1-law and GE-D1-projected. They appear in `R` because they appear in `theorem11`'s statement. They were added to `proof_inputs` at `9db26d890`.

   Statuses of these inputs:
   - GE-S1-approx, -directions, -jet and -pullback each have a passed statement review (`closing-helpers-statement-v1.md`) and a passed acceptance review in their node logs.
   - GE-S3-baire and all the D1 definitions are audited.
   - **GE-T1.1 is only `formalized`.** Its log shows statement and expansion passes but no acceptance. Every proof step of GE-C1.2 relies on its frozen statement, which passed two constitutional reviews, so the corollary's proof is correct relative to that statement. Acceptance of GE-C1.2 nevertheless rests on GE-T1.1's proof being accepted later. This is the outstanding dependency.

7. **Chronology.** History of the node, frozen and provider files:
   - `58be8bcaa`: statement.
   - `4d31009c1`: freeze.
   - `268197b76` and `255fd50ab`: Baire proof input and expansion.
   - `56755df02`: provider first added.
   - `9db26d890`: proof-input update.
   - `64bc384d3`: link.

   The provider was first committed after the freeze (`git merge-base --is-ancestor 4d31009c15c0 56755df020` succeeded). It defines one helper, the `private` `densePeriodicMetrics`, and no package-only helper module. The integration check `provider-chronology` also passes.

8. **Linkage and integration evidence.**
   - The contract log `formalization_Yangyang/.lake/logs/lead1-corollary12-contract.log` contains exactly `'GrassmannianYangyang.corollary12' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`. Its source `Lead1Corollary12Contract.lean` restates the frozen theorem verbatim with `Provider.corollary12 g z` as the body. `sorryAx` comes only from inherited frozen stubs.
   - The integration manifest `campaign-integration-manifest/v2` was generated at commit `1c4c75058`, PASS with `build: false`. Its `lean`, `fingerprints`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `quality`, `joint-import` and `holes` checks all pass. The `holes` check confirms no `sorry`, `admit` or `axiom` in the package's modules outside frozen stubs, so the provider introduces no new stub.
   - The import-closure note says the two Corollary12 modules are not imported by the root `GrassmannianYangyang`. They are therefore built and axiom-checked only through the full milestone build, as the note itself states. This is a scope limit, not a defect.
   - I reused this evidence and ran no Lake build.

9. **Cited names.** From `formalization_Yangyang`, I ran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead1-corollary12-link-v1.md ../blueprint/nodes/GE-C1.2.md --import GrassmannianYangyang.Frozen.Paper.Corollary12 GrassmannianYangyang.Provider.Paper.Corollary12`. It exited 0 with `OK check-names: 2 file(s), 12 distinct name(s), 12 found in sources, 0 by Lean probe, 0 unresolved`. The log is at `formalization_Yangyang/.lake/logs/lead1-corollary12-acceptance-checknames.log`. Run from the repository root, the same command reports the names as unresolved, because the tool resolves names against the wrong Lake project there. That is an artefact of the working directory, not a finding.

10. **API and clarity.** The provider is short and follows the node's three steps one-to-one. It names the residual locus `R` locally and reindexes with one shift. The node's Lean correspondence section describes it accurately. The open-issues note is accurate: there is no reference-edition proof (Overleaf line 59 is a placeholder), and the audit supplies the proof. No issues.

## Conditional closure shown by the evidence

GE-C1.2 is proved modulo exactly these 17 external stubs, all marked `external: true` and `statement-frozen` in their node files:

GE-S4-Bonahon, GE-T2.10, GE-T2.11, GE-T2.8, GE-X-abbondandoloMajer, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-contrerasOliveira, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-swCriterion, GE-X-swOperator, GE-X-symplecticReturn, GE-X-whitneyApproximation, GE-X-whitneyEmbedding.

This list equals the integration manifest's `conditional_on.GE-C1.2`. The corollary is not complete and cannot be audited while any of these stubs remains. As noted in Finding 6, it also depends on GE-T1.1, which is still at `formalized` and not yet accepted.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-C1.2 | PASS (conditional on the 17 stubs above; not complete) |

## Not checked

- Source fidelity of the 17 external stubs' own frozen statements. They belong to other packages and carry their own reviews.
- The proof of GE-T1.1 and the providers of GE-S1-* and GE-S3-baire. Those have, or await, their own acceptance reviews.
- I ran no Lake build or compile myself. The compile, axiom and quality results are reused from the logs cited above.
- The remote milestone build.
