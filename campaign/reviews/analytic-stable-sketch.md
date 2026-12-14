# Lead 4 sketch for GE-S3-stable

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

The provider `GrassmannianYangyang.Provider.stableChart` in `GrassmannianYangyang.Provider.Paper.StableChart` proves the analytic stable chart of `GrassmannianYangyang.stableChart`. It constructs analytic flow coordinates on the orientation cover and descends the box and its ambient projection by a local analytic tangent inverse. Projection of the analytic lifted time map yields analyticity of the marked-period return on the surface even when the lifted orbit changes sheet. The project’s symplectic-return bridge transfers determinant one to the regular analytic chart. The multiplier condition then diagonalizes its derivative with a stable and an unstable real multiplier.

The provider restricts the diagonal return to an analytic local diffeomorphism and applies the frozen stable-graph theorem. A continuous extension of its graph gives a shear with analytic germ and fixed time coordinate. It transports all iterates of points trapped in a small ball into the original trapping ball. Conversely the new axis is invariant near the origin, and its scalar derivative gives a contraction there. The same trapping radius therefore works for the local equivalence in both directions. This implements paper/sections/03-conjugate-points.tex, lines 176–181, allowing both orientation types and both signs of the real multipliers.

| Check | Evidence in the Lean checkout |
| --- | --- |
| Per-file prerequisites `Geometry/Manifold/Riemannian/Surface/AnalyticAction`, `Geometry/Manifold/AnalyticFlow` and `Dynamics/Flow/AnalyticBox` in the original generic library, serialized with `lake env lean --root=../formalization -o` | `.lake/logs/lead4-stable-upstream-AnalyticAction.log`, `.lake/logs/lead4-stable-upstream-AnalyticFlow.log`, `.lake/logs/lead4-stable-upstream-AnalyticBox.log` |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/StableChart.olean GrassmannianYangyang/Provider/Paper/StableChart.lean` | `.lake/logs/lead4-stable-chart-provider.log` |
| `quality_report.py` on the absolute provider path with `--json --linters --lake-dir formalization_Yangyang` under `lake env` | `.lake/logs/lead4-stable-chart-quality.json` |
| `lake env lean .lake/logs/Lead4StableChartLinkPreview.lean` with the axiom print | `.lake/logs/lead4-stable-chart-link-preview.log` |
| `check_blueprint.py --root ../blueprint --lean GE-S3-stable --no-build` under `lake env` | `.lake/logs/lead4-stable-chart-sketch-check.log` |

All checks exited 0. The scoped checker reports `sketched` with every used frozen dependency registered. The frozen-link preview reports the three standard Lean axioms and `sorryAx` inherited through GE-X-abbondandoloMajer and GE-X-symplecticReturn.

Candidate commit 318c7a95c2d33e88fd26ab72ced5a6580338dbbd. The following hashes are from `campaign_ops.py receipt-hashes --commit 318c7a95c2d33e88fd26ab72ced5a6580338dbbd` on the two candidate paths.

- `blueprint/nodes/GE-S3-stable.md` sha256 09e7119bba4c40b795205a4a80cbc1f09d8bb64871ba9cdb4d0ede1e44903379
- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StableChart.lean` sha256 c1289d02897a25bbf563e83daeb89cfd581158a76206ad4b9cb52377676a4e04

`OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.
