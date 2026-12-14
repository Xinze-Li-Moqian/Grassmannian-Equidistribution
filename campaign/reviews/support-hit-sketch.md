# Lead 4 sketch for GE-S3-hit

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The provider `GrassmannianYangyang.Provider.conjugateHit` in `GrassmannianYangyang.Provider.Paper.ConjugateHit` matches `GrassmannianYangyang.conjugateHit`. It turns the convergent subsequence into a cluster point. A continuous separator detects positive mass inside the open conjugate set, so some cumulative average has positive integral against that separator. Expanding the weighted probability and symmetrized time integrals yields a traversal that meets the conjugate set. If the traversal is reversed, reflecting a compact negative test by time negation gives the same index on the forward traversal. The frozen GE-L2.3 equivalences put the marked point in the conjugate set.

The proof adapts the open-set hitting and time-reversal arguments to the specified cumulative laws, the frozen scalar index, and the hypothesis on a given cluster support. It implements the support step of paper/sections/03-conjugate-points.tex, lines 74–80.

| Check | Evidence in the Lean checkout |
| --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/ConjugateHit.olean GrassmannianYangyang/Provider/Paper/ConjugateHit.lean` | `.lake/logs/lead4-conjugate-hit-provider.log` |
| `quality_report.py` on the absolute provider path with `--json --linters --lake-dir formalization_Yangyang` under `lake env` | `.lake/logs/lead4-conjugate-hit-quality.json` |
| `lake env lean .lake/logs/Lead4ConjugateHitLinkPreview.lean` with the axiom print | `.lake/logs/lead4-conjugate-hit-link-preview.log` |
| `check_blueprint.py --root ../blueprint --lean GE-S3-hit --no-build` under `lake env` | `.lake/logs/lead4-conjugate-hit-sketch-check.log` |

The provider compile, quality check and isolated link preview exited 0. The preview reports the three standard Lean axioms and `sorryAx` inherited through GE-X-morseIndex. The provider introduces no holes.

The scoped checker exited 1 because it needs GE-D1-region and GE-D2-radial in `proof_inputs`. Both enter through the type of GE-L2.3. Its other conjuncts mention the no-conjugate-points region and the radial identification, even when the proof projects only the index and flow clauses. Register those two audited edges, rerun the sketch gate, and link the frozen declaration once the gate passes.

Candidate commit ed2a373f0ad9754a0518c889977856da8dd60204. The following hashes are from `campaign_ops.py receipt-hashes --commit ed2a373f0ad9754a0518c889977856da8dd60204` on the two candidate paths.

- `blueprint/nodes/GE-S3-hit.md` sha256 15cdfef29573c2c4f324ab2fe3e3444f6de9aee4c936594f000112859c203007
- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateHit.lean` sha256 05e3051c88b066d5db99182bff397f673ff29f89bb315e4b7edf705be4043d09

`OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.
