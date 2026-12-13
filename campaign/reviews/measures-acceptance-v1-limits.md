# measures acceptance review v1 (limits): GE-S2-cont, GE-S2-weak, GE-S2-graph, GE-S2-disint, GE-S2-generator, GE-L2.1

## Reviewer identity and provenance

- Reviewer id (Review log field): `ctx_f634db6d161c` (Dispatch). Terminal handle: `structworker_08ebd833-c828-4ad2-ac59-e902410cc5c7`; Orca session `8ad5431c-325a-477a-b172-e77fcad0007a`; Task `task_dffaaacf897a`.
- Agent/model/effort: claude / claude-opus-5-5 / medium; role reviewer; stage acceptance.
- Independence: I authored nothing in the measures package (authors listed in the brief are antigravity/gemini-4-neon-* and codex/gpt-6.3-astra sessions). I wrote no proof, scratch proof or compiler experiment.
- Date: 2026-12-13.

## Reviewed commit and hashes

Candidate `7b5a39ecc1f164ee68dc25b1eaf528eab162bb43` (main checkout HEAD `8e147bae1346b59262ea713080e803ae77378601`; `git diff 7b5a39ecc HEAD` touches none of the files below and nothing under `formalization/`).

Hashes from `campaign_ops.py receipt-hashes --commit 7b5a39ecc1f164ee68dc25b1eaf528eab162bb43 ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S2-cont.md | 10786d2b2dc4bba896ee85592ea868221a923bfbeb387dadd4ade362e19cc2e2 |
| blueprint/nodes/GE-S2-weak.md | 8eaea62f4b9105717784a0a595097be48adb79866b7cedc95d175797c9bfaa78 |
| blueprint/nodes/GE-S2-graph.md | eb37c8d1ab4fa022fea1eb0d86c9fef37539a230bba0bee65a480e2432d546f0 |
| blueprint/nodes/GE-S2-disint.md | 51edffaa4f2b850e2c7eb81ce07bcbf0ba52335e947790a6241973d31de12914 |
| blueprint/nodes/GE-S2-generator.md | c72e11491422b67b0261063450df2fde6e62c85dd870063529abb18d35dfaa2c |
| blueprint/nodes/GE-L2.1.md | 35b46304fb6359e32c4d022146eec0e343122882595312a50cddd14d09b18285 |
| blueprint/nodes/GE-X-liouville.md | a34c60e4bb364309aac89c1a11451fe8160e1e761e83c8564a2bb3d705819fae |
| Frozen/Paper/WeakContinuity.lean | 0a209f9aec31d2f9f24d2879e8a14f4f3287a9cbb1778e8bc9e8c54ca15d81d6 |
| Frozen/Paper/WeakLimits.lean | 95d7b4d3387ec6df2492790423d2d7db2ff71f363b2532cede1a34a7da8459ff |
| Frozen/Paper/ClosedGraph.lean | d5b9d2c5746025113fcb0b5dbee5317a30510c0b6c7caa74348285cfd11b3eee |
| Frozen/Paper/Disintegration.lean | aa2989d22a7e423e88b32cfd71df37100925dd6c5183f417376c321d1612247d |
| Frozen/Paper/GeneratorInvariance.lean | a6a49be4fad2ec92ffa3cff48ae08fdbde4b5db6d19fbdd81361907e0b97580f |
| Frozen/Paper/Lemma21.lean | 3461432731e47148b5601ae6b9116b27ba06a0182b9488b5da27b6c6f22723a3 |
| Frozen/Paper/ExternalLiouville.lean | 0f1ae84c894d50892733947dafc2dbc5b1445b54cc06ed0e07e8495374bde565 |
| Provider/Paper/WeakContinuity.lean | b08c916787a250bcd3ff06e9515a9d5d1c0e3408e970efe6830ea3c30225d3d3 |
| Provider/Paper/WeakLimits.lean | 3363335562792f5fe3d37119ad65dd43bda6a0e8928cdfc5d1d49286e7a66ad9 |
| Provider/Paper/ClosedGraph.lean | 5521935a29608038eb7dcf688648b5302c806ca2b947ec8bb92de35caaa2a282 |
| Provider/Paper/Disintegration.lean | 3838d06d1fe31edf0e6c815ee418dcc3d9c55568e107488826780520c3558805 |
| Provider/Paper/GeneratorInvariance.lean | 7a08586ff0208de676dc295b4b45b191e1b6c9ecde60d5c620d9e3b3b8de5de4 |
| Provider/Paper/Lemma21.lean | 8353a74b58661e314e4d9f9d27b92ac371e02b2b4672f9942be43ea183a405c2 |
| formalization_Yangyang/lake-manifest.json | fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44 |

(Lean paths are under `formalization_Yangyang/GrassmannianYangyang/`.)

## Mechanical evidence: integration manifest (preserved raw)

- File `campaign/reviews/measures-integration.json` at commit `a3ed421f5371ec2f7c77ad5cb7cd65a5fd495723`; `shasum -a 256` of the working file and of `git show a3ed421f5:...` both give `24d884e29a689844a37de3eda8e69c43a8273abcaa50f2a29cc3b3e2eff812c4`.
- Schema `campaign-integration-manifest/v2`, package `measures`, 10 nodes, `commit` `7b5a39ecc1f164ee68dc25b1eaf528eab162bb43`, `generated_by.build` false, linters true.
- Raw verdict: **`"verdict": "FAIL"`, `"failed": ["config-pins"]`**. Sole finding, verbatim: `GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages`.
- Other checks: status PASS, node-gates PASS, lean PASS (all six targets `proved`), fingerprints PASS (live = recorded for all six: cont n1:0000000033c38e6d, weak n1:0000000042f8a0f9, graph n1:0000000041af59d8, disint n1:00000000b6bf7458, generator n1:0000000084125604, L2.1 n1:00000000033cdda3), consumer-uses PASS, freeze-to-current PASS, review-chronology PASS, import-closure PASS, provider-chronology PASS, file-hashes PASS, source-provenance PASS, quality PASS, joint-import PASS, holes PASS (0 hits); integration-baseline SKIP, importers SKIP.
- `conditional_on`: `GE-L2.1: [GE-X-liouville]`, `GE-S2-liouville: [GE-X-liouville]`; no other target is conditional.
- Independent cross-check of file-hashes: I recomputed sha256 of the candidate blobs (`git show 7b5a39ecc:<path>`) for all 55 files listed under the file-hashes check: 55 match, 0 mismatch. Note: the file-hashes detail records `"commit": "8d08f5d3a..."` (an ancestor of the candidate, "Record the Jacobi index integration disposition"); since every hash matches the candidate blob, this does not affect the result.
- `check_blueprint.py --root blueprint --check-names campaign/reviews/measures-integration.json` (rerun by me): `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.

