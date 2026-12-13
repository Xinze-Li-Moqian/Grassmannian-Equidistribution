# Remaining Jacobi statement registrations

Codex `gpt-6.2-sol` high, lead Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`. Main checkout on `formalize-thm11`. The four v1 candidates
below are prepared in the shared checkout. Focused Lean elaboration of each
candidate, a downstream public module import, and the quality checker all
exited 0. Each compile emits the expected theorem stub warning. Evidence is
in `formalization_Yangyang/.lake/logs/jacobi/`, using the files
`index-criterion-statement-build.log`, `positive-jacobi-statement-build.log`,
`covector-statement-build.log`, `jacobi-transport-statement-build.log`,
`remaining-statements-consumer.log`, and `remaining-statements-quality.json`.

| Node | `lean_target` | `lean_module` | Additional direct `statement_inputs` |
| --- | --- | --- | --- |
| GE-L2.3 | `GrassmannianYangyang.indexCriterion` | `GrassmannianYangyang.Frozen.Paper.IndexCriterion` | GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base |
| GE-L2.4 | `GrassmannianYangyang.positiveJacobiSolutions` | `GrassmannianYangyang.Frozen.Paper.PositiveJacobiSolutions` | GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base |
| GE-S2-covector | `GrassmannianYangyang.covectorTransport` | `GrassmannianYangyang.Frozen.Paper.CovectorTransport` | GE-D1-metric, GE-D1-sphere |
| GE-L2.5 | `GrassmannianYangyang.jacobiCotangentTransport` | `GrassmannianYangyang.Frozen.Paper.JacobiCotangentTransport` | GE-D1-metric, GE-D1-sphere |

GE-L2.3 preserves the complete-line conjugacy equivalence, persistence of a
fixed smooth test with reference-to-varied radial identification, openness
and time invariance of the directions, and smooth openness of the metric
complement. GE-L2.4 preserves the weighted square identity for each test and
absence of conjugacy on the given orbit with a positive C² Jacobi solution.

GE-S2-covector and GE-L2.5 use the smooth chart representation accepted for
GE-S2-frame. They quantify over every covering choice of smooth angular charts
along the orbit and every initial real continuous linear covector. The pairing
uses the derivative of the actual negative-time map based at the endpoint.
The general pairing derivative uses a single chart at the time of evaluation.
The Jacobi conclusions retain the curvature at the footpoint and the precise
absence of simultaneous zeros under characteristic nonzero initial data.
GE-L2.5 only requires the first integral to be smooth and satisfy its transport
equation on an open neighborhood of the whole orbit. Its signed conclusion is
the pairing for the actual negative differential and the positive angular
coordinate vector. There are no analytic or distribution hypotheses.

After canonical registration, run the four typed prints and import checks,
then commit candidate files by pathspec and dispatch a single statement
review batch. The active previous index-child review tests a disjoint earlier
candidate at `3bd9fc9d473720677d7691833d8b9774c228a437` with original report
`campaign/reviews/jacobi-index-children-statements.md`.
