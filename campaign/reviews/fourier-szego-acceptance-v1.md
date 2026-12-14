# fourier · GE-S2-Szego v1 · acceptance review

**Verdict: PASS, conditional on exactly GE-X-blpExpansion, GE-X-blpSmoothProjection and GE-X-liouville.** It is not complete.

## Identity and scope

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance. Dispatch `ctx_7988ccda79f2`, Task `task_bf09767ed6b9`, Orca session `15bded88-03c2-4073-b9dd-d1b3df8a0a2c`. The assigning lead is Lead 1 (Run `run:run_9f77944b8d22`; source Task task_746f5efa196d, Dispatch ctx_ba9c3ab674ba).
- Independence: I authored nothing in fourier. I made no proof contribution and ran no compiler experiments or Lake builds.
- Reviewed commit: main HEAD `5426ea3872d3783f399542c26f83a748d16a1e60`. It contains candidate `53d99d670a2b…`, link commit `743e50c39f` and provider commit `7ccf1c0a38`. The working tree has no changes to the three reviewed files.

## Hashes

Computed by `campaign_ops.py receipt-hashes --commit 5426ea3872d3783f399542c26f83a748d16a1e60 ...`:

| Path | SHA-256 |
| --- | --- |
| blueprint/nodes/GE-S2-Szego.md | f85e601e8e612bbf4836966f50de408ee72bdc4ab44ab1d9d785a190bb630d41 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Szego.lean | 6d26953d1ea86d9f247b8d75876995c69ba12483139891f546caac7a9d283b76 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Szego.lean | 8084c028d5951dcf63c6b471d3651d2ec489fea7ff4a0e58efa78ff9dfe3918b |
| campaign/reviews/fourier-szego-integration.json | df1c428cdcfd32f0dd51ab18024ffc05e1745407b00a4daf169ed5d5b3bc7fff |
| campaign/reviews/fourier-szego-link-v1.md | 99783214f981be72e35494b526e8abfdf011665279df8118771c5c3eaa781020 |
| paper/sections/02-preliminaries.tex | d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99 |
| overleaf/sections/02-preliminaries.tex | b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376 |

- The node hash equals the brief's `f85e601e8e612bbf…`.
- The integration manifest and link packet hashes equal the brief's values.
- The provider hash equals the one in the link packet at `7ccf1c0a38`.

## Mechanical evidence reused (not repeated)

