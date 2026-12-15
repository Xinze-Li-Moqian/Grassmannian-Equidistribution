# Source provenance and preservation

The historical paths below identify mathematical contributions and recovery points. The build only needs the canonical project and its pinned upstream packages.

## Sources checked

| Source | Authorship and recovery point | Independent comparison |
|---|---|---|
| Main | Xinze-Li-Moqian and Yangyang Li, `82557b03d6685e1a473699982888a072f090c7a2`, directory `formalization/` | All 992 historical Lean files agree byte for byte with the corresponding files in the minimal worktree. The original strict library, auxiliary checks and earlier external statements remain in Git history. |
| `formalize-thm11` | Yangyang Li, `49ca464f3be5f10c6beed984515eb30b55c01c8a`, directory `formalization_Yangyang/` | The 841 Lean files include 245 ports from the shared library. The final research overlay supplies another 39 such modules. All 284 match the main originals after adjusting import prefixes and removing the two provenance lines added by the porter. Each port needs only one implementation. |
| `research/minimal-20261215` | Project research worktree, uncommitted material preserved in `GrassmannianMinimal-research.zip` | The ZIP contains all 1,007 Lean sources from its `formalization/`, the 841 Yangyang sources under `.baseline/yangyang/`, and the scripts for regenerating the comparisons. Each source matched the corresponding local file byte for byte. The branch tip alone does not contain this work. |
| Temporary `Lean/` | Untracked local experiment, left in place | Of 750 Lean files, 742 match the final overlay byte for byte. `SupportApplication` differs in namespace and audit commands. Five additional modules match the research sources. The four proofs in `Theorems` match the reassembled proofs after renaming and whitespace normalization. The remaining file is an audit. |

The research ZIP has SHA-256 `f21a5e394933fb85348a7cf90476e4bfb4db56882aa4baa5e56d65a738c800ef`. The three changed implementations among the 841 shared Yangyang paths are `TransportModes`, `Szego` and `ConformalLengthVariation`. The archive's `minimal-research/scripts/overlay.py` records the replacements. Its comparison and support templates preserve the intermediate assemblies.

## Mathematical selection

| Historical source | Value and disposition |
|---|---|
| Main, `GrassmannianEquidistribution/Analysis`, `Geometry`, `Dynamics`, and `Paper/Definitions` | Shared tests, bundle geometry, local dynamics and measures. Corresponding imported ports carry the mathematics of the original contributors. |
| Main, `Paper/ConjugatePoints/Analytic.lean` under that library | A separate intrinsic regularity theorem for a weakly transported distribution with positive angular spectrum on an analytic oriented surface. The earlier `lemma33` and its atlas, chart, wave front and flat-model developments remain recoverable together. The hypotheses differ from those of the general analytic operator rule and from smooth-metric singular support. |
| Main, `Paper/Section05/Lemma_5_2`, and Yangyang, `PeriodicJacobi`, `FermiControls`, `UniqueNondegenerate`, `OrbitContinuation` | Green multipliers, twisted periodic normal fields, perturbations and smooth continuation remain valuable for stability questions. Weak persistence and two competitors suffice for the marked-length argument. The old perturbation route remains available in history. |
| Yangyang, `GrassmannianYangyang/Provider/Paper` and its helper modules | The proofs include Liouville invariance, quantitative Morse tracking, analytic rigidity, dynamics and the current approximation argument. Names beginning with `external` in the old interface can designate proved theorems. In particular `ExternalLiouville` has an implementation. |
| Yangyang, `ParallelLaw` and `TorusCounterexample` | A pair of opposite parallel directions gives a non-Liouville admissible measure. This is an independent example in §7. It requires no additional admitted module in the old import graph. |
| Yangyang, `SphereImplication`, `NoFocalApproximation` and `NonpositiveImplication` | Separate conditional applications preserved in the collaborator snapshot. The sphere route imports the genus-zero kernel input. The no-focal-points route uses four quotient and strip inputs. The nonpositive-curvature application uses Han and RHW. None is a prerequisite of the four principal statements. |
| Minimal worktree, `Projection`, `FourierLimit`, `Expansion`, `Orbital`, `Variation` and the reassembled proofs | These give the smooth projection, distributional summation, marked-length variation and tangent-bundle proofs selected for the main results. The two superseded Fourier assumptions and the line-based comparison proofs remain in the historical snapshots. |
| Minimal worktree, `Support`, `Jacobi`, `Fundamental`, `Transport`, `Angular`, `Selection` | The uniform mass estimate strengthens the support consequence. The three-time identity, weak obstruction, projected variance and affine moment arguments have independent uses. Individual abstract results do not by themselves discharge the geometric applications. |

The file counts above describe source inventories. The proof-term audit determines the obligations of the canonical results. Separate historical applications can have further assumptions.
