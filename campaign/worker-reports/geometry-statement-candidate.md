# Geometry statement review batch 1

Codex / gpt-6.2-sol / high, geometry lead Task task_2e3949f3de5f, Dispatch ctx_aa1c6a9af310. Work is committed on formalize-thm11 in the shared project checkout. The registered statement reviewer is Claude / claude-opus-5-5 / medium, Task task_17eceb626e12, Dispatch ctx_a7ed88c6ef20, in lead Run run_7fef509addb7. The paper coordinator copy goes to run_cef001381d97. Verdicts go in campaign/reviews/geometry-statement-v1-batch1.md.

| Node | Declaration in GrassmannianYangyang | Correspondence |
| --- | --- | --- |
| GE-D1-angle v1 | angularLaw | The existing angular map from each base point to a full-circle Haar probability on the sphere. Frame changes include reflections. |
| GE-D1-area v1 | area | The existing finite Riemannian measure built from the unoriented metric density. |
| GE-D1-curve v1 | IsClosedGeodesic | Positive marked period, periodicity, the full-line geodesic equation and unit velocity. The pinned Lean cache lacks the standalone strict-library closed-geodesic module. The candidate uses its exact formula and the already available Tau Ceti components. |
| GE-D1-jacobi v1 | HasConjugatePoints | The fixed metric induces the Levi-Civita connection. The covariant Jacobi predicate ranges over the full real line and requires two distinct times and a field nonzero somewhere. |
| GE-D1-orbitLaw v1 | orbitProbability | The existing pushforward of Haar probability over the circle of the whole marked period, specialized to the geodesic flow. |
| GE-D2-normalize v1 | normalizeVector | The existing same-footpoint radial normalization. Its total Lean extension sends zero to zero. |

The node files give the source locators. The complete definitions use the pinned strict library and Tau Ceti. The revised direct statement-input lists for angle and orbital probability reflect the frozen declarations in their elaborated types. GE-D2-map can follow when GE-D2-normalize is frozen.

## Local checks

Each of the six single-module compiles, quality checks with linters and individual blueprint review prints exited 0. The review prints all passed the complete-print check. The checker also elaborated the downstream examples in each review print. The commands below replay the checks from the repository root. Logs are under formalization_Yangyang/.lake/logs/geometry.

```sh
skill=/Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization
project="$PWD/formalization_Yangyang"
for name in AngularLaw Area ClosedGeodesic HasConjugatePoints OrbitProbability NormalizeVector; do
  module="GrassmannianYangyang/Frozen/Geometry/$name"
  (
    cd "$project"
    lake env lean -R . -o ".lake/build/lib/lean/$module.olean" -i ".lake/build/lib/lean/$module.ilean" "$module.lean" > ".lake/logs/geometry/$name.compile.log" 2>&1
  ) || exit
  python3 "$skill/modules/quality/quality_report.py" "$project/$module.lean" --lake-dir "$project" --json --linters > "$project/.lake/logs/geometry/$name.quality.json" 2>&1 || exit
done
cd "$project"
for node in GE-D1-angle GE-D1-area GE-D1-curve GE-D1-jacobi GE-D1-orbitLaw GE-D2-normalize; do
  python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --no-build --review "$node" > ".lake/logs/geometry/$node.statement.log" 2>&1 || exit
done
python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --check-print .lake/logs/geometry/{GE-D1-angle,GE-D1-area,GE-D1-curve,GE-D1-jacobi,GE-D1-orbitLaw,GE-D2-normalize}.statement.log
```

The six quality JSON files were name-checked together.

`OK check-names: 6 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`

## Committed candidate files

```text
commit a1a192b6e5f89388272d3e86ed3c8cb2a50399cc
sha256 c44d77b2b4a68894d8d3e5dc1e518c4ea0d31bb1c8d1a197c98d4a2c7ce057aa  blueprint/nodes/GE-D1-angle.md
sha256 f1c9effa95764b8fa955c346838f8eea10aafa1e5562ba93b7a1298a2b914c6a  blueprint/nodes/GE-D1-area.md
sha256 8732ab030181232435932a86af96b06754c8eed8a647839a7519d4318e7e9dda  blueprint/nodes/GE-D1-curve.md
sha256 3ec5546af02fff4770fa4b3557ecd847f8814b87b6e39e11621b4f07da418191  blueprint/nodes/GE-D1-jacobi.md
sha256 27d2c6103bb6ba4e0067f10585cbe8e24aac9c6f4bb4ec2c3dd8437f61eab5b9  blueprint/nodes/GE-D1-orbitLaw.md
sha256 d62698b6fdb7f95cd4dc6e0a04c271a688bf94ac85baf81f55d36c95c3e5b07d  blueprint/nodes/GE-D2-normalize.md
sha256 bb72bc7f563dac5e467542e14876d88742ad1cbb73e831bd4b2a2a681eaf0e55  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AngularLaw.lean
sha256 ba447241c2e06d06fc40fccce0df2448cd3bbe4474c09f734258f1a24d819ba1  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean
sha256 5d86bd59ebb5ab8b827157b243bd236b50d3b675f0aa342a8ed59e08c9ca786d  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ClosedGeodesic.lean
sha256 fce1e1d40fea3f36d52e6c6b243dbd242c2e58162a8ffe06c77ecc648adfe32d  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/HasConjugatePoints.lean
sha256 b1995dbdd81d8ef847ae6731cdd5fcfec0af8174a51b0d8806043941ab6aa616  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/OrbitProbability.lean
sha256 d9c77f40016702c2fb51f7c6f6ff565744c0d1ee7b63da7565509f6f9a44e885  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NormalizeVector.lean
(computed by: campaign_ops.py receipt-hashes --commit a1a192b6e5f89388272d3e86ed3c8cb2a50399cc blueprint/nodes/GE-D1-angle.md blueprint/nodes/GE-D1-area.md blueprint/nodes/GE-D1-curve.md blueprint/nodes/GE-D1-jacobi.md blueprint/nodes/GE-D1-orbitLaw.md blueprint/nodes/GE-D2-normalize.md formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AngularLaw.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ClosedGeodesic.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/HasConjugatePoints.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/OrbitProbability.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NormalizeVector.lean)
```
