# Acceptance review: GE-S5-diagonal v1 (selection, Lead 1)

- Reviewer: Dispatch `ctx_8b173712bce9`, Task `task_1173c2a27c6d`, Orca session `orca_session_id:6ec43a7c-8812-4152-bc29-577d45e5fdc8` (terminal env handle `structworker_7a4cf531-9ea5-4f0f-8454-8ada2a697ca8`); claude / claude-opus-5-5 / effort medium; role reviewer, stage acceptance. I authored nothing in the selection package and made no proof contribution.
- Date: 2026-12-14
- Candidate: `f99f22ea1794b02e56448299336f3590268e914e` (branch formalize-thm11)
- Scope: acceptance of GE-S5-diagonal only (fourth sole node in the chain of msg_61646581086b).

## Verdict

**GE-S5-diagonal: PASS, conditional on external stubs GE-X-liouville, GE-X-morseTracking, GE-X-symplecticReturn.** The node is proved modulo exactly these three cited results, which are frozen as `by sorry`. It is not complete and must not be audited while any of them remains.

There are no blocking findings. Findings N1 to N4 below are non-blocking notes.

## Hashes reviewed

Computed by `campaign_ops.py receipt-hashes --commit f99f22ea1794b02e56448299336f3590268e914e ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S5-diagonal.md | aac25892c92ef714f41db601138da157724d02e621a4104d6d44e7c0faf92e2c |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiagonalSelection.lean | 0f5f1905aff17cc2e2f058725270a59f17c8a0f19858a761d28556c64199a7d1 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DiagonalSelection.lean | 16408260f023e5dd682f95a8dc067e73010192e9bb134418854ce306e8a8856c |
| campaign/reviews/lead1-diagonal-integration.json | 5533ef725b67aa1747c4616f472d12016f45550cca783f4cd03a6d80af0f1252 |
| campaign/reviews/selection-expansion-v5.md | 353c84a123af2722b06a17c60f3e5e988b81328a666fb024f891877b5798c247 |
| paper/sections/05-selection.tex | e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123 |

The module, node and source hashes are the same as those recorded in the integration manifest's `file-hashes` check, which was taken at 805662002.

## Mechanical evidence reused (not repeated)

I reused `campaign/reviews/lead1-diagonal-integration.json` (schema campaign-integration-manifest/v2, commit 41ea9e6a6, verdict PASS) and ran no Lake builds. It reports:

- `lean`: GE-S5-diagonal is "proved".
- `status`: "formalized, conditional on external stub(s) GE-X-liouville, GE-X-morseTracking, GE-X-symplecticReturn".
- `holes`: no sorry, admit or axiom outside frozen stubs.
- `fingerprints`: recorded n1:00000000318ea4c5 equals the live value.
- `freeze-to-current`: the only changes are "imports its provider" and "body links the provider".
- `provider-chronology`: freeze 11493ea3b, provider added at b2560a86e.
- `importers`: 6 importers keep their fingerprints.
- `quality`, `joint-import` and `config-pins` all PASS.

The candidate's own change is just that manifest.

## Source fidelity (paper/sections/05-selection.tex:179–193, eq:diagonal)

| Paper | Frozen statement | Assessment |
| --- | --- | --- |
| Fixed data w_n c_n → C_g, w_n>0 (eq:approx-current, l.130) | hyps `0 < w n`, `δ n ≠ 1 ∧ closedCurveCurrent g o boundary .1 (δ n) (c n)`, `Tendsto (ofReal (w n) • c n) → Cg` | faithful |
| F_n(h) → ℓ_h(C_g) for every h ∈ 𝒩 (eq:length-limit, l.135–139) | hyp `∀ h, NoConjugatePoints h → ∀ Ch …, Tendsto (w n * currentLength h … (c n)) → currentLength h … Cg` | faithful. The paper derives this before the proposition, so the statement takes it as a hypothesis. |
| g ∈ 𝒪 | `hg : g ∈ interior {k | NoConjugatePoints k}` | faithful |
| strictly increasing n(m) | `StrictMono i` | faithful |
| h_m ∈ 𝒪, h_m → g smoothly | `h m ∈ interior …`, `Tendsto h atTop (𝓝 g)` in `SmoothMetric B M` (C^∞ topology) | faithful |
| ν_m = w_{n(m)} ν_{γ_m}, where ν_γ is the time measure (mass = period) | `ν m = toNNReal (w (i m) * period) • symmetrizedOrbit(reversal) (a m)` | faithful (η_γ is scaled by the period, then by the weight) |
| π_*ν_m ⇀ dA_g | `Tendsto ((ν m).map (baseProjection (h m))) (𝓝 (area g))` in `FiniteMeasure M` | faithful |
| 𝒞_{h_m}(ν_m) = w_{n(m)} c_{n(m)} → C_g | `(endpointCurrent (h m) p hp).2.2 (ν m) (ofReal (w (i m)) • c (i m))` and `Tendsto (ofReal (w (i m)) • c (i m)) → Cg` | faithful, including the scale factor |

The paper writes "first m tests, errors < 1/m". The formalization uses m+1 tests and errors below 1/(m+1), which is an inessential reindexing. It also replaces the seminorm ball with an antitone open neighborhood basis U_m ⊆ 𝒪. Both are recorded as [rewritten] in Open issues and are equivalent for the conclusion "h_m → g".

## Proof and API route (provider at b2560a86e plus later import-only migration)

1. **Dense test family starting with 1** (`exists_dense_smooth_seq`). φ 0 is the constant 1. For n ≥ 1, φ is v_{unpair n}, a smooth approximation within 1/(q+1) of a dense sequence in C(M,ℝ), obtained from `exists_dense_seq` and `Continuous.exists_contMDiff_approx`. The family is uniformly ε-dense against every `M →ᵇ ℝ` by a triangle inequality. Correct and countable.
2. **Neighborhood basis** (`exists_antitone_open_basis_interior`). It uses `smoothMetric_completelyMetrizable` (first countable) and `Filter.exists_antitone_basis`, with U m = interior(V m) ∩ 𝒪. U is antitone and open, contains g, and lies in 𝒪. Any h with h m ∈ U m tends to g. Correct.
3. **Conformal balls** (`continuous_conformal_fin`, `exists_conformal_ball_in_open`). Joint smoothness of (t,x) ↦ Σ t_j φ_j(x) gives continuity of t ↦ conformalFamily via `SmoothMetric.continuous_conformal`. The closed ball of radius r/2 sits inside the open preimage ball, so K_m maps into U_m ⊆ 𝒪. Correct.
4. **Moment bounds at common maximizers** (`diagonalSelection_stage`).
   - Liouville currents on K_m come from `liouvilleMemAdmissible` (invariance of `liouville`) together with `map_smul`, which transfers the invariance to `unnormalizedLiouville`. `endpointCurrentRadon` clause 2 then supplies α in geodesicCurrents, and α is liouvilleCurrent by definition.
   - Choice-independence of F_n uses `classMinimizer` and `crofton`, clause .2.2, applied to two Liouville currents.
   - Maximizers come from `penaltyMaximizers` clause .1, with h1 = ⟨0, hφ0⟩. Orbits come from `classMinimizer` via `Or.inl`.
   - `simultaneousMoments` clause .2 gives, for each j : Fin(m+1), convergence of exactly the integrand w n ∫_0^period φ_j(π(φ^h_u(point))) to ∫ φ_j dA_g. N_m is the sup over Fin(m+1).
   - I checked the frozen statements of `simultaneousMoments`, `penaltyMaximizers`, `orbitalCurrent` and `endpointCurrentRadon` against these uses. The arguments match their hypotheses exactly: same f, R, ball hypothesis, F, hEx and hF.
5. **Diagonal index**. `diagIndex` sets i(0) = N_0 and i(m+1) = max(i(m)+1, N_{m+1}). `strictMono_nat_of_lt_succ` gives strict monotonicity, and `diagIndex_ge` gives i(m) ≥ N_m. The current limit follows from `hVag.comp StrictMono.tendsto_atTop`. Correct.
6. **Endpoint-current identity with scale factors**. `orbitalCurrent` at h_m ∈ 𝒪 gives `toNNReal period • η` ↦ c_{i(m)}. `endpointCurrent_smul` scales ν by `toNNReal w` and α by `ofReal w` (the same ℝ≥0∞ scalar, by rfl). It also scales the witnessing τ, preserving SigmaFinite, the a.e. clauses, the lifted identity and the map identity. `smul_smul` with `Real.toNNReal_mul (w ≥ 0)` then produces the exact frozen ν. Correct.
7. **From dense tests and mass bounds to weak convergence** (`finiteMeasure_tendsto_of_dense_smooth`).
   - The φ 0 = 1 test gives convergence of the masses, so the masses are eventually bounded. The finitely many early terms are bounded by a `Finset.sup'`, giving a uniform bound B₀.
   - An ε/3 argument with D₀ = B₀ + mass L + 1 and `FiniteMeasure.tendsto_iff_forall_integral_tendsto` finishes the proof.
   - `integral_weighted_base_eq` converts the integral against the pushforward into w·∫_0^period via `period_mul_integral_projection` and `base_reverse`. For m ≥ max(j, M₁), test j < m+1 and the error is below 1/(m+1) ≤ 1/(M₁+1) < ε.
   - Correct.