### Independent verification of the config-pins disposition

All observed by me in this session (no build run):

1. `formalization_Yangyang/lake-manifest.json` (blob identical to candidate, sha256 above) declares `{'type': 'path', 'name': 'GrassmannianEquidistribution', 'dir': '../formalization', 'configFile': 'lakefile.toml', 'inherited': False}`; `lakefile.toml` has `name = "GrassmannianEquidistribution"`, `path = "../formalization"`.
2. `../formalization` resolves (directory with `GrassmannianEquidistribution/`, `ExternalInputs/`, lakefile) and its `.lake/build/lib/lean` contains `GrassmannianEquidistribution` and `ExternalInputs`.
3. `lake env printenv LEAN_PATH` (run in the formalization_Yangyang directory) includes `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization/.lake/build/lib/lean` (entry 11) next to the project's own build lib.
4. `git status --porcelain --untracked-files=no -- formalization` prints 0 lines, and `git diff 7b5a39ecc HEAD -- formalization` is empty: tracked source under `formalization/` is clean.
5. `.lake/packages` holds only the git dependencies (mathlib, TauCeti, …); a Lake path dependency is never installed there, so the checker's expectation is wrong for path deps.

Conclusion: the config-pins FAIL is the known Lake path-dependency checker defect (same disposition as pilot, jacobi, conclusion). I treat it as non-blocking; the raw manifest verdict remains FAIL and is preserved above.

## Git chronology (my reading of `git log` at the candidate)

