# cycles: GE-S3-resonance acceptance review v1

- Reviewer: Dispatch `ctx_cd58123dfa05` (Task `task_ea4974839965`, Orca session `orca_session_id:f6db8cd0-451c-46f0-ad0f-5b3402e63a3f`), assigned by Lead 5 (`task_fabe2c10b51b` / `ctx_45ed61a6f73b`).
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in package cycles. I made no proof contribution and wrote no Lean beyond a scratch `#print axioms` probe under `.lake/logs/`.
- Date: 2026-12-14. Scope: acceptance, unconditional.
- Candidate: `fbc191147da2b528498be661d6e38b5ea136aba9` (Lead 5: add GE-S3-resonance scoped integration manifest (14/14 PASS)) on `formalize-thm11`. HEAD has since moved to `8cd06b5ef`. `git diff fbc191147 --` over the four target files is empty, so the working tree equals the candidate for them.

## Verdict

**GE-S3-resonance: PASS** (unconditional; `conditional_on` is empty in the integration manifest and in `check_blueprint.py --json`, and the only proof input, GE-S3-iterate, is `accepted` with empty `conditional_on`).

## Candidate receipt (verbatim)

```
commit fbc191147da2b528498be661d6e38b5ea136aba9
sha256 95d075eb799242f6dba3133ca9c25c284cda6830eba2cde714f49a669ca7fa2d  campaign/reviews/cycles-resonance-integration.json
sha256 9d4bad5d9dcef1c76c9e72476f8eb6ae38d391ca12011596b40fce6f7a130fa0  blueprint/nodes/GE-S3-resonance.md
sha256 007357b56bfe4ab92ef6ef4d5eb3e755d3580b2c0f324e5354ba53190a709c05  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResonanceGraph.lean
sha256 f92e9a4b6b6decf3b9f0777c8184805e74cb7e2ba56f3fca9d883eedfde56078  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResonanceGraph.lean
(computed by: campaign_ops.py receipt-hashes --commit fbc191147da2b528498be661d6e38b5ea136aba9 campaign/reviews/cycles-resonance-integration.json blueprint/nodes/GE-S3-resonance.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResonanceGraph.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResonanceGraph.lean)
```

I recomputed all four hashes myself, and each equals the brief's value. The module and node hashes also equal those in the manifest's `file-hashes` check, which was taken at `914ca469f`.

## Commands executed