The route matches the expansion that passed in selection-expansion-v5.md and the source argument. Each property attributed to a frozen definition is used through its Lean body or a frozen theorem. These are: `unnormalizedLiouville` = (area g).mass • liouville (definitional unfolding via `change`), `liouvilleCurrent` = endpointCurrent.2.2 of unnormalizedLiouville (used by `hα` directly), and the `endpointCurrent` structure (destructured in `endpointCurrent_smul`). All of these compile, per the integration evidence.

## Freeze and provider chronology

`git log` of the node, frozen and provider files shows:

| Event | Commit | Time |
| --- | --- | --- |
| Statement review verdict | bab606965 | 2026-12-13 22:14 |
| Freeze | 11493ea3b | 22:36 |
| Expansion v4 FAIL | f2a806bd1 | 22:48 |
| Expansion v5 PASS | a504003b9 | 23:41 |
| Provider first committed | b2560a86e | 2026-12-14 00:03 |
| Node sketched | f797054ad | 00:08 |
| Frozen linked to provider | c54de1257 | 07:30 |
| Formalized | f91ac6882 | 07:46 |
| Migration (import-only) | 25297d554, 349e67026 | 12:24, 12:28 |

The provider postdates the freeze. `git diff 11493ea3b f99f22ea1` on the frozen module shows only the provider import and `by sorry` → `Provider.diagonalSelection g hAux o hg`. Both migration diffs of the provider rewrite only the two `GrassmannianEquidistribution.Paper.Definitions.Geometry.{Conformal,Topology}` imports, first to `GrassmannianYangyang.Ported…` and then to `GrassmannianPorted…`. No proof line changed.

