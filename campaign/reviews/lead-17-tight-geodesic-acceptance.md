# Acceptance review: GE-X-morse-TightGeodesic v1

- Reviewer identity: `ctx_f6b372e985de` (Dispatch), Orca Task `task_40cc5c1dd7e6`; agent `claude`, model `claude-opus-5-5`, effort `medium`, role `reviewer`, stage `acceptance`.
- Assigning lead: Lead 17, Task `task_762c226de552` / Dispatch `ctx_81d7baf233da`, review Run `run_a0ac74f76e75`.
- Independence: I authored nothing in the literature package and made no proof contribution. I ran no Lean and wrote no proof-shaped scratch.
- Date: 2026-12-14.
- Scope: `acceptance`, unconditional (the manifest's `conditional_on` is `{}`).

## Verdict

| Node | Verdict |
| --- | --- |
| GE-X-morse-TightGeodesic | **PASS** |

## Reviewed bytes

Candidate commit `92be8a1d8b1d0a1f2038a2cf3533de0264297647`. Hashes are pasted from
`campaign_ops.py receipt-hashes --commit 92be8a1d8b1d0a1f2038a2cf3533de0264297647 ...`:

```
sha256 266576ca2449e27a75d36ab0dbabc0f0a796e05b72a07caccdd835c23442812f  blueprint/nodes/GE-X-morse-TightGeodesic.md
sha256 953f49e30b3fcbcd4d7718491567c63509950457724e375049cfd6cf6598b4b6  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightGeodesic.lean
sha256 54b1ce89a0ee04a12fb765eb5236de61ae4ed5b01c2dffd6f2bc6ad4c3a69ca8  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/TightGeodesic.lean
sha256 8a6963a90f43f9587d7d4b58d01e6218ce5d4be4a010d1ce01aeed5c5cd5f7a5  campaign/reviews/literature-integration-GE-X-morse-TightGeodesic.json
sha256 d4ef18ecec0d805da5d678301e8095ad0b352de2c073f2b521cc7b6106f32d17  blueprint/nodes/GE-X-morse-TightFunction.md
sha256 a7e346272ab2672e1c86536ced7d7c5a6c00b589f2e8e55ce6fb9b419e50a08e  blueprint/nodes/GE-X-morse-TightMetric.md
sha256 ed9ce43ba64ac4cf16c58d418432df109c93aec167ef01286823e503e5b9b18f  blueprint/nodes/GE-X-morse-TightRetraction.md
sha256 bab5836af8b62b05375b731670dd34e59bd374b4f1538af0082f7d1a988c8619  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightRetraction.lean
sha256 0eab009e8098614b9b47c7a9f5e5f34cb6e354b0f847f7084e64927ed76b5add  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightMetric.lean
```

The node, frozen module and provider hashes equal the ones in the PASS scoped integration
manifest (manifest commit `8edf3c876c6602b2beb8134d1c0662574a0db2fa`; candidate `92be8a1d8` adds only
the manifest). At main HEAD `db29791e0` these three files have no diff against the candidate, and the working tree has no changes to them.

## Mechanical evidence reused (not repeated)

`campaign/reviews/literature-integration-GE-X-morse-TightGeodesic.json` (sha256 above): verdict
`PASS`. It reports lean `proved`, live fingerprint `n1:00000000d602922c` equal to the recorded one,
`freeze-to-current` PASS (freeze `ab267020d`; frozen-module changes only "imports its provider",
"body links the provider"), `provider-chronology` PASS (provider first added in `7918608e2`, after
the freeze), `holes` PASS, `quality` PASS with linters, and `importers` PASS (the consumer
GE-X-morse-SameDeltaExtension keeps fingerprint `n1:00000000a898db4e`). I did not rebuild.

I checked the history myself with `git log` on the node, frozen and provider files:
`291ce0483`/`e813b66ab` (specification) → `ede21867f` (statement review PASS, ctx_14a975911418) →
`ab267020d` (freeze) → `3b9e16a9b` (proof expansion) → `7918608e2` (provider) → `cfda0d3f8`
(link and formalize). The provider does not predate the freeze. `git diff ab267020d 92be8a1d8` on the frozen
module shows only the provider import and the `sorry` → `Library.Hyperbolic.tightGeodesic hf hg`
replacement. The theorem type is byte-identical.

## Source correspondence

Sources read:
- Lang, arXiv:1107.5971v2. PDF downloaded from arxiv.org (local sha256
  `16182eee9f66186ff3a71df1aef15211bdc349a44e7b41fa98986acc96a68663`). I extracted pp. 10, 15–16 myself with PDFKit.
- Local AFP snapshot `.lake/logs/lead8-Bonk_Schramm_Extension.thy` (sha256
  `1a0baf6a0a30fd5436e24e2134634c6ca11375ef6a2e7fee4d839a04977c2ea0`).
- `campaign/worker-reports/ge-x-morse-tracking-extension-contracts.md`, line 11.

1. **Lang Prop 3.1** (p. 10), quoted from the extracted text: "For every metric space X there exists a map p: ∆(X) → E(X) such that (1) p(f) ≤ f for all f ∈ ∆(X), hence p(f) = f for all f ∈ E(X); (2) ∥p(f)− p(g)∥∞ ≤ ∥f− g∥∞ for all f, g ∈ ∆(X)." The frozen input `existsTightRetraction` supplies the parts used here: tightness of `P f` on admissible inputs, `P f = f` on tight `f`, and uniform-bound nonexpansiveness. The provider uses exactly these three conjuncts (`hP_tight`, `hP_fix`, `hP_lip`). Lang's `p(f) ≤ f` is not needed and not used.
2. **Lang Prop 3.8** (pp. 15–16): for injective X, γ_xy(t) := (e⁻¹∘p)((1−t)d_x + t d_y). The upper bound ∥…∥∞ = (t−s)d(x,y) comes from 1-Lipschitzness of p, "and it is easy to see that equality must hold since γxy(0) = x and γxy(1) = y". The node's route is the specialization recorded in the extension contracts: interpolate affinely between tight f and g in ∆(X) and project with the Prop 3.1 map. This avoids E(E(X)) and injectivity. Step 2 matches Lang's upper bound after reparametrizing from [0,1] to arc length [0,L]. Step 3 states explicitly the triangle-inequality argument Lang calls "easy to see". The correspondence is faithful. The statement says "Propositions 3.1 and 3.8", which is the right attribution for this route.
3. **AFP** `instance Bonk_Schramm_extension :: (metric_space) geodesic_space` with `proof (rule complete_with_middles_imp_geodesic)` is at line 963 of the snapshot, matching the cited anchor `#L963`. The AFP route (midpoints plus completeness) differs from Lang's. The statement cites it only as the role analogue ("as in the geodesic-space instance"), which is accurate. No AFP proof content is claimed.
4. **Statement vs Lean type.** The Lean statement gives a map c with c 0 = f and c (D f g) = g. Every c t is tight, and D(c s, c t) = |s−t| on [0, D f g]. This is "isometric parametrization on the full interval from zero to their sup distance". The Conventions say the case D(f,g)=0 is included (the type allows it, the interval is {0}) and that c is totalized to tight values outside the interval (`∀ t`). Both match the Lean type. The `[Nonempty X]` binder matches Lang's standing nonemptiness of X in §3 and makes D finite through TightMetric.
5. **Gouëzel–Shchur arXiv:1810.04579** is cited only in the module docstrings as the downstream consumer context (the quantitative Morse lemma). No mathematical content of the node is attributed to it. I did not open that paper.

## Proof and the cases

- **Step 1 (metric).** `supDist_le_iff` is exactly `(tightMetricBounds.2.2 u v hu hv).2 r).1`, the uniform-coordinate equivalence of the frozen TightMetric. The input states the case used: both arguments tight, any real r. Nonnegativity (via a point of the nonempty X), symmetry, zero distance implies equality, the triangle inequality and `supDist_self` follow as Step 1 claims. All of these helpers are applied only to tight functions, which is the hypothesis TightMetric needs.
- **L = 0.** `eq_of_supDist_eq_zero` gives f = g. The constant path `fun _ => f` gives c 0 = f, c L = g and tightness everywhere. s and t in Icc 0 0 force s = t = 0, so the distance is 0 = |0−0|. This is correct.
- **L > 0.** c t = P((1−t/L)f + (t/L)g) on [0,L] and f outside. `affine_admissible` proves pairwise domination from the two `.1` conjuncts of `IsTightFunction` and the coefficients 1−t/L, t/L ∈ [0,1], matching Step 2. Endpoints: aff 0 = f and aff L = g (using L ≠ 0), and `hP_fix` fixes them. The upper bound uses the identity aff s − aff t = ((t−s)/L)(f−g) and |f x − g x| ≤ L, then `hP_lip` with r = |s−t|. The lower bound for s ≤ t: L = D(c0,cL) ≤ D(c0,cs) + D(cs,ct) + D(ct,cL) ≤ s + D(cs,ct) + (L−t). The case t < s follows by symmetry. This is exactly Step 3, and the argument is correct.
- **Totalization.** Outside [0,L] the value is f, so tight. The isometry clause is required only on Icc, so the default value does not affect the conclusion.

## Inputs used and their status

- GE-X-morse-TightFunction (statement-frozen definition). The proof uses only the `.1` conjunct (pairwise domination) directly. Tightness of P-images comes from the retraction input.
- GE-X-morse-TightMetric (accepted).
- GE-X-morse-TightRetraction is `formalized` at this candidate. Its frozen module links its Library provider (no `sorry` in the frozen file at HEAD). It is not yet `accepted` here, though a Lead 20 acceptance review exists in history (`db29791e0`). The Lean proof of TightGeodesic is closed either way. Accepting TightGeodesic is logically independent of the review status of the input's own proof. If the coordinator gates on input acceptance, the order matters.

## API and code quality

- The provider has exactly the frozen type, and the frozen module is a one-line link. The private `supDist` is definitionally the frozen `let D` (introduced via `change`).
- The helpers are private and named after what they prove, each with a docstring. The proof uses only Mathlib order and field lemmas plus the two frozen inputs, with no `simp` at unusual depth. Imports are minimal (`Linarith`, `Ring`).
- Nit, non-blocking: the metric lemmas on tight functions (`supDist_comm`, `supDist_triangle`, `eq_of_supDist_eq_zero`, `abs_sub_le_supDist`) are private here. TightMetric has none of them publicly (its helpers are also private). A consumer such as SameDeltaExtension that needs a metric structure on tight functions would have to re-derive them. A future public "tight span metric" API could collect them. This does not affect acceptance.
- Attribution in both module docstrings names Lang Props 3.1/3.8, the AFP Bonk_Schramm_Extension.thy geodesic_space instance and Gouëzel's AFP development, and Gouëzel–Shchur. It is adequate.

## Findings

No blocking findings.
- F1 (nit, API): the metric helpers on tight functions are private (see above).
- F2 (observation): proof input TightRetraction is `formalized`, not `accepted`, at the candidate. This is for the coordinator's ordering only.
- F3 (observation from the manifest's `import-closure` note): neither module is imported by the root `GrassmannianYangyang.lean`. The full build and axiom check must reach them by other means. This is not a node defect.

## Not checked

- I did not run Lean, rebuild or run `#print axioms`. The axiom check is left to `remote_verify.py`, as the manifest states.
- I did not open the Gouëzel–Shchur paper (it is used only as context attribution).
- I did not check the AFP proof of the Isabelle lemma complete_with_middles_imp_geodesic beyond the instance header (it is a role analogue only).
- I did not review TightRetraction's or TightMetric's own proofs; they are covered by their own reviews.

## Name check

`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-17-tight-geodesic-acceptance.md` (run from formalization_Yangyang on these final bytes): see the delivery message for the receipt line.
