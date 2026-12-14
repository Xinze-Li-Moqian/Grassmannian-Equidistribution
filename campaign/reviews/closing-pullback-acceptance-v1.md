# closing-pullback-acceptance-v1 — acceptance review of GE-S1-pullback

- Reviewer: Dispatch `ctx_9fb1b9bbd3fe` (Task `task_bd62c6fd7fd7`, Orca session `d59fa4e7-3f04-4d54-afae-762ad7698ca8`), claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. Authored nothing in the closing package.
- Date: 2026-12-14
- Candidate: `187e7e6ceb24e8a0155cb31cd28858e3aaaca9b6` (contained in main checkout HEAD `aef217ea814d5c45e03d3ac1597cd5ec2c30023a`; reviewed files unchanged between candidate and HEAD and clean in the working tree).
- Target: GE-S1-pullback, `GrassmannianYangyang.pullbackPeriodicMarks` (frozen) / `GrassmannianYangyang.Provider.pullbackPeriodicMarks` (provider). Unconditional (no external stubs).

## Verdict

**GE-S1-pullback: PASS** (unconditional).

## Hashes of reviewed blobs

```
commit 187e7e6ceb24e8a0155cb31cd28858e3aaaca9b6
sha256 2b7f57508394a7638e5c202be47372155520725447758185f3cd31585d97725e  blueprint/nodes/GE-S1-pullback.md
sha256 2c5cbfb646c44669da1f610b924385a7072932d6a4abe3050cdd297eea562884  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PullbackPeriodicMarks.lean
sha256 010006373925f15197448c633ef77f5dca393d645480302d2a16e166bb6c9ecf  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PullbackPeriodicMarks.lean
sha256 da91f6d64fde83960db406e6d33313e06765613e4f82ba82cca7e75ebca38bec  campaign/evidence/closing-pullback-integration.json
sha256 f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex
sha256 22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734  audit/CLOSING_LEMMA.md
(computed by: campaign_ops.py receipt-hashes --commit 187e7e6ceb24e8a0155cb31cd28858e3aaaca9b6 blueprint/nodes/GE-S1-pullback.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PullbackPeriodicMarks.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PullbackPeriodicMarks.lean campaign/evidence/closing-pullback-integration.json overleaf/sections/01-introduction.tex audit/CLOSING_LEMMA.md)
```

## Mechanical receipts (executed in this session)

- `check_blueprint.py --root ../blueprint --lean GE-S1-pullback` from `formalization_Yangyang/`: exit 0, `OK   GE-S1-pullback: proved` (two unrelated WARN lines about constitutional launches ctx_84c95408af2d / ctx_f584031e5540). Log: `formalization_Yangyang/.lake/logs/closing-pullback-acceptance/lean.out`.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S1-pullback.md ../campaign/evidence/closing-pullback-integration.json` from `formalization_Yangyang/`: `OK check-names: 2 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved`.
- `campaign_ops.py check-receipt campaign/evidence/closing-pullback-integration.json`: `12 hash claims, 0 mismatches, 12 unchecked` (the unchecked lines are bare hashes with no path on the same line; the per-file hashes in the manifest's `file-hashes` check equal the receipt-hashes values above).
- `#print axioms` (one `lake env lean` process, `formalization_Yangyang/.lake/logs/closing-pullback-acceptance/Axioms.lean`, exit 0, output `axioms.out`):
  - `GrassmannianYangyang.pullbackPeriodicMarks` depends on axioms: [propext, Classical.choice, Quot.sound]
  - `GrassmannianYangyang.Provider.pullbackPeriodicMarks` depends on axioms: [propext, Classical.choice, Quot.sound]
- No recursive grep over TauCeti/Mathlib was run (standing rule msg_ebf9126715c4); one Lean process at a time.

## History / chronology

`git log` on node, frozen and provider files: `61dc09058` freeze (after statement review ctx_f507c956cec4, published `41b167dd5`) → `a71702844` expansion → `d1d2c1df1` provider first added → `b683f8423` link, formalized → `187e7e6ce` integration evidence. `git merge-base --is-ancestor 61dc09058 d1d2c1df1` holds: the provider postdates the freeze. `git diff 61dc09058 187e7e6ce` on the frozen module changes only the provider import and replaces `by sorry` with `Provider.pullbackPeriodicMarks g z h k hh F hf hp a hw he T ht`; the theorem signature is byte-identical.

## Findings

