# Lead 4 sketch for GE-S3-gap

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The provider `GrassmannianYangyang.Provider.gapIdentity` in `GrassmannianYangyang.Provider.Paper.GapIdentity` proves the unchanged v1 interface `GrassmannianYangyang.gapIdentity`. Equality on continuous tests identifies the local law on Borel sets. Uniqueness of the joint law on the fiber graph identifies the specific conditional used by the mode densities and proves zero mass on the entire periodic gap. The proof uses the frozen disintegration and Abel results. With a smooth angular atlas, local uniqueness identifies the distribution represented by the boundary integral with respect to Liouville probability. Haar disintegration and continuity yield equality throughout the gap for almost every base point. A locally dominated derivative and the circle-to-real pushforward give the stated cotangent and inverse-sine-square formulas.

The source argument is in paper/sections/03-conjugate-points.tex, lines 22–48. The provider adapts the original restricted pairing and derivative arguments to the actual bundle measure, allowing a merely continuous moving frame. It proves the boundary identities on the entire open arc on the common full-measure base set, which suffices for the frozen compact-subset conclusion. The changed paths are the provider and its blueprint correspondence. The local link preview uses the frozen file with only a private provider import and replacement proof body.

| Check | Exit | Evidence in the Lean checkout |
| --- | --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/GapIdentity.olean GrassmannianYangyang/Provider/Paper/GapIdentity.lean` | 0 | `.lake/logs/lead4-gap-provider.log` |
| `quality_report.py` on the provider's absolute path with `--json --linters` under `lake env` | 0 | `.lake/logs/lead4-gap-quality.json` |
| `lake env lean .lake/logs/Lead4GapLinkPreview.lean` | 0 | `.lake/logs/lead4-gap-link-preview.log` |
| `check_blueprint.py --root ../blueprint --lean GE-S3-gap --no-build` under `lake env` | 1 | `.lake/logs/lead4-gap-sketch-check.log` |

The scoped check asks for the already audited GE-D1-reverse proof edge. The projection from the disintegration witness factors through its reversal-invariance conjunct. It also flags the frozen use of totalized division and inversion. Both angular kernels use their ordinary values off the periodic diagonal, and the conditional assigns zero mass to that diagonal at each test angle. Register GE-D1-reverse, rerun the scoped check, and then link the frozen declaration. No new external stub is needed.

Candidate e53b489939f90f8a83699eeeeecc11f4106e6a52 was verified by `campaign_ops.py receipt-hashes --commit e53b489` on the provider and node. Evidence name check returned `OK check-names: 2 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`.
