# Acceptance review: GE-S4-densityAngle v1 (currents)

## Identity and provenance

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Task task_8adb15ddf04c, Dispatch ctx_8c99ad827e23, Orca session orca_session_id:0cd431d1-a6ba-46fd-b41d-8e1b0a4ebf9d, review Run run:run_e20c634ce13c.
- Assigning lead: Lead 4 (codex / gpt-6.2-sol / high), Task task_fe941e125b86, Dispatch ctx_58bf1285d338, paper Run run:run_cef001381d97.
- Independence: I authored nothing in the currents package and supplied no proof material. I wrote no Lean and ran no compiler.

## Verdict

- GE-S4-densityAngle: **PASS**, conditional on exactly the external stubs **GE-X-liouville** and **GE-X-morseTracking**. This is not complete, and the node cannot be audited while either stub remains.

## Reviewed commit and files

Reviewed candidate commit:
ea0022354150ce02ee2a941b120bdcd5d8d7b623

The hashes below were computed by `campaign_ops.py receipt-hashes --commit` on the candidate commit above.

```
sha256 615de5f3dacabc7bba50a3427e9b46ad07de6ee122a0cab09af1550da02ca4bf  blueprint/nodes/GE-S4-densityAngle.md
sha256 deead698460d0b91c3818e0a367b03cb7d76630d9155d4cec94a59700b916fe5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean
sha256 665d33d4cf47bf699fc0eea53af9abaa79b9f69288d8eedc81981ede8ae9f7b7  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiouvilleCrossingDensity.lean
sha256 14ab5c53c43e83fb1fd3a3c247cf4884e66009ea7e5e0f74d924a28b38a67154  formalization_Yangyang/GrassmannianYangyang/Library/Measures/TransverseCounting.lean
sha256 9d0bea1711a6a7db0f611daa87dd512e8e9872ef97639ad854706dc8a5deebbd  formalization_Yangyang/GrassmannianYangyang/Library/Measures/LiouvilleChart.lean
sha256 2db7ea84e801127a1cb12325332b6770a75d4837c98a3a83f1e4e853a319d245  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingFlowBox.lean
sha256 6e67e521b16909aa188bc59dfe4f4df4d444e06c005c39952ccaf0d55a9d377a  campaign/reviews/currents-density-angle-integration.json
sha256 f6d1becfe17b26b659218a02c42aa1e4dad6bcb685a3b918a047ec8b166690db  campaign/reviews/currents-density-angle-sketch.md
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
sha256 a34c60e4bb364309aac89c1a11451fe8160e1e761e83c8564a2bb3d705819fae  blueprint/nodes/GE-X-liouville.md
sha256 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55  blueprint/nodes/GE-X-morseTracking.md
```

The working-tree copies of the four Lean modules and the node file have the same hashes as the candidate (checked with `shasum -a 256` against `git show <candidate>:<path>`).

## Commands run (receipts)

- From the formalization_Yangyang directory: `check_blueprint.py --root ../blueprint --lean GE-S4-densityAngle --no-build` exited 0, with the log at `formalization_Yangyang/.lake/logs/review-density-angle-acceptance-lean.log`. Its key line was: `OK   GE-S4-densityAngle: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete)`. It also gave `WARN ... reviewer confirms intended Lean meaning of divByZero, Real.sqrt`, which is addressed below.
- From the formalization_Yangyang directory: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/currents-density-angle-sketch.md ../blueprint/nodes/GE-S4-densityAngle.md` printed `OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.
- I started no Lean process and ran no build. The mechanical results come from the integration manifest and the `--no-build` check.

## Integration manifest rows (currents-density-angle-integration.json)

The schema is `campaign-integration-manifest/v2` and the verdict is PASS. I read every row:

