# Lead 4 GE-S2-abel sketch

Codex / gpt-6.2-sol / high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The provider `GrassmannianYangyang.Provider.abel` in `GrassmannianYangyang.Provider.Paper.Abel` matches the v1 declaration `GrassmannianYangyang.abel`. It applies `GrassmannianEquidistribution.hasSum_herglotz` for the probability formula and `GrassmannianYangyang.disintegrationAdmissible` for the bundle formula. Uniqueness of the conditional kernel identifies the densities in the frozen statement. The proof then adapts the Haar pairing and the interchange of the radial series with the integral, retaining the constant Liouville mode. It applies `Complex.tendsto_tsum_powerSeries_nhdsWithin_lt` directly to the convergent test-pairing partial sums. No external stub is needed.

The changed Lean file is `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Abel.lean`. `blueprint/nodes/GE-S2-abel.md` records its provider fields and Lean correspondence. The Lead 4 checkpoint records the node transition. The frozen declaration awaits canonical linkage.

| Check | Exit | Evidence |
| --- | --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/Abel.olean GrassmannianYangyang/Provider/Paper/Abel.lean` | 0 | `formalization_Yangyang/.lake/logs/lead4-abel-provider.log` |
| `quality_report.py` on the provider's absolute path with `--json --linters`, run under `lake env` | 0 | `formalization_Yangyang/.lake/logs/lead4-abel-quality.json` |
| `check_blueprint.py --root ../blueprint --lean GE-S2-abel --no-build` | 1 | `formalization_Yangyang/.lake/logs/lead4-abel-sketch-check.log` |

The scoped checker asks for four already audited proof inputs exposed by the disintegration witness and Haar pairing: GE-D1-area, GE-D1-base, GE-D1-normal, and GE-D1-reverse. Register those edges and rerun the scoped check before promoting and linking. No changes to statement inputs or the frozen type are needed.
