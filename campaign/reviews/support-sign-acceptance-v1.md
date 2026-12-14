# Support · Sign acceptance v1 — independent acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: claude / claude-opus-5-5 / medium.
Role: `reviewer`, stage: `acceptance`.
Task `task_b9c0fd89e5d1`, Dispatch `ctx_90ba5c8e77d5`, session `orca_session_id:aee6d898-d78f-4063-8a9c-0c20f5843d4e`.
Assigning Lead 5: Task `task_fabe2c10b51b`, Dispatch `ctx_45ed61a6f73b`, session `orca_session_id:7c3f5d93-bc13-4217-904b-c07ccbf3779b`.
Authored nothing in `support`.

## Per-node verdict

- `GE-S3-sign` (`GrassmannianYangyang.derivativeSign`): **PASS** (unconditional acceptance; `conditional_on` is empty, the only proof input `GE-S3-gap` is `accepted`, 0 external stubs).

## Candidate receipt

Immutable acceptance candidate:
`70ffbb6437b571329b95d08384afc0e046f9b01d`

```
commit 70ffbb6437b571329b95d08384afc0e046f9b01d
sha256 1a0f9a7f525ed1b3cec5da0a704e124459ee4c464deb43d6fddfdd19f6709a30  campaign/reviews/support-sign-integration.json
sha256 714796178943db02a0cebe5650f5afadd739b97869f5be705956c0246ab0a98b  blueprint/nodes/GE-S3-sign.md
sha256 75be96e47449b727e481ffc97e64f76c38634b341c7a7cf39f631500efb7b9a8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DerivativeSign.lean
sha256 21b8802e93959de06c4b543811c49a198f234e78e78bec327415cf47c2157fe5  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DerivativeSign.lean
(computed by: campaign_ops.py receipt-hashes --commit 70ffbb6437b571329b95d08384afc0e046f9b01d campaign/reviews/support-sign-integration.json blueprint/nodes/GE-S3-sign.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DerivativeSign.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DerivativeSign.lean)
```

I recomputed the four hashes independently; all match the brief. Before appending the acceptance Review log line, `git diff 70ffbb64 --` on the node file and both Lean modules was empty.

## Mechanical, chronology and axiom verification

