# Acceptance review: GE-S4-disk and GE-S4-hyp (currents), v1

- Reviewer: Dispatch `ctx_18997eaa4934`, Task `task_29c903fb9dbf`, terminal `structworker_1b1d6de1-b601-49cb-8831-c38c989fe972`; claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Lead provenance: task_746f5efa196d / ctx_ba9c3ab674ba (currents lead, run:run_9f77944b8d22).
- Independence: I authored nothing in currents. Recorded authors are codex (lead, workers, math orchestrators) and antigravity (worker_hard `ctx_0c3aa5c6365d`, who wrote `GrassmannianYangyang.Internal.diskMobiusGeometry` in `Provider/Paper/HyperbolicDiskMobius.lean`, events.jsonl lines 2956/2961). A claude reviewer is the configured `reviewer.by_author_agent` choice for both codex and antigravity authorship (integration `config.out`), so the Antigravity helper is reviewed by a non-contributor.
- Date: 2026-12-13. No Lean build, compile or proof experiment was run. I did not write or change any proof.

## Verdicts

| Node | Verdict | Status reviewed |
| --- | --- | --- |
| GE-S4-disk | **PASS** (unconditional) | formalized, `--lean`: `proved` |
| GE-S4-hyp | **PASS, conditional on exactly GE-S6-GB** (external stub `GrassmannianYangyang.gaussBonnet`, `by sorry`); not complete, not auditable while the stub remains | formalized, `--lean`: `proved, conditional on external stub(s) GE-S6-GB` |

## Reviewed versions

Candidate `6a56049ded27a3c974d331db67419c9329dc9c9c` (contained in main HEAD `17f5ac03f35c1ff0b57e6679a1ddbfdd2a933158`). `git diff --stat 6a56049ded HEAD` touches none of the files below, and `git status` shows them clean.

Hashes from `campaign_ops.py receipt-hashes --commit 6a56049ded27a3c974d331db67419c9329dc9c9c ...`:

```
sha256 3123b8938dd7dbb984712508a4c3dc8d3875482e8d7ebce16132a37e2c13008b  blueprint/nodes/GE-S4-disk.md
sha256 7cc01ac92f8501fbf07188610c5eef84bb6f9ac43a15a3351a9ee932c0c1535a  blueprint/nodes/GE-S4-hyp.md
sha256 8709234b36a49f96589132909f2b6be7158f40946eda82c032954b5bee2af7d7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean
sha256 eddd7583cea78c7c6c4445029c8017c7586999e60646fd7fa1be41763ca37091  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskModel.lean
sha256 4c92c0f36e1b3342adbdab3f7c29fe591cd4d1f1fd791a878e5be8337c02880e  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean
sha256 99da1bf13e38c00e44c39611ce4bbccab8ec933755ac37d6b301976ea0720249  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean
sha256 a9681a3eee217dd0a2843768306a2ce55deca9f039aeebbb845ab500609713f0  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AuxiliaryHyperbolicModel.lean
sha256 5403f24bf855650489e01ad5015088c6e470284106f7200dfbf8466cfcef2506  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GaussBonnet.lean
sha256 c172c1e0e3416ae11b1783b26f3f6790cd6d7ee021794747d81300ba699527dc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PoincareDiskBoundary.lean
sha256 006cb2e23f345db0773530b678f7cce6485cc6e586637e5901a4225daa8fece0  campaign/reviews/currents-hyperbolic-model-disk-integration.json
sha256 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3  formalization_Yangyang/lakefile.toml
sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
sha256 c8241b349580556f01a586e8c637644201b9b8906ad9deb8af997efd96f7db05  overleaf/sections/04-currents.tex
```

The five module hashes and both node hashes equal the `file-hashes` rows of the integration manifest.

## Mechanical evidence reused (not repeated)

From `campaign/reviews/currents-hyperbolic-model-disk-integration.json` (schema `campaign-integration-manifest/v2`) and its logs under `formalization_Yangyang/.lake/logs/integration-currents/20261214T032824Z/`:

