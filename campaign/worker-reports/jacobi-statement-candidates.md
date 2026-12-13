# Jacobi statement candidates

Lead Codex `gpt-6.2-sol` high, Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`. Main checkout, branch `formalize-thm11`.
Jacobi Run `run_ddd112c20fc9`, paper Run `run_cef001381d97`.

## GE-D2-index v1

The candidate defines `GrassmannianYangyang.normalIndex` as the Lebesgue
integral on the real line of the squared derivative minus half the scalar
curvature along the orbit times the squared test. A consumer supplies real
smoothness and compact support when quantifying negative tests. The candidate
reuses the frozen base projection and geodesic flow and the pinned Tau Ceti
scalar curvature. It uses the same formula as the strict library's
`GrassmannianEquidistribution.SmoothMetric.normalIndex` at
`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:30`.
The paper convention specializes to dimension two, where half scalar curvature
is Gaussian curvature. The function accepts any real test as a Lean term;
the source's assertions only use smooth compactly supported tests.

`campaign_ops.py receipt-hashes --commit 5952f3547e648576f514cc34da8ef011ffacc15f` on the following path gives:

```text
e958827241f46d29f52d57dc2d69978ffe319b65713c201cfb77413a9c1f2ac5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean
```

Focused checks from formalization_Yangyang/:

| Check | Exit | Log under `.lake/logs/jacobi/` |
| --- | --- | --- |
| `lake env lean GrassmannianYangyang/Frozen/Paper/NormalIndex.lean` | 0 | `normal-index-lean.log` |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Frozen/Paper/NormalIndex.olean GrassmannianYangyang/Frozen/Paper/NormalIndex.lean` | 0 | `normal-index-build.log` |
| `lake env lean .lake/logs/jacobi/NormalIndexConsumer.lean` using a module public import and a compact negative-test expression | 0 | `normal-index-consumer.log` |
| `quality_report.py` with the absolute candidate source path and `--lake-dir formalization_Yangyang --json --linters`, run from the Git root | 0 | `normal-index-quality.json` |
| `check_blueprint.py --root ../blueprint --no-build --review GE-D2-index` with the original edge list | 1 | `normal-index-review.log` |
| `check_blueprint.py --root ../blueprint --no-build --lean GE-D2-index` after the canonical edge edit | 0 | `normal-index-blueprint-final.log` |
| `check_blueprint.py --root ../blueprint --no-build --review GE-D2-index` after the canonical edge edit | 1 | `normal-index-review-final.log` |

The coordinator added GE-D1-metric and GE-D1-sphere as direct statement inputs.
The Lean node check reports `proved` for the definition. The typed print
elaborates and the review command now fails only because the node requires a
`lean consumer-uses` block under Lean correspondence. Add representative
consumer expressions, mechanically check them, and rerun the review print
before dispatching the independent reviewer.

## GE-S2-frame and GE-X-morseIndex v1

The working drafts are `GrassmannianYangyang.Frozen.Paper.OrientedFrameBrackets`
and `GrassmannianYangyang.Frozen.Paper.MorseIndex`. The frame draft expresses the
global frame in the smooth angular atlas, including the cover, coordinate
compatibility, and the geodesic and rotation generator identifications. The
Morse index draft uses the exact registered strict predicate and the explicit
surface and manifold binders from `formalization/ExternalInputs/MorseIndex.lean:30`.
The strict index counts conjugate times in the open segment after its left
endpoint. The theorem remains a registered literature obligation when frozen.

The focused `lake env lean` invocations exited 1 before elaboration because
the strict imports `GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation`
and `GrassmannianEquidistribution.Paper.External.MorseIndex` have no local Lean
objects. See `frame-statement-lean.log` and `morse-statement-lean.log`.
The two-target Lake preflight with `--no-build --no-cache` refused out-of-date
symlinked Tau Ceti targets starting at local orthonormal frames and basic
differential forms. See `strict-import-preflight.log`. The preflight performed
no rebuild under the shared packages. Owner answer `q1213-163935` authorizes
the successor's scoped build of the two requested modules and their Tau Ceti
and strict-library prerequisites. The independent Morse index
reviewer launcher passed a dry-run with the `literature` package and the
lead-owned Run. GE-D1-jacobi also awaits its canonical freeze as a registered
input. No reviewer was admitted for either draft.
