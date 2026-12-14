# Acceptance review: `fourier-abel-acceptance-v1` (`GE-S2-abel`)

## Identity and provenance

- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Review Task `task_4a0d3ac5d249`, Dispatch `ctx_bc5a13626bbc`, review Run `run:run_e20c634ce13c`. Terminal handle: `structworker_6899c57e-e46c-4167-8279-922c933acace`.
- Assigning lead: Lead 4 (Codex GPT-6.2 Sol high), Task `task_fe941e125b86`, Dispatch `ctx_58bf1285d338`.
- Independence: I authored nothing in the fourier package and made no proof contribution. I did not write any Lean code or proof scratch.

## Candidate and hashes

Candidate commit:

717e31b8038b023430202c62418105b5da2d7ede

Hashes (computed by `campaign_ops.py receipt-hashes --commit 717e31b8038b023430202c62418105b5da2d7ede blueprint/nodes/GE-S2-abel.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Abel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Abel.lean campaign/reviews/fourier-abel-integration.json campaign/reviews/fourier-abel-sketch.md overleaf/sections/02-preliminaries.tex paper/sections/03-conjugate-points.tex`):

- sha256 ee2183188da4556868aff3dd1b1f4d798697617c9d1be2dce4cd1c78716c0ac9  blueprint/nodes/GE-S2-abel.md
- sha256 fd40e7307ad03b42180c2aa42641c9db92fcd06aa91860563b3d33719f1536f3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Abel.lean
- sha256 00280955729a4cd781350dc77d55b9211b61babebd826de380eb136e74e39a5b  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Abel.lean
- sha256 9b4744c36fa4565b57a6ff4755a6cb67a3d0c3ca4ed329951efe9e2f4d8d58d0  campaign/reviews/fourier-abel-integration.json
- sha256 aa6b8bab85b25c85ecfd132c64692c10082b1744e8091f244db433631a447d31  campaign/reviews/fourier-abel-sketch.md
- sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
- sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex

These equal the integration manifest's `file-hashes` rows for the modules, node, evidence and mentioned sources. The node, frozen and provider files are unchanged between the candidate and main HEAD c43aacdf7 (`git diff` empty, worktree clean for these paths).

## Mechanical status (reused, not repeated)

- `campaign/reviews/fourier-abel-integration.json`: schema `campaign-integration-manifest/v2`, verdict PASS, `failed: []`, `conditional_on: {}`. Every check row is PASS or SKIP: integration-baseline SKIP (no separate pin), status, node-gates, lean (`GE-S2-abel: proved`), fingerprints (recorded = live `n1:00000000f0040484`), consumer-uses SKIP, importers SKIP, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality (linters), joint-import, holes, config-pins (toolchain `leanprover/lean4:v4.37.0-rc2`; mathlib pin as recorded in the manifest).
- I reran `check_blueprint.py --root ../blueprint --lean GE-S2-abel --no-build` from the formalization_Yangyang directory (exit 0): `OK   GE-S2-abel: proved`, with two unrelated WARN lines about other constitutional launches' configurations. Not conditional on any external stub.

## Source fidelity of the frozen statement

Source: `overleaf/sections/02-preliminaries.tex:222-233` (lem:herglotz, first two claims) and `paper/sections/03-conjugate-points.tex:22-32`.

1. **Kernel and signs (first conjunct).** `radialHerglotz r t = (1 + r·e^{it})/(1 − r·e^{it})` (`Herglotz.lean`, `radialHerglotz_eq`), `angularVector θ = e^{iθ}`, `angularMoment ν n = ∫ fourier(−n) dν = ∫ e^{−inφ} dν` (`Moments.lean:24`). The Lean identity reads ∫(1+re^{i(θ−φ)})/(1−re^{i(θ−φ)}) dν = 1 + 2∑_{k≥1} r^k e^{ikθ} a_k with a_k = ∫e^{−ikφ}dν, exactly (eq:herglotz) with the negative Fourier phase of the Conventions. Positive coefficient 2 and constant 1 match. Quantifying over every circle probability ν is stronger than "almost every conditional", so it covers each μ_x. PASS.
2. **Bundle density.** `modeDensity o μ k z = ∫ angleCharacter o k (w,z) d(fiberKernel base μ)(base z)` and `angleCharacter k (w, turn s w) = e^{iks}`. For z at angle θ and w at angle φ in the same fibre, s = θ − φ, so the density is ∫e^{ik(θ−φ)}dμ_x(φ) = a_k(x)e^{ikθ}. Hence the function `1 + 2∑ r^{k+1} modeDensity(k+1)` is the source's F_r(y,θ) = 1 + 2∑_{k≥1} r^k a_k(y)e^{ikθ}, paired against Liouville probability as the Conventions require. Combined with conjunct 1 at ν = μ_x this is the integral form of (eq:herglotz). The Lean statement gives the two pieces separately, not as one bundled a.e. identity; I judge this a faithful decomposition (and the statement review agreed).
3. **Series hypothesis, constant Liouville pairing and test degree.** `verticalModes g o u = (IsDistribution o u, fun k f ↦ u (dualMode o k f), …)` with `dualMode k f z = ∫ e^{ikθ} f(turn θ z) d𝕙(θ)`, i.e. projection of the test to degree −k ("opposite test character"). So `(verticalModes g o μ).2.1 (k+1) f` is the pairing of the degree-(k+1) mode μ_{k+1} of μ with f. The constant term is `pairing (liouville g) f`, matching F = 1 + 2∑_{k≥1}μ_k with the scalar 1 read as Liouville probability. This agrees with μ_0 because the admissible class fixes the base marginal to normalized area (`h.areaProjection`, used in the provider). PASS.
4. **Limit.** `Tendsto … (𝓝[<] 1) (𝓝 (F f))` for every `SmoothTest o f`: F_r → F in 𝒟′(S_gM) as r ↑ 1. PASS.
5. **Scope.** The third claim of lem:herglotz (uniform convergence on J′ ⋐ J) is not in this node; it is carried by GE-S2-gap (source lines 233-237). There is no omission.
6. **Observation (not a finding).** The Series hypothesis encodes the source's definition of F as the convergent series 1 + 2∑ μ_k. The source derives that convergence from rapid decay, and the node prose mentions rapid decay. Here it is an assumption, and the Abel limit is the conclusion. This is the frozen and statement-reviewed design, and the Series predicate holds for the source's F. I did not check which node proves that existence for consumers.

