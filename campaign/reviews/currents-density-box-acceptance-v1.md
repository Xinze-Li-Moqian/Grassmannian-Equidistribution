# Acceptance review: currents / GE-S4-densityBox (v1)

## Reviewer provenance

- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Dispatch: `ctx_b0fc28b7ee70`; Task `task_442361f5e970`; terminal `structworker_04dc6f4b-9b2a-4254-a643-726b045b135e`.
- Independence: I authored nothing in the currents package. I wrote no proof, no proof scratch and no compiler proof experiments. The only Lean file I compiled is a two-line `#print axioms` probe.
- Date: 2026-12-14.

## Summary verdict

| Node | Declaration | Scope | Verdict |
| --- | --- | --- | --- |
| GE-S4-densityBox | `GrassmannianYangyang.liouvilleCrossingFlowBox` | acceptance | **PASS** (unconditional) |

There are no blocking findings. Two non-blocking notes are listed under F7 and F8.

## Candidate and hashes

Candidate commit: `40d65ad4b65d2170391b61e4899eee5483f88f41` on `formalize-thm11`.

Hashes come from `campaign_ops.py receipt-hashes --commit 40d65ad4b65d2170391b61e4899eee5483f88f41 <paths>`. Every value matches the brief:

```text
sha256 4c13c3033d61239b10ed74ac438fc3c0f163a6276956855aadc7c428d6ae50d5  campaign/reviews/currents-density-box-integration.json
sha256 103e9e001010b44be91413430ef7c4bfdbb1cc010f804d04359a172592e74420  blueprint/nodes/GE-S4-densityBox.md
sha256 2db7ea84e801127a1cb12325332b6770a75d4837c98a3a83f1e4e853a319d245  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingFlowBox.lean
sha256 725650c3c71a587dd1b75748052f0d50909de6b9e99c04c3581ef5076161cf0a  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiouvilleCrossingFlowBox.lean
sha256 9d0bea1711a6a7db0f611daa87dd512e8e9872ef97639ad854706dc8a5deebbd  formalization_Yangyang/GrassmannianYangyang/Library/Measures/LiouvilleChart.lean
```

`git diff 40d65ad4b -- <the four non-manifest paths>` was empty in the working tree before I appended my verdict line, so the bytes I read are the candidate's.

## Findings

### F1. Mechanical status: PASS

I ran `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --lean GE-S4-densityBox --no-build`. It exited with code 0 and printed:

```text
OK   GE-S4-densityBox: proved
WARN GE-S4-densityBox: reviewer confirms intended Lean meaning of divByZero (see --review GE-S4-densityBox)
```

There is no `conditional on external stub(s)` clause. The full log is at `formalization_Yangyang/.lake/logs/densitybox-accept-lean.log`. The only other WARN lines are about unrelated constitutional-launch indices.

### F2. divByZero flag: intended, PASS

The only division in the statement is `|Real.sin z.2| / (2 * Real.pi)`. Its divisor is `2π > 0`, so the convention `x / 0 = 0` never applies. The flag is benign.

### F3. Statement faithfulness against paper/sections/04-currents.tex:130–143: PASS

- **Normalization.** The source defines `dL_g = dA_g dθ/(2π) = A_g dm_g` (eq. liouville-current). The node uses `unnormalizedLiouville g` from GE-D4-mass, which is that measure. The library lemma `unnormalized_liouville_bind` confirms that its Lean body is `g.area.bind g.angular`, so the area mass cancels the normalization, as the Conventions say.
- **Density.** The source gives `(1/π) sin θ dθ ds` for unoriented lines with `0 < θ < π`. It justifies this by "contraction with the flow gives the normal speed |sin θ|", with the two orientations doubling `1/(2π)`. The node states the oriented, pre-fold version: `|sin θ|/(2π)` on `(0, 2π) \ {π}`, in arclength × oriented angle × signed flow time. Orientations θ and θ+π both carry `|sin|/(2π)`, so folding them gives `sin θ/π`. The fold is correctly deferred to GE-S4-densityAngle.
- **Hypotheses.**
  - `tangent s = tangentMap (p ∘ arc) ⟨s, 1⟩` with values in `UnitSphere g` forces unit speed, which is the source's "parametrized by g-arclength".
  - `g.inner u n = 0` together with `normal s ∈ UnitSphere g` gives the orthonormal pair.
  - The excluded angle π and the open endpoints 0 and 2π are exactly the zeros of sin, where no flow box exists.
