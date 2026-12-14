# Currents · GE-S4-densityBox statement review v2 (Lean addendum)

2026-12-14. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task task_30f8c643a144, Dispatch ctx_81cd5f3c71d4, session orca_session_id:ef56303b-8bb1-480e-b17e-d8c8ba8433a6, terminal structworker_de70ff5a-1ac0-46e1-bd98-55462c54d91c, assigning lead Run run:run_458a0e90ef7b (Lead 6 provenance task_0ea9d6c105ee / ctx_e7f43c5d0ffd, coordinator handoff msg_9d5699feedac). Independent report copy addressed to intake dispatch:ctx_6b3063b291d6 (fallback paper coordinator Run run:run_cef001381d97).

This is a scoped Lean-declaration addendum to the published text-only statement review v1 PASS at campaign/reviews/currents-density-box-statement-v1.md (sha256 564205a7ec2b6436b9b5ddadf65fbdc5fc9ce962791cc84cc0076d926d2eca03).

## Per-node verdict

- GE-S4-densityBox (`GrassmannianYangyang.liouvilleCrossingFlowBox` in `GrassmannianYangyang.Frozen.Paper.LiouvilleCrossingFlowBox`): **PASS**

## Candidate and mechanical receipts

- Candidate commit: 2c1393fae005eee6df336872d2cce828f0c25609 (Specify the Lean Liouville crossing flow box on formalize-thm11, contained in main HEAD).
- Candidate file hashes (computed by campaign_ops.py receipt-hashes --commit 2c1393fae005eee6df336872d2cce828f0c25609 blueprint/nodes/GE-S4-densityBox.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingFlowBox.lean; git diff against 2c1393fae005eee6df336872d2cce828f0c25609 on both files was empty before appending the verdict line):

```text
commit 2c1393fae005eee6df336872d2cce828f0c25609
sha256 17a7ee43028f9c589132107574de0266993cc1056787ad434b7c1e744fbb248f  blueprint/nodes/GE-S4-densityBox.md
sha256 338f094b7c60167d5751675c5156b479e34bbb93f92647101c0a980549842841  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingFlowBox.lean
```

- Per-file Lean compile log: formalization_Yangyang/.lake/logs/lead6-density-box-statement.log (sha256 58662592c10c54d69953cd9f603cdafbb92c0c398bd9c9fbd2ba601786d62b3f) reports only the intended sorry warning on line 19 of LiouvilleCrossingFlowBox.lean (exit 0).
- Complete elaborated statement print: formalization_Yangyang/.lake/logs/lead6-density-box-statement-print.log verified via check_blueprint.py --root ../blueprint --check-print .lake/logs/lead6-density-box-statement-print.log:

```text
OK .lake/logs/lead6-density-box-statement-print.log: 12559 bytes uncompressed, sha256 83b6338fe6c80066364b2b0d865c2ca08ccc4138e8457d19b9ec47240a5e99c8; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

- Blueprint check: check_blueprint.py --root ../blueprint reported OK 249 node(s); check_blueprint.py --root ../blueprint --no-build --check-names ../blueprint/nodes/GE-S4-densityBox.md reported OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved.
- Report name check (check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/currents-density-box-statement-v2.md):

```text
OK ../campaign/reviews/currents-density-box-statement-v2.md: 20 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 20 distinct name(s), 20 found in sources, 0 by Lean probe, 0 unresolved
```

## Finding-by-finding Lean-to-blueprint comparison

### 1. Ambient surface, lifted incidence bundle, flow, and sheet lift

- `GrassmannianYangyang.liouvilleCrossingFlowBox` quantifies over a real two-dimensional inner product model space and a compact, Hausdorff, second-countable, connected, nonempty smooth manifold equipped with its Borel sigma-algebra and a `GrassmannianYangyang.SmoothMetric`, matching GE-D1-metric and the blueprint statement.
- The lifted incidence bundle is the closed subtype of pairs in the open unit disk and `GrassmannianYangyang.UnitSphere` whose disk image under the covering map equals `GrassmannianYangyang.baseProjection` of the unit vector. Its measurable space is the subspace Borel sigma-algebra induced by the product Borel space.
- The lifted flow has type `Flow` over the real numbers on the incidence subtype, intertwines `GrassmannianYangyang.geodesicFlow` on the second coordinate, and preserves the phase measure under every time map.
- The local sheet lift assumption applies the first projection of `GrassmannianYangyang.endpointCurrent` to `GrassmannianYangyang.unnormalizedLiouville` and the pushforward of the phase measure along `Subtype.val`, matching GE-D4-push and GE-D4-mass exactly.

### 2. Orientation-free frame and section extension

- For real endpoints with the left endpoint strictly less than the right endpoint, a continuous arc into the open unit disk whose composition with the covering map satisfies `ContMDiffOn` of smoothness top on the open interval, and continuous maps into `GrassmannianYangyang.UnitSphere` on that interval, the hypothesis equates the tangent vector at each parameter to `tangentMap` applied to the unit tangent vector 1, places both tangent and normal vectors in the fiber over the curve point, and imposes vanishing inner product via `Bundle.ContMDiffRiemannianMetric.inner`.
- Because both vectors lie in `GrassmannianYangyang.UnitSphere`, the curve is unit-speed and the frame is orthonormal on the open interval with no orientation assumption on the surface. This matches the blueprint statement and the parent interface `GrassmannianYangyang.liouvilleCrossingDensity`.
- The existentially quantified section on the plane is uniquely determined on the open strip minus the horizontal midline (since the base point and orthonormal frame vectors at each arc parameter are fixed), and every local box in the conclusion lies inside that open strip. Extending the section arbitrarily outside the strip introduces no weakening, matching the updated Lean correspondence in GE-S4-densityBox.

### 3. Signed time, full-box injectivity, and set image measurability

- For each point in the open strip, the statement yields an open neighborhood inside the strip and a strictly positive radius on which the flow-box map is `ContinuousOn` and `Set.InjOn` on the product of the neighborhood with the symmetric open time interval from minus the radius to plus the radius. This matches the signed unit-speed flow time and full-box injectivity in the blueprint.
- For every measurable subset of the neighborhood and every measurable subset of the symmetric time interval, the conclusion explicitly asserts `MeasurableSet` for the image of their product under the flow-box map, matching Borel image measurability in the blueprint (guaranteed by Lusin-Souslin on Polish spaces).

### 4. Extended nonnegative real measure factor and divByZero check

- The volume identity equates the phase measure of the flow-box image to the product in `ENNReal` of one-dimensional Lebesgue `MeasureTheory.MeasureSpace.volume` of the time subset and the Lebesgue integral over the parameter subset of `ENNReal.ofReal` applied to the absolute value of `Real.sin` of the angle coordinate divided by twice `Real.pi`, integrated against two-dimensional product Lebesgue volume.
- The review print flags division by zero solely from the denominator twice `Real.pi`; since `Real.pi` is strictly positive, the denominator never vanishes and the flag is benign.
- Both factors in the extended nonnegative real product are finite on bounded subsets of the open strip and symmetric time interval, and the integrand is nonnegative everywhere, so `ENNReal.ofReal` introduces no truncation and no zero-times-infinity ambiguity occurs.
- The blueprint Conventions update clarifies the Riemannian area measure from GE-D1-area and its total mass, consistent with the unnormalized Liouville normalization from GE-D4-mass.

## What was not checked

- No Lake build or proof compilation was executed (reused the validated per-file compile log and check-print record as instructed).
- No proof implementation, axiom closure, or downstream proof integration was checked (out of scope for pre-freeze statement review).
