# cycles: GE-S3-action acceptance review v1

- Reviewer: Dispatch `ctx_d2f2b90a5f6e` (Task `task_073e47a1cd46`, Orca session `orca_session_id:75723438-32c5-4907-8ddf-52b20b61291c`; `$ORCA_TERMINAL_HANDLE` = `structworker_00933013-bdef-4242-9842-6971075f26b1`, not a `term_` handle, so the Dispatch id is the registered identity used in the Review log).
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in package cycles (authors recorded: codex/gpt-6.3-astra ctx_f2436e50323e, ctx_e7ae844b6193, ctx_8faa6c2760cb). I made no proof contribution and wrote no Lean.
- Date: 2026-12-14. Scope: acceptance, unconditional.
- Candidate: `cb1dcd6227eb4cad6a25de15cb660a3475baa661` (Record GE-S3-action scoped integration evidence) on `formalize-thm11`, equal to main checkout HEAD; the target files below are clean against HEAD.

## Verdict

**GE-S3-action: PASS** (unconditional; no external stubs, `conditional_on` is empty in the integration manifest).

## Hashes

Computed by `campaign_ops.py receipt-hashes --commit cb1dcd6227eb4cad6a25de15cb660a3475baa661 ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S3-action.md | 0e19cd4ec2be57c5295664a2820460906291c47b46189c696b8f7bf318dbce15 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroMeanDisplacement.lean | ce21b13e962c399386a253601e180185eb76396dbdfd49970d47229009c8b98f |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ZeroMeanDisplacement.lean | 99e77e4fd793006dfce6dc8fbf9b8b66e96bff79861aab18bf77ea615ab1a331 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularIteration.lean | b383474cdbbbcd142500c8e669c76c1ca0e15f6580e004adf968ae96481e84a9 |
| blueprint/nodes/GE-S3-iterate.md | b87cbdda5ddd0ebf93c4d3054a57f3bf39bee0cfe64f7f4e42b3ce52d1f3c2e8 |
| blueprint/nodes/GE-D2-jet.md | 0af0158b4cdb1bf5c70226a6360778505e652aec4b03de2475d8f66a088b4a16 |
| paper/sections/02-preliminaries.tex | d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99 |
| overleaf/sections/03-conjugate-points.tex | f75aef7e406b953aa35994dd6c8540cd3234420f5243d73cbcee7475eb7536db |
| campaign/evidence/cycles-action-integration.json | 2dc2a9e23d4acc1f742ca9e3e81951ad4986b0c17a27f175f19d5aaadba98668 |
| campaign/reviews/cycles-action-expansion-v1.md | c33fe987035ed8fd3665d6e434128c0555475cd3bd274453c7b717eeed367f1a |
| campaign/reviews/cycles-bridges-statement-v1.md | b77c5a609fd85a1ab10a246e55b971613714f43e60a3552d992853ce01bad99a |

The module, node and evidence hashes equal those recorded in the integration manifest's `file-hashes` check.

## Commands executed (logs under `formalization_Yangyang/.lake/logs/cycles-action-acceptance/`)

1. `check_blueprint.py --root <abs>/blueprint --lean GE-S3-action` (cwd `formalization_Yangyang`): exit 0; `OK   GE-S3-action: proved`; one WARN: reviewer confirms intended Lean meaning of `divByZero`, `Real.sqrt` (addressed below). (A first run from the repository root with a relative `--root` failed with "module file(s) not found"; that was my invocation, not the package.)
2. `lake env lean` on a scratch probe `#print axioms`: exit 0;
   `'GrassmannianYangyang.zeroMeanDisplacement' depends on axioms: [propext, Classical.choice, Quot.sound]` and the same for `GrassmannianYangyang.Provider.zeroMeanDisplacement`.
3. `check_blueprint.py --root <abs>/blueprint --check-names ../campaign/reviews/cycles-action-expansion-v1.md ../campaign/reviews/cycles-bridges-statement-v1.md ../campaign/evidence/cycles-action-integration.json` (cwd `formalization_Yangyang`): exit 0; `OK check-names: 3 file(s), 14 distinct name(s), 14 found in sources, 0 by Lean probe, 0 unresolved`.
4. `campaign_ops.py check-receipt campaign/evidence/cycles-action-integration.json`: `13 hash claims, 0 mismatches, 13 unchecked` (the unchecked lines carry no file path; I checked the module/node/evidence hashes directly by receipt-hashes above, all equal).

## History and chronology

`git log --stat` on node, frozen and provider files: frozen module created at 81279de0f8; freeze f3a117d16b (after statement review 92ee14efab); expansion published a7c7e3ecfa; provider first added 545695d2f2 (after freeze and after expansion PASS); linked at 8f4fa426f3. `git diff f3a117d16b cb1dcd6227` on the frozen module changes only the added provider import and `by sorry` → `Provider.zeroMeanDisplacement F a b D hd hz hb ha hj hs`. The statement is unchanged since its freeze. No provider or helper predates the freeze.

## Source fidelity

Source: paper/sections/02-preliminaries.tex:219-231 (the resonance graph `s=h(θ)`, `δ(θ)=S(θ,h(θ))−h(θ)`, `∫_0^{2π}δ=0`, proof via `λ_q=s dθ=q(x dy−y dx)/2`, exactness of `Φ*λ_q−λ_q` on a small disk, all q steps in the disk for large q, angle advance 2πp on the graph), used in the proof of lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102).

