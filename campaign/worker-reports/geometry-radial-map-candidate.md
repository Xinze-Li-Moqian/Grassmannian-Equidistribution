# Geometry radial map statement candidate

Geometry lead Codex / gpt-6.2-sol / high, Task task_2e3949f3de5f, Dispatch ctx_aa1c6a9af310, in the shared project checkout on formalize-thm11. Review scope is GE-D2-map v1.

Independent review was admitted as Claude / claude-opus-5-5 / medium, Task task_60df37422f50, Dispatch ctx_822f0ef4ad4f, in geometry Run run_7fef509addb7. The reviewer has the radial map and its canonical normalization freeze at `2a5f5720497f4068daace4053c1fbd814c23d602`. Its report goes to `campaign/reviews/geometry-radial-map-statement-v1.md`, with a copy to the paper Run run_cef001381d97.

The declaration maps a unit vector for the source metric to the same tangent ray at the same footpoint, normalized in the destination metric. It uses the frozen normalization, sphere and metric interfaces. The source unit vector has nonzero fibre component, so the existing metric norm identity and normalization theorem certify membership in the destination unit sphere. The definition agrees with the pinned radial map. The downstream probes check the normalized tangent vector, the unchanged footpoint and reuse of the continuous map theorem under finite dimensionality. The algebraic definition needs no finite dimensionality instance.

Source locators are overleaf/sections/02-preliminaries.tex:18–21 and paper/sections/02-preliminaries.tex:4–9. The reused unit and normalization results are in formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean and Radial.lean.

## Checks

The following commands exited 0 from the stated working directories. Logs are under formalization_Yangyang/.lake/logs/geometry.

```sh
skill=/Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization
project="$PWD/formalization_Yangyang"
module=GrassmannianYangyang/Frozen/Geometry/RadialMap
(
  cd "$project"
  lake env lean -R . -o ".lake/build/lib/lean/$module.olean" -i ".lake/build/lib/lean/$module.ilean" "$module.lean" > .lake/logs/geometry/RadialMap.compile.log 2>&1
)
python3 "$skill/modules/quality/quality_report.py" "$project/$module.lean" --lake-dir "$project" --json --linters > "$project/.lake/logs/geometry/RadialMap.quality.json" 2>&1
cd "$project"
python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --no-build --review GE-D2-map > .lake/logs/geometry/GE-D2-map.statement.log 2>&1
python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --check-print .lake/logs/geometry/GE-D2-map.statement.log > .lake/logs/geometry/GE-D2-map.print-validation.log 2>&1
python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --no-build --lean GE-D1-angle GE-D1-area GE-D1-curve GE-D1-jacobi GE-D1-orbitLaw GE-D2-normalize GE-D2-map > .lake/logs/geometry/final-seven-lean.log 2>&1
```

The statement check confirmed all three inputs at their recorded frozen or accepted statuses and elaborated the downstream probes. The final Lean check reported proved for the six reviewed definitions and the radial map. The independent statement verdict and radial map freeze are still required.

The candidate report and lint JSON pass the name checker.

`OK check-names: 2 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`

## Committed candidate files

```text
commit f30916a2e3d5fce4f98e2f70edefdb3d827298c7
sha256 f5f8008605d150b7ad4ccd3092c7750c2fa750f7c452e5574a1eb92aac5cc444  blueprint/nodes/GE-D2-map.md
sha256 cf104be14f97ae82d35dbcbfa8d6d9ce2b2425a72d029d93512d63493c6d7431  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/RadialMap.lean
(computed by: campaign_ops.py receipt-hashes --commit f30916a2e3d5fce4f98e2f70edefdb3d827298c7 blueprint/nodes/GE-D2-map.md formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/RadialMap.lean)
```