- **integration-baseline:** SKIP (no separately pinned library).
- **status:** PASS. Formalized, conditional on GE-X-liouville and GE-X-morseTracking.
- **node-gates:** PASS. It gives the divByZero/`Real.sqrt` note.
- **lean:** PASS (`proved`).
- **fingerprints:** PASS. The recorded and live fingerprints are both n1:00000000cd4d6c6b.
- **consumer-uses:** SKIP.
- **importers:** PASS. GE-S4-densityBox imports the shared helper `Library.Measures.LiouvilleChart`, and its fingerprint n1:000000002b27ae81 is unchanged.
- **freeze-to-current:** PASS. The only changes to the frozen module are "imports its provider" and "body links the provider". I confirmed this with `git show f8801d376`: the only edit adds the provider import and replaces `by sorry` with `Provider.liouvilleCrossingDensity g h hg o`.
- **review-chronology:** PASS.
- **import-closure:** PASS. The note says the four modules are not reachable from the root `GrassmannianYangyang`, so only the full build covers them. This is informational.
- **provider-chronology:** PASS.
- **file-hashes:** PASS.
- **source-provenance:** PASS.
- **quality:** PASS, with a warning that the provider has 1008 lines, over the 1000-line limit.
- **joint-import:** PASS.
- **holes:** PASS.
- **config-pins:** PASS (toolchain `leanprover/lean4:v4.37.0-rc2`).

Manifest observation (not a finding): the manifest's top-level `commit` is 483bfde448fcdb5ac87ff8326d1966f841543742, but its `file-hashes` row names afb58661c3144551757f0927247a925b81f9e2e7. Both are ancestors of the candidate, and every hashed file has the same bytes at the candidate. The mismatch therefore does not affect what was checked, but the manifest generator should record a single commit.

## Chronology (git log at the candidate)

- Freeze: 26412a924f8b, 2026-12-13 22:54 -0500. The statement review it follows was published at c15ae6dfbe90, 22:49.
- Expansion review (ctx_2e8edb3cee52): published at e877d1d08362, 2026-12-13 23:15.
- Provider and the package helper `TransverseCounting.lean`: first added at 5d6b132c741f, 2026-12-14 03:30, after the freeze.
- Shared helper `LiouvilleChart.lean`: first added at fc98f38c5764, 03:40, by the GE-S4-densityBox Lead 5 provider. That was after the GE-S4-densityBox freeze (5426ea387, 02:28) and after the GE-S4-densityAngle freeze.
- Link of the frozen module to the provider: f8801d37677b, 03:45.

No provider or helper Lean predates its node's freeze.

## Source fidelity of the frozen statement

The source is `paper/sections/04-currents.tex:131-143`, `eq:crofton-density`. Its density is `(1/π) sin θ dθ ds` on `0<θ<π` for unoriented lines crossing a short arc parametrized by arclength. The source derives it from normal speed |sin θ| and from the two orientations doubling `1/(2π)`, and says crossings are counted with multiplicity on a general smooth arc. Integrating in angle gives `2/π` times length.

1. **Oriented law (`law id (2π)`).**
   - Setting: the arc `p ∘ arc` is smooth on `Ioo a b` with unit tangent `tangentMap … ⟨s,1⟩` in the unit sphere, so it is parametrized by g-arclength. It has a continuous g-orthogonal unit normal.
   - Counting: each parameter pair `(s,t)` with `arc s = line t` and direction `cos θ u + sin θ n`, where `θ ∈ (0,2π)` and `θ ≠ π`, is counted with `Measure.count`. That is exactly multiplicity counting. Tangential hits (θ = 0 or π) are excluded, which matches "transverse".
   - Density: the integrated count equals `∫_{S∩(a,b)×(0,2π)} |sin θ|/(2π)`. This is the oriented contribution `|sin θ|/(2π)` named in the node.
2. **Folded law (`law fold π`).** The fold `θ ↦ θ` or `θ−π` identifies the two orientations of one unoriented line: reversing a line sends θ to θ+π mod 2π, so the fold sends both to the same angle. The density `|sin θ|/π` on `(0,π)` is the source's `(1/π) sin θ dθ ds`. τ is the oriented transverse measure, so summing its two orientations is exactly the source's "summing the two orientations".
3. **Complete-line marginal.**
   - Setting: c is any lifted g-geodesic with ends x and S is a Borel set. The statement concerns the τ-mass of lines with valid lift and ends, with `(x, ends line)` linked, and with c(s) = line(t) for some s ∈ S.
   - Claimed value: `ofReal(2/π)·volume S`. This agrees with `∫_0^{2π}|sin|/(2π) = 2/π` and with `eq:crofton` (`i(c,C_g) = (2/π)ℓ_g(c)` when S is a fundamental period).
   - Linked condition: `linked` excludes `(x,x)`, because the determinant product is 0 and not < 0. Lines with the same endpoints are therefore excluded consistently.
