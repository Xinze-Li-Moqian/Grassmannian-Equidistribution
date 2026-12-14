# Acceptance review: cycles / GE-S3-iterate (v1)

## Identity and provenance

- Reviewer: Dispatch `ctx_563dd2656077`, Task `task_1a013bd6ccd6`, Orca session `orca_session_id:fe0f741b-0f6c-4bc5-ad48-c2bdc695fcf4`.
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in package cycles. The recorded authors are codex/gpt-6.3-astra (ctx_f2436e50323e, ctx_e7ae844b6193, ctx_8faa6c2760cb) and the Lead 5 proof by antigravity. I made no proof contribution and ran no proof experiments. My only compiler run was the `#print axioms` check below.
- Date: 2026-12-14.

## Reviewed candidate and hashes

Candidate commit: `7dbd80c8a2f91bc6a2d51c595f707be40f517183` on `formalize-thm11`. It adds only `campaign/reviews/cycles-iterate-integration.json` on top of `8920b2988ea826d7b0cfffda02927c1495076325`, which is the commit recorded in the manifest. Output of `campaign_ops.py receipt-hashes --commit 7dbd80c8a2f91bc6a2d51c595f707be40f517183 ...`:

```
sha256 bc276b38e6c6f7c913b831ee64ce30c97dd0aca9aae412034916a5fcb81022ae  campaign/reviews/cycles-iterate-integration.json
sha256 16f318ea6ad250a496697236ec2da00b2d4869d85290727e1b86ba791bfe00af  blueprint/nodes/GE-S3-iterate.md
sha256 b383474cdbbbcd142500c8e669c76c1ca0e15f6580e004adf968ae96481e84a9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularIteration.lean
sha256 3efd7fe144449a159f1501d05a62ec87c21b39ca5072f4d94410ef12893a51cd  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnnularIteration.lean
```

All four hashes match the brief. `git status` shows no working-tree changes to these four files, so the files I read and compiled are the candidate blobs.

## Verdicts

| Node | Lean target | Verdict |
| --- | --- | --- |
| GE-S3-iterate | `GrassmannianYangyang.annularIteration` (provider `GrassmannianYangyang.Provider.annularIteration`) | **PASS**, unconditional (`conditional_on` is empty) |

## 1. Statement faithfulness

Sources: `paper/sections/02-preliminaries.tex:185-213` and `overleaf/sections/03-conjugate-points.tex:102` (`lem:hyperbolic-cycles`, whose proof will use this estimate).

| Source | Frozen Lean (`Frozen/Paper/AnnularIteration.lean`) | Assessment |
| --- | --- | --- |
| Φ(z)=e^{i(α+b\|z\|²/2)}z+E(z), b≠0, E=O(\|z\|⁴) | `hj`: the derivatives of order ≤3 at 0 of `F - exp(I(a+b‖z‖²/2))z` vanish; `hb : b ≠ 0` | Faithful. A smooth F with vanishing 3-jet of the remainder has E=O(\|z\|⁴) and DE=O(\|z\|³). |
| Smooth area-preserving local diffeomorphism; irrational elliptic point | `hs`: `ContDiffAt ℝ ∞ F` with `det = 1` on the open set `D ∋ 0`; `ha`: e^{inα}≠1 | Faithful. The proof does not need `ha`, which is harmless. |
| z=√(2s/q)e^{iθ} | `chart q p = √(2*p.2/q) * exp(I*p.1)` | Faithful. |
| "choose the angular lift close to θ+α" | `lift q large G`: G covers F through `chart` at every point of the strip, `0 < (G p).2`, `\|(G p).1 - p.1 - a\| < π`, and G is smooth at p | Faithful, and stronger than the source: the conclusion holds for every such lift G, with one constant C. |
| Start in J=[π/\|b\|,5π/\|b\|]; "a slightly larger compact interval in (0,∞)"; at most q steps without exit | `ann = Icc (π/\|b\|) (5π/\|b\|)`, `large = Icc (π/(2\|b\|)) (6π/\|b\|)`; the first conclusion puts every prefix `G^[j] p` with `j ≤ q` in `large` | Faithful. The enlarged interval is fixed and lies in (0,∞) because \|b\|>0. |
| Φ_q^q(θ,s)=(θ+qα+bs,s)+O_{C¹}(q^{-1/2}) on the starting strip | `close (G^[q]) (fun p ↦ (p.1+q*a+b*p.2,p.2)) ann (C/√q)`: the value error plus the fderiv error is at most C/√q | Faithful. The constant is uniform in θ, in q and in the lift, which matches the node's Conventions. |
| "for large q" | `∃ C > 0, ∀ᶠ q in atTop, …` | Faithful. |

