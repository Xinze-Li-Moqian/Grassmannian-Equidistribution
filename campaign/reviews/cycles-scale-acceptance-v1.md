# Acceptance review: cycles / GE-S3-scale (v1)

- Reviewer: Dispatch `ctx_357fc6108f72` (Orca session `orca_session_id:46a71365-632e-4a32-a941-5abd60a180cb`, Task `task_82fe3df14287`), claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in package cycles (authors recorded: codex/gpt-6.3-astra; contributors antigravity, codex). No proof contribution, scratch proof or compiler proof experiment was made.
- Date: 2026-12-14.
- Candidate commit: `5b99fc6892e836e3c6844cf2c4c678534089e436` (branch `formalize-thm11`).
- Target: `GE-S3-scale` → `GrassmannianYangyang.annularScaling` (fingerprint n1:000000002eff427d), provider `GrassmannianYangyang.Provider.annularScaling`.

## Verdict

**GE-S3-scale: PASS (unconditional).** No conditional external stubs; `proof_inputs: []`; manifest `conditional_on: {}`.

## Receipt hashes

Computed by `campaign_ops.py receipt-hashes --commit 5b99fc6892e836e3c6844cf2c4c678534089e436 campaign/reviews/cycles-scale-integration.json blueprint/nodes/GE-S3-scale.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularScaling.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnnularScaling.lean`:

| Path | sha256 |
| --- | --- |
| `campaign/reviews/cycles-scale-integration.json` | `ec1cba24da719e7611ec03ba6fc3e83f932147ae102c456908bb10e5d351e421` |
| `blueprint/nodes/GE-S3-scale.md` | `072c0465ff6a5b00b72987dee611afc9d0c5aaa758608d937a98a394d772d8a3` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularScaling.lean` | `83097f09e56c27417f7e6c682efe3a89565203908ce3b934e1d5166410edc8fd` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnnularScaling.lean` | `f915315964b49b779f0cd4285f6c31d3c82498f424bb40866b509111efe87c46` |

All four equal the brief's values. `git diff --stat` between the candidate, HEAD `94d803c69` and the working tree is empty for these four paths, so the reviewed bytes are the live bytes (the node file will differ only by my appended Review log line).

## Findings

### F1. Statement faithfulness: PASS

Source: `paper/sections/02-preliminaries.tex:183-197` (cubic Birkhoff normal form `Φ(z)=e^{i(α+b|z|²/2)}z+E(z)`, `b≠0`, `E=O(|z|⁴)`, `DE=O(|z|³)`; `z=√(2s/q)e^{iθ}`; on a fixed compact interval of positive `s`, lift close to `θ+α`, `Φ_q(θ,s)=(θ+α+bs/q,s)+O_{C¹}(q^{-3/2})`), used by `lem:hyperbolic-cycles` (`overleaf/sections/03-conjugate-points.tex:102`).

Lean (`Frozen/Paper/AnnularScaling.lean`):
- Normal form: `hj` says the real jet of `F - (z ↦ exp(i(a + b‖z‖²/2)) z)` vanishes through order 3 at 0, with `F` smooth on an open `D ∋ 0` (`hs`). This is the smooth-germ version of the source's `E=O(|z|⁴), DE=O(|z|³)` (it implies them, as Step 1 shows), matching the node's convention "Use the smooth source germ". `a` plays `α`, `hb : b ≠ 0` is the nonzero twist, `ha` irrationality and `det = 1` (area preservation) are source hypotheses carried for fidelity; they are not needed for this estimate, which only makes the formal statement apply under the source's hypotheses (no weakening of the conclusion).
- Coordinates: `chart q p = √(2·p.2/q)·exp(i·p.1)` is exactly `z=√(2s/q)e^{iθ}` with `p=(θ,s)`.
- Lift: `lift q (Icc l r) G` requires, for every `p` with `s∈[l,r]` and every `θ` (uniform in θ), `chart q p ∈ D`, `chart q (G p) = F (chart q p)` (G is the map in these coordinates), `0 < (G p).2`, `|(G p).1 - θ - a| < π` (the lift fixed by proximity to `θ+α`), and `ContDiffAt ℝ ∞ G p`.
- Estimate: `close` bounds `‖G p - H p‖ + ‖fderiv ℝ G p - fderiv ℝ H p‖ ≤ C/(q√q)` with `H p = (θ + a + b s/q, s)`: value plus full real derivative in `(θ,s)`, i.e. the C¹ norm, at order `q^{-3/2}`, with one constant `C` for all large `q` (`∀ᶠ q in atTop`). Quantifying over all `0<l≤r` gives "each fixed compact interval of positive s".
- Model check: `exp(i(a+b|z|²/2))` at `|z|²=2s/q` is `exp(i(a+bs/q))`, consistent with `H`.

**Division-by-zero and `Real.sqrt` intended meaning (checker WARN).** Confirmed harmless. Divisions are by the cast `(q:ℝ)` and by `q*√q`; the statement is `∀ᶠ q in atTop`, so only `q ≥ 1` matters (where `(q:ℝ)>0`, `√q>0`). `Real.sqrt` is applied to `2·p.2/q` with `p.2∈[l,r]⊂(0,∞)` and to `2·(G p).2/q`, where `lift` itself demands `0 < (G p).2`; so every square root in the asserted identities has a positive argument and no truncation `√x = 0` for `x<0` or `x/0 = 0` is exploited. The provider also only evaluates these on `Ioo (l/2) (2r)`.

### F2. Manifest and integration: PASS