## External stub closure

The integration manifest `conditional_on` lists exactly GE-X-liouville, GE-X-morseTracking and GE-X-symplecticReturn, and the brief lists the same three. The provider's transitive imports include `Frozen.Paper.ExternalLiouville`, `ExternalMorseTracking` and `ExternalSymplecticReturn`, and no other `External*` module. Each stub node is `external: true` and statement-frozen, and each has a passing independent statement review in its log:

| Stub | Passing statement review |
| --- | --- |
| GE-X-liouville | ctx_9fbe9b5a20d1, GE-X-liouville-statement.md |
| GE-X-morseTracking | ctx_5a844ccc4a16, geodesics-tracking-statement-v1.md |
| GE-X-symplecticReturn | ctx_3541524a39d7, dynamics-symplectic-return-statement-v3.md, after two FAILs |

`holes` reports no other sorry. I did not re-review the fidelity of the stubs to their cited literature; I relied on those passing reviews.

## Findings

- **N1 (non-blocking, evidence tooling).** I ran `check_blueprint.py --check-names campaign/reviews/selection-expansion-v5.md blueprint/nodes/GE-S5-diagonal.md` in this checkout. It ended with "FAIL check-names: 2 file(s), 88 distinct name(s), 2 found in sources, 0 by Lean probe, 86 unresolved", preceded by "NOTE no build output, so the Lean probe does not import". I resolved the names the node relies on by hand:
  - Present in `formalization_Yangyang/GrassmannianPorted` and `formalization/GrassmannianEquidistribution`: `smoothMetric_completelyMetrizable`, `continuous_conformal`, `base_reverse`, `period_mul_integral_projection`, `chartCInftyTopology_eq_frameTopology`, `isCompletelyMetrizableSpace_frameTopology`.
  - Present in TauCeti: `exists_contMDiff_approx`.
  - Present in Mathlib: `exists_antitone_basis`, `strictMono_nat_of_lt_succ`, `FiniteMeasure.tendsto_iff_forall_integral_tendsto`.
  - Every name the provider uses is confirmed by the compiled "proved" status.

  The unresolved count therefore reflects the missing build output, not missing declarations. I did not hand-check every one of the 86 names. The remaining expansion-v5 names belong mostly to sibling nodes (GE-S5-continue, GE-S5-limit, GE-S5-current).
- **N2 (non-blocking, documentation).** The node prose cites paths under `formalization/GrassmannianEquidistribution/...`. Since the migration, the provider imports the `GrassmannianPorted` copies, which keep the same declaration names. The cited paths still exist and contain the same names, but the next node edit should cite the ported paths.
- **N3 (non-blocking, documentation).** The Lean correspondence calls the provider "conditional on the frozen upstream theorem inputs" but does not name the three external stubs. The accepted label should carry them, and the coordinator's record does.
- **N4 (observation on the statement, not a defect).**
  - The frozen conclusion does not export `Represents (h m) (δ (i m)) (a m)`, nor that h_m are penalty maximizers. It exports instead the endpoint-current identity 𝒞_{h_m}(ν_m) = w c, which is what eq:diagonal states and what the consumers use.
  - The geodesic class link γ_m = γ_{c_{n(m)}}(h_m) in the node's prose statement is therefore slightly stronger than the Lean.
  - The statement review (ctx_9443b6a176cf) passed this. I find it faithful to eq:diagonal.

## Not checked

- I ran no Lake builds or axiom checks. Compilation, holes, fingerprints and quality come from the integration manifest at 41ea9e6a6.
- I did not re-review the fidelity of the external stubs to PSU, Gouëzel–Shchur and Contreras.
- I did not re-review accepted inputs such as GE-S5-moments and GE-S5-penalty beyond their frozen statements as used here.
- I did not review consumers GE-S5-limit and GE-P5.3.
- I did not hand-resolve all 86 names that check-names left unresolved (see N1).
