# Lead 4 sketch for GE-S1-generic

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The provider `GrassmannianYangyang.Provider.genericBase` in `GrassmannianYangyang.Provider.Paper.GenericBase` matches `GrassmannianYangyang.genericBase`. Residual-filter monotonicity applies the implication at each metric in the frozen Li–Staffa result. The provider keeps its marked sequence as the witness and applies the frozen continuous-test extension to the simultaneous smooth-test convergence. The cited hypothesis already uses the marked periods and normalized area in the required time coordinates. The closed-geodesic correspondence explains that normalization in the expansion.

This adapts the base-equidistribution reduction in paper/sections/01-introduction.tex, lines 47–59, and paper/sections/06-conclusion.tex, lines 19–23, to the frozen marked-orbit interface.

| Check | Evidence in the Lean checkout |
| --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/GenericBase.olean GrassmannianYangyang/Provider/Paper/GenericBase.lean` | `.lake/logs/lead4-generic-base-provider.log` |
| `quality_report.py` on the absolute provider path with `--json --linters --lake-dir formalization_Yangyang` under `lake env` | `.lake/logs/lead4-generic-base-quality.json` |
| `lake env lean .lake/logs/Lead4GenericBaseLinkPreview.lean` with the axiom print | `.lake/logs/lead4-generic-base-link-preview.log` |
| `check_blueprint.py --root ../blueprint --lean GE-S1-generic --no-build` under `lake env` | `.lake/logs/lead4-generic-base-sketch-check.log` |

All four checks exited 0. The scoped checker reports `sketched` with no missing edges and lists GE-S1-curves as unused in the Lean proof. The frozen link preview reports the three standard Lean axioms and `sorryAx` inherited solely through GE-X-liStaffa. The provider introduces no holes.

Candidate commit 0fcdb5340fceb91b2ba7bf019f26f0e076359ec5. The following hashes are from `campaign_ops.py receipt-hashes --commit 0fcdb5340fceb91b2ba7bf019f26f0e076359ec5` on the two candidate paths.

- `blueprint/nodes/GE-S1-generic.md` sha256 bf5f3bc569b357ec2fc028b2311b3e9e69ef396e1b655d2e0912e203dada3280
- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/GenericBase.lean` sha256 74e0b9598bbe3499618b7a683a6ca07cdf9578b8e0cf7431779a9c5f16bdea24

`OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.
