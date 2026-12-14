# Acceptance review: GE-S3-factor (package analytic)

- Reviewer: Dispatch `ctx_9778ffe9fec1` (Task `task_885040a67245`; Orca session `f3885182-c62a-46a4-a517-08310e274423`); agent claude / model claude-opus-5-5 / effort medium; role reviewer, stage acceptance. I authored nothing in the analytic package.
- Date: 2026-12-14
- Candidate commit: `df80b3d1594d1ff7a54aa5a224729760ba94f061` (Lead 2: add GE-S3-factor scoped integration manifest (PASS)), branch formalize-thm11.
- Verdict: **GE-S3-factor: PASS (unconditional)**.

## Hashes

Pasted from `campaign_ops.py receipt-hashes --commit df80b3d1594d1ff7a54aa5a224729760ba94f061 blueprint/nodes/GE-S3-factor.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ZeroGerm.lean paper/sections/03-conjugate-points.tex campaign/reviews/lead2-factor-integration-v1.json`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S3-factor.md | f9c4e55828d4ac5520a0e89ce926e20d70da635d436b06a10d7ed81ae9ab47da |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean | 70b7add161859bab52ea9853c92a0f50db10d24658f5072f816db958d88e39d3 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ZeroGerm.lean | b06a1939820030cc54bf2b9d22bbdd6a61881ac76e6062c73648c9841a446079 |
| paper/sections/03-conjugate-points.tex | 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8 |
| campaign/reviews/lead2-factor-integration-v1.json | 87e86e57084b25d4df5a8d2d21bb7ccfff9aa463a0d7008609a13bd8ad6ce364 |

These agree with the integration manifest's file-hashes entries and the brief's node hash.

## Commands run (receipts)

1. `check_blueprint.py --root ../blueprint --lean GE-S3-factor` from `formalization_Yangyang/`: exit 0, `OK   GE-S3-factor: proved` (log `formalization_Yangyang/.lake/logs/factor-acceptance-cb.out`). The same command from the repository root reports `module file(s) not found` because it does not use the `formalization_Yangyang` lake dir; this is an invocation artefact, not a finding.
2. `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/analytic-factor-expansion-v1.md ../campaign/reviews/analytic-bridges-statement-v1.md ../campaign/reviews/lead2-factor-integration-v1.json`: exit 0, `OK check-names: 3 file(s), 30 distinct name(s), 30 found in sources, 0 by Lean probe, 0 unresolved` (log `.lake/logs/factor-acceptance-names.out`). The node itself: `OK ../blueprint/nodes/GE-S3-factor.md: 7 name(s) resolved, 0 unresolved`.
3. `lake env lean` on a scratch file with `#print axioms GrassmannianYangyang.zeroGerm`: exit 0, `depends on axioms: [propext, Classical.choice, Quot.sound]` (log `.lake/logs/factor-acceptance-axioms.log`).
4. `git log` of the node, frozen and provider files; `git diff 1a058ef7e df80b3d15 -- blueprint/nodes/GE-S3-factor.md`.

## Conditional on external stubs

None. The manifest's `conditional_on` is `{}`, `--lean` reports `proved` without a stub list, and the axiom print shows only the three standard axioms.

## Findings

### 1. Source fidelity of the statement: PASS

Source (paper/sections/03-conjugate-points.tex:181-193): in analytic coordinates with the local stable curve `y=0`, `u|_Σ - c` vanishes on `y=0`; global unstable arcs, on which `u=c`, cross `y=0` transversely at distinct `(x_n,0)→0`, `x_n≠0`; factor `y^m B`, divide off the axis, take the limit to get `B(x_n,0)=0`, and contradict one-variable uniqueness; complex values allowed.

Frozen Lean statement (`Frozen/Paper/ZeroGerm.lean`): `f : ℝ × ℝ → ℂ`, `AnalyticAt ℝ f 0`, `∀ᶠ x in 𝓝 0, f (x,0) = 0`, and `∃ᶠ x in 𝓝[≠] 0, (x,0) ∈ closure {p | p.2 ≠ 0 ∧ f p = 0}`, concluding `∀ᶠ p in 𝓝 0, f p = 0`.

The arc hypothesis is replaced by its consequence actually used in the source argument (each crossing point is a limit of off-axis zeros, and crossings accumulate at 0 from a punctured neighbourhood). A transverse arc through `(x_n,0)` with `u=c` on it gives such off-axis zeros, and `x_n→0`, `x_n≠0` gives the frequently condition. So the Lean hypothesis is weaker than the source's and the conclusion matches ("the germ is zero"); the statement implies the source claim. Complex values and the real-analytic setting are faithful. The burden of deriving `hx` and `hz` from the transverse arcs and the stable-manifold chart lies with the consumer GE-P3.4, whose statement review (analytic-bridges-statement-v1, line 81) already checked that route. I agree with the statement reviewer (ctx_c76aff2037d2).

