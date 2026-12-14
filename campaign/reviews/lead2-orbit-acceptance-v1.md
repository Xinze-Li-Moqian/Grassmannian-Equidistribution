# Acceptance review: GE-S4-orbit (lead2-orbit-acceptance-v1)

- Reviewer: Dispatch `ctx_964452e39e76`, Task `task_4a1f00bf606d`; claude / claude-opus-5-5 / effort medium; role reviewer, stage acceptance. Authored nothing in the currents package.
- Date: 2026-12-14
- Candidate commit: `8473e1ba82815e822b8298013b6b8b9de3700999` (formalize-thm11). Its only change is the integration manifest; the manifest itself was produced at `03f40fc4472940a7adc787c66e801ef6dae6663e`. `git diff --stat 8473e1ba8` shows no working-tree changes to the node, frozen or provider files listed below.
- Verdict: **GE-S4-orbit: PASS, conditional on external stub GE-X-morseTracking only** (not complete, not auditable while the stub remains).

## Hashes

From `campaign_ops.py receipt-hashes --commit 8473e1ba82815e822b8298013b6b8b9de3700999 ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S4-orbit.md | fbf4b021c1a10503984beabcc096b1c6aa99d045ca4cee07c91ecfc5659ac99b |
| paper/sections/04-currents.tex | d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8 |
| campaign/reviews/lead2-orbit-integration-v1.json | 01fb6df89b8aad1358d6cc460f6bf62c286f855592c740849bd91dea7aaa1bdd |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitalCurrent.lean | b84f3a57e72828d3ced7da6ee099a147a7fe357042c3a3033547fb7dd87a46cd |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitalCurrent.lean | 294fe75b9a0ba55794ebfd1dc19eb3366a6efcd68cb1d2d06940488818863deb |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitalCurrent/PeriodicLift.lean | da26c9fc39562327fbe78a8f91d87e30f3fad46dbbc3a14fd96626146d9c02ed |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitalCurrent/Stabilizer.lean | f14d5bc0e272731878dace4aba6ef5fe9ceade8a4910733f9e8d553928782bb2 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitalCurrent/TransverseMeasure.lean | 69faa58bf6d4902e639f03806dbc86fd2e68f6dbaf1eddade5c1c82d23e5f58a |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedCurveCurrent.lean | c207a18c2a2c5c0782c9d0f3b66d04b7551539e0443b279480870d88210f6f4b |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean | 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4 |
| blueprint/nodes/GE-X-morseTracking.md | 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55 |

The manifest hash matches the one in the Task.

## Mechanical state (reused, not repeated)

- The manifest's `blueprint.err` log (`formalization_Yangyang/.lake/logs/integration-currents/20261214T074527Z/blueprint.err`) contains: `OK   GE-S4-orbit: proved, conditional on external stub(s) GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete); unused proof_inputs ['GE-S4-axes', 'GE-S4-lift', 'GE-S4-radon']`. Fingerprint check: recorded = live = `n1:0000000052a3b8fc`. I did not rebuild.
- I reran `check_blueprint.py --root ../blueprint --review GE-S4-orbit` from `formalization_Yangyang/` (exit 0, log `formalization_Yangyang/.lake/logs/acc-orbit-review.log`). It flags the division-by-zero convention and `Real.sqrt` for confirmation. Both are as intended. They only occur in the hyperbolic distance hypothesis, where z and w lie in the open unit disk. So (1−|z|²)(1−|w|²) > 0, the square root is positive and there is no division by zero.

## Findings

### 1. Source fidelity: PASS

Source, paper/sections/04-currents.tex:125–128: "For the orbital measure of a closed geodesic $\gamma$, each orientation contributes half the traversal multiplicity on every lift, giving $\mathcal C_g(\nu_\gamma)=c$, the current of its class."

Frozen statement (`GrassmannianYangyang.orbitalCurrent`):
- Hypotheses: g has no conjugate points (`NoConjugatePoints g`, the locus N). The auxiliary metric h is identified with the Poincaré disk through `e`, using the explicit 2·arsinh distance formula. `p` is the covering map. `deck` and `boundary` are the deck action on the closed disk and its circle restriction. M is a closed, connected, smooth surface. χ(M)<0 is implied by the hyperbolic disk structure of the universal cover, so it is not a separate hypothesis. This is acceptable.
- ν_γ = `Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure`. This is the equal forward/reverse mixture of the full-period orbital probability, scaled to total mass T. It includes all traversals of the marked orbit, as the node's "unnormalized" convention requires.
- Conclusion: if α is the class current (`closedCurveCurrent g o boundary).2 γ α`), then `(endpointCurrent g p hp).2.2 ν α`, which is 𝒞_g(ν_γ)=c. In the `closedCurveCurrent` body, α is m times counting measure on the distinct boundary translates of the fixed-point pair of a primitive b with b^m = δ^{±1}. This is the class current of the multiplicity-m closed curve.
- The "half per orientation" clause in the source is a feature of the proof, and the statement correctly leaves it out. It appears in Step 3 as the transverse weight m/(2n).

The statement passed its independent statement review (ctx_214295c735f2). Commit 073a98f2f only replaced `by sorry` with the provider term and added the private provider import. The fingerprint is unchanged. I found no fidelity issue.

### 2. Proof-route fidelity: PASS

I read the provider's main theorem (`Provider/Paper/OrbitalCurrent.lean:678–755`) and the statements of its key lemmas. The route follows the node's Proof Steps 1–4.

- **Step 1.** `rcases hα` extracts δ₀, `Represents`, primitive b, m>0, b^m=δ^{±1} and fixed ends a₀ and b₀. These come from the frozen class graph (GE-D5-class, GE-D4-curve). Orientation of the `Represents` disjunction is normalised to δ₁. `deck_action_props` builds the disk action with isometry, freeness, properness and countability. `exists_periodic_lift` (PeriodicLift.lean:218) produces the equivariant lifted line `act (δ₁^k) (c₀ t) = c₀ (t + kT)`. The ideal ends are then identified in `orbit_stabilizer_and_period` (Stabilizer.lean:662) through `identify_lift_endpoints` and `tendsto_of_diskDist_bounded`. This is the step's bounded-distance argument with the explicit disk metric, and it uses `uniformHyperbolicTracking` (GE-S4-track) for the two ideal limits.
- **Step 2.** `cyclic_ideal_stabilizer` shows the ideal stabilizer is ⟨b⟩. `actual_stabilizer_cyclic` gives `g_act = b^n` or its inverse, with n | m. The lemma also outputs `m = n*q`, `T = q*L`, L>0, the least-period flow return, and a no-reversal clause, which excludes orientation-reversing deck symmetries of the line. This matches T/L = m/n.
- **Step 3.** `orbitalCurrent_assemble` builds τ, the counting measure on the forward and reversed centered translates, with weight q/2 = m/(2n). Centering uses `exists_earliest_closest`. `coset_time_sum_eq_period_volume` checks local-sheet disintegration against T·symmetrized orbit. `period_mul_symmetrizedOrbit_apply` and `period_multiple_volume` handle the full period. Sigma-finiteness and default-extended measurability come from the countable deck group. Flow and reversal invariance of ν come from `symmetrizedOrbit_flow` and `symmetrizedOrbit_reversal`, scaled by T.
- **Step 4.** `fiber_count_eq_mul` gives the n-to-1 fiber of the unordered endpoint map over cosets. So the pushforward is 2n·(m/2n)=m times counting measure on the distinct ideal translates. The theorem closes with `hmap.trans hα_eq.symm`, which matches the class current exactly.

The argument is mathematically correct as written in the node. I spot-checked lemma statements, not every tactic proof. The kernel check is the compiler's job, and the manifest records BUILD and lint PASS.

### 3. Conditional stub closure: PASS (GE-X-morseTracking only)

- The checker reports exactly one stub, GE-X-morseTracking. It reaches the target through GE-S4-track (`uniformHyperbolicTracking`; GE-S4-track proof_inputs include GE-X-morseTracking). That module is imported by `OrbitalCurrent/PeriodicLift.lean`.
- The frozen stub `externalMorseTracking` faithfully states Gouëzel–Shchur, arXiv 1810.04579, Thm 1.1: a metric space with the Gromov-product δ-hyperbolicity condition (x,z)_w ≥ min((x,y)_w,(y,z)_w) − δ, a (λ,C)-quasi-geodesic f on [a,b] with λ≥1 and C≥0, a geodesic segment c parametrised isometrically on [0, d(f a, f b)] from f a to f b, and the conclusion Hausdorff distance ≤ 92λ²(C+δ). It has its own statement PASS (ctx_5a844ccc4a16). Because f is quasi-geodesic, both images are bounded, so Mathlib's `hausdorffDist` is the true value here and does not fall back to 0.
- A grep for `sorry` and `axiom` in the four provider modules found no matches.

### 4. Chronology: PASS

- The node was frozen at 3200dc063 (2026-12-13 22:24) after the statement review. The expansion review was published at ce307b233 (2026-12-13 23:34).
- The provider's four modules first appear at 37cc0a997 (2026-12-14 02:43). `git log` of the provider paths shows only this commit. The provider does not predate the freeze or the expansion review.
- The frozen file changed after the freeze only at 073a98f2f, which linked the proof (shown above). The statement is unchanged.

### 5. Lean names: PASS

Every Lean name cited in the node's Lean correspondence exists in the candidate blobs with the stated module: `exists_periodic_lift`, `deck_action_props`, `orbit_stabilizer_and_period`, `exists_earliest_closest`, `coset_time_sum_eq_period_volume`, `fiber_count_eq_mul` and `Provider.orbitalCurrent`. The `--check-names` run on this report is recorded under Commands below.

One node-text inaccuracy, non-blocking: the Lean correspondence lists `exists_earliest_closest` under `PeriodicLift.lean`, but it is declared in `OrbitalCurrent/TransverseMeasure.lean:30`. The name is correct; only the module attribution is wrong.

### 6. API and decomposition (non-blocking observations)

- **(a) Unused proof inputs.** `proof_inputs` lists GE-S4-axes, GE-S4-lift and GE-S4-radon, and the checker reports all three as unused. Steps 2 and 3 cite axes ("as in the axis counting argument") and lift (least-closest-point centering) as models. The provider instead re-proves local analogues (`cyclic_ideal_stabilizer`, `exists_earliest_closest`). GE-S4-radon is not cited by any step. This is duplication, not an error. The lead should either drop these three edges or note them as "argument pattern only", so the dependency graph does not overstate reuse.
- **(b) Edges edited after the expansion review.** At 073a98f2f, after the expansion review, the edges changed: GE-S4-hyp was removed, and GE-D1-base and GE-D5-class were added. The Proof text was not changed, and Step 1 already relied on the frozen `Represents` predicate (GE-D5-class), so the additions record dependencies that were already in the reviewed argument. I do not consider this a re-review trigger.
- **(c) Divergent disk models.** The statement uses two disk models: `e` for the auxiliary metric h, and `p` for the endpoint construction of g. They are linked by `p ∘ e = proj`. This is the right API, and it matches the node's conventions that g ∈ N and that the endpoint and class currents live in the same auxiliary disk.

## Not checked

- I did not compile or rebuild anything. Build, lint, axioms and fingerprints are taken from the PASS integration manifest and its logs.
- I did not read every tactic proof line by line. I checked lemma statements against the Proof Steps and the main assembly.
- I did not re-review the statements of the audited or accepted inputs, or the correctness of GE-S4-track's application of the stub. Both are outside this package node.
- There is no full axiom audit (`--deep` / remote_verify).

## Commands

- `python3 .../check_blueprint.py --root ../blueprint --review GE-S4-orbit` (exit 0)
- `python3 .../campaign_ops.py receipt-hashes --commit 8473e1ba82815e822b8298013b6b8b9de3700999 ...` (table above)
- `git log` of the node, frozen and provider paths; `git show 073a98f2f`
- `python3 .../check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead2-orbit-acceptance-v1.md`: `OK check-names: 1 file(s), 22 distinct name(s), 22 found in sources, 0 by Lean probe, 0 unresolved` (Lean probe import failed on an unrelated TauCeti module; all names resolved in sources)