- **Sheet lift.** `(endpointCurrent g p hp).1 (unnormalizedLiouville g) (ν.map Subtype.val)` is the first component, `lifted`, of GE-D4-push. I read its Lean body: an a.e. incidence condition plus, for every open `W` on which `p` is injective, `(μ.restrict (W ×ˢ univ)).map Prod.snd = L.restrict (π⁻¹(p W))`. This is the "local sheet lift predicate" the node names.
- **Statement stability.** `git diff 5426ea387 40d65ad4b` (freeze to candidate) changes no text in the Statement, Conventions or frozen Lean statement. The frozen Lean diff in `f42ce89fb` only replaces `by sorry` with `Provider.liouvilleCrossingFlowBox g p hp` and adds the provider import.
- **No vacuity.** `σ` is existential but pinned by its formula on `Q`. Every quantified box uses only points of `Q`.

### F4. Integration manifest: PASS, with one scope note

- `campaign/reviews/currents-density-box-integration.json` uses schema `campaign-integration-manifest/v2`, has `verdict: PASS` and `failed: []`, and its `conditional_on` is the empty object `{}`.
- Of its 17 checks, 15 are PASS and 2 are SKIP (`integration-baseline`: no separately pinned library; `consumer-uses`: no definition or declared consumer use among the checked nodes).
- The manifest was generated at `ee689144f`, not at the candidate. `ee689144f` is an ancestor of `40d65ad4b`. Between the two commits, none of the node, frozen, provider or library files changed: `git diff --stat` shows only `Provider/Paper/UniqueNondegenerate.lean`, which is unrelated. The `file-hashes` row records the same sha256 values for the frozen and provider modules as the candidate.

### F5. Native proof, imports, holes and axioms: PASS

- **Imports.** The provider imports only:
  - Frozen statement-input modules: `Frozen.Paper.EndpointCurrent` and `Frozen.Paper.UnnormalizedLiouville`.
  - `GrassmannianYangyang.Library.{Angular.TangentFrames, Measures.LiouvilleChart}`.
  - Geometry and measure files from `GrassmannianEquidistribution` (`Riemannian.UnitTangent`, `Surface.Polar`, `Paper.Definitions.Measures.Transport`).
  - Mathlib and TauCeti.
- **No Section modules.** I walked the full transitive local import closure with a script that follows the `import` lines of both local source trees: 35 local modules. No module name contains `Section`, and no `Provider` module other than this node's own is reached.
- **Holes.** `grep` over the provider and library files for the hole keywords (sorry, admit, axiom, native-decide, implemented-by, extern, unsafe) and for Section04 found nothing.
- **Axioms.** I ran `lake env lean .lake/logs/densitybox-accept/Axioms.lean`, a single module and the only Lean process. It exited with code 0; the log is `formalization_Yangyang/.lake/logs/densitybox-accept/axioms.log`:

```text
'GrassmannianYangyang.liouvilleCrossingFlowBox' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrassmannianYangyang.Provider.liouvilleCrossingFlowBox' depends on axioms: [propext, Classical.choice, Quot.sound]
```

This probe used the existing build products. The `--lean` checker, the integration `build: true` run and the `file-hashes` check together tie those products to the candidate bytes.

### F6. Proof route against the blueprint Steps 1–6: PASS

I read the main theorem, `local_flow_box_volume`, `flow_box_pullback_vol` and the statements of the cited helpers.

