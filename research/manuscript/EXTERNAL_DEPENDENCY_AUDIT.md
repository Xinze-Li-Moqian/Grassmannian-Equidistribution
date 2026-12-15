# Audit of external inputs

| Reachable direct admissions | Canonical | Previous optimized | New optimized |
|---|---:|---:|---:|
| Theorem 1.1 | 9 | 7 | 7 |
| Theorem 1.2 | 9 | 7 | 7 |
| Theorem 1.3 | 8 | 6 | 6 |
| Theorem 1.4 | 1 | 1 | 1 |
| Entire active library | 9 | 9 | 7 |

The previous optimization already avoided singular support and global continuation on the four main paths. This revision proves the smooth support statement used in the paper without either input. The general external singular-support theorem for arbitrary first integrals remains unproved. The same distinction applies to the previous general continuation statement. Neither is a declaration in the new library.

The [seven precise statements](REMAINING_OBLIGATIONS.md) still use Lean's existing sorryAx. Each is a single named theorem with a direct admission in its own External file. Their types and files are compared to both older builds. The target statements have no admission dependency. No axiom is added to the project. The four proofs are conditional on these seven inputs collectively. Kernel replay validates proof terms in that environment and leaves the seven mathematical assertions open.

The independent review flags greater generality in the disconnected surface scope of LiStaffa and the closure, branch and orientability scope of Homoclinics. The paper's theorem on connected surfaces alone does not establish the full Lean input. Counting a literature input here does not certify the cited publication in that generality. No assumption was merged or changed to improve counts.

The new [graph](final/deps.tsv.gz) has one row per declaration and three separate prerequisite lists for type, body and structural dependencies. The verification tool checks every direct sorryAx user and compares each closure with its exact expected set. The separate Python audit reconstructs reachability and compares counts. [Statements](final/Statements.log), [axiom reports](final/Check.log) and [replay](recheck/replay.log) serve different purposes. The serialized type and target-body digests are in [evidence.json](evidence.json).

## Positive reachability evidence

The first [path in the compiled graph](paths.json) is theorem13 → denseRigidity → densityOnModel → selectPrimeMark → conjugateMember → supportInclusion. The same export records paths from supportInclusion to weakGap, scalar_of_negative and Fundamental.three_times, and from clear to scalar_of_negative and Fundamental.positive_dependence. Thus the shared geometric argument actually occurs in both compiled terms. The analyticRigidity closure reaches externalStableGraph alone, while the closures of clear and disk_arc_unique contain no admissions.