1. `campaign_ops.py receipt-hashes --commit <candidate> <4 paths>` (repository root): the block above, 4/4 equal to the brief.
2. `check_blueprint.py --root ../blueprint --lean GE-S3-resonance --no-build` (cwd formalization_Yangyang): `OK   GE-S3-resonance: proved`. It gave one node WARN, "reviewer confirms intended Lean meaning of divByZero, Real.sqrt", which I address below. The other WARNs concern constitutional launch accounting and are unrelated to this node. With `--json`, the entry `GE-S3-resonance.conditional_on` is `[]`.
3. `check_blueprint.py --root ../blueprint --review GE-S3-resonance`: the only flagged operations are `divByZero: x / 0 = 0` and `Real.sqrt: √x = 0 for x < 0`.
4. `lake build GrassmannianYangyang.Frozen.Paper.ResonanceGraph`: `Build completed successfully (10398 jobs)`, with the oleans already up to date. This was the only Lean process I ran at that time.
5. Axiom probe `formalization_Yangyang/.lake/logs/acceptance-resonance/AxiomProbe.lean`, run with `lake env lean` (output saved alongside as AxiomProbe.out):
   - `'GrassmannianYangyang.resonanceGraph' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - `'GrassmannianYangyang.Provider.resonanceGraph' depends on axioms: [propext, Classical.choice, Quot.sound]`

   The probe found no `sorryAx` and no custom axiom.
6. `git log --diff-filter=A` on the provider gives a first commit of `416af16dfd` (2026-12-14 05:30, "Lead 5: prove GE-S3-resonance natively"). The freeze commit is `5467a7e67f` (2026-12-13 21:56), and `git merge-base --is-ancestor 5467a7e 416af16` succeeds, so the provider was first committed after the freeze. The frozen module changed after the freeze only in `fd0f4568c8`, which links the provider; the manifest's `freeze-to-current` check records this as "imports its provider, body links the provider".

## Integration manifest (`campaign/reviews/cycles-resonance-integration.json`)

- Schema `campaign-integration-manifest/v2`, package `cycles`, nodes `[GE-S3-resonance]`, verdict `PASS`, `failed: []`, `conditional_on: {}`.
- The manifest has 17 checks. Three are SKIP for benign reasons: `integration-baseline` (no separately pinned library), `consumer-uses` (no consumer among the checked nodes) and `importers` (no other frozen node imports the modules). The remaining 14 all PASS: `status`, `node-gates`, `lean`, `fingerprints` (recorded = live = `n1:00000000e60fc31a`), `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes` and `config-pins`.

## Frozen statement against the source

The source passage is `paper/sections/02-preliminaries.tex:215-220`: "Choose $p\in\mathbb Z$ with $2\pi\le\operatorname{sgn}(b)(2\pi p-q\alpha)\le4\pi$. Then $\Theta-\theta-2\pi p$ has opposite signs at the endpoints of $J$, and $\Theta_s=b+o(1)$. Its zero set in the strip is a smooth $2\pi$-periodic graph $s=h(\theta)$". It is used for `lem:hyperbolic-cycles` (`overleaf/sections/03-conjugate-points.tex:102`).

- **Hypotheses.** The hypotheses (`F`, `a`, `b`, `D`, `hd`, `hz`, `hb`, `ha`, `hj`, `hs`) are identical to those of the frozen `GrassmannianYangyang.annularIteration` (GE-S3-iterate). They encode an irrational elliptic fixed point at 0 with 3-jet `e^{i(a+b|z|²/2)}z`, twist `b ≠ 0`, smoothness and area preservation on `D`.
- **Chart and lift.** `chart q p = √(2 p.2/q) e^{i p.1}` is the area coordinate `z = √(2s/q)e^{iθ}`. The lift `lift q large G` is the same predicate GE-S3-iterate uses: chart conjugacy, positive radius, an angular increment within π of `a`, and smoothness on `ℝ × large`.
- **Model and closing equation.** Since `|z|²/2 = s/q`, one step advances θ by `a + bs/q`, so `q` steps give the paper's `Θ = θ + qα + bs`. `ann = [π/|b|, 5π/|b|]` is the paper's `J`.
- **Choice of the integer.** The conclusion `∀ᶠ q, ∃ m : ℤ, (b/|b|)(2πm − qa) ∈ [2π, 4π]` is the paper's choice of `p`. Here `m` is chosen before `G` is quantified, which is a (harmless) strengthening.
- **Graph clauses.** For every lift `G` there is an `h` with the following properties. `h` is `C^∞` and 2π-periodic, and `h t ∈ ann`. On `ℝ × ann`, `(G^[q](t,s)).1 = t + 2πm ↔ s = h t`; this says the entire zero set of `Θ − θ − 2πm` in the strip is the graph. Finally `0 < b · ∂ₛΘ`, which is the sign of `Θ_s`. This matches the source and the node statement.
- **Checker warnings (harmless).**
  - divByZero (x / 0 = 0). `b/|b|`, `π/|b|`, `5π/|b|`, `π/(2|b|)` and `6π/|b|` divide by `|b| > 0` because `hb : b ≠ 0`. `2·p.2/q` sits under `∀ᶠ q in atTop`, so `q ≥ 1` eventually, and the provider in fact uses `q ≥ Q₀ ≥ 1`.
  - `Real.sqrt`. `√(2 p.2/q)` is evaluated only for `p.2 ∈ large = [π/(2|b|), 6π/|b|]`, where `p.2 > 0`, and for `(G p).2`, which `lift` requires to be `> 0`. So the truncation `√x = 0 for x < 0` is never reached on the relevant inputs.
- **Vacuity.** The universally quantified `lift` is not vacuous for large `q`. The chart image of the strip `large` shrinks into the open set `D ∋ 0`, and the polar lift of `F` near the rotation by `a` satisfies the increment bound. In any case this clause concerns downstream use, not soundness.

## Provider, line by line (`Provider/Paper/ResonanceGraph.lean`, 517 lines)

The provider is a genuine native proof. Its imports are the frozen `GenericJets`, `Multipliers`, the frozen `AnnularIteration` and three Mathlib modules (`InverseFunctionTheorem.ContDiff`, `MeanValue`, `Complex.Circle`). It has no `Section*` imports and does not import the `formalization/GrassmannianEquidistribution/Paper/Section03` library. The node's "adapt" references (`periodic_zero_graph`, `fixed_point_in_band`, `profile_has_twist`) are reproved in place rather than wrapped. It contains no `sorry`, `admit` or `axiom`; the manifest's `holes` check agrees, and so does the axiom probe.

- **Step 1** (`exists_signed_resonance_int`, l.34–60). It sets `σ = b/|b|`, `x = qa/(2π)` and `n = ⌈σx⌉ + 1`, and takes `m = n` when `b > 0` and `m = −n` otherwise. Then `1 ≤ n − σx ≤ 2`, so `σ(2πm − qa) = 2π(n − σx) ∈ [2π, 4π]`. This matches Step 1 of the blueprint. The integer is chosen in `resonanceGraph` (l.504) before `G` is introduced (l.505).
- **Threshold** (l.484–503). It obtains `C > 0` from `annularIteration` and sets `δ = min(π/2, |b|/2)` and `Q₀ = max 1 (⌈(C/δ)²⌉ + 1)`. These give `q > 0` and `C/√q < δ`, which is exactly the blueprint's restriction `C/√q < min(π/2, |b|/2)`.
- **Step 2, smoothness** (`iterate_contDiffAt_of_stay`, l.64–77). By induction on prefixes, it composes the `ContDiffAt` germs of `G` at prefix points. These lie in `large` by the `stay` clause of GE-S3-iterate (l.506–508).
- **Step 2, covariance** (`lift_shift_2pi`, l.81–150). The points `p` and `Tp` have the same chart image. So their `G`-images have equal chart images, and taking norms gives equal radii (l.105–116). The angular difference is `2πk` (l.120–128). The two strict `|·−a| < π` bounds give `|2π(k−1)| < 2π`, so `k = 1` (l.129–147). Iteration is handled by `iterate_shift_2pi` (l.154–167) and applied at l.509–513. This matches the blueprint argument exactly.
- **Step 3, value and derivative bounds** (`partial_theta_approx`, l.187–221, and `signed_phase_estimates`, l.320–383). The first lemma applies the derivative error to `(0,1)` and takes the first component, giving `|∂ₛΘ − b| ≤ r`. The second uses `f = σ(Θ − t − 2πm)` and gives `|f − (|b|s − d)| ≤ r`, `∂ₛf > |b|/2` and `b∂ₛΘ = |b|∂ₛf > 0` on all of `ann`, endpoints included.
- **Step 3, root** (`build_closing_graph`, l.389–460). At the endpoints, `f ≤ π − 2π + r < 0` and `f ≥ 5π − 4π − r > 0`, using `r < π/2` (l.422–431). `intermediate_value_Ioo` then gives an interior root (l.434). `strictMonoOn_of_deriv_pos` makes it unique on `ann` (l.413–442). Since `σ ≠ 0`, this turns into the unsigned closing equation (l.457–459).
- **Step 4** (`lowerTriangular_equiv`, l.225–268, and `contDiffAt_implicit_root`, l.273–316). The map `(x,y) ↦ (x, f(x,y))` has an explicitly invertible lower-triangular derivative. `ContDiffAt.to_localInverse` gives a smooth local inverse `Ψ`, and continuity keeps `(Ψ(x,0)).2` in the open interior. Uniqueness then identifies `h` with that smooth function near `t`. This proves smoothness without assuming continuity of `h`, as the blueprint says. Periodicity follows from `f(t+2π, h t) = f(t, h t) = 0` and uniqueness (l.450–455).
- **Final assembly** (l.514–515). It feeds `r = C/√q` and the two bounds `r < π/2` and `r < |b|/2` into `build_closing_graph`.

The proof follows Steps 1–4 of `blueprint/nodes/GE-S3-resonance.md` faithfully, with no deviation that affects the statement.

## Findings

None blocking. One non-blocking note: the frozen and provider modules are not reached from the root `GrassmannianYangyang.lean`, as the manifest's `import-closure` note says. The full build and the axiom check cover them anyway, and my direct `lake build` of the frozen module succeeded.