## Proof and API

- **Step 1** (`integrateHerglotz`): this step splits the k = 0 term (angularMoment 0 = 1) from `hasSum_herglotz`, which integrates the geometric series termwise under the 2r^k bound. Correct.
- **Step 2** (`pairingModeDensity`): from `disintegrationAdmissible` it gets a witness kernel κ with areaProbability.bind κ = μ, concentrated on fibres. It identifies `fiberKernel base μ` with κ a.e. via `condDistrib_ae_eq_of_measure_eq_compProd_of_measurable`. The joint law of (base, id) under μ equals areaProbability ⊗ κ because κ is concentrated on the graph of `base`. It then writes the Liouville fibre law as the Haar pushforward under `turn` and moves the Fourier character with `dualMode_turn`, `angleCharacter_from_turn` and `modeDensity_turn`. The result is μ(dualMode k f) = ∫ modeDensity k · f d(liouville). The adapted disintegration and the Haar pairing are correct, and the sign is consistent with point 3 above (the test degree is opposite to the density degree).
- **Step 3** (`radialPairing` plus the main theorem): the bound ‖r^{k+1}·modeDensity‖ ≤ r^{k+1} gives dominated convergence (`hasSum_integral_of_dominated_convergence`). The radial function pairing therefore equals m_g(f) + r·∑ r^k·2μ_{k+1}(f). The assumed partial sums converge to F f − m_g(f), so Abel's theorem `Complex.tendsto_tsum_powerSeries_nhdsWithin_lt` gives the limit along `𝓝[<] 1` in ℂ. The proof pulls this back to real r through `tendsto_map'_iff`, multiplies by r → 1 and adds back the constant. The proof uses only continuity of the test, which is weaker than the hypothesis. The Abel limit follows for the stated test hypothesis. Correct.
- **Cited frozen inputs.** `admissible` and `liouville` are `abbrev`s of the upstream `SmoothMetric.admissible`/`liouville`. The properties the proof uses (`areaProjection`, Liouville = areaProbability.bind angular) come from those bodies (definitional `change`). `disintegrationAdmissible` (GE-S2-disint, audited) supplies exactly the kernel, bind and fibre-concentration case used. The proof inputs GE-D1-area/base/normal/reverse are registered.
- **Minor (non-blocking) prose/Lean mismatch.** Node Step 3 reaches the r → 1 limit through dominated convergence with an integration-by-parts majorant |μ_j(f)| ≤ ‖V²f‖∞/j². The Lean proof instead applies Abel's theorem to the assumed convergent partial sums and never uses that majorant. The "Lean correspondence" and "Open issues" sections state the Lean route correctly, and both routes are valid. A later edit could align Step 3's prose with the Abel-theorem route. This does not affect the verdict.

## Freeze and provider chronology

- The frozen file was created in 44ce31d51b1a (statement candidates) and reviewed at that blob by ctx_5dd555bf6c72. The review was published in 4237baee192c, and the node was frozen in e25645fc327b.
- The only later change to the frozen file is 55115fd6bc33 ("imports its provider", "body links the provider"; `sorry` replaced by `Provider.abel g o μ h F`). The Statement and Conventions sections of the node are unchanged since the freeze; the diff touches only frontmatter and Proof.
- The provider was first added in def115c68e39, and e25645fc327b is an ancestor of it (`git merge-base --is-ancestor`: true). No provider or helper predates the freeze.

## Verdict

- GE-S2-abel: **PASS** (unconditional; no external stubs).

## Not checked

- No `lake build`, no Lean compile, and no axiom audit by me. I relied on the integration manifest's lean/holes/quality/joint-import rows and on the `--lean --no-build` checker output. The full build and axiom check remain with remote_verify.
- I did not check the existence proof of the series F, which consumers rely on (see observation 6), or downstream consumer GE-L2.7 beyond what the statement review recorded.
- `paper/main.pdf` was not read directly; source-provenance PASS is from the manifest.
