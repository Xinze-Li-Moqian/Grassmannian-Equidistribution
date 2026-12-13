# Geometry foundation handoff

Lead Codex / gpt-6.2-sol / high, Task task_2e3949f3de5f, Dispatch ctx_aa1c6a9af310. The geometry Run is run_7fef509addb7 and the paper Run is run_cef001381d97. The shared checkout is /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution on formalize-thm11.

## Ready for canonical promotion

The 18 constitutional geometry definitions already have both independent statement passes. Their v1 Lean declarations and fingerprints match the recorded freeze. This change records the paper layer and probes the operations used by the consuming statements. All 18 report proved and all 18 pass their consumer-use gate. These are complete definitions, so their passed statement reviews supply the acceptance evidence under the blueprint's definition gate.

- GE-D1-metric, GE-D1-sphere and GE-D1-lines exercise the smooth metric topology, tangent vector and line bundle interfaces.
- GE-D1-base, GE-D1-flow, GE-D1-reverse and GE-D1-line exercise the projection, action, involution and unoriented fibre relation.
- GE-D1-normal, GE-D1-liouville, GE-D1-law and GE-D1-admissible exercise normalized area and probability integration and the three marginal and invariance conditions.
- GE-D1-orbit, GE-D1-sym, GE-D1-projected, GE-D2-radial and GE-D2-ref exercise the marked return time, weighted orbital tests, inclusive cumulative sum, radial inverse and evaluation on the reference unit sphere.
- GE-D1-region and GE-D4-chi exercise the smooth interior of the no-conjugate locus, its complement and the integer Euler characteristic inequality.

From formalization_Yangyang, both commands below exit 0. Logs are in its .lake/logs/geometry directory.

```sh
skill=/Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization
python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --no-build --lean GE-D1-admissible GE-D1-base GE-D1-flow GE-D1-law GE-D1-line GE-D1-lines GE-D1-liouville GE-D1-metric GE-D1-normal GE-D1-orbit GE-D1-projected GE-D1-region GE-D1-reverse GE-D1-sphere GE-D1-sym GE-D2-radial GE-D2-ref GE-D4-chi > .lake/logs/geometry/constitutional-lean.log 2>&1
python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --no-build --consumer-uses GE-D1-admissible GE-D1-base GE-D1-flow GE-D1-law GE-D1-line GE-D1-lines GE-D1-liouville GE-D1-metric GE-D1-normal GE-D1-orbit GE-D1-projected GE-D1-region GE-D1-reverse GE-D1-sphere GE-D1-sym GE-D2-radial GE-D2-ref GE-D4-chi > .lake/logs/geometry/constitutional-consumer-uses.log 2>&1
```

The preparation sessions below completed their read-only source inventories and are retained for reviewer responses, two preparation workers and zero proof workers.

| Scope | Task | Dispatch | Orca worker handle | Report |
| --- | --- | --- | --- | --- |
| Jacobi and metric-region API | task_202b3facde5d | ctx_d0537564b62e | structworker_f584b08d-a8b7-4e8b-8a4a-3d0eca8adfbb | geometry-jacobi-api.md |
| Angle, area, and orbital measure API | task_adfdc85a1591 | ctx_26a0121fc6b8 | structworker_edf5ed11-56ff-47f6-8e6f-af5729cfe084 | geometry-measure-api.md |

Both preparation reports passed the name checker. Their checkout-relative source receipts have no reported digest mismatch. The receipt checker treated 84 Jacobi-inventory claims and six measure-inventory claims as unchecked because it could not resolve the commit or a symlinked library path. The frozen definition checks above give the promotion evidence.

`OK check-names: 2 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`

## Committed candidate files

