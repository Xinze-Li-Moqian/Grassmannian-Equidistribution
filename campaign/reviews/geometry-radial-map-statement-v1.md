# Statement review: GE-D2-map v1 (radial map)

- Reviewer: Dispatch `ctx_822f0ef4ad4f`, Orca Task `task_60df37422f50`, verdict identity `ctx_822f0ef4ad4f` (the `$ORCA_TERMINAL_HANDLE` value `structworker_0ff779e9-26a9-4d52-822e-e64bc5755daf` is not a `term_` handle, so I used the Dispatch id). Agent claude / claude-opus-5-5 / effort medium, role reviewer, stage statement. I authored nothing in the geometry package.
- Assigning lead Run `run:run_7fef509addb7`. Source lead Task `task_2e3949f3de5f`, Dispatch `ctx_aa1c6a9af310`.
- Scope: statement, before the freeze. I give no proof verdict.
- Candidate: commit `2a5f5720497f4068daace4053c1fbd814c23d602`. The radial map module was added in `f30916a2e`, an ancestor of that commit. I read the checkout at HEAD `1cc9fe37b2307ec56156172403bba89330704e66`. Since the candidate, the only change to the reviewed paths is one added `layer: paper` line in `GE-D2-normalize.md` (`c7cea9b7e`), which does not change the statement.
- Target fingerprint: none recorded (not frozen yet).

## Hashes of the files I read (candidate commit)

```text
commit 2a5f5720497f4068daace4053c1fbd814c23d602
sha256 f5f8008605d150b7ad4ccd3092c7750c2fa750f7c452e5574a1eb92aac5cc444  blueprint/nodes/GE-D2-map.md
sha256 1efeaec7998f6cb779fe13c4d0d5195124a33880bde0ddac88535c51501e2e74  blueprint/nodes/GE-D2-normalize.md
sha256 4dc5b9ae9427cbb8afebb739cd2390f74a5c82e4119da1a7a6f76a9002eb5d09  blueprint/nodes/GE-D1-sphere.md
sha256 afac38d3c98f76fc0e76cc547a56df06d4e097dc8b821c97fc27e6a480c2ee86  blueprint/nodes/GE-D1-metric.md
sha256 cf104be14f97ae82d35dbcbfa8d6d9ce2b2425a72d029d93512d63493c6d7431  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/RadialMap.lean
sha256 d9c77f40016702c2fb51f7c6f6ff565744c0d1ee7b63da7565509f6f9a44e885  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NormalizeVector.lean
sha256 f6cd0013ead4ade99fbc99d40e92ae7d9078cbfe4500c29fe06555e30b336363  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean
sha256 5abc75f76275e1716ffe7287aca9d9fdd9dd459c135133558647ae81ab2d5ec5  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 7d9194023469b48ea1b4d7467b3e1c39570b7e0efa1a4a732372033c97522560  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean
sha256 51d03859eb62d017c7fb550ae51535a139c99264769c1c477c843e2217ed8745  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean
(computed by: campaign_ops.py receipt-hashes --commit 2a5f5720497f4068daace4053c1fbd814c23d602 blueprint/nodes/GE-D2-map.md blueprint/nodes/GE-D2-normalize.md blueprint/nodes/GE-D1-sphere.md blueprint/nodes/GE-D1-metric.md formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/RadialMap.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NormalizeVector.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean)
```

## Command run

From the formalization_Yangyang directory:
`python3 .../modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-D2-map`. It exited 0. The log is `formalization_Yangyang/.lake/logs/geometry/GE-D2-map.statement.review-ctx.log`.

The print is complete. The statement has no `⋯`. The body has exactly one `⋯`, the elided membership proof in `Subtype.mk`. There is no printer failure or fallback marker. It ends with `GE-D2-map: 1 consumer-use block(s) elaborate downstream`, and the inputs' recorded statuses are `GE-D2-normalize statement-frozen, GE-D1-sphere accepted, GE-D1-metric accepted`.

Printed type (verbatim, without the instance-binder line breaks):

```
{B : Type u} → [NormedAddCommGroup B] → [InnerProductSpace ℝ B] → {M : Type v} → [TopologicalSpace M] →
[ChartedSpace B M] → [IsManifold (modelWithCornersSelf ℝ B) (↑⊤ : WithTop ℕ∞) M] →
(g h : GrassmannianYangyang.SmoothMetric B M) → GrassmannianYangyang.UnitSphere g → GrassmannianYangyang.UnitSphere h
```

Printed body: `fun … g h z => Subtype.mk (GrassmannianYangyang.normalizeVector h (↑z : TangentBundle (modelWithCornersSelf ℝ B) M)) ⋯`.

## Source passages (verbatim)