- The integration manifest (`campaign-integration-manifest/v2`, commit `6ad916e6bd8f…`) has verdict PASS. The following checks pass: status, node-gates, lean (`proved`), fingerprints, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes and config-pins. integration-baseline, consumer-uses and importers are SKIP, with their reasons recorded. `conditional_on` lists exactly the three stubs.
- `formalization_Yangyang/.lake/logs/lead1-szego-linked-axioms.log`: `szego`, `Provider.szego`, the three stubs and `transportModes` each depend on `[propext, sorryAx, Classical.choice, Quot.sound]`. Attributing the sorry to exactly the three stubs is the checker's conditional report. I checked one more point myself: `rg '\bsorry\b|^axiom '` over `formalization/GrassmannianEquidistribution` (the library the provider imports) finds nothing.
- I reran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/fourier-szego-link-v1.md ../campaign/reviews/fourier-szego-integration.json` from `formalization_Yangyang`. It printed: `OK check-names: 2 file(s), 1 distinct name(s), 1 found in sources, 0 by Lean probe, 0 unresolved`. This matches the quoted line. Run from the repository root, it reports a spurious FAIL because it looks for the modules in the wrong project directory.
- I ran `check_blueprint.py --review GE-S2-Szego` (exit 0, statement checked). Its only flag is `divByZero`. The statement divides only by the literal `2` in `(F f + conj (F (conj ∘ f))) / 2`, so `x / 0 = 0` never applies. Intended.

## Chronology

`git log` on the node, frozen and provider files gives this order:

1. Statement review PASS: `4237baee19`, 2026-12-13 20:26.
2. Freeze: `19e932e88a`, 20:31.
3. Expansion: `c24d5bc911`, 12-14 01:15.
4. Provider first committed: `7ccf1c0a38`, 02:22.
5. Link: `743e50c39f`, 02:25.

The provider was committed after the freeze. The frozen statement's diff between the freeze and the link only adds `import GrassmannianYangyang.Provider.Paper.Szego` and changes the body from `by sorry` to `Provider.szego g o u`. The type is unchanged.

## Findings

### F1. Source fidelity of the frozen statement: PASS

Sources: overleaf/sections/02-preliminaries.tex:167–176 (lemma) and 205–220 (proof), and paper/sections/02-preliminaries.tex:118–134.

- **Hypotheses.** `u` real (`IsRealDistribution`), `Xu=0` (`WeakFirstIntegral`), `u₀=1` and `u₁=0`. In the Lean statement, `u₀=1` is `HasMode o u 0 (pairing (liouville g))`. Scalar distributions are relative to Liouville probability, so the constant 1 is the Liouville pairing. `u₁=0` is `HasMode o u 1 0`.
- **Definition of F.** `F=1+2∑_{k≥1}u_k` is the `Series` clause: the partial sums `m_g f + 2∑_{k<n} mode(k+1) f` converge to `F f` for every test, and `F` is a distribution. Here `mode = (verticalModes g o u).2.1`, the accepted GE-D2-mode with `mode k f = u (dualMode o k f)`.
- **Conclusions.** `Re F = u` is `(F f + conj F(conj f))/2 = u f`, the real part under the standard conjugation of distributions. `XF=0`, `F₀=1` and `F₁=0` are stated with the same predicates as the hypotheses.
- **Omitted clause.** The source's "in particular, μ∈𝒫_g satisfies the hypotheses" is not part of this node. The independent statement review (ctx_5dd555bf6c72) already accepted that scope, and it is not a defect here.

### F2. Rotated angular charts and all-orders differentiation under the integral: PASS

- `iteratedFDeriv_intervalIntegral` proves, by induction on the order, that iterated derivatives commute with the interval integral. Its inputs are joint continuity of every jet on `U×[a,b]` and pointwise smoothness, and it uses `hasFDerivAt_integral_of_continuousOn_fderiv`.
- `rotate_chart_jet` identifies the jet of `f∘rotate_t∘chart⁻¹` at `x` with the jet of `f` in the shifted chart `c.shift s` at `x+t·e_θ`. Rotation is translation in the angular coordinate, via `turn_in_branch`.
- `rotated_jet_continuousAt` supplies the joint continuity.
- `projection_chart_jet` writes the chart jets of `dualMode k f` as `(2π)⁻¹∫₀^{2π} e^{ikt}·(rotated jet) dt`.

This is the source's "differentiate in a compact chart, then use finitely many target charts".

### F3. Uniform estimate for arbitrary sequences of projected modes: PASS

- `rotated_jet_uniform` covers the compact set `K×[0,2π]` by finitely many translated branches using `IsCompact.induction_on`. On each branch it uses the test-null convergence of `ψ n` in that shifted chart, so the bound is uniform on the cylinder.
- `projection_testNull` uses `|e^{ikt}|=1` to show that `n ↦ dualMode (k n) (ψ n)` is test-null for every sequence of modes `k : ℕ → ℤ`. It covers both the sup-norm and the chart-jet components of `TestNull`.
- `positive_continuous` gives the eventual bound `‖u(dualMode k Ψₙ)‖ ≤ 1` for all `k` by the diagonal argument. If no such bound held, choose a bad `k(n)` by `Classical.choose`. That contradicts `u(dualMode k(n) Ψₙ) → 0`. This is the source's "otherwise take a diverging subsequence" argument, done without passing to a subsequence.

### F4. Two periodic integrations by parts and the summable inverse-square bound: PASS

- `projection_vertical` applies `AddCircle.fourierCoeffOn_of_hasDerivAt` to the periodic function `t ↦ f(R_t z)`. Its derivative is `Vf(R_t z)`, from `hasDerivAt_rotate`, and periodicity removes the endpoint terms. The result is `dualMode k f = (−ik)⁻¹ dualMode k (Vf)` for `k≠0`, which agrees with `dualMode k f(z)=∫e^{ikθ}f(R_θz)`.
- Applied twice, with `Ψₙ=V²ψₙ` test-null by `vertical_testNull`, linearity of `u` gives `‖u(dualMode (k+1) ψₙ)‖ ≤ (k+1)⁻²` eventually.
- `Real.summable_nat_pow_inv` makes the majorant summable, and `tendsto_tsum_of_dominated_convergence` gives `∑'_k u(dualMode(k+1)ψₙ) → 0`, since each term tends to 0 by `projection_testNull` with a constant mode.
- `positive_distribution` then gives additivity and homogeneity termwise. It uses summability from `positive_summable` and continuity from the step above.

**Wording note (non-blocking).** The node's Proof, Step 1, says "integrating by parts three times … k²P₋ₖf→0". The Lean proof and the node's Lean correspondence use two integrations plus dominated convergence. Both routes are valid. Only the informal sketch differs from the formal route.

### F5. Conjugation and Fourier reconstruction: PASS

- `hfull` derives `HasSum (k ↦ u(dualMode k f)) (u f)` from GE-X-blpExpansion, using its conjugate-linear convention. It applies the stub to `conj ∘ f` and uses `dualMode_conj` (`dualMode (−k)(conj f) = conj(dualMode k f)`) to remove the conjugations. This instance is exactly what the stub states.
- `positive_reconstruct` splits the ℤ-sum into positive, zero and negative parts with `tsum_of_add_one_of_neg_add_one`. Reality of `u` and `dualMode_conj` turn the negative tail into `conj(positive(conj f))`. With `u₀=m_g` and `m_g` real (`pairing_real`), the result is `(F f + conj F(conj f))/2 = u f`.
- `positive_mode` uses `dualMode_dualMode`, which is orthogonality and idempotence of the angular projections. It gives `F(dualMode k f) = m_g f` if `k=0`, `2u(dualMode k f)` if `k>0` and `0` if `k<0`. Hence `F₀=m_g`, and `F₁=2u₁=0`.
- Projections of tests are tests only by GE-X-blpSmoothProjection (`.2 (−k) |>.1`). That is the only part of that stub the provider uses.

