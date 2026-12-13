# Jacobi statement reviews and next registrations

Lead Codex `gpt-6.2-sol`, high, Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`. Main checkout on `formalize-thm11`. The assigning lead Run
is `run_ddd112c20fc9`. The paper coordinator Run is `run_cef001381d97`.

## Reviews in flight

The candidate is commit `1cc9fe37b2307ec56156172403bba89330704e66`.
`campaign_ops.py receipt-hashes --commit 1cc9fe37b2307ec56156172403bba89330704e66`
on the two nodes and their modules gives:

```text
403be8a5e20cf9465c12a2a78b1fc158061c65ef63a8e3c42198b9a97e7d3fb0  blueprint/nodes/GE-S2-frame.md
f4c9c928a4510a3c288643dbe1436a93538e6a146be5ca28a7eb39a318145241  blueprint/nodes/GE-X-morseIndex.md
34dd014eb9a858f8e7288668ebf8cbf72672d5701605c9f5840334357a0ce4f4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean
15d9a948a06d22b70eb3e0cbb2cbf119707a494e9533a584625e0a24c391ce98  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean
```

From formalization_Yangyang/, each source compiled directly via `lake env
lean`, showing the expected stub warning. The public module consumer and
quality check exited 0. The `check_blueprint.py --root ../blueprint --no-build
--lean GE-S2-frame GE-X-morseIndex` check exited 0, with `frozen` for the frame
stub and `external` for the Morse stub. The individual `--no-build --review`
and shared `--check-print` checks exited 0, with no elisions, printer failures,
or Lean errors. Logs are in `.lake/logs/jacobi/`, chiefly
`frame-morse-blueprint.log`, `frame-review-candidate.log`,
`morse-review-candidate.log`, `frame-morse-consumer.log` and `frame-morse-quality.json`.
These are statement checks. The coordinator publishes each canonical freeze
after the independent verdict.

| Node | Reviewer | Task / Dispatch / terminal | Original report destination |
| --- | --- | --- | --- |
| GE-S2-frame | Claude `claude-opus-5-5` medium | `task_66a73c6ffd7b` / `ctx_d29a13c8a1ef` / `structworker_3d300da9-1db5-4a4b-a245-b59b921ca21b` | `campaign/reviews/GE-S2-frame-statement.md` |
| GE-X-morseIndex | Claude `claude-opus-5-5` medium, `literature` package | `task_1d8a8ffd338f` / `ctx_3014a426f9a7` / `structworker_06c9ea05-fed3-4a57-a53c-16ffcddb1f59` | `campaign/reviews/GE-X-morseIndex-statement.md` |

Each reviewer settles its Task in the lead Run and independently copies
its immutable report to the paper Run. GE-D2-index had a passing independent
review, a successful direct copy and a canonical freeze. Its reviewer has
been archived by Orca.

## Next statement registrations

GE-D2-index is now frozen, and the canonical statement-input edges for the
three index children are registered. Each draft elaborates and has a local
`.olean`. Compilation emitted only the expected stub warning, and the
public-import consumer and quality checks exited 0. See
`index-children-consumer.log` and `index-children-quality.json`.

| Node | `lean_target` requested | `lean_module` requested |
| --- | --- | --- |
| GE-S2-segment | `GrassmannianYangyang.conjugateDirection_iff_negativeIndex` | `GrassmannianYangyang.Frozen.Paper.ConjugateDirectionIffNegativeIndex` |
| GE-S2-persist | `GrassmannianYangyang.normalIndexPersistence` | `GrassmannianYangyang.Frozen.Paper.NormalIndexPersistence` |
| GE-S2-square | `GrassmannianYangyang.normalIndex_eq_of_positive_jacobi` | `GrassmannianYangyang.Frozen.Paper.PositiveJacobiIndex` |

The segment statement is a complete-line equivalence and requires no Morse
index assumption in its type. Its eventual proof depends on the registered
literature child. The persistence statement retains the same test under a
chart C² product neighborhood and includes time-flow and reversal invariance.
The square statement gives the exact weighted integral for a positive C²
global Jacobi solution and every smooth compact test. Once the three names
are registered, run the typed statement checks, commit by pathspec and batch
their independent review.

The retained preparation workers and their named waits are recorded in
`campaign/worker-reports/jacobi-index-review-packet.md`. Its persistence report
contains the namespace used by `open scoped TauCeti.MetricCInfty`, which the name
checker treats as a declaration name. The original report is preserved.