- **Scoped integration manifest** (`campaign/reviews/support-sign-integration.json`): `verdict: "PASS"`, `nodes: ["GE-S3-sign"]`, `failed: []`, `conditional_on: {}`. The 14 non-skipped rows (`status`, `node-gates`, `lean`, `fingerprints`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`) are all PASS; `integration-baseline`, `consumer-uses`, `importers` are SKIP. The manifest was generated at `b09b362806febad781dd84ad52cd2854ece823a4`; the reviewed files are unchanged between that commit and the candidate.
- **`check_blueprint --lean GE-S3-sign --no-build`** (run in `formalization_Yangyang/`): `OK   GE-S3-sign: proved`. The only other lines are WARN lines about constitutional launch configurations elsewhere in the campaign, which do not concern this node.
- **Axiom probe** (scratch file `formalization_Yangyang/.lake/logs/SupportSignAcceptanceAxioms.lean`, `lake env lean`, one process):
  - `'GrassmannianYangyang.derivativeSign' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.derivativeSign' depends on axioms: [propext, Classical.choice, Quot.sound]`
  No `sorryAx` and no custom axioms.
- **Freeze and provider chronology**: the frozen module was created in `bf8634a` (2026-12-13 20:10). The node was frozen in `96bbe8f` (2026-12-13 20:43) after the statement review `ctx_ea8b13a4ec25`. `Provider/Paper/DerivativeSign.lean` was first added in `22b3318` (2026-12-14 04:44), which is after the freeze. The only change to the frozen module since `bf8634a` is `e8c3b60`: it adds `import GrassmannianYangyang.Provider.Paper.DerivativeSign` and replaces `by sorry` with `Provider.derivativeSign g o μ U J e κ F h`. The statement text is byte-identical, and the manifest's `fingerprints` row confirms `n1:00000000a520be06`.

## Statement fidelity (Frozen vs. `paper/sections/03-conjugate-points.tex:40-50`)

The paper (eq. `eq:gap`) gives, for almost every x and every θ∈J′, V Im F = −½∫csc²((θ−φ)/2)dμ_x ≤ −½, using that μ_x has mass one. It then says "By smoothness it holds everywhere along the orbit." The frozen theorem takes the following hypotheses:
- μ is admissible.
- U and J are open, e is a continuous section over U with base point condition, and W = turn(J, e(U)) is open and disjoint from supp μ.
- F represents the distributional sum 1 + 2Σ_{k≥1} μ-modes on W (`recOn F W`).
- κ is measurable and is the local disintegration of μ over U against normalized area, tested on continuous functions.

It concludes `(verticalDerivative o F (turn o θ (e x))).im ≤ -1/2` for every x∈U and θ∈J. This is the paper's pointwise conclusion after the smoothness upgrade. It matches the node's Statement and Conventions and is the same hypothesis bundle that the accepted `GE-S3-gap` uses, so the two compose directly. The bound is a constant and is not vacuous: the hypotheses are the gap hypotheses and do not force J or U to be empty.

**divByZero warning** (`check_blueprint --review GE-S3-sign`): the only division in the frozen statement is the real literal `-1/2`, whose denominator is the nonzero numeral 2, so totalization cannot affect the statement. The totalized `(Real.sin ((θ-φ)/2)^2)⁻¹` appears only in the consumed `GE-S3-gap` identity. The provider shows that it is harmless here: Step 1 proves that κₓ gives zero mass to the periodic preimage of q(J), so sin² is strictly positive κₓ-a.e. and the inverse is the genuine csc². Integrability and the bound ≥1 are proved under that a.e. hypothesis (`one_le_integral_inv_sinSqHalf`). Intended meaning confirmed.

## Provider proof (`Provider/Paper/DerivativeSign.lean`), line by line

Imports: frozen `GrassmannianYangyang` modules, `GrassmannianYangyang.Frozen.Paper.GapIdentity` (the accepted proof input), and Mathlib/TauCeti measure-theory files. There is no `GrassmannianEquidistribution.Paper.Section*` import and no wrapping of an original-library theorem. The two adaptation sources named in the node (`vertical_im_le_on_gap`, `im_herglotz_derivative_le`) are not referenced; their argument is reimplemented natively.

- **Helpers**: `sinSqHalf_periodic`, `sinSqHalfCircle` (lift to `AddCircle (2π)`), its continuity, and positivity away from 0. The positivity proof goes through `Real.sin_eq_zero_iff`, so the only zero of sin²(·/2) modulo 2π is 0. This is correct.
- **Step 2 comparison** `one_le_integral_inv_sinSqHalf`: G is open and contains q(θ), and κ-a.e. φ satisfies q(φ)∉G. The reciprocal is continuous on the compact set Gᶜ, hence bounded by some C, which gives integrability by `Integrable.of_bound` on the a.e. set. Pointwise a.e. 1 ≤ (sin²)⁻¹ comes from sin² ≤ 1 and positivity, and `integral_mono_ae` against the constant 1 on a probability measure finishes. If Gᶜ is empty, the a.e. hypothesis forces κ = 0, which contradicts κ being a probability measure; the generic proof handles this case automatically, matching the node's remark. This matches node Step 2.
- **Kernel infrastructure** `signPushKernel` (with `_apply`, `_markov`) and `local_bind_eq_restrict`: the local disintegration on continuous tests identifies `(m|U).bind η` with `μ|base⁻¹U` via `ext_of_forall_integral_eq_of_IsFiniteMeasure` on the compact bundle. This is node Step 1's "identifies the corresponding finite Borel measures", done correctly. The piecewise extension `r₁` only provides joint measurability, and `hrr` makes it agree with r on U.
- **`continuousOn_verticalDerivative`** (Step 3 helper): on W, F is `SmoothAtDirection`. In a centered angular frame, a C¹ chart representative gives a continuous fderiv, and the vertical derivative equals that fderiv applied to the rotation direction, locally via `hasDerivAt_rotate` and `eventually_rotate`. Hence the vertical derivative is continuous on W. This is correct.
- **`periodic_gap_ae_null`** (Step 1): from W ∩ supp μ = ∅ we get μ(W) = 0, and the bind identity gives a.e. x∈U, η_x-a.e. y∉W. Pulling back along r x gives κₓ-a.e. t with turn(t, e x) ∉ W. If q(φ) = q(s) with s∈J, then turn(φ, e x) = turn(s, e x) ∈ W. Normalized area and area have the same null sets (`Measure.ae_smul_measure_eq`). This is the stronger periodic null set that the node says is required, because the gap identity only gives κₓ(J) = 0.
- **Main theorem**: the proof fixes x∈U and θ∈J. It applies `gapIdentity` with K = {θ} and the full hypothesis bundle `H` (including `recOn`), then combines the a.e. identity, `him` (the imaginary part of −i/2·real is −½·real), and the ≥1 comparison into the a.e. bound on U. Continuity of y ↦ Im V F(turn θ (e y)) on U follows from the helper composed with the continuous `turn ∘ e` mapping U into W. A strict violation at x gives a nonempty open V ⊆ U with positive area (`g.area_open_pos`), but the a.e. bound makes V null, a contradiction. This is node Step 3, avoiding any uncountable intersection over θ.

The proof is genuine, native and complete, and it follows Steps 1–3 of `blueprint/nodes/GE-S3-sign.md`.

## Findings

- Blocking: none.
- Non-blocking: none affecting the verdict. The manifest's `commit` field (`b09b362…`) predates the candidate (`70ffbb6…`, which only adds the manifest). File hashes tie it to the reviewed blobs.

## Verdict

**PASS** — `GE-S3-sign` is accepted unconditionally (`conditional_on: []`).
