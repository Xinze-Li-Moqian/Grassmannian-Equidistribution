# Jacobi index proof and transport sketch

Codex gpt-6.2-sol high, Jacobi lead, main checkout on `formalize-thm11`.
The five checked Section 2 children have now been accepted. GE-S2-segment
and GE-S2-closed remain conditional exactly on the registered external
GE-X-morseIndex obligation.

## Index lemma and definition

The component proofs for `GrassmannianYangyang.Provider.indexCriterion`
are the frozen segment equivalence, compact-test persistence and closedness
of the metric locus. The pointwise proof restricts the joint neighborhood
along the inclusion at the fixed metric and uses radial self-identification.
The flow invariance projection uses the frozen persistence statement, whose
full conjunction references reversal. The coordinator registered GE-D1-reverse
as a direct proof input. The frozen `GrassmannianYangyang.indexCriterion`
now links to its provider at `0451c04092b9998ee78cc1bb6a382b0ce6e845a5`,
verified by `campaign_ops.py receipt-hashes`. The coordinator promoted
GE-L2.3 to formalized. Both this lemma and GE-L2.4 remain conditional exactly
on GE-X-morseIndex.

GE-D2-index is the reviewed complete definition
`GrassmannianYangyang.normalIndex`. Its Lean code is unchanged. Commit
`3220f495bcc89eedb0155d67f4ac41be766551f9`, verified by
`campaign_ops.py receipt-hashes`, records its paper layer. The definition
uses the actual frozen geodesic flow and base projection, and the
pointwise curvature agrees with the source scalar convention. Consumer-use
examples cover negative witnesses, the square identity, time transport,
and persistence under a new metric. Formalized promotion was requested so
the definition can enter a scoped acceptance review with the two index lemmas.

## Cotangent transport sketch

`GrassmannianYangyang.Provider.jacobiCotangentTransport` compiles against
the frozen GE-S2-covector statement and proves the local first-integral
clause in full. The proof takes an interval with endpoints zero and the
negative time, uses compactness to keep nearby trajectories in the open
domain, and differentiates the resulting equality of function germs at
the endpoint. The proof obtains differentiability of the actual reverse
flow map in the two angular charts from
`GrassmannianEquidistribution.Surface.AngularFrame.joint_flow`.
The sign is from the initial negative differential. This accounts for
Overleaf §2 lines 131–135 and paper §3 lines 52–58.

The sketch at `67384deacd68656a378c77525f95e303a92aa1d0`, verified by
`campaign_ops.py receipt-hashes`, uses only the registered frozen covector
child. After canonical sketch publication, dispatch its proof. The child
should use the actual angular flow and its bracket and overlap identities.
The strict Variation implementation is a source reference for the local
mixed-partial calculation. The cached Tau Ceti second derivative tools
allow reuse of the calculation without adding the strict module's broader
distributional dependency closure.

## Verification

From `formalization_Yangyang/`, the individual provider and frozen-module
compiles used `lake env lean -o` to write the project-local artifacts.
The scoped blueprint commands used `--root ../blueprint --no-build` and
respectively `--lean GE-L2.3 GE-L2.4`, `--lean GE-D2-index`,
`--consumer-uses GE-D2-index`, and `--lean GE-L2.5`. All exited 0.
The last reports sketched. The other substantive statuses are proved,
with both index lemmas conditional on the external stub. Quality linters
exited 0 for both GE-L2.3 modules and for the cotangent provider. The
provider has one private helper and no failing quality findings.

Logs under `formalization_Yangyang/.lake/logs/jacobi/` include
`index-criterion-linked.log`, `index-criterion-linked-quality.json`,
`index-lemmas-linked-blueprint.log`, `normal-index-promotion-lean.log`,
`normal-index-promotion-consumers.log`, `jacobi-cotangent-provider.log`,
`jacobi-cotangent-provider-blueprint.log`, and
`jacobi-cotangent-provider-quality.json`.
The report and the two quality JSON files passed name verification.
`OK check-names: 3 file(s), 5 distinct name(s), 5 found in sources, 0 by Lean probe, 0 unresolved`.

The authorized `lake --no-cache build` from `formalization/` compiled
Surface JointAction alone. The build log is `joint-action-build.log` under
the same log directory. An earlier guarded attempt stopped after seeing
verbose replay output for cached commands. During the successful retry,
the build output and live process monitor saw no other compiler target.
The strict-library tracked source is clean.
