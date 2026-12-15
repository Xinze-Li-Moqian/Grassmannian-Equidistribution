# Independent review and verification

## What was checked

The baseline and two alternatives were exported from their Git commits to separate initially empty directories. The builds started without a local .lake tree and used only a link to the same ten pinned upstream package checkouts and cache. The run script checked commit pins and tracked modifications. No project olean was copied. All three clean Lake builds succeeded with Lean 4.37.0-rc2, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, on arm64 Darwin. See build.json and build.log for each run. The logs include the nine expected open declarations and linter warnings, including unused variables. The clean build elapsed times overlap with other computations. These are single observations.

The four entry proof sources, target definitions, external statements, toolchain and package manifest are unchanged. The project verification checks the historical statement equivalences in Statements.lean. Each of replayEq11, replayEq12, replayEq13 and replayEq14 has only the three standard axioms. The four principal results still reach sorryAx through documented external theorems. Treating that shared constant as one open problem would give a misleading count.

A separate reviewer implemented [independent.py](independent.py). This checker serializes the actual compiled expression trees with structural sharing, including universe parameters and binder information, and compares SHA-256 digests of the public types, target bodies and external types. It checks source digests too. The type closures contain no mathematical admission. The separate checker traverses the TSV by breadth-first search and computes component depths by Kosaraju and dynamic programming. Its root, union and library rows must equal the project's summary exactly, including all admitted names. It allows no new direct site, local axiom or unexpected logical axiom. The [main](baseline/independent.json), [first](eight/independent.json) and [selected](optimized/independent.json) results agree on all fixed signatures and inputs. The proof-specific subsets differ as reported.

The upstream graph extraction program is the same in each run. I compared the decompressed clean exports byte for byte with the earlier separate baseline and incremental candidate exports. All three pairs matched. Their SHA-256 digests are recorded in the certificates. This checks reproducibility. Independent graph readers share Lean's constant extraction interface, so they would not detect every possible bug in that interface.

An additional [signature pass](check-alternatives.py) compared all eleven locally indexed theorem types in the three compiled environments. All [33 digests](local-signatures.json) matched across versions for their respective theorems. This check avoids relying on short Lean expression hashes for statement equality.

## Independent mathematical checks

The reviewers were separate AI agents working in the shared repository. The reviews were cross-checks of others' work, not a human referee report.

| Change | Check and outcome |
|---|---|
| Support at an analytic metric | The affine normalization is valid on smooth tests by uniqueness of the paired limits. The kernel derivative has the required negative sign. The negative index contradicts the positive Jacobi solution. The orientation lift preserves normalized area. |
| Density via open hits | A closed graph with compact probability factor gives a closed bad projection. Both generic conditions are imposed in one open set. The second approximation occurs only after persistence. Reversal and change of marked time preserve conjugacy, with a possibly different test. |
| Homoclinic germ and Rolle | The return identity compares endpoints in a patch. The section escape argument needs continuity of the separated backward germ. The Rolle argument works for the real squared modulus on a fixed rectangle and keeps the new zeros off the axis. |
| Angular moments | The currents reviewer independently recompiled arc_unique and propagate with axiom checks. The rigidity and Fourier reviewers checked the bilinear sign, bounded moment tail, support shift by the inverse rotation, evaluation at the opposite angle, the zero displacement case, and the partition of unity. |
| Recovery and stronger comparisons | The referee checked equality only on smooth tests, the analytic metric hypothesis and admissibility in continuation_of_limits. For nearby_uniform_mass the radius and threshold are chosen before the nearby metric and measure. A redundant tactic reported by the reviewer was removed and the proof rechecked. |
| Klein and selection | The currents reviewer checked the radial translation and orientation sign, and checked the cluster hit and probability extension. The independent referee checked the conformal estimates, determinant cancellation and limitations of the diffuse-current argument. |

The three standalone checks for [continuation](continuation.log), [nearby mass](uniform.log) and [diffuse kernels](diffuse.log) each print only propext, Classical.choice and Quot.sound. Neither research-only lemmas nor alternate bridge modules are imported by the active Lean library. Their experimental costs are separate. All numerical findings in the article use the actual compiled full-system exports.

## Scope

The agents reviewed the changed arguments, not a line-by-line rederivation of the entire canonical project. The kernel checks formal derivations relative to the recorded inputs. It does not prove those imported mathematical assertions or certify that every formal definition captures every intention of the manuscript. The working draft was consulted separately from the baseline. The proposed English note deliberately distinguishes the already existing paper arguments, the verified replacements, and the unformalized geometric portion of the diffuse-kernel proposal.

## Kernel replay

[Replay.lean](Replay.lean) imports each compiled project, collects locally owned constants, constructs a second environment from the upstream imports alone and invokes Lean's kernel replay. All three passed. The replay sets contained [9,117](baseline/replay.log), [9,093](eight/replay.log) and [9,193](optimized/replay.log) constants. They include the individual admitted theorem terms with the same sorryAx dependency. Lean.Replay handles the duplicate generated scalarCurvature.congr_simp theorem by matching its name, parameters, type and declaration group with the already imported upstream theorem. Each library contains six unsafe recursive executable companions excluded by the standard replay procedure. [certify.py](certify.py) verifies that zero of these occur in the four closures. This is an independent replay run using the same Lean kernel, not an independently implemented proof checker.

Each [source and graph certificate](optimized/certificate.json) includes the hash of the decompressed graph and counts for every nonempty combination of root flags, including zero counts for impossible combinations. The saved memberships and the original graph edges suffice to reconstruct every principal closure. The optimized workspace also matched all 571 recorded source file hashes after the build.