- **Step 1.** `build_crossing_section` builds σ with the required formula on `Q`. The local frame and quarter-turn sign argument are carried by `exists_local_frame_data`, `rotVec`, `normal_const_sign_smooth` and `exists_polar_box_data`. The constant sign comes from connectedness of the interval, matching the prose.
- **Step 2.** The sheet identity is `sheet_lift_measure_eq`. It uses `hLift.2 W` and the injectivity of `p` on `W` to identify `Subtype.val ⁻¹' ((W ×ˢ univ) ∩ snd⁻¹ T)` with `S`. The chart and angle density `chartVolumeDensity / (2π)` comes from `local_liouville_polar_apply`. That lemma rests on `unnormalized_liouville_restrict_base`, `framed_angular_lintegral` and `normalized_circle_lintegral`.
- **Step 3.** `time_zero_fderiv_det_eq` states exactly `|det DG(q, 0)| · chartVolumeDensity = |sin θ|`, which is the blueprint's `sqrt(det G) |det A| = 1` combined with the `sin θ` column factor. `exists_ift_homeo` supplies the inverse-function-theorem homeomorphism. Injectivity of Ψ is derived from injectivity of `H` through `flowBoxMap P z = e⁻¹(readTM (Ψ z))`.
- **Step 4.** `flow_box_pullback_vol` chains these results: sheet identity, then polar chart formula, then `lintegral_image_eq_lintegral_abs_det_fderiv_mul`, with density `ρ = ofReal(|det DG| · cvd(G)/(2π))` extended by 0 off the box. Borel images come from `flow_box_measurable_images`, which uses `measurableSet_inter_preimage_of_continuousOn` and is described in the Lean-correspondence paragraph.
- **Step 5.** `flow_box_density_stationary` is the translation and invariance argument, with `continuous_density_eqOn` upgrading a.e. equality to pointwise equality on the open overlap. Invariance enters as `MeasurePreserving (Φ t) ν ν` built from the invariance hypothesis. The flow law is `Flow.map_add`.
- **Step 6.** `hf_zero` evaluates `f(q, 0)`. The proof then rewrites by stationarity and finishes with `Measure.prod_restrict` and `lintegral_prod_mul`, which yields `volume J · ∫⁻_A ofReal(|sin θ|/(2π))`.

Each frozen input used is cited for the case the proof needs: `endpointCurrent`'s first component on an open injective sheet, and `unnormalizedLiouville`'s bind form. The API is sensible. The reusable pieces (polar chart Liouville formula, Gram determinant, sheet lift, stationarity) sit in `Library/Measures/LiouvilleChart.lean`, and the node-specific flow-box plumbing stays private in the provider.

### F7. Chronology: PASS, with a process note

- `git log` of the candidate shows, in order:
  - Statement specified: `e52d34cb3` and `2c1393fae`, 02:10–02:19.
  - Statement reviews v1 and v2 published: `fe12d5b73` and `8ed8ba55f`.
  - Freeze: `5426ea387`, 02:28:27.
  - Proof expansion: `5242bfbca`, 02:31.
  - Provider and library first committed: `fc98f38c5`, 03:40:50.
  - Frozen file linked: `f42ce89fb`, 03:42.
- The provider and library both postdate the freeze. Neither file has any earlier history.
- The expansion review (`ctx_d8931ecadc97`) was performed against `5242bfbca`, the pre-proof expansion. `git diff 5242bfbca 40d65ad4b` on the node changes no Step text. Only the frontmatter and the Lean-correspondence paragraph changed, plus the review-log line.
- **Process note (non-blocking).** The node's status went from `statement-frozen` directly to `formalized` in `fc98f38c5`, and the git history never records a `sketched` status. The expansion verdict line was committed in that same commit, and the review report was published afterwards in `9b9aa5dfb` at 03:46. The integration `node-gates` and `review-chronology` rows are PASS, so I do not treat this as a failure. I flag it for the coordinator's records.

### F8. Blueprint prose and Lean mismatch: nit, non-blocking

Proof Step 4 still says Borel images follow "by Lusin–Souslin". The Lean proof instead proves measurability directly through continuous preimages on open domains, and the Lean-correspondence section states this. The mathematics is correct either way. The coordinator could optionally align Step 4's wording later.

### F9. Unused hypothesis: observation

The continuity hypothesis on `tangent` is bound with a leading underscore and never used. It is implied by the derivative identity and the smoothness of `p ∘ arc`. Its presence matches the source-level statement and does no harm.

## Not checked

- I did not run a full `lake build`, `--deep` or a milestone axiom audit (machine rules). I did not re-run the integration script.
- I did not re-review the statements of the frozen inputs GE-D1-* and GE-D4-*. They are audited, and I relied on their recorded statuses, reading only the Lean bodies the proof uses (F3 and F6).
- I did not line-by-line verify the Lean proofs of the private helpers. Their correctness is established by the compiler, and I judged their statements and how they compose.
- The package has no package-internal child frozen without its own statement review in this assignment; GE-S4-densityBox has two statement reviews.

## check-names

The result is recorded in the delivery messages, since a hash of this file cannot be embedded in the file itself.