4. **Checker WARN (divByZero, `Real.sqrt`).** The `Real.sqrt` appears only in the Poincaré-disk distance hypothesis. There `‖z‖,‖w‖ < 1`, so the radicand is positive and the quotient is the intended hyperbolic distance. The densities divide only by `upper ∈ {2π, π}`, both positive. In each case the Lean meaning is the intended one.
5. **Unused hypotheses (observation, not a finding).** The hypotheses `liouvilleCurrent g p hp C`, `(endpointCurrent …).2.1 … τ`, `Measurable ends` and `τ.map ends = C` are not used by the provider; their binders are `_` in `liouvilleCrossingDensity`. The conclusions depend only on the actual product disintegration, a.e. lifts and a.e. ends. The statement is therefore a valid specialization: consumers in the source setting can supply all hypotheses, because the statement review established that they are jointly satisfiable. The unused hypotheses are only interface weight. The `initial` in the product hypothesis agrees τ-a.e. with the witness of `.2.1`, because a lift determines its initial unit vector. The hypotheses are therefore consistent.

## Proof route and API (finding by finding)

- **Normalization and flow invariance.**
  - `crossing_liouville_time_map` derives flow invariance of `unnormalizedLiouville` from `liouvilleMemAdmissible` (GE-S2-liouville, accepted) by scaling. That is the exact case Step 1 needs.
  - `crossing_phase_setup`/`invariant_crossing_phase` realize the sheet lift as a flow-invariant measure ρ on the incidence space `Phase p (baseProjection g)`. They use the covering-flow lift and the uniqueness of sheet lifts from the internal covering-flow library (GE-S4-lift side).
  - The source's "lift locally, same mass on each sheet" is matched.
- **Link to the formalized flow-box child (GE-S4-densityBox).**
  - `oriented_crossing_law` calls the frozen `liouvilleCrossingFlowBox g p hp Φ ρ hΦ hρinv hρlift …` with exactly its hypotheses: a flow on the incidence subtype covering `geodesicFlow`, invariance of ρ, and the lifted-Liouville property of `ρ.map Subtype.val`.
  - That child's conclusion gives a section σ and local boxes with `ν(Ψ(A×J)) = |J|·∫_A |sin|/(2π)`. Its derivation is Step 1: `dA = |sin θ| ds du` and angular measure `dθ/(2π)`.
  - The child is `formalized`, with statement and expansion reviews passed and its own acceptance pending. This parent's PASS relies only on the child's frozen statement, which I read and find to state the exact case used.
- **Strip-time comparison with the actual product disintegration.**
  - `crossing_phase_hit_measure` (TransverseCounting) applies the hypothesis `hmap : (τ.prod volume).map eval = ρ.map val`, the statement's actual product disintegration, to the strip `valid ×ˢ univ ∩ eval⁻¹(val '' box)`.
  - For a valid path that hits an orbit-injective slice, the time section is a translate `t₀ + J` (`strip_times_eq_translate`); otherwise it is empty. Lebesgue translation invariance then gives `ρ(box) = |J|·τ(hits)`.
  - Measurability of `hits` comes from the measurable strip as a level set of the section measure (`crossing_strip_measure`). Invalid lifts are excluded even on null sets.
  - This is the Step 2 argument and is correct.
- **Orbit-injective slices.** `crossing_phase_returns` transfers freeness and the compact return-time bound from `transverseDisintegration` (GE-S4-lift, clauses 1 and 2, exactly as frozen) to the phase flow. `exists_orbit_injective_slice`/`measured_crossing_slice` then shrink the boxes to slices that each orbit meets at most once.
- **Countable refinement.**
  - `crossing_count_open_cover`/`crossing_count_partition`/`crossing_count_disjoint` take a countable cover of the second-countable domain `D = (a,b)×((0,2π)∖{π})` by the local slices, then disjointify it.
  - On each piece, visits are at most singletons, using `hangle`: at a fixed s, distinct angles give distinct phase points (`crossing_slice_angle_injective`). Summing the indicators gives the count of parameter pairs.
  - `crossing_visits_eq` identifies the statement's visit set with the slice-hit set pointwise.
  - The count is over (s,t) pairs, so several hits of one line on a non-injective arc are counted separately, as the source requires.
