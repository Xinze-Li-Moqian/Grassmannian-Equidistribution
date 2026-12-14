# Geodesics · GE-S5-exist acceptance v1 — acceptance review

## Per-node verdict

- `GE-S5-exist` (`GrassmannianYangyang.classMinimizer`): **PASS**, unconditional (no external stubs; `conditional_on` is empty; axioms are the three standard ones).

## Reviewer provenance

- Reviewer identity: Dispatch `ctx_c87c152a1345` (Task `task_c5107021fd90`); agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the geodesics package (no launch of this session is among the recorded authors) and supplied no proof contribution.
- Date: 2026-12-14.

## Candidate receipts

Reviewed candidate commit `8d1196e18d933a0df1f3fd02cf96c3cbb8f9ad56` (branch formalize-thm11). Hashes pasted from
`campaign_ops.py receipt-hashes --commit 8d1196e18d933a0df1f3fd02cf96c3cbb8f9ad56 ...`:

| File | sha256 at candidate |
| --- | --- |
| campaign/reviews/geodesics-exist-integration.json | d0db9b3a157dbf68acee4a3976380199e19484a71ddcdd83af52b683d19df213 |
| blueprint/nodes/GE-S5-exist.md | 6ec7c207bae5e6fcb2d95c8e8110c9bb145a8d36cae14cfba382034ec7a0da1b |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClassMinimizer.lean | e2c7375b300a439f7038409cf3cd951770701407457919e6a72375e2847101bc |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClassMinimizer.lean | bf5aa0f2ccc63b88988e6e3fb6e9df519ee45e745a5fda65d1676d1184fdb2c0 |
| paper/sections/05-selection.tex | e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123 |
| campaign/reviews/geodesics-exist-expansion-v1.md | af3254be1f5fea02c9353e956952ac74a18d63cbc68206cf56d451b5deaee1d7 |

All four Task-quoted digests match. `git status` shows the node, frozen and provider files clean in the working tree (the only later change to the node will be my appended Review log line).

## Mechanical checks (executed)