- Node freeze (first commit adding `lean_fingerprint`) for all six targets: `5c9d5a35a` (2026-12-13 17:32:14 -0500). Statement-review pass lines (ctx_96513bc5d4e0, batch1) precede it per the manifest's review-chronology PASS.
- Frozen module first committed in `7f021187a` (17:07:17) with `by sorry`; the only later change to each frozen module is `by sorry` → `Provider.<name> ...` plus the provider import: `1749199ae` (cont, weak; 17:43:43), `15f9a1f4f` (graph; 17:43:35), `504771b4c` (disint, L2.1; 17:37:08), `379426097` (generator; 17:48:40). I read each diff: signatures unchanged.
- Every provider file is first committed in the same commit, after the 17:32:14 freeze. No provider or helper predates its node's freeze.
- `59d0375b9` (16:42:22, ancestor of `5c9d5a35a`) only edits `GE-S2-generator.md` (adds the limit-clause convention, rewrites the outline); it predates the freeze, and the frozen generator signature with the `Integrable` hypothesis dates from `7f021187a`, unchanged since.
- GE-X-liouville: `ExternalLiouville.lean` committed once (`7f021187a`), unchanged to the candidate; node frozen in `5edd975dd` (17:15:25, adds `status: statement-frozen` and fingerprint n1:0000000087dae9ec).

## Per-node review

### GE-S2-cont: PASS (unconditional; project variant)

- Source: paper 02-preliminaries.tex:6-8 ("The geodesic vector field $X_g$ depends continuously on $g$ in the smooth topology and $m_g$ depends weakly continuously on $g$"), overleaf lemma (Liouville probability weakly continuous).
- Frozen statement: continuity of `area`, `areaProbability`, `g ↦ (liouville g).map (radial g r)`, joint continuity of `(g,t,z) ↦ radial g r (geodesicFlow g t (radial r g z))`, and joint continuity of the spray section `(g,v) ↦ ⟨v, metricSpray g v⟩`. The project variant (spray and radially pulled-back flow instead of $X_g$ in a C^∞ topology on vector fields over Y) is recorded in Conventions and was approved by the coordinator and the statement review. It carries the content the consumers use: weak continuity of the transported Liouville law (used by GE-L2.1) and joint continuity of the conjugated flow (used, via `continuous_radial_time`, by GE-S2-weak). Normalized area continuity matches the projection condition. Faithful.
- Proof: each conjunct is a direct application of a strict upstream lemma (`continuous_area` at ⊤, `continuous_areaProbability`, `continuous_liouville_reference`, `continuous_radialFlow` rewritten by `radialFlow_apply`, `continuous_metricSpray`), matching Steps 1-5 of the node. Frozen definitions (`radial`, `geodesicFlow`, `liouville`, `area`, `areaProbability`) are abbrevs of the corresponding `GrassmannianEquidistribution.SmoothMetric` objects, so the attributed properties follow from the bodies.
- No findings.

### GE-S2-weak: PASS (unconditional)

- Source: overleaf lemma ("$\pi_*\nu_j\rightharpoonup\pi_*\nu$. Flow invariance … for the respective metrics and reversal invariance both pass to the limit"); paper :11-13.
- Frozen statement: for `a → g` and `μ → ν` in `FiniteMeasure (UnitSphere r)`: weak convergence of footpoint pushforwards; flow invariance for every `t` under `(radial (a j) r).conjFlow (geodesicFlow (a j))` passes to `g`; reversal invariance passes, as separate implications. Measures on `S_{g_j}M` are represented on Y through the source's own radial identification, so this is the source statement in the source's convention. No dimension-two hypothesis is needed (more general). Faithful.
- Proof: projection by `FiniteMeasure.tendsto_map_of_tendsto_of_continuous`; flow by `tendsto_finiteMeasure_map` with joint continuity `continuous_radial_time`, then `tendsto_nhds_unique`; reversal likewise. This is the finite-time route of the node, correct; Hausdorffness of `FiniteMeasure` is used correctly.
- No findings.

### GE-S2-graph: PASS (unconditional)

- Source: "These form a compact set …, and the assignment $g\mapsto\mathcal P_g$ has closed graph" (paper :11-13; overleaf lemma).
- Frozen statement: closedness of `{(g, μ) | μ.map (radial r g) ∈ admissible g}` in `SmoothMetric × ProbabilityMeasure (UnitSphere r)`, compactness of each reference fibre, and compactness of each intrinsic `admissible g`. This is the closed graph and compact fibres in reference coordinates. The membership of $m_g$ is left to GE-L2.1, as the decomposition intends. Faithful.
- Proof: the `transport` lemma (reference/intrinsic admissibility via `admissible_to_reference`, `radial_probability_inverse`, `reference_to_admissible`) then `reference_closed_graph`, `compact_referenceAdmissible`, `compact_admissible`; matches Steps 1-4.
- No findings.

