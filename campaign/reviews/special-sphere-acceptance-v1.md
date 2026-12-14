# special-sphere-acceptance-v1 — acceptance review of GE-S6-sphere

- Reviewer: Dispatch `ctx_5ac81affac87` (Task `task_9d89fe1290ce`), Orca session `orca_session_id:2347f78e-4297-4328-8c8b-7b6a710e86c1`; claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. Authored nothing in package `special`.
- Date: 2026-12-14
- Candidate commit: `932c8b4b66744996746a34165ca89d9af38cb1dd` (main checkout HEAD `1655cbf1ddbaad2f49da5f384f933c7e1646ee70`, branch formalize-thm11)
- Target: `GE-S6-sphere` — frozen `GrassmannianYangyang.sphereUniqueness`, provider `GrassmannianYangyang.Provider.sphereUniqueness`
- **Verdict: PASS, conditional on external stubs GE-X-BLP-genusZero, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville (not complete).**

## 1. Receipts

Command: `git show 932c8b4b6…:PATH | shasum -a 256` and `shasum -a 256 PATH` (working tree); all equal.

| File | sha256 (commit = working tree) |
| --- | --- |
| blueprint/nodes/GE-S6-sphere.md | e6ec10b93a70936107ef420a29587057c294a037a886042c737654af8baddd69 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SphereUniqueness.lean | 6b98b7a9a1bfa826a6cab2f8359d94a9a01885f0366587147e8a93461e569fbc |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SphereUniqueness.lean | 150cd4743577ab3a815cd81f52834cdefea2a3b6a5fe714212410ac5c35a96ed |
| campaign/reviews/special-sphere-integration.json | dd5c4a624f4482169faa1244dcf08238aed43b5290356058c29bfa5fa3174318 |

Integration manifest (`campaign-integration-manifest/v2`, generated at commit 32a89d86be3e, verdict PASS): 15 PASS (status, node-gates, lean, fingerprints, importers, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes, config-pins), 2 SKIP (integration-baseline, consumer-uses), 0 FAIL. `conditional_on.GE-S6-sphere` = [GE-X-BLP-genusZero, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville], exactly the expected set. Quality notes only a long-file warning (provider 1040 lines > 1000).

## 2. Statement faithfulness

Frozen statement: under `[CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]`, a smooth 2-manifold modelled on a 2-dimensional inner-product space `B`, and `g : SmoothMetric B M`,
`theorem sphereUniqueness (h : 0 < surfaceEuler B M) : admissible g = {liouville g}`.

- Source (paper/sections/06-conclusion.tex:115-126, proof of cor:sphere): the claim used is "Thus 𝒫_g = {m_g} for every metric on S², and the same holds on ℝP²". The frozen theorem is exactly this set equality; the subsequent passage to Grassmannian equidistribution ("The weak-limit argument … proves the corollary") belongs to GE-C6.1, not this node. Introduction 01-introduction.tex:97-100 only points to the corollary; no extra content.
- "S² or ℝP²" is encoded as `0 < surfaceEuler B M` on a closed connected surface. By classification, closed connected surfaces with χ>0 are exactly S² (χ=2) and ℝP² (χ=1), so the hypothesis is equivalent to the source's surface class, without imposing orientability (both orientable and nonorientable cases are covered; the provider handles both). `surfaceEuler` is the TauCeti CW Euler characteristic of the manifold's finite CW model (GE-D4-chi, audited), so it is the genuine topological χ.
- `admissible g` abbreviates `g.admissible` (GE-D1-admissible, accepted): flow- and reversal-invariant probabilities with normalized area marginal, i.e. 𝒫_g. `liouville g` is the Liouville probability m_g (GE-D1-liouville). "Every smooth metric" = arbitrary `g : SmoothMetric B M`.
- Non-vacuity / edge cases: the hypothesis is satisfiable (S² and ℝP² are admissible model types; not exhibited in Lean here), and both directions of the set equality are meaningful: ⊇ is GE-S2-liouville, ⊆ is the content. `Nonempty M` (needed by `admissible`) follows from `ConnectedSpace`. Surfaces with χ ≤ 0 are excluded as in the source (the torus counterexample of rem:torus shows the restriction is necessary). Universe-polymorphic in `B`, `M`.
- Consistent with the prior independent statement review (ctx_9540dcaf6b52, special-rigidity-statement-v1.md). No finding.

