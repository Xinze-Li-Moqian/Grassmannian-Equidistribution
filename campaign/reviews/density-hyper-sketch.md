# Lead 4 linkage check for GE-S3-hyper

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c. Antigravity worker ctx_79e954a6cc1b implemented the provider under Lead 3.

`GrassmannianYangyang.Provider.nearbyHyperbolic` in `GrassmannianYangyang.Provider.Paper.NearbyHyperbolic` proves the frozen `GrassmannianYangyang.nearbyHyperbolic`. The proof shrinks the phase neighborhood using normal-index persistence, takes a prime mark and applies the simple-spectrum dichotomy. The elliptic branch converts the twist jet to the local-cycle normalization, applies the disk-cycle and local hyperbolic-cycle results, and uses the positive sum of return times to mark a hyperbolic geodesic that preserves the strict negative test. This adapts paper/sections/03-conjugate-points.tex, lines 229–243, and the original Section 3 hyperbolic approximation proof.

| Check | Evidence under formalization_Yangyang |
| --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/NearbyHyperbolic.olean GrassmannianYangyang/Provider/Paper/NearbyHyperbolic.lean` | `.lake/logs/lead4-nearby-hyperbolic-provider.log` |
| `lake env python3 quality_report.py <absolute provider path> --json --linters --lake-dir formalization_Yangyang` using the skill's quality script | `.lake/logs/lead4-nearby-hyperbolic-quality.json` |
| `lake env python3 check_blueprint.py --root ../blueprint --lean GE-S3-hyper --no-build` using the skill's blueprint script | `.lake/logs/lead4-nearby-hyperbolic-sketch-check.log` |
| `lake env lean .lake/logs/Lead4NearbyHyperbolicLinkPreview.lean` with axiom print | `.lake/logs/lead4-nearby-hyperbolic-link-preview.log` |

All four checks exited 0. The checker reports `sketched` with GE-S3-select as the sole unused proof input. That selection theorem explains where generic data come from in Section 3. The frozen hyperbolic approximation lemma already receives its generic data and mark, and its provider never invokes the selection result. Remove the GE-S3-select proof edge so that the tracked dependencies reflect the proof. Evaluating the blueprint checker's conditional-on computation with that one edge removed leaves GE-X-symplecticReturn alone. The preview privately imports the provider and uses `Provider.nearbyHyperbolic g hj a b hb hc hn U hu` as the frozen body. It reports `[propext, sorryAx, Classical.choice, Quot.sound]`.

Candidate commit 9ba55cefa06ef01fcd147d1e0047ec53569e289d. Hashes from `campaign_ops.py receipt-hashes --commit 9ba55cefa06ef01fcd147d1e0047ec53569e289d` on these paths.

- `blueprint/nodes/GE-S3-hyper.md` sha256 607af65f18681760bd4b8fccb0a3e8cda81e57208ecd60f7cfc7fc1b6936db18
- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NearbyHyperbolic.lean` sha256 07f16765c25ddc23ce04e27e5fc14f106150099b8dcc5190a5e0a2381b0e2ed0
- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NearbyHyperbolic.lean` sha256 b5e9774e29244c7bda3957493ffd8f4ab02557ca8fcd33ad61b8d0b88f4a5bee

`OK check-names: 1 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`.