- `blueprint.err`: `OK   GE-S4-disk: proved`; `OK   GE-S4-hyp: proved, conditional on external stub(s) GE-S6-GB (proved modulo cited results frozen as `by sorry`; not complete)`.
- `fingerprints` PASS: GE-S4-disk recorded = live `n1:000000004e2f09dc`; GE-S4-hyp recorded = live `n1:000000002fe19901`. These equal the node front matter.
- PASS rows: status, node-gates, lean, fingerprints, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes. SKIP rows (integration-baseline, consumer-uses, importers) are justified in the manifest (no pinned baseline library, no consumer use among checked nodes, no other frozen importer).
- `config-pins` raw FAIL, sole finding `GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages`. Disposed under the standing coordinator disposition msg_2d9ec7469a74. My independent check: `formalization_Yangyang/lakefile.toml` requires `GrassmannianEquidistribution` at `path = "../formalization"`; `../formalization/lakefile.toml` declares `name = "GrassmannianEquidistribution"`; the manifest records it as a `path` package with dir `../formalization`; a Lake path dependency is never installed under `.lake/packages`, so the finding is an artifact of the check, not a pin defect. Every git pin agrees between the two manifests (TauCeti `c7c4564a2d2b8569c6b0b754ab2de02515355909`, mathlib `a7bad5ae42e320dcf36ebf887120108d5239c727`, and the eight transitive packages), the installed TauCeti and mathlib checkouts are at those revisions with no tracked changes, and both `lean-toolchain` files read `leanprover/lean4:v4.37.0-rc2`. `config_exit` 0, `config_ok: true`.
- Manifest `commit` (`ea3e3bf05f25…`) and its `file-hashes` commit (`07d638bc9b0f…`) differ from the candidate; both are ancestors of the candidate and the hashes still match at the candidate, so this is harmless.

## Chronology (git log of node, frozen, provider and helper files)

| Event | Commit | Time (−0500) |
| --- | --- | --- |
| GE-S4-hyp statement review published (ctx_da88faa6f78e) | 9cf3a652f | 12-13 19:09 |
| GE-S4-hyp frozen | 78f249725 | 19:11 |
| GE-S4-hyp expansion review (ctx_5515baebf83f) | c214d6983 | 19:35 |
| GE-S4-disk frozen (package-internal; no statement review required) | 3055b4a1b | 20:21 |
| GE-S4-disk expansion review (ctx_6fa366994eec) | 5591289f1 | 20:50 |
| AuxiliaryHyperbolicModel provider first added | 1a0cfd31a | 21:19 |
| HyperbolicDiskMobius helper first added | e52294e98 | 21:28 |
| HyperbolicDiskModel provider first added | e2d587363 | 21:40 |
| Disk frozen module linked | 8bbdfe4a2 | 22:12 |
| Hyp frozen module linked | 0aaa88397 | 22:27 |

`git merge-base --is-ancestor` confirms both freezes precede every provider and the helper. The hyp provider predates the disk provider but uses only the frozen disk statement, which was frozen at 20:21. `git diff <freeze> HEAD` on both frozen modules shows only the added provider import and `by sorry` → provider call; the statements are byte-identical to the freeze.

## Axioms

Existing probe logs in `formalization_Yangyang/.lake/logs/` (not rerun):