- **Angle fold.** `fold_crossing_law` applies the oriented law to `foldCrossing⁻¹' S` and changes variables (`fold_crossing_integral`). The two branches each contribute `|sin|/(2π)` and sum to `|sin|/π` on `(0,π)`. The map `foldAngle` and the statement's `fun θ ↦ if θ < π then θ else θ − π` agree definitionally, since `crossing_count_matches_source` typechecks against the frozen statement.
- **Complete-line linked marginal.**
  - Inputs: `crossing_cover_marginal` builds the isometry of lifted unit-speed geodesics (`crossing_lift_isometry`, using local isometry of the universal-cover projection and GE-S4-min minimization). It also calls the frozen `linkedCrossingCriterion` (GE-S4-linked, accepted) on lines with distinct ranges. For those lines, meeting is equivalent to being linked, the meeting pair is unique, and the meeting is transverse in both orientations. This is the exact case used.
  - Lines with the same range: `crossing_same_range_params` gives a translation or a reflection of parameters. `crossing_same_ends` and `crossing_not_linked_self` then show such lines are never linked with x. `crossing_same_line_velocity` excludes them from the angle-visit set.
  - Local integration: `crossing_local_normal` supplies local arcs with smooth orthonormal frames, and `measure_of_ae_single_visits` converts the a.e. single visits into the τ-measure of the event.
  - Gluing: `crossing_arclength_glue` glues over a countable Borel partition. `crossing_angle_arclength` integrates `|sin|/π` on `(0,π)` to `2/π`.
  - This is Step 4 and is correct.
- **External stubs.**
  - GE-X-liouville (PSU §3.6, Liouville invariance of `dA dθ` in the closed oriented case; statement review ctx_9fbe9b5a20d1 PASS). The frozen `externalLiouville` proves the predicate `External.Liouville B M` by `sorry`. That predicate states invariance of the area-then-arclength integral under every flow time map for oriented M. This is the cited result faithfully, and it enters through GE-S2-liouville.
  - GE-X-morseTracking (Gouëzel–Shchur Thm 1.1; statement review ctx_5a844ccc4a16 PASS). The frozen `externalMorseTracking` has the Gromov-product δ-hyperbolicity hypothesis, the (L,C)-quasi-geodesic bounds on `[a,b]`, a geodesic segment with the same ends, and the bound `hausdorffDist ≤ 92 L²(C+δ)`. This is faithful; the Hausdorff distance is finite because f is coarsely Lipschitz on a compact interval.
  - `--lean` reports no other `sorry`, and the manifest's `holes` row is empty.
- **API and clarity.**
  - The paper layer is thin: the frozen body is one provider application.
  - Generic arguments sit in `Library.Measures.TransverseCounting`, stated for an abstract `Flow ℝ Z`, measures and sections, and are documented. Lemmas such as `crossing_strip_measure`, `strip_times_eq_translate` and `crossing_angle_arclength` are reasonable upstream candidates. The node's Lean correspondence section does not flag them; this is a non-blocking quality note.
  - Provider declarations are `private` apart from the exported theorem, so the interface is small.
  - Non-blocking: the provider is 8 lines over the 1000-line limit, and splitting the complete-line marginal into its own module would fix that.

## Non-blocking notes for other targets

- GE-S4-densityBox (child, not under review here) needs a chronology check by its own acceptance reviewer. Its provider and `LiouvilleChart.lean` landed at fc98f38c5764 (03:40), its link at f42ce89fb (03:42), and its expansion-review publication commit at 9b9aa5dfb (03:46). I did not check when that review's verdict was reached or when the reviewer was launched. Whether that order satisfies the expansion-before-sketch rule belongs to the GE-S4-densityBox acceptance, not to this parent, which uses only the frozen child statement.

## Not checked

- I ran no Lean compilation, axiom check or full build. I relied on the manifest's `lean`, `holes`, `joint-import` and `quality` rows and on the `--lean --no-build` check.
- I did not re-review the statements of audited or accepted inputs beyond the exact frozen clauses used (TransverseDisintegration clauses 1–2, LinkedCrossingCriterion, LiouvilleCrossingFlowBox, `liouvilleMemAdmissible`).
- I did not read line by line the internal covering-flow library (the Internal CoveringFlow namespace) or the private proofs of `crossing_lift_isometry`, `crossing_same_range_params`, `crossing_direction_angle`, `crossing_local_normal` and `exists_orbit_injective_slice`. I read their statements and roles, and the kernel check is mechanical.
- I did not re-read the cited external PDFs. For the stub statements I relied on the frozen Lean and on the passed stub statement reviews.

Verdict: GE-S4-densityAngle PASS (conditional on GE-X-liouville, GE-X-morseTracking).
