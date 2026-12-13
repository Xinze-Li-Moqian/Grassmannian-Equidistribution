# GE-D2-index v1 statement review packet

Lead Codex `gpt-6.2-sol` high, source Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`. Main checkout, branch `formalize-thm11`.

The exact candidate is commit `2a34d364b2a3c30c351644eb0758d54f5d1347ac`.
`campaign_ops.py receipt-hashes --commit 2a34d364b2a3c30c351644eb0758d54f5d1347ac`
on the two candidate paths gives:

```text
80d33f44c58d1ad0cd2c47d632c594b3ef3e98cd85038b1fae3b89dc90fed3fc  blueprint/nodes/GE-D2-index.md
e958827241f46d29f52d57dc2d69978ffe319b65713c201cfb77413a9c1f2ac5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean
```

The definition `GrassmannianYangyang.normalIndex` uses the frozen base
projection and geodesic flow and pinned Tau Ceti scalar curvature. Its formula
is equivalent by unfolding to the strict library's diagonal normal index.
The paper's real, compactly supported smooth test and strict inequality are
demonstrated in the downstream consumer examples. The same block checks the
square identity expression, time shift and fixed-test persistence expression.

Mechanical evidence passed from formalization_Yangyang/. Logs are in
`.lake/logs/jacobi/`.

| Check | Exit | Output |
| --- | --- | --- |
| `lake env lean GrassmannianYangyang/Frozen/Paper/NormalIndex.lean` | 0 | `normal-index-lean.log` |
| `lake env lean .lake/logs/jacobi/NormalIndexConsumer.lean` | 0 | `normal-index-consumer.log` |
| Quality with `--json --linters` and explicit Lake directory | 0 | `normal-index-quality.json`, zero findings |
| `check_blueprint.py --root ../blueprint --no-build --lean GE-D2-index` | 0 | `normal-index-blueprint-final.log`, reports the definition `proved` |
| `check_blueprint.py --root ../blueprint --no-build --consumer-uses GE-D2-index` | 0 | `normal-index-consumer-blueprint.log` |
| `check_blueprint.py --root ../blueprint --no-build --review GE-D2-index` | 0 | `normal-index-review-candidate.log` |
| `check_blueprint.py --root ../blueprint --check-print .lake/logs/jacobi/normal-index-review-candidate.log` | 0 | Zero elisions, printer failures or Lean errors |

Independent reviewer Claude `claude-opus-5-5` medium was admitted as Task
`task_9a53f720df23`, Dispatch `ctx_44b5648dadaf`, terminal
`structworker_bb1e5804-01bd-4242-bed4-94d9bcf3c3ba`. The immutable report is
assigned to `campaign/reviews/GE-D2-index-statement.md`. It is due independently
to both lead Run `run_ddd112c20fc9` and paper coordinator Run `run_cef001381d97`.
The coordinator publishes the fingerprint and freeze after a passing verdict.

The authorized targeted import build also completed locally. The log
`strict-import-build.log` records only Tau Ceti and strict project builds,
including the two requested modules. The oriented-frame statement uses the
positive angular coordinate vector directly. Its draft needs no additional
strict Vertical import for statement elaboration.

## Next canonical registrations

Both theorem candidates elaborate in a focused `lake env lean` invocation,
with the expected stub warning. Their public import consumer and quality checks
also passed. See `frame-morse-consumer.log` and `frame-morse-quality.json`.
Their declaration names need canonical registration before an immutable
statement candidate can be sent.

| Node | `lean_target` | `lean_module` |
| --- | --- | --- |
| GE-S2-frame | `GrassmannianYangyang.orientedFrameBrackets` | `GrassmannianYangyang.Frozen.Paper.OrientedFrameBrackets` |
| GE-X-morseIndex | `GrassmannianYangyang.morseIndex` | `GrassmannianYangyang.Frozen.Paper.MorseIndex` |

The geometry lead's registered GE-D1-jacobi input is now statement-frozen.
The upcoming index children will mention the following upstream frozen
declarations directly in their types, in addition to their existing
statement inputs:

| Child | Direct statement edges to add | Statement terms |
| --- | --- | --- |
| GE-S2-persist | GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-reverse | Smooth metrics, unit directions, time shifts, direction reversal |
| GE-S2-square | GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base | Smooth metrics, unit directions, footpoint of the orbit in the curvature coefficient |
| GE-S2-segment | GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base | Smooth metrics, unit directions, complete geodesic for the conjugacy predicate |

The v1 freeze check requires direct occurrences even when the declarations
are available through a transitive import. The proposed edges keep each
child's current source scope.

## Retained preparation workers

Both replacement workers delivered and are live and retained in the Jacobi
Run. Their next named requests require frozen proof children and checked
parent sketches. There are no proof workers yet.

| Scope | Task / Dispatch | Terminal | Output and next request |
| --- | --- | --- | --- |
| Persistence and closedness, Antigravity `gemini-4-neon-low` | `task_3e26a7518992` / `ctx_301437f107f3` | `structworker_4e6f6212-0ee6-4db3-8900-4ce6fd436f64` | `campaign/worker-reports/jacobi-persistence-closure-preparation.md`; wait for the checked parent with frozen persistence child |
| Signed local first integral, Codex `gpt-6.3-astra` medium | `task_1283b8a2097f` / `ctx_b81a0c79616f` | `structworker_674c80c1-240c-4518-959a-de42fc8ce8c3` | `campaign/worker-reports/jacobi-local-first-integral-preparation.md`; wait for the checked parent with frozen cotangent child |

The persistence report's suggested edge list describes available imports.
For the campaign checker, register the direct edges above. The canonical
reversal node is GE-D1-reverse.