- `currents-GE-S4-disk-provider-axioms.log`: `'GrassmannianYangyang.Provider.hyperbolicDiskModel' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- `currents-GE-S4-hyp-linked-child-axioms.log`: `'GrassmannianYangyang.hyperbolicDiskModel' depends on axioms: [propext, Classical.choice, Quot.sound]` and `'GrassmannianYangyang.Provider.auxiliaryHyperbolicModel' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`.
- `currents-GE-S4-diskBoundary-provider-axioms.log`: `Provider.poincareDiskBoundary` uses `[propext, Classical.choice, Quot.sound]`.
- `currents-disk-mobius-axiom-probe.log` (Antigravity worker report): `diskMobiusGeometry` uses `[propext, Classical.choice, Quot.sound]`.

Source of the one `sorryAx`: the hyp provider's project imports are SmoothMetric, SurfaceEuler, Area (audited definitions), HyperbolicDiskModel and PoincareDiskBoundary (both clean above) and GaussBonnet, whose body is `by sorry`. The manifest's `holes` row finds no `sorry`/`admit`/`axiom` in the five package modules. A grep of the pinned TauCeti `Geometry` and `AlgebraicTopology` trees finds no `sorry` token outside comments. So the conditional label names exactly GE-S6-GB, as `--lean` reports.

GE-S6-GB stub fidelity: the frozen `gaussBonnet` states `∫ x, g.scalarCurvature x / 2 ∂(area g) = 2 * π * surfaceEuler B M` for a compact, T2, second-countable, connected, smooth, real-two-dimensional Borel manifold with a `SmoothMetric`. That matches the node's citation of Burrin, Spectral theory of hyperbolic surfaces, Theorem 6 p. 11 (compact Riemannian surface, ∫K dA = 2πχ), with K = Scal/2 and with orientability correctly not assumed (node Conventions). The hyp provider uses only that case.

## Source fidelity

**GE-S4-hyp** (paper/sections/04-currents.tex:9–11: "Fix an auxiliary hyperbolic metric, so the ideal boundary of the universal cover $\widetilde M$ is a circle"; overleaf 04-currents.tex:3–5: "Fix an auxiliary hyperbolic metric and identify the ideal boundary of the universal cover $\widetilde M$ with a circle"; standing hypothesis χ(M)<0). The frozen `auxiliaryHyperbolicModel` gives, for a closed connected smooth surface with `surfaceEuler B M < 0`:
- a `SmoothMetric` h with scalar curvature −2, which is Gaussian curvature −1 in dimension two;
- one homeomorphism `e` from the based universal cover onto the open unit disk. It carries the Riemannian extended distance of the pullback metric to the Poincaré distance `2 arsinh(|z−w|/√((1−|z|²)(1−|w|²)))`, which is the curvature −1 disk distance;
- a homomorphism of `FundamentalGroup M x₀` into closed-disk homeomorphisms that agrees with `e`-conjugated deck transformations on the open disk. Since the open disk is dense, this determines it uniquely, so it is the equivariant compactification the conventions ask for. Its restriction to the unit circle is a homomorphism into circle homeomorphisms;
- deck isometry, freeness, finiteness of {a | aK ∩ K ≠ ∅} for compact K (proper discontinuity), and a compact set meeting every orbit (cocompactness).

Orientation-reversing elements are permitted because nothing in the statement restricts orientation. This is faithful to the source sentence, and it fixes the single metric and boundary identification used by every later comparison, as the Conventions require. The statement was independently reviewed before the freeze (ctx_da88faa6f78e), and I concur.

**GE-S4-disk** (variant project, package-internal, frozen without its own statement review). The frozen `hyperbolicDiskModel` assumes a real-two-dimensional smooth boundaryless manifold with a smooth Riemannian bundle. `IsRiemannianManifold` ties the `MetricSpace` to the Riemannian distance, so `CompleteSpace N` is completeness of that distance. It also assumes `SimplyConnectedSpace N` (which implies nonempty) and constant sectional curvature −1 for the Levi-Civita connection. It concludes that there is a homeomorphism onto `Metric.ball (0 : ℂ) 1` under which `riemannianEDist` equals `ENNReal.ofReal` of the Poincaré formula. This is the classical uniqueness of the hyperbolic plane (Killing–Hopf in dimension 2) in exactly the form the hyp proof consumes. It is what the node Statement and Conventions say, and both orientations of `e` are allowed. On the checker's `divByZero`/`Real.sqrt` note: for z, w in the open disk, (1−|z|²)(1−|w|²) > 0, so the square root is positive and the division is genuine. The formula therefore has its intended meaning at every pair, and `ENNReal.ofReal` loses nothing because the argument is ≥ 0.

## Mathematical route and Lean correspondence

**GE-S4-disk provider** (`Provider/Paper/HyperbolicDiskModel.lean`, 688 lines, read in full for the main chain):
1. A base point p is chosen by `Classical.choice`. A linear isometry `L : ℂ ≃ₗᵢ[ℝ] T_pN` comes from `Complex.isometryOfOrthonormal` with `finrank T_pN = 2`.
2. Radial map. `radialMap z = radialScale(|z|²)·z`, where `radialScale s = ∫_{(0,1]} 2/(1−s t²) dt`. It is smooth on s<1 by `ContDiffOn.parametric_integral`, equals 2 at s=0, and equals `2 artanh ρ / ρ` at s=ρ²; this is node Step 3. The explicit continuous inverse and the injective derivative (deduced from the metric norm identity) give `radialDiffeomorph`.
3. Chart Φ = cartanHadamardDiffeomorph ∘ L ∘ radial; curvature −1 ≤ 0 is used for Cartan–Hadamard. `radial_exponential_norm` proves ‖dΦ_z v‖ = (2/(1−|z|²))‖v‖: at 0 from the derivative 2·id and ‖d exp_0‖ = id; off 0 from the radial Gauss lemma (`norm_mfderiv_riemannianExp_radial`), the constant-curvature polar formula `norm_mfderiv_riemannianExp_of_inner_eq_zero_of_hasSectionalCurvatureAt` with model sine `sinh` (`curvatureSine_of_neg`), orthogonality `inner_mfderiv_riemannianExp_radial_angular`, and `angular_scale`, which verifies sinh(2 artanh ρ) = 2ρ/(1−ρ²). The polarization lemma `norm_linear_map_of_radial` then gives conformality. This is the disk length element 2|dz|/(1−|z|²) of node Steps 2–3.
4. Distance from the origin: `exponential_radius` combines geodesic completeness, the length of the radial geodesic, and `cartanHadamard_pathELength_eq_edist` to get d(p, exp_p v) = ‖v‖, hence d(Φ0, Φz) = 2 artanh|z|.
5. Möbius step. `diskMobiusGeometry a` (the Antigravity helper; I checked every lemma) gives μ_a(z) = (z−a)/(1−āz) with inverse μ_{−a}. Its denominator is nonzero for |a|,|z| < 1. It satisfies 1−|μ_a z|² = (1−|a|²)(1−|z|²)/|1−āz|², has derivative (1−|a|²)/(1−āz)² (norm via `Complex.conj_mul'`), is smooth both ways, satisfies (1−|z|²)‖dμ v‖ = (1−|μz|²)‖v‖, and has the ratio identity |μ_a z|/√(1−|μ_a z|²) = |a−z|/√((1−|a|²)(1−|z|²)). All of this is correct algebra. `diskConjugate` turns the length-element invariance into a `RiemannianIsometry` S = Φ∘τ∘Φ⁻¹ of N (norm preservation plus polarization). `riemannianEDist_eq` transports distances, so d(Φa, Φb) = 2 artanh|μ_a b| = 2 arsinh(ratio) by `Real.sinh_artanh` and `arsinh_sinh`. e = Φ⁻¹.