The frozen statement: eventually in q, for every lift G of F on the large strip (polar chart `√(2s/q)e^{iθ}`), every m and every h that is a smooth 2π-periodic graph in `ann=[π/|b|,5π/|b|]` cutting out `(G^[q](t,s)).1 = t+2πm` (with the transversality sign), `∫_0^{2π} ((G^[q](t,h t)).2 − h t) dt = 0`. This is exactly the source's claim with `S=(G^[q]·).2`, `p↦m`, and is stated for every such graph rather than only the one constructed in GE-S3-resonance (a harmless strengthening, already accepted at the statement review). The F-hypotheses (open D ∋ 0, irrational rotation, cubic Birkhoff jet with twist b≠0, smooth and area-preserving on D) are the GE-D2-jet conventions as in the sibling GE-S3-iterate statement.

`divByZero` / `Real.sqrt` WARN: in the theorem, `chart q p` divides by `q` and takes `√(2 p.2/q)`. The conclusion is eventual in q (the provider uses q>0) and every point used has `p.2` in `large` or `ann`, so positive; neither convention is reached in the content used. The `0 < (G p).2` clause of `lift` keeps every image positive. Intended meaning confirmed.

## Steps 1-4 against the provider

- Step 1 (prefixes in one disk): `Metric.isOpen_iff` gives `ball 0 R ⊆ D`; q eventually satisfies `0<q` and `12π/(q|b|) < R²`. The only use of the frozen input is `(hiter_q G hG).1 (t,h t) (hh_ann t)`: GE-S3-iterate's first conjunct `∀ p, p.2 ∈ ann → ∀ j ≤ q, (G^[j] p).2 ∈ large`, under exactly the same F-hypotheses, `chart`, `lift`, `ann`, `large` (verified against the frozen `AnnularIteration.lean` body). `lift_iterate_eq_and_smooth` proves chart-commutation and `ContDiffAt ∞ (G^[j])` by induction using only the lift identity at the preceding prefix; `hpref_ball` gives norm `√(2s/q) ≤ √(12π/(q|b|)) < R`. Matches the node's Step 1 (the node's `√(12π/(q|b|))<R` is the same threshold).
- Step 2 (primitive across zero): `Ω u v = Im(conj u · v)` (`Complex.areaForm`) is `λ_u(v)=x dy−y dx`; `areaDefect F x = Ω(F x)∘DF_x − Ω x` is `F*λ−λ`. `areaForm_map_eq_det_mul` gives `Ω(Lu)(Lv) = det L · Ω u v`; with `det DF=1` and symmetry of the second derivative, `closed_areaDefect` gives a symmetric derivative (closedness), and Mathlib's Poincaré lemma on the convex ball `Convex.exists_forall_hasFDerivAt_of_fderiv_symmetric` yields a single-valued primitive `A₀` on the whole ball, including loops around 0. The node's Step 2 describes the explicit radial-integral formula; the Lean route uses the library lemma that encapsulates that construction. Same mathematics; the node's Lean correspondence states the route. Only `ContDiffAt 2` and `det = 1` on the ball are used, consistent with the source.
- Step 3 (telescope): `iterate_primitive` proves by induction that `∑_{j<n} A₀∘F^[j]` has derivative `areaDefect (F^[n])` at any x whose first n prefixes lie in the ball, using `areaDefect(F∘F^[n]) = areaDefect(F^[n]) + areaDefect F (F^[n]x) ∘ D(F^[n])`. No global invariance of the disk is assumed, as the node says.
- Step 4 (evaluate and integrate): `hFq_eq` uses the graph condition `(G^[q](t,h t)).1 = t+2πm` and `exp(2πimI)=1` to put the final curve as `ray t (r₂ t)`. `areaForm_ray_velocity` shows `Ω(r e^{it})` of the velocity equals `r²` (radial term cancels). Hence `H' = (q/2)(r₂²−r₁²) = S−h`; `H(2π)=H(0)` from periodicity of h and `exp(2πI)=1`; FTC (`intervalIntegral.integral_eq_sub_of_hasDerivAt`) gives 0. Matches the node and the source's "pullback difference on the graph is δ dθ".

Every property attributed to a frozen input follows from its statement as frozen; no frozen definition is involved beyond `Function.iterate`, `Real.sqrt` and Mathlib objects.

## Reuse rule and API

Provider imports: `GrassmannianYangyang.Frozen.Paper.GenericJets`, `GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers`, `GrassmannianYangyang.Frozen.Paper.AnnularIteration`, and Mathlib `Analysis.InnerProductSpace.TwoDim`, `Analysis.Calculus.FDeriv.Symmetric`, `MeasureTheory.Integral.CurveIntegral.Poincare`, `MeasureTheory.Integral.IntervalIntegral.FundThmCalculus`. No `Paper.Section03.*`, `Analysis.Calculus.AreaPrimitive` or `Dynamics.Iteration.Action` import. All helpers are `private`; the only public declaration is `Provider.zeroMeanDisplacement`, whose signature is the frozen statement verbatim. API is sensible.

## Findings

None blocking.

- Note (non-blocking, wording): the node's Proof outline says "Rewrite `GrassmannianEquidistribution.Elliptic.disk_primitive`, `...action_iterate`, `...action_derivative`"; the provider is written fresh on Mathlib (the Lean correspondence section is accurate). No action required.
- Note (non-blocking): the transversality conjunct `0 < b * deriv ...` of `graph` and the hypotheses `ha`, `hj` are used only through GE-S3-iterate or not at all; that is fine for a statement shared with the resonance-graph package.

## Not checked

- No full `lake build` or global axiom audit (out of scope; `remote_verify.py` covers that). I compiled only the axiom probe against existing build outputs.
- I did not re-review GE-S3-iterate or GE-D2-jet beyond confirming that the case used matches their frozen statements; both are accepted/audited.
- The integration manifest's quality, joint-import and holes checks were reused, not repeated.
- Unconditional: no external stubs.