```text
commit 1b12582fee539da192cd28ff267566a45a34770f
sha256 657ef844737cc7e50ca3836c9bc6ba87c20d30986f72d708ad3c1096504b2b39  blueprint/nodes/GE-D1-admissible.md
sha256 ce1429ec4801f15a7933501b8fd6a477df7d7e1ef2f3dcda75770c95d48a6c18  blueprint/nodes/GE-D1-base.md
sha256 bfe5696c50a386a57867d1f44325918671a4967d6fc46752699454bb538e3d1e  blueprint/nodes/GE-D1-flow.md
sha256 a1dd0162e18ce7142df902ce4b481d25820273480e1aeb12b8b3c5d3877babf3  blueprint/nodes/GE-D1-law.md
sha256 fa254e362d761f7ee63c85a9581eaed88435b60ba8a7fb84cbcbc1e25d6406fa  blueprint/nodes/GE-D1-line.md
sha256 ea933c1c3bf41d26e150eae8838c2abf8c5946826a567ce246e554ed77a71f6c  blueprint/nodes/GE-D1-lines.md
sha256 480b5fc7f37a937828ccc2a4556fcc2402700de774c6782df4c090d62def5f2b  blueprint/nodes/GE-D1-liouville.md
sha256 ef7a2ff19fcd95cc6353574e93a77c0a2585fa6e8607f91a769505be63668502  blueprint/nodes/GE-D1-metric.md
sha256 c4b3dc6467a5a3edff2d0a962529208dff4e5b3baabe94c94037f1031ef7acab  blueprint/nodes/GE-D1-normal.md
sha256 ab67d60bb937104bc2d1f3ef9c5d97129e96010bae41ddad10ee814f2d718401  blueprint/nodes/GE-D1-orbit.md
sha256 2de72f3ba73a55d67dbcab70843c5a296343359ab8f5a10f1668e65b6c78173b  blueprint/nodes/GE-D1-projected.md
sha256 9221c777ea80a1419e682cd08d685a67686a2abc4188585f448d23f3c992f378  blueprint/nodes/GE-D1-region.md
sha256 eb4656ea5a270d6f094ead8e1caf37accb7428b7697807835e20c033d0f7a0bd  blueprint/nodes/GE-D1-reverse.md
sha256 a9c529cbc1ab0ccd7b13a53dcced3dc7ff7927f70e077fbd382830c4006eee5d  blueprint/nodes/GE-D1-sphere.md
sha256 e52298ef7cb41646c7751573923d8313b070ebb9974e53cc04924a0af02bc2bf  blueprint/nodes/GE-D1-sym.md
sha256 ba24b3e6c2d8146adbbcff7c6c5750ac50f2319f014769a8ef5923bc7c1f79c2  blueprint/nodes/GE-D2-radial.md
sha256 56f1e7c350235e4ad94631f57f7d50341e97bc7f3e8a0a84384444741133610d  blueprint/nodes/GE-D2-ref.md
sha256 eab3c9d45fc3cb6838f89b0aa10268edcc81d95cfbf5b9eaa8585afdd2c8cf60  blueprint/nodes/GE-D4-chi.md
(computed by: campaign_ops.py receipt-hashes --commit 1b12582fee539da192cd28ff267566a45a34770f blueprint/nodes/GE-D1-admissible.md blueprint/nodes/GE-D1-base.md blueprint/nodes/GE-D1-flow.md blueprint/nodes/GE-D1-law.md blueprint/nodes/GE-D1-line.md blueprint/nodes/GE-D1-lines.md blueprint/nodes/GE-D1-liouville.md blueprint/nodes/GE-D1-metric.md blueprint/nodes/GE-D1-normal.md blueprint/nodes/GE-D1-orbit.md blueprint/nodes/GE-D1-projected.md blueprint/nodes/GE-D1-region.md blueprint/nodes/GE-D1-reverse.md blueprint/nodes/GE-D1-sphere.md blueprint/nodes/GE-D1-sym.md blueprint/nodes/GE-D2-radial.md blueprint/nodes/GE-D2-ref.md blueprint/nodes/GE-D4-chi.md)
```