The statement is not vacuous. For large q the frozen `annularScaling` gives a lift on `large`, so `∀ G, lift q large G → …` has instances. The hypotheses are satisfiable: the exact twist map with `D = univ` meets them.

Nondegeneracy at the closing iterate appears in the node's Conventions but not in this statement. It belongs to the later cycle step (GE-S3-resonance and the surrounding nodes), not to this estimate, so leaving it out is correct.

**Lean meaning of division by zero and `Real.sqrt`.** `check_blueprint.py --review GE-S3-iterate` flags `x / 0 = 0` and `√x = 0 for x < 0`. I confirm the intended meaning holds wherever these operations matter:

- **`2*p.2/q` and `b*p.2/q`.** These divide by the cast of q. Every conclusion is under `∀ᶠ q in atTop`, and the proof restricts to `1 ≤ q` (the local fact hev_margin), so q > 0.
- **The chart square roots.** `√(2*p.2/q)` is applied at points with `p.2 ∈ large ⊂ [π/(2|b|), ∞) ⊂ (0,∞)`, and at images `G p`, where the `lift` hypothesis gives `0 < (G p).2`. The radicand is therefore strictly positive.
- **`C/√q`.** With q ≥ 1, √q ≥ 1 > 0.
- **`π/|b|`, `π/(2*|b|)` and `6*π/|b|`.** `hb` gives |b| > 0.
- **`fderiv ℝ (G^[q]) p`.** The junk value is never used: the provider proves `DifferentiableAt ℝ (G^[j]) p` for all j ≤ q (`iterate_prefix_and_error`).

No junk-value reading changes the meaning of the statement.

## 2. Manifest and integration (`campaign/reviews/cycles-iterate-integration.json`)

- The schema is `campaign-integration-manifest/v2`, with nodes `[GE-S3-iterate]`, `verdict: PASS`, `failed: []` and **`conditional_on: {}`**.
- The manifest has 17 checks. 3 are SKIP: `integration-baseline` (no separately pinned library), `consumer-uses` and `importers` (no consumers yet). The other 14 all PASS: `status`, `node-gates`, `lean` (`proved`), `fingerprints` (recorded and live are both `n1:00000000aa07d090`), `freeze-to-current` (the frozen module changed only by "imports its provider" and "body links the provider"), `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes` and `config-pins`.
- Informational note: `import-closure` reports that neither module is imported by the root `GrassmannianYangyang`. That does not affect this verdict. The coordinator may want to add them to the root so the full build covers them.

## 3. Native proof, route and API (`Provider/Paper/AnnularIteration.lean`)

**Imports.** The provider imports `GrassmannianYangyang.Frozen.Paper.GenericJets` and `GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers` (both public; the statement needs them), `GrassmannianYangyang.Frozen.Paper.AnnularScaling` (the frozen GE-S3-scale, its only proof input) and `Mathlib.Analysis.SpecialFunctions.Complex.Log`. It imports no `Section*` module from `formalization/`. `grep` finds no sorry, admit, axiom, native_decide, implemented_by or extern.

The proof follows the node's Steps 1–5:

