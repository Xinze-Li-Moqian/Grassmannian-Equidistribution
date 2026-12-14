# Acceptance review: conclusion, GE-S6-hopfIndex and GE-S6-Hopf

## Identity and provenance

- Reviewer: Dispatch `ctx_dee397afccc0`, Task `task_c58d5d38fc85`. The session's `$ORCA_TERMINAL_HANDLE` is `structworker_2a9f5365-36a8-4dbe-aeaa-3a3d10d05aea`, which is not a `term_…` handle, so the verdict lines use the Dispatch id.
- Agent: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Assigning lead Task: task_fe941e125b86 (Dispatch ctx_58bf1285d338), paper Run run_cef001381d97.
- Independence: I authored nothing in the conclusion package and contributed no proof, scratch proof or compiler proof experiment. The only Lean I ran was a `#print axioms` probe, described below.
- Date: 2026-12-13.

## Reviewed versions

- Candidate commit: `ad1e312cdd2aaeccd281a24a2bdf49e4c8c5a742`. At review time the main checkout HEAD was `3e5ba2bfcd5232003bd849e1de1dfa8f2eb30a14`. `git diff --stat ad1e312cdd2a HEAD` over the six package files below was empty, and `git status --porcelain` on them was clean.
- Hashes come from `campaign_ops.py receipt-hashes --commit ad1e312cdd2aaeccd281a24a2bdf49e4c8c5a742 …`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S6-hopfIndex.md | fb4754c3ebebf0322d4440fb497f0b315ceac453c2937fdf90cd43be1e57957f |
| blueprint/nodes/GE-S6-Hopf.md | 3f3800ad9233b1159e0b6cbeb68d9ca3574c1edc7684a4c8e3222a7876cf7660 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfAveragedIndex.lean | 324f95789abbf59d33d6f1f04c117b6b928d28020de5fa91c431ca736f697d71 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HopfAveragedIndex.lean | b1fcf3f7e088bb40913f2cd39fc49712e51fcff4f95dc0b017488e89ab5ce559 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfCurvature.lean | dd585ef1b32c328800145b05c650ca8d25aabdab273054be39f65bc6f300eedd |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HopfCurvature.lean | 1c68e934dd035e605aa65a096eebe4c347a8ac65405dc4c3cdf29df202d98dd0 |
| paper/sections/06-conclusion.tex | 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75 |
| audit/CLOSING_LEMMA.md | 22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734 |
| formalization_Yangyang/lakefile.toml | 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3 |
| formalization_Yangyang/lake-manifest.json | fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44 |

- The integration manifest `campaign/reviews/conclusion-hopf-integration.json` is not in the candidate commit. It was first committed in 19d84c767. Its hash, from `campaign_ops.py receipt-hashes --commit 3e5ba2bfcd5232003bd849e1de1dfa8f2eb30a14`, is b53eb054169cd99970a0f4d1ee913860570495b12d3a9fcd4998c2411acda815, which equals the value in the brief.

## Raw integration verdict, kept as recorded

The integration manifest records `"verdict": "FAIL"` with `"failed": ["config-pins"]`. Its only finding is "GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages". Every other check is PASS or SKIP. The coordinator disposition at 7401fadb4 allowed this review to go ahead. I keep the raw verdict unchanged and add my own verification of the path dependency:

- In `lakefile.toml`, `GrassmannianEquidistribution` is required with `path = "../formalization"`. In `lake-manifest.json` it is `"type": "path"`, `"dir": "../formalization"`, `"copy": false`. A path dependency is never copied into `.lake/packages`, so this finding is expected for this configuration and does not mean the dependency is missing.
- Tracked tree: `git ls-files formalization | wc -l` gives 503, and `git status --porcelain formalization` is empty, so there are no tracked or untracked changes. The last commit touching `formalization/` is 2341bde9521b806f98ee4eb5721758549fff493b. `../formalization/lean-toolchain` is `leanprover/lean4:v4.37.0-rc2`, the same as `formalization_Yangyang/lean-toolchain`.
- LEAN_PATH: `lake env printenv LEAN_PATH`, run in the formalization_Yangyang directory, includes `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization/.lake/build/lib/lean`, `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/build/lib/lean`, the shared mathlib cache at a7bad5ae42e3 and TauCeti at c7c4564a2d2b, all matching the manifest pins, plus the v4.37.0-rc2 toolchain library. The olean `../formalization/.lake/build/lib/lean/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.olean` is present.
- The two `../formalization` lemmas the provider uses are free of `sorry`. `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for both `GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow` and `GrassmannianEquidistribution.SmoothMetric.flow_is_velocity` (logs below).

## Commands run (logs under formalization_Yangyang/.lake/logs/review-hopf-acc/)

- `check_blueprint.py --root ../blueprint --lean GE-S6-hopfIndex GE-S6-Hopf`, run from the formalization_Yangyang directory: exit 0. Log: `lean.out`. Raw lines:
  - `OK   GE-S6-hopfIndex: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete)`
  - `OK   GE-S6-Hopf: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete); unused proof_inputs ['GE-D1-admissible']`
  - My first run from the project root exited 1 with "module file(s) not found". The script resolves modules relative to the current directory, so that run reflects the invocation, not the package. Every other line in the output is a pre-existing WARN about status history on other nodes.
- `lake env lean <scratchpad>/Axioms.lean`: exit 0. Log: `axioms.log`. `hopfCurvature`, `hopfAveragedIndexNonnegative`, `externalLiouville`, `morseIndex`, `conjugateDirection_iff_negativeIndex` and `liouvilleMemAdmissible` each depend on `[propext, sorryAx, Classical.choice, Quot.sound]`.
- `lake env lean <scratchpad>/Ax2.lean`: exit 0. Log: `axioms2.log`. This is the `flow_is_velocity` probe.
- No full build or audit was run.

## Conditional on external stubs

Both targets are accepted as conditional on exactly **GE-X-liouville** (`GrassmannianYangyang.externalLiouville`, Paternain–Salo–Uhlmann §3.6, Liouville invariance) and **GE-X-morseIndex** (`GrassmannianYangyang.morseIndex`, Paternain–Salo–Uhlmann Def. 3.7.14 and Thm. 3.7.18, Dirichlet index theorem). Neither target is complete.

- Both stubs are `external: true` and `statement-frozen`. Their frozen bodies are `by sorry`. Each has a passing independent statement review: ctx_9fbe9b5a20d1 (campaign/reviews/GE-X-liouville-statement.md) and ctx_3014a426f9a7 (campaign/reviews/GE-X-morseIndex-statement.md). I relied on those reviews and did not re-review the stubs' fidelity to their sources.
- They enter the package through the accepted inputs GE-S2-liouville (`liouvilleMemAdmissible`) and GE-S2-segment (`conjugateDirection_iff_negativeIndex`). The `sorryAx` in both targets' axiom lists is accounted for by those two inputs: the `../formalization` lemmas used directly are sorry-free, and the package modules contain no `sorry`, `admit` or `axiom` (integration check `holes` PASS; I also read the four modules).
- The checker's stub list is exactly the two named here.

## Source fidelity of the statements

**GE-S6-Hopf.** Source: paper/sections/06-conclusion.tex:4–7, "Hopf's theorem … states that a closed surface without conjugate points has nonpositive total curvature, with equality only if its Gaussian curvature vanishes identically. The nonorientable case also follows on the orientation cover."

- Frozen statement: `(∫ x, g.scalarCurvature x / 2 ∂(area g)) ≤ 0 ∧ (… = 0 → ∀ x, g.scalarCurvature x / 2 = 0)`. Hypotheses: a closed, connected, T2, second-countable smooth manifold of dimension 2, no orientability assumption, and `NoConjugatePoints g`. This agrees with the source.
- K = scal/2 has the right sign. TauCeti uses scal = n(n−1)κ, as checked in campaign/reviews/GE-D2-index-statement.md item 3 and conclusion-eight-statements.md. `area g` is a `FiniteMeasure` and scal is continuous, so the integral is not a junk value. The equality case is the pointwise statement.
- The source's route to the nonorientable case (orientation cover) is replaced by an orientation-free argument. That changes the proof, not the statement.

**GE-S6-hopfIndex** (variant project, package-internal child). Source: audit/CLOSING_LEMMA.md:234–238, the displayed inequality ∫((Xf)²−Kf²) dm_g ≥ 0, here specialised to base tests f∘π, for which Xf = D_f.

- Frozen statement: `0 ≤ ∫ z : UnitSphere g, (mfderiv f (π z) z.val.snd)^2 − (scal(π z)/2)·f(π z)^2 ∂(liouville g)`, for smooth `f : M → ℝ` (`ContMDiff … ∞`). This matches the node statement exactly: F = f∘π, D_f(z) = df_{πz}(z), K = Scal/2, the actual unit sphere bundle, and Liouville probability.
- The restriction to base tests is the case the parent uses (f = 1 + sK), so the specialization loses nothing.
- The statement was reviewed independently before the freeze (ctx_c7b20d610662). There are no other package-internal children frozen without a statement review.

## Proof route and the frozen inputs it cites

**GE-S6-hopfIndex provider.**

1. *Step 1.* `normalIndex_nonneg_of_noConjugatePoints` applies `conjugateDirection_iff_negativeIndex g z` (GE-S2-segment) in the `.mpr` direction, against `hg z`. `NoConjugatePoints g` unfolds to `∀ z, ¬ HasConjugatePoints I (fun t ↦ g.base (g.flow t z))`. That is exactly the curve in GE-S2-segment's left-hand side, so the cited input states the exact case used. Agrees.
2. *Step 2.* Continuity of D_f comes from `hf.continuous_tangentMap`. Orbitwise smoothness comes from `UnitTangent.smooth_sprayFlow`. The chain rule uses `flow_is_velocity` (the flow equals the velocity lift) and `hasDerivAt_comp_curve`. This matches node Step 2. Agrees.
3. *Step 3.*
   - `orbit_cutoff_index_split` expands `normalIndex g z b` for b(t) = ρ(t/T)F(φ_t z). The `change` step confirms that the body of `normalIndex` (GE-D2-index) is ∫((b′)² − (scal/2)(π φ_t z) b²) dt.
   - `integral_time_average_flow` proves integrability on the product, then uses Fubini (`integral_integral_swap`) and `ha.flowInvariant t` from `liouvilleMemAdmissible` (GE-S2-liouville). This is the exact invariance property used.
   - The cross term vanishes by ∫ρρ′ = 0. The rescaling uses `Measure.integral_comp_div`. The result is 0 ≤ c₁/(c₀T²)·∫F² + ∫(D_f² − KF²).
   - The bump is `ContDiffBump (0:ℝ)` with radii 1 and 2, and c₀ > 0 because ρ(0) = 1.
   - The final step is `ge_of_tendsto` as T → ∞.

   I checked the algebra by hand: (T⁻¹ρ′F + ρD)² − Kρ²F² = T⁻²ρ′²F² + 2T⁻¹ρρ′FD + ρ²(D² − KF²), and the three integrals scale as c₁/T, 0 and Tc₀. Agrees with node Step 3 and with the audit.

**GE-S6-Hopf provider.**

1. *Step 1.* The provider applies the frozen `hopfAveragedIndexNonnegative` to f_s = 1 + sK. `mfderiv_affine_hopf_test` gives D_{f_s} = s·D_K.
2. *Steps 2–3.* The quadratic lemma reduces the inequality to −C − 2sB + s²A ≥ 0 for all s, with C = ∫K∘π, B = ∫(K∘π)² and A = ∫(D_K² − (K∘π)³). I checked the expansion (s D)² − K(1+sK)² = −K − 2sK² + s²(D² − K³) by hand. Taking s = 0 gives C ≤ 0. If C = 0 and B > 0, taking s = B/(|A|+1) makes the expression negative, as in node Step 3.
3. *Base marginal.* `integral_liouville_base_eq_div_area` uses `ha.areaProjection` (π_* m_g = areaProbability, the base-marginal clause of GE-S2-liouville) and `g.integral_areaProbability` (GE-D1-normal). This converts both integrals to area averages, and `area_open_pos` (full support) gives A_g > 0. Pointwise vanishing follows from `integral_pos_of_integrable_nonneg_ne_zero` with `IsOpenPosMeasure`.

   Every step matches the node's Steps 1–3. Agrees.

**Chronology.**
- GE-S6-Hopf was frozen in 7e88a3086 (17:39). Its provider was first committed in 5004085ed (18:31).
- GE-S6-hopfIndex was frozen in 1127aedb5 (18:27). Its provider was first committed in 9514f2108 (18:50).
- The only post-freeze change to either frozen module is a83926555, which replaces `by sorry` with the provider call and adds the provider import. That change is permitted.
- No provider or helper predates its node's freeze.

## Findings

None of these blocks acceptance.

- F1 (prose, GE-S6-Hopf). The "Lean correspondence" section still says "The averaged-index child remains an open proof obligation." The child is now formalized, so this sentence is stale and should be updated.
- F2 (prose, GE-S6-hopfIndex). Both `[note]` items under Open issues are stale:
  - "linking … to the provider is pending coordinator publication" no longer holds, because a83926555 linked them.
  - The "missing frozen dependency edge GE-S6-hopfIndex → GE-D1-jacobi" note is resolved: 497b03cd3 added GE-D1-jacobi to `proof_inputs`.
  - Both notes should be removed or marked resolved.
- F3 (metadata, GE-S6-Hopf). The checker reports `unused proof_inputs ['GE-D1-admissible']`. The provider reaches admissibility only through the type of `liouvilleMemAdmissible`, written as `GrassmannianEquidistribution.IsAdmissible …`, and never names the frozen `admissible`. The edge could be dropped, or the provider could state `ha` through the frozen name. This is mathematically harmless.
- F4 (API nit). `continuous_base_derivative` (HopfAveragedIndex provider) and `continuous_hopf_base_derivative` (HopfCurvature provider) are the same private lemma, duplicated. A shared helper would remove the duplication. This does not affect correctness.
- F5 (provenance note, from integration). `source-provenance` notes that no inventory item maps to GE-S6-hopfIndex. This is expected: it is a variant-project internal child of I-S6-Hopf whose source is the audit lemma, and the node says so.
- F6 (tooling). The `config-pins` FAIL is a false positive for a non-copied path dependency; see the section above. It may be worth recording as a checker skill issue event. A peer reports that it is already recorded in campaign/events.jsonl. I did not record one myself, because this review's write scope is limited to the report and the verdict lines.

## Check-names

I ran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/conclusion-hopf-acceptance.md` from the formalization_Yangyang directory (log: `check-names.out`). The first run resolved 33 of 35 names. The two unresolved items were prose labels, not Lean names: a directory name written in code format, and an event-kind label. I rewrote those labels as plain prose and reran the check; the result is recorded in my Task result.

## Verdicts

- **GE-S6-hopfIndex: PASS**, conditional on exactly GE-X-liouville and GE-X-morseIndex. Not complete.
- **GE-S6-Hopf: PASS**, conditional on exactly GE-X-liouville and GE-X-morseIndex. Not complete.

## Not checked

- I did not re-review the source fidelity of the stubs GE-X-liouville and GE-X-morseIndex; I relied on their independent statement reviews.
- I did not review the accepted inputs (GE-S2-segment, GE-S2-liouville, GE-D2-index and the GE-D1-* definitions) beyond confirming that the properties used follow from their frozen statements and definitions.
- I did not trace TauCeti's curvature sign conventions; I relied on GE-D2-index-statement.md item 3.
- I ran no full build and no project-wide axiom audit (`remote_verify.py`).
- I did not inspect E. Hopf's original paper.