1. **Source fidelity (statement) — agrees.** Source: `cor:smooth-closing` (01-introduction.tex:49-61) and its proof in audit/CLOSING_LEMMA.md:77-86: "Set $g_j=\Phi_j^*h_j$ … so $g_j\to g$ smoothly. Moreover $(g_j)_x(v,v)=(h_j)_{x_j}(v_j,v_j)=1$. The isometry … $D\Phi_j\circ\varphi_t^{g_j}=\varphi_t^{h_j}\circ D\Phi_j$ on $S_{g_j}M$. Taking $t=T_j$ and using injectivity gives the assertion." The frozen statement encodes: `hh` (h_n → g), `hf` (Φ_n → id smoothly, as eventual chart inclusion plus uniform convergence of all iterated derivatives of the chart expressions on compacta of preferred-chart targets), `hp` (k_n = Φ_n^* h_n pointwise on tangent vectors), `he` (exact tangent equality TΦ_n z = a_n), `ht` (a_n returns at T_n > 0 under h_n); conclusion: k_n → g, k_n(z,z)=1, and the k_n-unit vector with underlying value z returns at the same T_n. This is exactly the source step and the node statement. `hw` (a_n → z) is carried for fidelity but not needed by the proof (the provider discards it with `have _ := hw`), consistent with node Step 3 ("Neither convergence of the marks … is needed"). Positivity of T_n is not restated in the conclusion but the time is literally the same T_n, so it is inherited. Not a defect.
2. **Step 1 ↔ Lean — agrees.** `tendsto_pullback_metrics` uses `ContMDiffRiemannianMetric.tendsto_chartCk_iff` both ways, chooses compact L ⊃ A in the chart target and a compact K₁ with A ⊆ int K₁ ⊆ K₁ ⊆ int L, uses the thickening margin plus uniform C⁰ convergence to get eventual `MapsTo (f n) W V ∧ MapsTo (f n) A L` (the node's "positive margin absorbs the uniform displacement"), identifies k_n with `(h n).pullback (F n)` via `ext` and `hp`, rewrites the chart metric with `chartMetric_pullback` (the formula K_n = Df_nᵀ H_n(f_n) Df_n), and concludes with the private product/chain-rule lemmas `tendstoUniformlyOn_iteratedFDeriv_bilinear` and `tendstoUniformlyOn_iteratedFDeriv_comp_id` (the latter's order-0 case is exactly the uniform-continuity splitting of the node). The node's remark about non-preferred charts is absorbed by `tendsto_chartCk_iff`, which characterises convergence through preferred charts. Correct.
3. **Step 2 ↔ Lean — agrees.** `return_transfer_at_index` proves `k.inner z.proj z.snd z.snd = 1` from `hp`, `he` and the unit property of `a` (via `norm_sq`), then forms `w : UnitSphere k := ⟨z, _⟩`, so `w.val = z` by `rfl`.
4. **Step 3 ↔ Lean — agrees; minor route difference (nit, no action).** The geodesic identification uses TauCeti's `pullbackRiemannianIsometry … .maximalGeodesic_mfderiv` (library form of "isometries carry geodesics to geodesics", i.e. the node's Levi-Civita uniqueness argument) and `UnitTangent.velocity_lift` to read `geodesicFlow` as the velocity lift of `maximalGeodesic`. The Lean proof then shows the base geodesic of z under k_n is T_n-periodic using injectivity of Φ_n on points (`EquivLike.injective`) and recovers the return from the velocity of the shifted curve (`curveVelocity_comp_add_right`), rather than via injectivity of TΦ_n on the sphere as the node's Step 3 text says. Mathematically equivalent and correct; the node prose could mention this, but it is not a fidelity issue.
5. **Reuse rule — satisfied.** The provider imports only `GrassmannianYangyang.Frozen.Geometry.{GeodesicFlow,UnitSphere,SmoothMetric}` and five `TauCeti.*` modules; no `GrassmannianEquidistribution.Paper.*` import. It cites `GrassmannianEquidistribution.UnitTangent.velocity_lift`, which is defined in the non-Paper library file `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:81` and reached transitively through the frozen geometry inputs (whose own `GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothMetric` import belongs to the audited geometry package, not to this provider). It is a property of the frozen `geodesicFlow` (an `abbrev` for `g.flow`), so attributing it to the frozen definition is justified.
6. **Frozen inputs — used in the exact case.** GE-D1-flow (`geodesicFlow`), GE-D1-sphere (`UnitSphere`), GE-D1-metric (`SmoothMetric`) are used only as types/definitions; no proof input is cited.
7. **API / quality — acceptable.** Helpers are `private`, the general iterated-derivative lemmas are stated at reusable generality, and the export is a one-line assembly. Observation only: the integration manifest's top-level `commit` (9d6c2345…) differs from its `file-hashes.details.commit` (88a7030a…); the file hashes it records equal the candidate blobs above, so no impact on this review.

## Not checked

- No full build or global axiom audit (remote_verify.py); only the single module's axioms.
- Lean-internal correctness of the TauCeti lemmas used (`tendsto_chartCk_iff`, `chartMetric_pullback`, `pullbackRiemannianIsometry`, `maximalGeodesic_mfderiv`) beyond the fact that the module compiles with standard axioms.
- Other closing nodes (GE-C1.2, GE-S1-directions, GE-S1-jet, GE-S1-approx) are out of scope.
- The statement-level judgement of the hf encoding of "Φ_j → id smoothly" relies also on the prior statement PASS (ctx_f507c956cec4); I re-read it and concur.