### GE-S2-disint: PASS (unconditional)

- Source: overleaf :7-15 (`eq:disintegration`, $\mu_y$ a probability on $S_yM$ for $dA_g$-a.e. $y$, $(w\mapsto -w)_*\mu_y=\mu_y$ a.e.); paper :106-112.
- Frozen statement: for `μ ∈ admissible g` there is a Markov kernel `κ : Kernel M (UnitSphere g)` with `areaProbability.bind κ = μ`, the integral formula for every μ-integrable real `f`, and, for `area`-a.e. `x`, `(κ x).map (reversal g) = κ x` and `κ x`-a.e. `z` has footpoint `x` (and lies in `supp μ`). A Markov kernel on the total bundle concentrated on the fibre over `x` is equivalent to a probability on $S_xM$; measurability is part of `Kernel`; integrable tests include bounded Borel ones. The extra support clause is a harmless strengthening. Angular coordinates / $a_k$ in paper :108-109 are notation used by Fourier nodes, not part of this claim. Faithful.
- Proof: `fiberKernel` / `fiberKernel_markov`, `disintegrate_admissible`, `integral_disintegrate_admissible`, `conditional_admissible` filtered to the two needed conjuncts; matches the node's Steps 1-3.
- No findings.

### GE-S2-generator: PASS (unconditional; non-oriented converse and the 59d0375b9 limit clause verified)

- Source: paper :14-24 (`eq:invariance-limit`; "vanishing for every test is equivalent to flow invariance"); overleaf :141-144.
- Frozen statement, first clause: for every finite `ν` on `UnitSphere g` (no orientation hypothesis), flow invariance for all `t` ⇔ `∫ deriv (t ↦ F(φ_t z)) 0 dν = 0` for every `C^∞` `F` on the tangent bundle. Tests are restrictions of ambient smooth functions; since $S_gM$ is a closed embedded submanifold of $TM$, this class equals $C^\infty(S_gM)$, and in any case the provider proves density (Stone-Weierstrass) so the equivalence is with full flow invariance. The integrand is continuous on a compact space, so the integral equation is not vacuous. Faithful in both directions, and the converse is genuine.
- Second clause (limit; convention added in 59d0375b9 before the freeze): for `ν n → ν₀` on `UnitSphere r`, abstract operators `X n` with `Integrable (X n (F|_Y)) (ν n)` and `∫ X n (F|_Y) d(ν n) = 0`, and `X n (F|_Y) → D_F` uniformly where `D_F` is the generator of the conjugated flow of `g`, conclude invariance of `ν₀` under that conjugated flow for all `t`. The `Integrable` hypothesis excludes the `integral_undef` vacuity correctly. Abstracting `X n` makes the statement stronger than the source's version with $X_{g_j}$.
- Proof (read at outline level; Lean-checked, holes 0): globally smooth radial extension `radialExtension` (positivity of the denominator, agreement with `radial` on $S_aM$), continuous orbit derivatives from joint smoothness of `metricSprayFlow`, forward by `integral_generator_eq_zero`, converse by `hasDerivAt_integral_of_dominated_loc_of_deriv_le` + `is_const_of_deriv_eq_zero` + Stone-Weierstrass density (`finiteMeasure_eq_of_forall_ambient_smooth`), limit by the mass bound and uniform error estimate (`integral_eq_zero_of_uniform_limit`). The route matches Steps 1-5 and is mathematically correct.
- Observation (non-blocking, no defect in this node): the source says the uniform convergence of $X_{g_j}\phi$ follows from $g_j\to g$ smoothly; the frozen limit clause assumes it instead of deriving it. A consumer (GE-S2-low) that instantiates `X n` with the $g_j$-conjugated generators has to supply this uniform convergence itself. The closed-graph route (GE-S2-weak → GE-S2-graph → GE-L2.1) does not need it, as the node's Open issues says.