1. **Step 1.** The provider applies `GrassmannianYangyang.annularScaling` on `Icc (π/(2|b|)) (6π/|b|)`, which is exactly `large`. That instance requires 0 < l and l ≤ r, and both are proved (local facts hl_pos and hlr). It yields C₀ and an existing lift G₀ with error η = C₀/(q√q). The threshold is then raised so that C₀/√q = qη < π/(2|b|) (the local fact hev_margin). This is the distance d from J to the boundary of the enlarged strip: the left gap is π/(2|b|) and the right gap is π/|b|. The arbitrary G is introduced only afterwards, as in the node.
2. **Step 2.** `lift_unique_at` matches the node's argument exactly. Taking the squared norm of the equal chart images gives equal second coordinates (since q > 0). Cancelling the nonzero radius gives equal exponentials, so the angles differ by 2πk. Both angles lie within π of θ+a, so |k| < 1 and k = 0. This gives `G = G₀` on `large`. On the open strip `Ioo`, `G =ᶠ[𝓝 x] G₀` (`hnb.fderiv_eq`), so the derivative estimate transfers without any boundary argument. The provider uses this frozen input in exactly the form it is stated.
3. **Steps 3–5.** `iterate_prefix_and_error` runs one induction over j ≤ q. It carries the radial drift bound `|(G^[j] p).2 - p.2| ≤ jη`, membership in the open strip, differentiability of `G^[j]` at p (the chain rule via `fderiv_comp`), `‖D G^[j]‖ ≤ α^j`, a value error ≤ α^j·jη and a derivative error against `A^j` of ≤ α^j·jη, where α = 1+|b|/q+η. The error recurrences are the node's: e_{j+1} = A e_j + R(p_j) (`model_sub_eq_shearLin`) and D_{j+1} = A D_j + DR(p_j) B_j (`fderiv_iter_error_step`).
4. **Step 4.** `one_add_pow_le_exp_bound` proves α^q ≤ exp(|b|+C₀) = M from 1+x ≤ eˣ and qη ≤ C₀. `model_iterate` and `final_model_fderiv` identify the model's q-th iterate with (θ+qa+bs, s) and its derivative with `A^q`. The final constant is 2MC₀, which does not depend on p, q or G.

Minor differences from the node prose (nits; no change required):
- The node's Step 5 bounds the derivative error by jM²η. The Lean induction gets the sharper α^j·jη ≤ Mjη for both errors, because it splits the derivative error as A(B_j−A^j) + (DG−A)B_j with ‖B_j‖ ≤ α^j. This is a valid sharpening.
- The node's "Lean correspondence" says the provider imports "only" the frozen GE-S3-scale theorem. It also imports the statement's own public modules and one Mathlib file. That is accurate in substance, but the wording is loose.

**Chronology.** The frozen statement was written at `0fd3d2b58` (2026-12-13 20:27). It was frozen at `67e7180a519d943852f66b22c08887459d373a13` (2026-12-13 21:55, after the statement review `cb8fdf5df`). The expansion review was published at `4b1174d10` (2026-12-14 02:59). The provider's first and only commit is `9c1a8d4f3` (2026-12-14 04:28; `git log --follow` shows nothing earlier), so it postdates the freeze. The frozen module changed after the freeze only at `c8756c090`. `git diff 67e7180a5 c8756c090` shows that change replaces `by sorry` with `Provider.annularIteration F a b D hd hz hb ha hj hs` and adds the provider import. The statement text is unchanged, and the fingerprint matches.

## 4. Commands I ran

- `check_blueprint.py --root ../blueprint --lean GE-S3-iterate --no-build` (run from formalization_Yangyang) printed `OK   GE-S3-iterate: proved` and `WARN GE-S3-iterate: reviewer confirms intended Lean meaning of divByZero, Real.sqrt (see --review GE-S3-iterate)`, with exit 0. The warning is answered in section 1. Two unrelated WARN lines concern constitutional launch configurations of other sessions.
- I ran a single-module axiom check: `lake env lean .lake/logs/acc-iterate/Axioms.lean`, logged to formalization_Yangyang/.lake/logs/acc-iterate/axioms.log, with exit 0. The oleans are newer than the sources. The output was:
  ```
  'GrassmannianYangyang.annularIteration' depends on axioms: [propext, Classical.choice, Quot.sound]
  'GrassmannianYangyang.Provider.annularIteration' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```

## 5. Not checked

- I did not run a full `lake build`, because the machine's limits forbid it. I relied on the manifest's `build: true` and on the existing oleans for the axiom check.
- I did not re-audit the frozen input GE-S3-scale (`GrassmannianYangyang.annularScaling`), which is already accepted. I checked only that its frozen statement gives exactly the case the proof uses.
- I did not check the other cycles nodes (GE-L3-local, GE-S3-action, GE-S3-resonance, GE-S3-trace), which are statement-frozen and outside this target.
- I did not check whether the paper's later use (choosing p with 2π ≤ sgn(b)(2πp−qα) ≤ 4π, and the graph s=h(θ)) consumes this exact form. That belongs to GE-S3-resonance.

## Conclusion

GE-S3-iterate: **PASS**, unconditional. The frozen statement says what the source says. Every division and square root in it is evaluated only where its argument is positive. The native provider is correct, follows the expanded route, uses its single frozen input exactly as that input is stated, postdates the freeze, and depends only on `propext`, `Classical.choice` and `Quot.sound`.
