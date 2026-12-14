# Lead 4 sketch for GE-S3-regular

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The provider `GrassmannianYangyang.Provider.regular` in `GrassmannianYangyang.Provider.Paper.Regular` builds the smooth invariant representative on the open intersection of the conjugate locus and the complement of the measure support. Its type matches the frozen interface `GrassmannianYangyang.regular`. The provider constructs the positive reconstruction, represents its zeroth and first modes by one and zero, applies the frozen singular-support and index results, and proves invariance of the probability's closed support by the time maps and their inverses.

On the regular set, the local representatives agree by the smooth-test separation argument in the original Section 3 development. For each test supported in the chosen open set, a smooth partition of unity subordinate to those neighborhoods produces finitely many smooth terms on the compact sphere bundle. Their representation identities sum to the desired pairing. The provider applies the original local integration-by-parts argument to the resulting representative using the frozen normalized-Liouville consequence of the citation. This implements paper/sections/03-conjugate-points.tex, lines 14–20, and overleaf/sections/03-conjugate-points.tex, lines 10–23 and 46–62.

| Check | Evidence in the Lean checkout |
| --- | --- |
| Provider compile and serialization with `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/Regular.olean GrassmannianYangyang/Provider/Paper/Regular.lean` | `.lake/logs/lead4-regular-provider.log` |
| `quality_report.py` on the provider's absolute path with `--json --linters` under `lake env` | `.lake/logs/lead4-regular-quality.json` |
| `lake env lean .lake/logs/Lead4RegularLinkPreview.lean`, including the axiom print | `.lake/logs/lead4-regular-link-preview.log` |
| `check_blueprint.py --root ../blueprint --lean GE-S3-regular --no-build` under `lake env` | `.lake/logs/lead4-regular-sketch-check.log` |

The provider compile, link preview, and quality report exited 0. The linked preview uses the standard Lean axioms and inherits cited stubs from its registered dependencies. The provider adds no axiom or hole. Candidate b63abb43941f87da5adb5295119953d70f7bceb8 was verified by `campaign_ops.py receipt-hashes --commit b63abb439` on the node and provider.

The scoped check exited 1 solely because it requires the audited GE-D1-region and GE-D2-radial proof edges. Projecting the openness and invariance conjunct of the frozen index criterion carries the types of its other conjuncts, which use both definitions. Register those edges, rerun the sketch check, then link the unchanged frozen statement. The dependency closure is conditional on GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, and GE-X-morseIndex.

The report and quality JSON returned `OK check-names: 2 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`.
