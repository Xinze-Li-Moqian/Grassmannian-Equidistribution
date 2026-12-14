# Lead 4 linkage check for GE-L4.2

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The existing provider `GrassmannianYangyang.Provider.currentLengthBound` in `GrassmannianYangyang.Provider.Paper.CurrentLengthBound` is unchanged from its sketch commit. It applies the accepted mixed intersection bound to the same auxiliary disk, keeps the extended mass finite before taking its real value, and evaluates conformal speed against the unnormalized area marginal. The implementation follows paper/sections/04-currents.tex, lines 218–241. No changes to the provider, the frozen declaration, or shared geometry were made for this linkage check.

The provider commit is 9fd3fd0e19db99b8237e94772293eb3b931e006f. The mixed-count acceptance commit is 25c6c1c0e233077ff8ef0b1f7d32c88644d819ff. Both were verified with `campaign_ops.py receipt-hashes --commit` on the provider and on the count node and frozen module, respectively.

| Check | Exit | Evidence in the Lean checkout |
| --- | --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/CurrentLengthBound.olean GrassmannianYangyang/Provider/Paper/CurrentLengthBound.lean` | 0 | `.lake/logs/lead4-length-provider.log` |
| `quality_report.py` on the provider's absolute path with `--json --linters` under `lake env` | 0 | `.lake/logs/lead4-length-quality.json` |
| `lake env lean .lake/logs/Lead4LengthLinkPreview.lean` including the axiom print | 0 | `.lake/logs/lead4-length-link-preview.log` |
| `check_blueprint.py --root ../blueprint --lean GE-L4.2 --no-build` under `lake env` | 0 | `.lake/logs/lead4-length-sketch-check.log` |

The scoped audit reports `OK   GE-L4.2: sketched`. The link preview retains the frozen statement's unused-binder warning for `hC`, which is used in the proof of the inequality. Its axiom print has the standard Lean axioms and inherited `sorryAx` from GE-X-liouville and GE-X-morseTracking through GE-S4-count. Link the frozen statement by a private import and `Provider.currentLengthBound g h k hg hh o`.

The report and quality JSON returned `OK check-names: 2 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`.