`campaign/reviews/cycles-scale-integration.json` (schema `campaign-integration-manifest/v2`, at commit `a38051123180b4a3c1c8da253ab51a736555ccbd`, verdict `PASS`, `failed: []`, `conditional_on: {}`): 14 rows PASS (`status`, `node-gates`, `lean`, `fingerprints`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`), 3 SKIP (`integration-baseline`, `consumer-uses`, `importers`). Manifest commit `a38051123` precedes the candidate `5b99fc68`, which only adds the manifest; the Lean and node files did not change after it.

### F3. Native proof and route: PASS

`Provider/Paper/AnnularScaling.lean` (907 lines). Imports: `GrassmannianYangyang.Frozen.Paper.GenericJets`, `GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers` (same as the frozen file; a Mathlib-only linear algebra module, no `Section*`), and three Mathlib modules. No `Section*` import, no use of any `GrassmannianEquidistribution.` declaration in the body, no sorry, admit, custom axiom or native_decide. The route follows the node's Steps 1–4:
- Step 1 (`remainder_bounds_of_flat_jet`, `iteratedFDeriv_bound_step`): bound `‖D⁴R‖ ≤ M` on a closed ball by compactness, then three mean-value steps from the vanishing jet give `‖DR(z)‖ ≤ M‖z‖³`, and one more `‖R(z)‖ ≤ M‖z‖⁴` (constants weaker than the node's `1/6`, `1/24`, irrelevant for O-bounds).
- Step 2 (`annulusW_smooth_and_bounds`, `invModelZ_smooth_and_bounds`, `rescaledRem_fderiv_bound`, `relErr_smooth_and_bounds`): on the enlarged open strip `Ioo (l/2) (2r)`, `w=√(2s)e^{iθ}` and `1/Z` have uniform value/derivative bounds; `E=√q R(w/√q)` satisfies `‖E‖,‖DE‖ = O(q^{-3/2})` via the chain rule with the `√q` factors cancelling; `d = E·Z⁻¹` inherits the bound.
- Step 3 (`imLog_one_add_bounds`, `polar_chart_recovery`, `chart_lift_eq`): for `‖d‖≤1/2`, `1+d` lies in the slit plane, so `Im log(1+d)` is smooth; `G p = (θ+a+bs/q+Im log(1+d), s‖1+d‖²)` and the polar identity `‖1+d‖·exp(i·Im log(1+d)) = 1+d` gives `chart q (G p) = F(chart q p)`. The node's "extend arbitrarily outside the strip" is realized by a single global formula, smooth at each point of `[l,r]` since `[l,r]` is interior to the strip.
- Step 4 (`lifted_error_c1_bound`, `annular_thresholds`): Lipschitz-type bounds for `Im log(1+u)` and `‖1+u‖²−1` on `‖u‖≤1/2`, product rule for the `s·(…)` term, yielding `C/(q√q)`; thresholds on `q` give `‖d‖≤1/2`, chart inside the ball, and `|b|r/q + 2‖d‖ < π` for the lift.
I read the Lean statements and proof structure of these lemmas; I did not re-derive each tactic step (the kernel did).

### F4. Chronology: PASS

`git log` of the node: freeze `7aacb28db` (2026-12-13 21:53:50 -0500), expansion review published `c5929d4ec` (2026-12-14 02:33:40), proof `9d3867aeb` (2026-12-14 04:12:13), link `a38051123` (04:13:36). The provider file's only commit is `9d3867aeb`, after the freeze and after the expansion review. The frozen file's only change since `0fd3d2b58` is `a38051123`: it adds `import GrassmannianYangyang.Provider.Paper.AnnularScaling` and replaces `by sorry` with `Provider.annularScaling F a b D hd hz hb ha hj hs`; the statement text is unchanged.

### F5. Checker and axioms: PASS

- `cd formalization_Yangyang && python3 …/modules/blueprint/check_blueprint.py --root ../blueprint --lean GE-S3-scale --no-build` (exit 0; log `formalization_Yangyang/.lake/logs/accept-scale-checker.log`): `OK   GE-S3-scale: proved`, with no `conditional on` clause; one `WARN … divByZero, Real.sqrt` addressed in F1. (Two unrelated WARN lines about constitutional launch configurations of other launches.)
- `lake env lean` on a scratch file importing `GrassmannianYangyang.Frozen.Paper.AnnularScaling` (exit 0; log `formalization_Yangyang/.lake/logs/accept-scale-axioms.log`):
  `'GrassmannianYangyang.annularScaling' depends on axioms: [propext, Classical.choice, Quot.sound]` and the same for `GrassmannianYangyang.Provider.annularScaling`.

### F6. API and quality: PASS, with notes (no action required)

- `ha` and the `det = 1` part of `hs` are unused (suppressed by `have _ := hb; have _ := ha`). Acceptable: they are source hypotheses of the consumer lemma and do not weaken the conclusion.
- Node Step 1 constants (`M‖z‖³/6`, `M‖z‖⁴/24`) differ from the Lean constants (`M‖z‖³`, `M‖z‖⁴`); immaterial.
- Input GE-D2-jet is cited only as a convention reference; the frozen statement inlines the jet hypothesis rather than using a `GenericJets` definition, so no property of a frozen definition is attributed without proof.

## Not checked

- No full `lake build` and no global audit (machine limits); I relied on the manifest's `lean`/`holes`/`import-closure` rows and on a single-module elaboration for the axiom check.
- Did not re-check the consumer `GE-S3-iterate` use (manifest `consumer-uses` SKIP; that node is statement-frozen).
- Did not verify the Contreras citation `[(3)–(4)]` itself; only the paper's restatement.