### 2. Mathematical route and proof correctness: PASS

The node's Steps 1-3 are correct (I agree with the expansion review ctx_caea3dee4e50). The provider implements a variant of Step 2 that avoids double power-series regrouping: on a rectangle `ball 0 r ×ˢ ball 0 d` where `f` is analytic and vanishes on the axis, it takes (via `Nat.find`) the least `k` such that `∂_y^k f(x,0)` is not identically zero on `ball 0 r`. If none exists, every vertical derivative vanishes along the axis, so each vertical slice has infinite analytic order at 0 and vanishes on `ball 0 d` by the identity theorem; hence `f=0` on the rectangle. Otherwise `k=0` contradicts axis vanishing, and for `k=n+1` Taylor's integral remainder gives `f(x,y) = y^{n+1} B(x,y)` with `B(x,y) = (n!)^{-1}∫_0^1 (1-u)^n ∂_y^{n+1}f(x,uy) du`, continuous at axis points and with `B(x,0) = ∂_y^{n+1}f(x,0)/(n+1)!`. At each crossing in the rectangle, closure plus continuity forces `B(x,0)=0`, so `A(x)=∂_y^{n+1}f(x,0)` vanishes frequently in `𝓝[≠] 0`; `A` is analytic on the connected `ball 0 r`, so it vanishes identically there (`eqOn_zero_of_preconnected_of_frequently_eq_zero`), contradicting the choice of `n+1`. I checked each step against the Lean text: the minimality selection quantifies over all of `ball 0 r` (exactly what the remainder lemma needs at every `p.1`), the factorization is used only inside the rectangle, and the closure step intersects with the open rectangle before extracting a point. The route is sound and is a faithful formal rendering of the source's "divide by `y^m`, take the limit at the crossing, one-variable uniqueness".

### 3. Frozen inputs and definitions: PASS (vacuous)

`statement_inputs: []`, `proof_inputs: []`; the provider imports only Mathlib and the pinned TauCeti (`TauCeti.Analysis.Analytic.IteratedDeriv`), with no project imports (manifest import-closure: `provider_project_imports: []`). No frozen definitions are involved.

### 4. API: PASS

The frozen signature is minimal and in the form its consumer needs (filters at the origin, closure hypothesis instead of an arc structure, so GE-P3.4 can feed either transverse arcs or other accumulation data). Helpers in the provider are `private`; only `Provider.zeroGerm` is public.

### 5. Chronology: PASS

Freeze commit `1a058ef7e` (2026-12-13 20:27 -0500) follows the statement review publication `94ba2bebe`. The provider file first appears in `77b20b166` (2026-12-14 05:54 -0500), after the freeze and after the expansion orchestration commit `911fd7f35`. The node diff since the freeze changes only status, provider fields, layer, proof sketch, Lean correspondence and the review log; the Statement and Conventions sections and the fingerprint `n1:00000000acb4f919` are unchanged.

### 6. Clarity nits (non-blocking)

- N1. The node's "Lean correspondence" still carries two bullets "Import `GrassmannianEquidistribution.analytic_constant_at_crossings` ..." and "Import `...analytic_constant_at_graph` ...", and the Proof outline says "Rewrite `analytic_constant_at_graph` at w=0", while the provider paragraph (correctly) says it proves the result natively "without importing `formalization/`". The bullets describe a reuse route not taken; a coordinator may reword them as "Equivalent strict-library result (not used)". This does not affect correctness.
- N2. The manifest's import-closure note says the frozen and provider modules are not imported by the root `GrassmannianYangyang.lean`; the full build/axiom check (remote_verify.py) is relied on to cover them. My axiom print covers this declaration only.

## Comparison with earlier reviews

- Statement review (ctx_c76aff2037d2, PASS): agree on fidelity and on the hand-off to GE-P3.4.
- Expansion review (ctx_caea3dee4e50, PASS): agree that Steps 1-3 are correct. Its suggestion to reuse `analytic_constant_at_crossings` was not followed; the native proof is equally valid (see N1).
- Integration manifest (PASS at f07c0d34bf4f, zero stubs): its mechanical results are reused, not repeated, except the `--lean` status and axiom print above.

## Not checked

- No full `lake build` or global axiom audit (remote_verify.py); only the single declaration's axioms.
- The TauCeti lemmas (`iteratedDeriv_snd`, `curry_left`, `curry_right`) and Mathlib lemmas were trusted as compiled; their statements were not independently audited.
- Other analytic nodes (GE-P3.4 and the rest) were not reviewed here.
