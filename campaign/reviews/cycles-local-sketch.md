# Lead 4 sketch for GE-L3-local

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The provider `GrassmannianYangyang.Provider.localHyperbolicCycle` in `GrassmannianYangyang.Provider.Paper.LocalHyperbolicCycle` matches `GrassmannianYangyang.localHyperbolicCycle`. It applies GE-S3-trace with the frozen normal-form and nondegeneracy hypotheses, then intersects its eventual cycle witnesses with the eventual bound on the whole cycle's radius. Each prefix lies in the given neighborhood and the original closing predicate retains the chart membership and positive period. The positive trace gives the required absolute trace inequality. This adapts the neighborhood-fitting step of paper/sections/02-preliminaries.tex, lines 233–246, to the accepted uniform estimate.

| Check | Evidence in the Lean checkout |
| --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/LocalHyperbolicCycle.olean GrassmannianYangyang/Provider/Paper/LocalHyperbolicCycle.lean` | `.lake/logs/lead4-local-cycle-provider.log` |
| `quality_report.py` on the absolute provider path with `--json --linters --lake-dir formalization_Yangyang` under `lake env` | `.lake/logs/lead4-local-cycle-quality.json` |
| `lake env lean .lake/logs/Lead4LocalCycleLinkPreview.lean` with the axiom print | `.lake/logs/lead4-local-cycle-link-preview.log` |
| `check_blueprint.py --root ../blueprint --lean GE-L3-local --no-build` under `lake env` | `.lake/logs/lead4-local-cycle-sketch-check.log` |

Each check exited 0. The scoped checker reports `sketched` with every used frozen dependency registered. The frozen-link preview reports only the standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`. The frozen division notice concerns the numeral 2 in the cubic phase.

Candidate commit f66c8261e472f43523a0aab4e8320c715ac9a3b9. The following hashes are from `campaign_ops.py receipt-hashes --commit f66c8261e472f43523a0aab4e8320c715ac9a3b9` on the two candidate paths.

- `blueprint/nodes/GE-L3-local.md` sha256 ce9c843bcff8b6fba28072a2fb3a69be1f8a8f5fcabdd9584c76ba71914873c7
- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LocalHyperbolicCycle.lean` sha256 b48e59eae9746b68b4669415c613af81c2f54f58321a85697274909f09c01eff

`OK check-names: 2 file(s), 5 distinct name(s), 5 found in sources, 0 by Lean probe, 0 unresolved`.
