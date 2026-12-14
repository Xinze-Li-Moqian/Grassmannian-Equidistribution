# Support · GE-S3-J acceptance v1 — acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_8aabc885aa18`, Dispatch `ctx_ad420130c589`, session `orca_session_id:bb45874a-7975-483f-a2bd-0d0e9c8b3d57`, terminal `structworker_d886017b-6bfa-46fe-8a35-4eb8c5e58d2d`, review Run `run:run_e20c634ce13c`. Assigning Lead 4: Codex GPT-6.2 Sol high, source Task `task_fe941e125b86`, Dispatch `ctx_58bf1285d338`, paper Run `run:run_cef001381d97`. Authored nothing in `support`.

## Per-node verdict

- `GE-S3-J` (`GrassmannianYangyang.positiveJacobi`, fingerprint `n1:000000008152ffa5`): **PASS** (conditional on external stubs `GE-T2.8`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-morseIndex`; never complete or audited while any remains).

## Candidate receipt

Immutable candidate commit:
a76c3caf7da805af7298995824b97513b13c9c39

```
commit a76c3caf7da805af7298995824b97513b13c9c39
sha256 ad0d5c2afbfccf6f967335155bce14967eea89015471a84e0d418fa6e46b4464  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobi.lean
sha256 6707ad8b8ab5533ed490812a2a829cf06cb5471641aae8ff0833e11539d39df2  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobi.lean
sha256 9f5be44a48228ff80272770907077d6c61df637fe456c312abaa4cf67d7b1274  blueprint/nodes/GE-S3-J.md
sha256 e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2  formalization_Yangyang/GrassmannianYangyang.lean
sha256 dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
sha256 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3  formalization_Yangyang/lakefile.toml
sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
sha256 75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3  formalization.json
sha256 f59f734f8bdc588d05d862a521d4f8af1956de29707b3b851fdbf79bde5e5301  campaign/reviews/support-gap-statement-v1.md
sha256 16e39128b1181542d4e0cdcc36f9f826f23b3d4d3df14bb5f0ed59341f99a5d1  campaign/reviews/support-J-expansion-v1.md
sha256 15724d53dae51de727a6a3b5e66a010855655daa879fe26c9cdd181bf624ac30  campaign/reviews/support-J-sketch.md
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
sha256 f2d0547624aadae78755cf72837c92aa497b9b6aa425bef6a7672ed0060fcf18  formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrongTransport.lean
sha256 0f3079647f9c27e96f49affbe3d2792855b25213f713edf494793356fb709ddb  formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Oriented.lean
sha256 3610d3f29380a6a6b1cdf7e1e1c21c3364ac105646c60b404179bf80f1f6ab12  campaign/reviews/support-J-integration.json
(computed by: campaign_ops.py receipt-hashes --commit a76c3caf7da805af7298995824b97513b13c9c39 formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobi.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobi.lean blueprint/nodes/GE-S3-J.md formalization_Yangyang/GrassmannianYangyang.lean formalization_Yangyang/lean-toolchain formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json formalization.json campaign/reviews/support-gap-statement-v1.md campaign/reviews/support-J-expansion-v1.md campaign/reviews/support-J-sketch.md paper/sections/03-conjugate-points.tex formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrongTransport.lean formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Oriented.lean campaign/reviews/support-J-integration.json)
```

All 14 blobs recorded in campaign/reviews/support-J-integration.json match their exact SHA256 hashes at the candidate commit. Working-tree blobs for the node, frozen module, provider module, and integration manifest matched the candidate commit prior to appending the Review log line.

## Mechanical and name-check receipts

- **Axiom check** (`lake env lean --stdin` from formalization_Yangyang, output in formalization_Yangyang/.lake/logs/support-J-acceptance-axioms.log, exit 0):
  - `'GrassmannianYangyang.positiveJacobi' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.positiveJacobi' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`
  - No custom axioms and no compiler-trust axioms.
- **Name check** (`check_blueprint.py --root ../blueprint --check-names` from formalization_Yangyang):
  - `OK ../blueprint/nodes/GE-S3-J.md: 2 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/support-J-sketch.md: 4 name(s) resolved, 0 unresolved`
  - On `support-gap-statement-v1.md` and `support-J-expansion-v1.md`, all 23 real Lean declarations resolved in sources; the only flagged tokens were non-declaration prose tokens (the directory name formalization_Yangyang, the field-projection expression for the support of μ, and the checker warning tags invZero and divByZero). No Lean declaration name is unresolved.

## Finding-by-finding review

### 1. Frozen interface and chronology — PASS

- Inspected the git diff of formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobi.lean between freeze commit
  78512f3c06a4a4f10e5a670516ea3799bed44f04
  and candidate commit
  a76c3caf7da805af7298995824b97513b13c9c39
  Only the two permitted post-freeze changes occurred: importing `GrassmannianYangyang.Provider.Paper.PositiveJacobi` and replacing the sorry stub with `Provider.positiveJacobi g o μ F h z hz hs W hw ht`. The signature, quantifiers, and fingerprint `n1:000000008152ffa5` are unchanged.
- Chronology verified from `git log --stat`:
  - Statement candidate prepared at
    bf8634a6e6d34afa3b0d23ff2e9e64e00da0ec12
  - Statement review (`ctx_ea8b13a4ec25`, PASS) published at
    3ad62aacd4e314316df85dad327fcabee0cdea05
  - Frozen at
    78512f3c06a4a4f10e5a670516ea3799bed44f04
  - Expanded at
    00543b081e3514e10de407d7a83ab6fe1b0e69b2
  - Expansion review (`ctx_e40002fd1924`, PASS) published at
    56f135a50a15afd5998d914e7687cc5ad906936d
  - Provider first committed at
    d046d1b88f76ae0d45b4b7a0c68f652b3d69eb94
    (strictly after freeze and expansion review).
  - Proof inputs updated (`GE-D1-area`, `GE-D1-normal`, `GE-D1-reverse`) and frozen target linked at
    c81d4a7224
  - Scoped integration manifest recorded at
    a76c3caf7da805af7298995824b97513b13c9c39
- The divByZero note on `GE-S3-J` concerns only division by the nonzero constant `2` in `1 / 2` and `g.scalarCurvature (...) / 2`; intended.

### 2. Equality on smooth tests and common orbit neighborhood — PASS

- In `GrassmannianYangyang.Provider.positiveJacobi` (lines 319–339), `GrassmannianYangyang.regular` (`GE-S3-regular`) is invoked with the exact hypotheses `(h, z, hz, hs)` to produce an open orbit neighborhood `W₀`, disjoint from the support of `μ`, and a representative `F₀` with `RepresentsOn` witness `u₀` and `flowDerivative F₀ = 0` on `W₀`.
- For every `SmoothTest o f`, both `hlimit f hf` and `hlimit₀ f hf` are limits of the identical partial-sum sequence `pairing (liouville g) f + ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ) + 1) f)`. Uniqueness of Hausdorff limits (`tendsto_nhds_unique`) equates `u f = u₀ f` on smooth tests, giving `RepresentsOn o (liouville g) u F₀ W₀`.
- On the common open orbit neighborhood `N = W ∩ W₀`, `g.liouville_open_pos` supplies `IsOpenPosMeasure` for `liouville g`, and `RepresentsOn.eq_on` identifies `F w = F₀ w` for all `w ∈ N`.
- Continuity of `s ↦ geodesicFlow g s w` at `0` (where `geodesicFlow g 0 w = w ∈ N`) makes `F ∘ (geodesicFlow g · w)` and `F₀ ∘ (geodesicFlow g · w)` eventually equal in `𝓝 0`, transferring `flowDerivative F w = flowDerivative F₀ w = 0` to all `w ∈ N`.

### 3. Local angular box and measurable disintegrated angle — PASS

- `jacobi_angular_box` (lines 152–212) takes a centered `AngularFrame o ∞` at `w ∈ N`, extracts a product neighborhood `A ×ˢ L ⊆ p.target ∩ p.symm ⁻¹' N` around `p w = (q x₀, θ₀)`, sets `U = q.source ∩ q ⁻¹' A`, `J = (θ₀ + ·) ⁻¹' L`, and `e x = p.symm (q x, θ₀)`. Using `c.chart_rotate`, it proves `turn o t (e x) = p.symm (q x, θ₀ + t)` on `U ×ˢ J`, identifying the image `V` with `p.symm '' (A ×ˢ L)` and establishing `IsOpen U`, `IsOpen J`, `ContinuousOn e U`, `(e x).val.proj = x` on `U`, `IsOpen V`, `w ∈ V`, and `V ⊆ N`.
- `jacobi_borel_angle` (lines 216–250) constructs a Borel angle lift `a : S → ℝ` cleanly via the continuous injective `turnGraph o : S × Θ → S × S` (a closed embedding from compact `S × Θ` into T2 `S × S`, hence a measurable embedding), extends `Prod.snd` to measurable `readAngle : S × S → Θ`, extends `e` by `z` outside `U` with `U.piecewise`, and composes with `AddCircle.measurableEquivIoc (2 * π) (-π)` to obtain `Measurable a` and `turn o (a w : Θ) (e (g.base w)) = w` whenever `g.base w ∈ U`.
- `jacobi_local_angle_law` (lines 253–299) invokes `GrassmannianYangyang.disintegrationAdmissible` (`GE-S2-disint`, with `Nonempty M` from `ConnectedSpace M`), pushes the Markov kernel `P` forward by `a` to obtain `κ : M → ProbabilityMeasure ℝ` (`Measurable κ`), transfers fiber concentration from `area g` to `areaProbability g` via `GrassmannianYangyang.Library.Measures.areaProbability_ae`, and disintegrates `(baseProjection g ⁻¹' U).indicator f` for every `f : C(S, ℝ)` using `integral_map` on `U` and `integral_zero` off `U`.

### 4. Pointwise lower bound — PASS

- For each `t : ℝ` (lines 342–357), `V ⊆ N = W ∩ W₀` gives both `Disjoint V` from the support of `μ` (via `W₀`) and `RepresentsOn o (liouville g) u F V` (by restriction from `W`).
- Applying `GrassmannianYangyang.derivativeSign` (`GE-S3-sign`) to `(U, J, e, κ, F)` and evaluating at the `(x, θ) ∈ U × J` with `turn o θ (e x) = geodesicFlow g t z` yields `(verticalDerivative o F (geodesicFlow g t z)).im ≤ -1 / 2`, hence `1 / 2 ≤ -(verticalDerivative o F (geodesicFlow g t z)).im = j t` for all `t : ℝ`.

### 5. Smoothness — PASS

- `jacobi_smooth_in_chart` (lines 55–70) transfers `SmoothAtDirection o F z` from `c.chart ι` (`WithLp 2 (B × ℝ)`) to `c.chart ε` (`B × ℝ`) via the linear equivalence `ι`.
- `jacobi_smooth_along` (lines 74–95) proves `ContDiff ℝ ∞ j` via `contDiff_iff_contDiffAt`: at each `t`, `smoothAt_verticalDerivative` gives `SmoothAtDirection o (verticalDerivative o F)` at `geodesicFlow g t z` from smoothness of `F` on open `N`, composed with `c.smooth_orbit_of_le ι le_rfl`, the smoothness of `Complex.imCLM`, and `ContDiffAt.neg`.

### 6. Signed cotangent transport and scalar-curvature normalization — PASS

- `jacobi_equation_along` (lines 98–148) sets `f w = (F w).im`, chooses centered `AngularFrame o ∞` charts `c` at `z` and `d t` at `geodesicFlow g t z`, and applies `GrassmannianYangyang.jacobiCotangentTransport` (`GE-L2.5`).
- In every `AngularFrame o ∞` chart on `N`, `f ∘ (a.chart ε).symm` is `ContDiffAt ℝ ∞` and its directional derivative along `a.X ε (a.chart ε w)` equals `(flowDerivative F w).im = 0` by `geodesic_eq_in_chart` and the Fréchet derivative of `Complex.imCLM`.
- With `ξ = -fderiv ℝ (f ∘ (c.chart ε).symm) (c.chart ε z)`, the second assertion of `jacobiCotangentTransport` equates the transported `(0, 1)`-pairing `T t` with `-fderiv ℝ (f ∘ ((d t).chart ε).symm) ((d t).chart ε (orbit t)) (0, 1)`, which by `vertical_eq_in_chart` equals `-(deriv (fun r ↦ F (rotate o r (orbit t))) 0).im = j t`.
- The first assertion of `jacobiCotangentTransport` gives `deriv (deriv j) t = -gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj * j t`.
- Unfolding `ContMDiffRiemannianMetric.scalarCurvature_def` identifies `g.scalarCurvature (baseProjection g (orbit t)) / 2` definitionally with `gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj` (consistent with $K_g = \mathrm{scal}_g / 2$ on 2D surfaces), yielding `deriv (deriv j) t + g.scalarCurvature (baseProjection g (orbit t)) / 2 * j t = 0`.

### 7. Source fidelity and the three audited geometry proof edges — PASS

- Matches `paper/sections/03-conjugate-points.tex:52-61` (and lines 15–24, 40–50): $h = \operatorname{Im} F$, $Xh = 0$ near the orbit, $j(t) = -dh_{\varphi_t^g z}(V)$ solves $j''(t) + K_g(\gamma_z(t)) j(t) = 0$ and satisfies $j(t) \ge 1/2$ for all $t \in \mathbb{R}$. As noted in the statement and expansion reviews, the frozen target stops cleanly at the global positive Jacobi solution and leaves the final contradiction via `GE-L2.4` to consumer `GE-L3.1` (`unused proof_inputs ['GE-L2.4']` is benign).
- Audited geometry proof edges added at `c81d4a7224`:
  - `GE-D1-area` (`GrassmannianYangyang.area`, audited v1): used via `GrassmannianYangyang.Library.Measures.areaProbability_ae` to transfer the `area g`-a.e. fiber concentration to `areaProbability g`.
  - `GE-D1-normal` (`GrassmannianYangyang.areaProbability`, audited v1): used directly as the base measure in `jacobi_local_angle_law` and `GrassmannianYangyang.derivativeSign`.
  - `GE-D1-reverse` (`GrassmannianYangyang.reversal`, audited v1): appears in the dependent conjunction returned by `GrassmannianYangyang.disintegrationAdmissible` from which `hx.2` is projected.
  All three edges are justified and audited.

### 8. Conditional external stubs — PASS

Verified each of the 5 registered external stubs individually (node front matter and frozen Lean file):
- `GE-T2.8` (`GrassmannianYangyang.externalSingularSupport`): `external: true`, `statement-frozen`, statement review PASS; faithfully states BLP Cor. 4.2 (arXiv 2301.07391v3 p. 17).
- `GE-X-blpExpansion` (`GrassmannianYangyang.externalModeExpansion`): `external: true`, `statement-frozen`, statement review PASS; faithfully states BLP §2.1.2 after (2.5) (p. 8).
- `GE-X-blpSmoothProjection` (`GrassmannianYangyang.externalSmoothProjection`): `external: true`, `statement-frozen`, statement review PASS; faithfully states BLP §2.1.2 (2.4)–(2.5) (p. 8).
- `GE-X-liouville` (`GrassmannianYangyang.externalLiouville`): `external: true`, `statement-frozen`, statement review PASS; faithfully states PSU §3.6 pp. 85–87 (geodesic flow invariance of Liouville measure on closed oriented surfaces).
- `GE-X-morseIndex` (`GrassmannianYangyang.morseIndex`): `external: true`, `statement-frozen`, statement review PASS; faithfully states PSU Def. 3.7.14 / Thm. 3.7.18 pp. 97–100 (strict Dirichlet Morse index theorem).

### 9. Row-by-row check of campaign/reviews/support-J-integration.json — PASS

- `integration-baseline` (SKIP): no separately pinned library; expected.
- `status` (PASS): `GE-S3-J` at `formalized`, conditional on exact 5 external stubs; 8 other `support` nodes listed as uncovered.
- `node-gates` (PASS): exit 0; verified `blueprint.err` reports `OK GE-S3-J: proved, conditional on external stub(s) GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-morseIndex` and benign `unused proof_inputs ['GE-L2.4']` plus intended divByZero warning.
- `lean` (PASS): `GE-S3-J` reported `proved`.
- `fingerprints` (PASS): live and recorded fingerprints both `n1:000000008152ffa5`.
- `consumer-uses` (SKIP): theorem target, not a definition; expected.
- `importers` (SKIP): no other frozen node imports the 2 changed modules yet; expected.
- `freeze-to-current` (PASS): freeze commit matches; only provider import and body link added.
- `review-chronology` (PASS): statement and expansion reviews precede freeze and provider respectively.
- `import-closure` (PASS): frozen module imports only upstream, statement inputs, and provider; no cycle; not yet imported by root `GrassmannianYangyang` prior to acceptance.
- `provider-chronology` (PASS): provider first committed after freeze.
- `file-hashes` (PASS): starting commit
  f9352e93fa59232db8edc53bb1bbe00c8412ebae
  and file-hashes commit
  96f4e01f45b1f129b06bc4c35e2d1d24c8aace00
  differ because of concurrent unrelated commits (`cf0078af5`, `15cc72bb7`, `f9352e93f`); all 14 recorded blobs match candidate commit
  a76c3caf7da805af7298995824b97513b13c9c39
  identically.
- `source-provenance` (PASS): `paper/main.pdf` SHA256 matches `blueprint/inventory.json`.
- `quality` (PASS): exit 0; 1 non-blocking frozen-module `linter.style.longLine` at line 42 of `PositiveJacobi.lean`; provider is 359 lines with 6 well-scoped private helpers.
- `joint-import` (PASS): exit 0; 0 unnamed instances.
- `holes` (PASS): exit 0; 0 hits outside frozen stubs.
- `config-pins` (PASS): exit 0; `leanprover/lean4:v4.37.0-rc2` and all 10 pinned packages verified; `GrassmannianEquidistribution` is local path `../formalization`.

## What was not checked

- No full Lake build or remote milestone audit (`remote_verify.py`) was run (milestone verification belongs to the coordinator/verifier).
- Proofs of already-accepted/audited upstream dependencies (`GE-S3-regular`, `GE-S3-sign`, `GE-S2-disint`, `GE-L2.5`, `GE-L2.4`) were not re-audited; their frozen statements and `Library.Measures.areaProbability_ae` were checked directly.
- No Git commit, status change, or canonical publication was performed by this review.