- `overleaf/sections/02-preliminaries.tex:18-21`: "For weak convergence with varying metrics, identify the unit bundle $S_{g_*}M$ of a fixed reference metric $g_*$ with $S_gM$ by radial rescaling $(x,v)\mapsto(x,v/|v|_g)$. Write $Y=S_{g_*}M$ and give $\Prob(Y)$ the weak topology."
- `paper/sections/02-preliminaries.tex:4-6`: "Fix a reference metric $g_*$ and identify its unit bundle $Y=S_{g_*}M$ with $S_gM$ by radial rescaling $v\mapsto v/|v|_g$. Projection and reversal are then fixed."

## Findings

1. **Map and direction: match.** The source map goes from $S_{g_*}M$ to $S_gM$ by $(x,v)\mapsto(x,v/|v|_g)$, so the norm comes from the destination metric. `radialMap g h` goes from `UnitSphere g` to `UnitSphere h` and normalizes in `h`, the destination. The source map is `radialMap g_* g`. The node's Statement says the same thing.

2. **Same-footpoint formula: match.** Through the frozen `normalizeVector` abbrev (reviewed and frozen at `n1:0000000062563948:00000000e30daf8f`), the body is upstream `h.normalizeVector z.val = ⟨z.val.proj, (Real.sqrt (h.inner z.proj z.snd z.snd))⁻¹ • z.snd⟩` (`Radial.lean:49-50`). The footpoint is unchanged. The fibre vector is divided by $|v|_h=\sqrt{h_x(v,v)}$, the positive square root, so the vector stays on the same ray and is not reflected. The consumer probes `(radialMap g h z).val = normalizeVector h z.val := rfl` and `(radialMap g h z).val.proj = z.val.proj := rfl` elaborated downstream, which checks both facts by definitional equality.

3. **The total-inverse edge case cannot arise.** Lean's `x⁻¹` sends 0 to 0, so normalizing a zero vector would return it unchanged. Here the input is a g-unit vector, and `unit_ne_zero` (`Geodesic.lean:40`) shows its fibre component is nonzero. The positive-definiteness used in `normalizeVector_unit` (`g.pos`) then makes $h_x(v,v)>0$, so the divisor is a genuine positive norm. Inside the radial map, Lean's meaning agrees with the source on every input.

4. **Unit proof: sound and against the right metric.** The membership proof is `(h.unit_iff _).mpr (h.normalizeVector_unit _ (g.unit_ne_zero z))`. `unit_iff` (`Geodesic.lean:28`) equates `‖z.snd‖ = 1` under the RiemannianBundle instance `⟨h.toRiemannianMetric⟩` with `h.inner … = 1`. `normalizeVector_unit` (`Radial.lean:53`) proves that pairing equals 1 when `z.snd ≠ 0`. The nonzero hypothesis comes from g's unit sphere, and the unit conclusion is in h. The metrics are not swapped, and the result type `UnitSphere h` forces the h instance.

5. **Cross-metric bundle instances: correct.** `UnitSphere g` is `g.Sphere`, which is `letI : RiemannianBundle … := ⟨g.toRiemannianMetric⟩; UnitTangent I M`. `UnitTangent I M` is `{z : TangentBundle I M // ‖z.snd‖ = 1}` (`Geometry/Manifold/Riemannian/UnitTangent.lean:28`). So both spheres are subtypes of the same `TangentBundle 𝓘(ℝ,B) M`, with its fibre-bundle topology, and differ only in which metric's norm appears in the predicate. `↑z` in the body is the bare tangent-bundle point, with no instance carried over from g. The continuity probe `Continuous (radialMap g h) := g.continuous_radialMap h` elaborated downstream under `[FiniteDimensional ℝ B]`. That shows the frozen declaration is definitionally the pinned upstream `SmoothMetric.radialMap` (`Radial.lean:74-75`), with the same subtype topologies on both sides.

6. **Generality: acceptable for a definition.** The declaration does not require dimension two, compactness or `FiniteDimensional`. The body does not need them, and consumers add them where they are used, as the continuity probe does. This generalizes the source setting and does not change the map there.

7. **Scope note (not a defect).** The paper uses the radial map as an identification $Y\cong S_gM$, a homeomorphism that fixes projection and reversal. This node defines only the forward map. Its inverse, continuity and compatibility with the base map and reversal are upstream results (`radialMap_inverse`, `continuous_radialMap`, `radial`, `radial_base`, `radial_reverse`) that later nodes will use. Nothing in the node claims more than the map.

8. **Statement text vs Lean.** "For smooth metrics g and h map a g-unit vector into the h-unit bundle by h-normalization at the same footpoint" matches the elaborated type and body exactly. The Lean correspondence section's narrative (`unit_ne_zero`, `normalizeVector_unit`, `unit_iff`) matches the actual body.

## Verdict

- GE-D2-map: **PASS** (statement scope).

## Not checked

I ran no package build or compile, and gave no proof or axiom audit (`--lean`, `--deep`). I relied on the checker's downstream elaboration of the consumer probes. I did not compare `paper/main.pdf` page by page; I used the two TeX sources above. I did not re-review the frozen inputs GE-D2-normalize, GE-D1-sphere and GE-D1-metric beyond their use here.