- `python3 check_blueprint.py --root ../blueprint --lean GE-S5-exist --no-build` from formalization_Yangyang: `OK   GE-S5-exist: proved`. Two unrelated WARN lines about constitutional launches (ctx_84c95408af2d, ctx_f584031e5540) not counting for a pool index; they do not concern this node.
- Axiom probe (single-module elaboration, log `formalization_Yangyang/.lake/logs/acceptance-exist/axioms.log`, exit 0): `'GrassmannianYangyang.classMinimizer' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Integration manifest `geodesics-exist-integration.json`: schema campaign-integration-manifest/v2, verdict PASS, `failed` empty, `conditional_on` empty. Non-skipped rows all PASS: status, node-gates, lean (proved), fingerprints (recorded = live `n1:00000000f0d24a00`), importers (GE-S5-diagonal/log/uniform/variation fingerprints unchanged), freeze-to-current (only "imports its provider", "body links the provider"), review-chronology, import-closure, provider-chronology (provider added 9f93d7ff6 after freeze 775a0d9d5), file-hashes, source-provenance, quality (only a reported longLine note on the frozen file, line 34), joint-import, holes (no hits), config-pins. SKIP rows: integration-baseline (no separately pinned library) and consumer-uses (no definitions among checked nodes), both legitimately skipped. The manifest's `commit` field is 4895b0296 (generated before the manifest commit 8d1196e18, which only adds the manifest); its file-hash entries equal the candidate blob hashes above. The manifest does not itself run an axiom check; my probe above covers that.
- check-names on the cited expansion review (`--check-names ../campaign/reviews/geodesics-exist-expansion-v1.md`): FAIL with 5 unresolved tokens, all non-declaration tokens (the directory name formalization_Yangyang, the scoped-notation namespace MetricCInfty of TauCeti that is opened in the compiling frozen file, the runtime error codes dispatch_run_mismatch / worker_done, and a partial module path Paper.Definitions); the checker's Lean probe also failed on an unrelated import. None names a cited mathematical declaration; I record this as a non-blocking finding on that report's prose, not on the node.

## Finding-by-finding review

### (1) Statement faithfulness — PASS

Source (paper/sections/05-selection.tex:33-39): lem:nondegenerate, "For every g∈O, each nontrivial free homotopy class has a unique closed geodesic up to reparametrization", whose proof begins "Existence follows by length minimization ... minimizes length by lower semicontinuity, and after arclength parametrization is a geodesic by local shortening."

Frozen statement: for `g : SmoothMetric B M` on a closed connected smooth surface (`Fact (finrank ℝ B = 2)`, compact, T2, connected), any base point `o` and `δ : FundamentalGroup M o` with `δ ≠ 1`, there is `γ : MarkedOrbit g` with `g.represents δ γ` and `ENNReal.ofReal γ.period ≤ g.loopLength c` for every piecewise-C¹ `c` on [0,1] with monodromy δ.

- Existence part only, as the node scopes it (uniqueness and nondegeneracy belong to other nodes). The hypothesis g∈O is dropped: a strict generalization (`variant: generalized`), true for every metric on a compact surface; consistent with the node's existence-only claim.
- Nontrivial free homotopy class ↔ conjugacy class of `δ ≠ 1`. `represents` unfolds (FreeClass.lean) to `HasMonodromy UniversalCover.proj δ (traversal over one marked period)`, i.e. a lift from some x to δ·x with no lift fixed; HasMonodromy is closed under conjugation (`HasMonodromy.conj`), so it captures the oriented free class. The frozen GE-D5-class `Represents` is the unoriented disjunction `represents δ ∨ represents δ⁻¹`; the statement proves the stronger oriented disjunct, and an unoriented competitor in the δ⁻¹ class reverses to one in the δ class with equal length, so nothing is lost relative to the paper's unoriented classes.
- "Infimum attained": γ is unit-speed (point on `g.Sphere`), so `γ.period` is its length; the lower bound over all piecewise-C¹ competitors with the same monodromy, with γ itself in the class, says the infimum is attained by a nonconstant closed geodesic (nonconstant by `0 < period` and unit speed). Restricting competitors to piecewise-C¹ loops is the standard reading of "length" and is the length notion `loopLength` (`Manifold.pathELength` on [0,1] for `g.toRiemannianMetric`), consistent with GE-D1-metric.
- Marked period may be non-primitive ("marked periods retain powers"), consistent with the conventions.

No discrepancy found; agrees with the earlier statement review (geodesics-four-statement-v1).

### (2) Native proof and route — PASS

- Provider imports: six frozen project modules, `GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift`, and TauCeti Riemannian covering/geodesic/isometry/topology modules. No Section05 import, no wrapper around a Section05 theorem; the frozen body is the single term `Provider.classMinimizer g δ hd`.
- Route matches the passed 4-step expansion:
  - Step 1 = `exists_displacement_loop` (+ `lift_unit_geodesic`): completeness of the cover via `isGeodesicallyCompleteAt_of_isCoveringMap`, `x ≠ δ • x` from `isCancelSMul`, a minimizing exponential vector of norm `dist x (δ • x)`, normalized and pushed by `mfderiv q`, giving a HasMonodromy witness.
  - Step 2 = `exists_min_displacement_loop`: compact set `S ⊆ Sphere × [0,R]` cut out by the closed monodromy condition (`HasMonodromy.isClosed`), minimum of the second coordinate, `T > 0` from `HasMonodromy.ne_const`, and `∀ x, T ≤ dist x (δ • x)` by the two-case argument.
  - Step 3 = the final `calc` using `exists_displacement_le_length`.
  - Step 4 = `periodic_of_min_displacement`: lifts α, β at `x = l 0` of the geodesics through z and `flow T z`, identification `α(t+T) = δ • β t` by uniqueness of lifts, then at s = T/2 the corner inequality `dist_riemannianExp_lt_norm_add_norm` contradicts `T ≤ dist`, forcing `SameRay` hence `v = w` and periodicity; return via `periodic_iff_return`.
- Mathematical soundness: I checked each step's logic. The key corner step is correct: α(s) = δ·β(−s) and minimality give T ≤ d(α(s), β(−s)); a non-collinear corner would give strict inequality < 2s = T. Equal-norm same-ray vectors are equal, so the lifted geodesic closes smoothly. The route (shortest deck displacement instead of Arzelà–Ascoli on loops) differs from the paper's compactness-of-loops proof but proves the same conclusion; the node's Open issues note records this.
- Chronology: freeze 775a0d9d5 (2026-12-13 20:16) is an ancestor of provider-introducing commit 9f93d7ff6 (2026-12-14 01:28), which follows the expansion PASS 92856496e (01:22). Frozen-file diff since freeze is exactly the provider import and the body link (`by sorry` → `Provider.classMinimizer g δ hd`); statement text unchanged.
- API: private helpers are generic in the covering space X and group G, reasonable; statement uses the frozen inputs' API (`represents`, `loopLength`, `MarkedOrbit`, `g.flow`, `g.base`). Minor nit: unused-instance `have _ : Fact ... ∧ Nonempty ... ∧ BorelSpace M` in the provider is a harmless binder-retention device; not a finding.

### (3) Integration manifest — PASS

See Mechanical checks: all non-skipped rows PASS, skips justified, `conditional_on` = {}, and the axiom probe confirms only standard axioms.

### (4) Checker re-run — PASS

`OK   GE-S5-exist: proved` (command above).

## Findings

- Non-blocking: the cited expansion review contains 5 tokens unresolved by `--check-names` (prose/path/error-code tokens, not declarations). No effect on this node.
- Non-blocking: frozen file line 34 exceeds the line-length linter (frozen, reported only).

## What I did not check

- No full build and no remote_verify.py run; the axiom probe elaborated only the frozen module (using existing build products).
- Consumers' (GE-S4-crofton, GE-S5-*) use of this statement beyond the manifest's fingerprint rows.
- Correctness of the TauCeti / GrassmannianEquidistribution library lemmas used (trusted as compiled with standard axioms).
- Uniqueness and nondegeneracy parts of lem:nondegenerate (other nodes).