### GE-L2.1: PASS, conditional on external stub GE-X-liouville only (not complete, not audited)

- Source: overleaf lem:closed-graph (overleaf :23-33), quoted verbatim in the node Statement.
- Frozen statement: (i) the GE-S2-weak triple for every `g`, `a → g`, `μ → ν`; (ii) weak continuity of `g ↦ (liouville g).map (radial g r)`; (iii) for every `g`, compactness of the reference fibre and membership of the transported Liouville probability in it; (iv) closedness of the reference admissible graph. "In particular, if $\nu_j\in\mathcal P_{g_j}$ then $\nu\in\mathcal P_g$" is the sequential consequence of (iv) and is not stated separately, which is acceptable. Hypotheses: closed (compact T2 second-countable) connected surface (`Fact (finrank ℝ B = 2)`, `ConnectedSpace M`), no orientability. Faithful.
- Proof: provider assembles `weakLimitsInvariant`, `weakContinuityMeasures` (third conjunct), `admissibleClosedGraph` (first and second conjuncts) and `liouvilleMemAdmissible` after cancelling the radial maps with `radial_probability_inverse`. Each cited frozen input states exactly the case used.
- Conditional status: the only `sorry` in the transitive closure is `GrassmannianYangyang.externalLiouville` (`Frozen/Paper/ExternalLiouville.lean`, `external: true`, frozen in `5edd975dd`, unchanged since `7f021187a`), reached through `GE-S2-liouville` (`liouvilleMemAdmissible` uses `externalLiouville` in both the oriented and the orientation-cover branch). The manifest's `conditional_on` lists exactly `GE-X-liouville` for GE-L2.1 and holes reports 0 hits outside frozen stubs. Stub fidelity: its predicate `GrassmannianEquidistribution.External.Liouville B M` states, given an orientation, that for every metric, time and real continuous test, the area-then-arclength Liouville integral is invariant under the time-t geodesic flow. That is the cited PSU §3.6 Liouville theorem specialised to closed oriented surfaces, as in the node's quotation and Conventions. I did not open the PSU PDF. The stub has its own independent statement review.
- Label: accepted as **proved modulo GE-X-liouville**. Never label it complete or audited while that stub remains.

## Package-level and API notes (non-blocking)

- API: the multi-clause theorems are conjunctions accessed positionally (`hcont.2.2.1`, `hgraph.2.1`). This is fragile for consumers but conventional in this campaign; named projection lemmas would read better. Nit.
- Provider names and docstrings match the frozen targets; frozen modules import only geometry frozen modules, strict-library modules and their own provider (manifest import-closure PASS, confirmed by reading the six frozen files).

## Findings summary

| # | Node | Severity | Finding |
| --- | --- | --- | --- |
| 1 | package | non-blocking (disposed) | Manifest config-pins FAIL is the Lake path-dependency checker defect; verified independently above. |
| 2 | GE-S2-generator | observation | The limit clause assumes uniform generator convergence instead of deriving it from $g_j\to g$; GE-S2-low must supply it. |
| 3 | package | nit | Positional conjunct access in frozen APIs. |

No blocking finding.

## Verdicts

| Node | Verdict | Qualification |
| --- | --- | --- |
| GE-S2-cont | PASS | unconditional (project variant) |
| GE-S2-weak | PASS | unconditional |
| GE-S2-graph | PASS | unconditional |
| GE-S2-disint | PASS | unconditional |
| GE-S2-generator | PASS | unconditional |
| GE-L2.1 | PASS | conditional on external stub GE-X-liouville only; not complete, not audited |

## Not checked

- No `lake build`, single-module compile or axiom audit (16 GB rule). Lean state, fingerprints, holes, quality and joint import are taken from the manifest.
- I did not re-elaborate the 495-line GeneratorInvariance provider line by line. I read its lemma structure and the key steps; correctness rests on the manifest's `lean`/`holes` PASS.
- I did not read the strict upstream `GrassmannianEquidistribution` lemma proofs, only that the cited names exist and are used as the nodes describe.
- I did not open the PSU PDF for GE-X-liouville (its own statement review covers it), and I did not review GE-S2-liouville, GE-S2-sheet, GE-L2.2 or GE-D2-cover (not assigned).
- I did not rerun `check_blueprint.py --lean` (reused from the manifest).