## 3. Native proof audit

- Direct imports of the provider: frozen GrassmannianYangyang inputs (LoweringInjective, TransportModes, LowModes, LiouvilleAdmissible, OrientationDoubleCover, plus statement modules), `GrassmannianPorted.Geometry.Manifold.Riemannian.Surface.FlowEquation`, `GrassmannianPorted.Paper.Definitions.Fourier.Bump`, Mathlib and TauCeti (Euler characteristic, covering, oriented surface, model transport, orientation pullback). No `Section*` module and no `GrassmannianEquidistribution.*` module is imported directly. `GrassmannianPorted.Paper.Section02/03.*` modules appear only in the transitive closure listed by the manifest (through frozen inputs), not as provider imports. The provider uses five orientation-lift infrastructure declarations from the ported GrassmannianEquidistribution namespace (the cover projection, its two-sheeted quotient, connectedness and second countability of the cover, and its canonical orientation) supplied by ported definition modules; these are infrastructure, not the paper's uniqueness result. The descent itself goes through frozen `orientationDoubleCover` (GE-L2.2).
- Chronology: freeze `1279f72d7b88` (2026-12-14 10:33:43) is an ancestor of provider-adding commit `a10764dd6` (15:35:03); `git log --diff-filter=A` confirms a10764dd6 first adds the provider; linking commit f6b4c73f0 follows. Helpers (LoweringInjective/* added afaec1c2a) are recorded post-freeze by the manifest's provider-chronology check.
- Holes: `grep` of the provider for sorry/admit/axiom/native_decide/implemented_by/extern/unsafe/opaque: none.
- Route vs. blueprint Steps:
  - Step 1: `euler_eq_two_of_oriented_pos` transports M to `Type 0` via `Shrink` (Small from a finite chart cover), builds a diffeomorphism to a EuclideanSpace-modelled copy, pulls back the orientation and applies `TauCeti…eulerChar_eq_two_sub_two_mul_genus`; with χ>0 and χ = 2−2·genus, `omega` gives χ=2. The difference `u = pairing μ − pairing m_g` is built from `lowModes` applied to μ and to Liouville (`liouvilleMemAdmissible`), giving distribution, weak first integral, u₀=u₁=0. Matches.
  - Step 2: `difference_mode_distribution` proves each u_k is an `IsDistribution` (linearity, uniform-null continuity via the sup bound on dualMode); `HasMode` from `dualMode_dualMode`. Strong induction: for n=m+2, `transportModes` at degree m+1 gives u_m((Xf−iHf)/2)+u_{m+2}((Xf+iHf)/2)=0; the first term vanishes by IH (ladder closure `smoothTest_ladder`), and `loweringInjective` with χ=2 yields u_{m+2}=0. Matches the source's induction starting at k=1.
  - Step 3: negative modes by `dualMode_conj` and real-valuedness of the integrals; Fejér means (kernel nonneg, mass one, off-zero bound) converge uniformly, so u vanishes on smooth tests; `exists_smooth_approx` gives uniform smooth approximation of continuous real tests, hence equal integrals on C(S,ℝ) and μ = m_g by `ext_of_forall_integral_eq_of_IsFiniteMeasure`. Nonorientable case: the orientation cover is connected (`OrientationLift.connected`), compact, second countable, canonically oriented; `euler_orientationCover_eq_two_mul` (two-sheeted covering via `eulerChar_eq_mul_of_isCoveringMap`) gives χ̃ = 2χ > 0, hence χ̃ = 2; uniqueness upstairs then descends by the last conjunct of `orientationDoubleCover` (GE-L2.2). Matches.
- Each cited frozen input is used in the exact form stated (lowModes conjunct order, transportModes forward implication `.2.2.mp`, loweringInjective with `hχ : surfaceEuler B M = 2`, orientationDoubleCover `.2.2.2.2` descent). The source's "elliptic regularity" step is absorbed in GE-S6-inject (distributional injectivity), consistent with the decomposition.

## 4. Mechanical receipts (executed here)

- `python3 …/check_blueprint.py --root ../blueprint --no-build --lean GE-S6-sphere` from `formalization_Yangyang/` (the brief's argument order `--lean --no-build GE-S6-sphere` is rejected by argparse; reordered): exit 0, `OK   GE-S6-sphere: proved, conditional on external stub(s) GE-X-BLP-genusZero, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville (proved modulo cited results frozen as `by sorry`; not complete)`. Log: `formalization_Yangyang/.lake/logs/special-sphere-acceptance-v1/check.out`.
- Independent probe `formalization_Yangyang/.lake/logs/special-sphere-acceptance-v1/Probe.lean` (`lake env lean`, exit 0, one Lean process; log `probe.log`): `#print axioms` for both `GrassmannianYangyang.sphereUniqueness` and `GrassmannianYangyang.Provider.sphereUniqueness` = `[propext, sorryAx, Classical.choice, Quot.sound]`. A closure walk (95779 constants, types and values) lists every constant whose own type/value mentions `sorryAx`: exactly `externalLiouville` (Frozen.Paper.ExternalLiouville, GE-X-liouville), `externalSmoothProjection` (GE-X-blpSmoothProjection), `externalModeExpansion` (GE-X-blpExpansion), `externalBLPGenusZero` (GE-X-BLP-genusZero). No other sorry source.
- External stubs: all four nodes are `external: true`, `statement-frozen`, with independent statement-review PASS lines (GE-X-BLP-genusZero also owner citation check). Spot check of `externalBLPGenusZero`: on an oriented χ=2 surface, dim ker η₊|Ω_k = 2k+1 and dim ker η₋|Ω_k = (1−2k)⁺, matching BLP Lemma 2.2(i) (in particular η₋ injective on Ω_k for k ≥ 1, the fact the source invokes).
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/special-sphere-acceptance-v1.md` (pre-final text): `OK check-names: 1 file(s), 29 distinct name(s), 29 found in sources, 0 by Lean probe, 0 unresolved`. An earlier draft that spelled the node's stale descent-lemma reference in code form failed check-names on exactly that name, which is the prose finding in §5.

## 5. Findings

No blocking finding.
- Minor (non-blocking, node prose): Step 3 of the node says "as in" a descent lemma named uniqueness_descends under the ported OrientationLift namespace; that fully qualified name does not resolve (check-names), the only lemma of that short name lives in GrassmannianYangyang/Library/Measures/CoverTransport.lean:111. The provider does not use it (it descends via frozen GE-L2.2), so this is a stale cross-reference in prose only; the coordinator may correct it.
- Minor (non-blocking): provider length 1040 lines (quality warning); Fejér machinery could be a reusable helper.
- Brief's checker command ordering does not parse (see §4).

## 6. Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-S6-sphere | PASS, conditional on GE-X-BLP-genusZero, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville |

## 7. Not checked

- Full source fidelity of GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville statements against BLP/PSU (relied on their recorded independent statement reviews; only BLP-genusZero was spot-checked).
- Correctness of the upstream frozen inputs' proofs (GE-S6-inject, GE-S2-*, GE-L2.2), beyond their recorded statuses.
- No full build; no `remote_verify.py`; Lean non-vacuity instance for S²/ℝP² not constructed.
- Other `special` nodes (not assigned).