This matches node Steps 1–5 and the Lean correspondence paragraph. One difference: the node's Step 4 proves Möbius invariance of the transferred distance by taking infima over paths, while the Lean conjugates μ into an actual Riemannian isometry of N and uses the pinned isometry-distance lemma. Both are valid, and the node's Lean correspondence paragraph discloses the Lean route.

**GE-S4-hyp provider** (`Provider/Paper/AuxiliaryHyperbolicModel.lean`, read in full):
1. `auxiliarySurfaceMetric`: take a smooth bundle metric g (`nonempty_contMDiffRiemannianMetric`). Apply frozen `gaussBonnet g` (the GE-S6-GB stub, its exact case) with χ<0 to get ∫Scal_g dvol < 0, transported to `WithMetric g` by `integral_comp_ofWithMetric`. Then pinned `exists_hyperbolicMetric_metric_eq_rescale` (Tau Ceti `c7c4564a2d2b`, the node's `ml` entry) gives a `HyperbolicMetric` G. `scalarCurvature_metric_of_finrank_eq_two` gives scalar curvature −2. This is node Step 1.
2. `hyperbolicCoverCurvature`: the pullback metric on the universal cover has constant sectional curvature −1, via `sectionalCurvature_universalCover` and injectivity of d(proj). Completeness upstairs comes from `completeSpace_iff_isGeodesicallyCompleteAt` downstairs (G.complete) and `completeSpace_universalCover`. The frozen GE-S4-disk then gives `e` and the distance identity. This is node Steps 2–3, delegated to the child exactly as the split intends.
3. Lifted deck action. `hp.deckIsometry hlocal a`, where `IsQuotientCoveringMap` and `isLocalRiemannianIsometry_universalCoverProj` make every π₁ element act by a Riemannian isometry, gives the deck-isometry conjunct. `extendDiskDeckAction` conjugates the action by `e` into a homomorphism Γ → Perm(Disk) that preserves the Poincaré distance (from the identity for `e` and the deck isometry, with `ENNReal.ofReal` injective on nonnegatives). It then applies the second part of frozen `poincareDiskBoundary` (GE-S4-diskBoundary, formalized with clean axioms) to get the closed-disk and circle homomorphisms and their compatibility, and specializes the extension equation to `e x`. This is node Step 4; the explicit classification argument in the prose is supplied by the GE-S4-diskBoundary child, which the proof inputs list.
4. Freeness from `IsCancelSMul`. Proper discontinuity (`finite_deck_translates`): ProperSpace of the complete lifted metric (Hopf–Rinow `tfae_expDomain_eq_univ`); any a with aK∩K≠∅ moves o into the closed ball of radius 2R; the fiber over p(o) is closed and discrete, so its intersection with the ball is finite; and a ↦ a•o is injective. Cocompactness (`exists_compact_surjecting`): finitely many interiors of compact neighbourhoods, whose images under the open covering map cover the compact base; then `proj_eq_iff_mem_orbit`. This is correct and is the route the node's Lean correspondence paragraph describes. It differs from the evenly-covered argument of the prose Step 5, and the node discloses the difference.

No property is attributed to a frozen definition beyond its body: `surfaceEuler`, `SmoothMetric.scalarCurvature`, `area` and `universalCover` are used only through pinned or frozen lemmas whose statements the provider applies verbatim.

## Findings

1. (nit, no verdict impact) `check_blueprint.py --check-names` on the cited expansion reviews, run from `formalization_Yangyang`, exits 1 with 3 unresolved tokens: `dψ_z`, `exp_o` (currents-disk-expansion-v1.md line 52; currents-hyperbolic-model-expansion-v1.md line 49) and `openDisk` (lines 56, 58). These are a display symbol, a math abbreviation and a `let` binder of the frozen statement, not Lean declarations. The same false positive is already recorded as skill_issue (events.jsonl line 2122). All 48 real names resolve in sources. The integration manifest itself passes (`OK ... 0 unresolved`, matching `currents-hyperbolic-model-disk-integration-check-names.log`).
2. (nit) The proof prose of GE-S4-hyp Steps 4–5 and of GE-S4-disk Step 4 describes routes different from the Lean (classification inline instead of the GE-S4-diskBoundary child; evenly-covered sheets instead of Hopf–Rinow/fiber discreteness; path infima instead of a conjugated isometry). Each node's Lean correspondence section states the actual route, and both routes are mathematically sound. No change required.
3. (informational) The manifest's raw FAIL is solely config-pins, and the cause is the valid `../formalization` path dependency (verified above). Every other applicable row is PASS or a justified SKIP.

No blocking findings.

## Not checked

- No Lean compile, build, fingerprint recomputation or axiom probe was run; I relied on the committed manifest, its scoped logs and the existing axiom-probe logs named above. The full build and axiom milestones on record (690435c4, 969a9bb8) predate the linking commits, so they do not cover the linked GE-S4-hyp/GE-S4-disk.
- The pinned TauCeti lemma bodies (Cartan–Hadamard, the polar Jacobian, Hopf–Rinow, `exists_hyperbolicMetric_metric_eq_rescale`, deck isometry) were trusted as pinned upstream; I scanned only for `sorry` tokens.
- The source fidelity and proof of GE-S4-diskBoundary (an input, not a target here) were not reviewed beyond reading its frozen statement and its clean axiom log.
- The cited Burrin PDF was not re-downloaded; I compared the GE-S6-GB statement against the quotation and conventions in its node.