### F6. Normalization against the constant Liouville distribution: PASS

- `liouville_mode_zero` writes `dualMode 0 f` as the fibre average `A∘base`. It does so via `dualMode_zero` and `map_turn_haar`, so the rotation pushes Haar measure forward to the angular law.
- It then integrates using `g.liouville_base` (the Liouville probability pushes forward to the area probability) and `Measure.integral_bind`, which disintegrates the Liouville measure into its fibre laws. The result is `m_g(dualMode 0 f) = m_g f`.
- `liouville_modes` extends this to `m_g(dualMode k f)=0` for `k≠0`, using `dualMode_dualMode`.

This matches "m_g is rotation invariant by its Haar-fibre definition" and the reading `u₀ = 1` relative to Liouville probability.

### F7. Low-degree cases of the transport recurrence: PASS

- `hmX`: `m_g(Xf)=0` follows from the flow invariance of the Liouville probability. That invariance comes from GE-X-liouville through `liouville_admissible_oriented`, and `integral_flowDerivative_zero` differentiates under the integral.
- The frozen GE-S2-Fourier recurrence for `m_g` at `k=±1`, with `m_g`'s single mode in degree 0, gives `m_g(η₊f)=0` and `m_g(η₋f)=0` separately.

For F the recurrence is `F(P^{k−1}η₊f)+F(P^{k+1}η₋f)`, where `P^j` stands for `dualMode j`. I checked each case:

| k | Terms | Why the sum is 0 |
| --- | --- | --- |
| k ≤ −2 | both indices < 0 | both terms are 0 |
| k = −1 | indices −2 and 0 | `0 + m_g(η₋f) = 0` by Step 3 |
| k = 0 | indices −1 and 1 | `0 + 2u(P¹η₋f) = 0` by `u₁=0` |
| k = 1 | indices 0 and 2 | `m_g(η₊f) + 2u(P²η₋f)`. The first term is 0 by Step 3. For the second, u's own recurrence at k=1 reads `u(P⁰η₊f)+u(P²η₋f)=0`, and `u(P⁰η₊f)=m_g(η₊f)=0` (by `u₀=m_g`), so `u(P²η₋f)=0` |
| k ≥ 2 | indices ≥ 1 | twice u's recurrence |

The converse of GE-S2-Fourier then gives `WeakFirstIntegral o F`.

This is the source's `(Xu)₁=η₋μ₂=−η₊μ₀=−η₊1=0` and `(Xu)₀=0`, together with "all negative modes vanish" (paper:124–130). It replaces the overleaf's "uniqueness of the Fourier decomposition" argument with an equivalent mode-by-mode check. Each frozen input cited (GE-S2-Fourier parts 3 ⇒ and ⇐, GE-D2-mode's `.2.1`) is used exactly in the case its statement gives.

### F8. Conditional axiom closure: PASS

The provider imports exactly `externalModeExpansion`, `externalSmoothProjection` and `externalLiouville` among the stubs, and also uses `transportModes`, whose own closure is in the first two.

- `check_blueprint.py --review` and the manifest report `conditional on external stub(s) GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville`.
- The manifest's holes check found no other sorry, and I found none in the imported library.
- Each stub is `external: true` and statement-frozen after an independent statement PASS:
  - GE-X-blpExpansion and GE-X-blpSmoothProjection: ctx_29d951274ecd, literature-seven-statement-v2.md.
  - GE-X-liouville: ctx_9fbe9b5a20d1, GE-X-liouville-statement.md.
- For each stub, the instance the provider uses is literally the stub's content.
- I did not re-audit the stubs' fidelity to BLP or PSU beyond those reviews.

### F9. API and clarity: PASS

The helpers are `private` and named for what they do, and the module docstring states the route. The node's Lean correspondence describes the formal route accurately. The only wording issue is the one in F4.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-S2-Szego | **PASS**, conditional on exactly GE-X-blpExpansion, GE-X-blpSmoothProjection and GE-X-liouville; not complete |

## Not checked

- No Lake build or compile. I relied on the saved provider, quality and integration logs and the linked-axiom log. I did not run the full `--deep` audit.
- I did not independently verify the external stubs against BLP (arXiv 2301.07391v3) or PSU §3.6. Their statement reviews cover that.
- I did not re-verify the internals of the library lemmas `dualMode_dualMode`, `dualMode_conj`, `integral_flowDerivative_zero`, `liouville_admissible_oriented` and `SmoothTest.vertical`, beyond their statements and the absence of sorry.
- `ORCA_TERMINAL_HANDLE` was not available, so the review identity is the Dispatch id.
