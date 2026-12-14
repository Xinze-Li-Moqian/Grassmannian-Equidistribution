# Lead 4 sketch for GE-S3-J

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The provider `GrassmannianYangyang.Provider.positiveJacobi` in `GrassmannianYangyang.Provider.Paper.PositiveJacobi` matches `GrassmannianYangyang.positiveJacobi`. It identifies the supplied and regular representatives on the common open orbit neighborhood by uniqueness of the same positive-mode limit and separation by smooth tests. The local product chart supplies a real angle box. A Borel lift of the relative circle angle pushes the given disintegration to the real-angle probability family used in GE-S3-sign. This gives the lower bound everywhere on the orbit. Smoothness of the rotation derivative gives the full regularity. The negative differential of the imaginary part pairs with the transported vertical coordinate in GE-L2.5, yielding the scalar Jacobi equation with curvature equal to half the scalar curvature.

The proof adapts the orbit and transport arguments in paper/sections/03-conjugate-points.tex, lines 15–24 and 40–61, using the supplied reconstruction and the frozen child statements. GE-L2.4 supplies the downstream index contradiction after the field returned here.

| Check | Evidence in the Lean checkout |
| --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/PositiveJacobi.olean GrassmannianYangyang/Provider/Paper/PositiveJacobi.lean` | `.lake/logs/lead4-positive-jacobi-provider.log` |
| `quality_report.py` on the absolute provider path with `--json --linters --lake-dir formalization_Yangyang` under `lake env` | `.lake/logs/lead4-positive-jacobi-quality.json` |
| `lake env lean .lake/logs/Lead4PositiveJacobiLinkPreview.lean` with the axiom print | `.lake/logs/lead4-positive-jacobi-link-preview.log` |
| `check_blueprint.py --root ../blueprint --lean GE-S3-J --no-build` under `lake env` | `.lake/logs/lead4-positive-jacobi-sketch-check.log` |

The provider compile, quality check and isolated link preview exited 0. The preview reports the three standard Lean axioms and `sorryAx` inherited through the cited inputs. The provider introduces no holes. The expected conditional dependencies are GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville and GE-X-morseIndex.

The scoped checker exited 1 because it needs GE-D1-area, GE-D1-normal and GE-D1-reverse in `proof_inputs`. The local law disintegrates against normalized area and uses its equality of almost-everywhere filters with area. The unused reversal identity is part of the dependent disintegration hypothesis whose fibre concentration is projected. Register those edges, rerun the sketch gate, and link the frozen declaration once the gate passes.

Candidate commit d046d1b88f76ae0d45b4b7a0c68f652b3d69eb94. The following hashes are from `campaign_ops.py receipt-hashes --commit d046d1b88f76ae0d45b4b7a0c68f652b3d69eb94` on the two candidate paths.

- `blueprint/nodes/GE-S3-J.md` sha256 4e18e57b04cbd90acd611d3986b7aeda275e896f309f7e52a0d57373843c6e7b
- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobi.lean` sha256 6707ad8b8ab5533ed490812a2a829cf06cb5471641aae8ff0833e11539d39df2

`OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.
