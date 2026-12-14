# Independent Acceptance Review: `GE-S1-nonpositive` (`special-nonpositive-acceptance-v1`)

## Provenance

- **Report path:** `campaign/reviews/special-nonpositive-acceptance-v1.md`
- **Package / target:** `special` / `GE-S1-nonpositive` (`GrassmannianYangyang.nonpositiveImplication`)
- **Role / stage:** `reviewer` / `acceptance`
- **Agent / model / effort:** Antigravity / Gemini 4 Neon (Medium) / default
- **Task / Dispatch:** `task_cd288bcba627` / `ctx_21857b571dcd`
- **Orca session:** `orca_session_id:3e6dc173-90b0-4afb-a5bc-1bf6706f1293`
- **Terminal handle:** `structworker_281db6df-f156-4dfe-8e9d-1d48faf34df3`
- **Review log identity:** `ctx_21857b571dcd`
- **Assigning lead:** Lead 6 (`run:run_458a0e90ef7b`, source Task `task_0ea9d6c105ee`, Dispatch `ctx_e7f43c5d0ffd`)
- **Independent copy address:** intake `dispatch:ctx_6b3063b291d6` (fallback paper coordinator `run:run_cef001381d97`)
- **Date:** `2026-12-14`
- **Independence:** Authored nothing in package `special` or `GE-S1-nonpositive` (contributors recorded at launch: `codex`).

## Verdict

| Node | Declaration | Conditional on external stubs | Verdict |
| --- | --- | --- | --- |
| `GE-S1-nonpositive` | `GrassmannianYangyang.nonpositiveImplication` | `GE-X-Han`, `GE-X-RHW`, `GE-X-liouville` | **PASS** (conditional) |

`GE-S1-nonpositive` is accepted **conditional on exactly the three registered external stubs `GE-X-Han`, `GE-X-RHW`, and `GE-X-liouville`** (proved modulo cited results frozen as `by sorry`; not complete and not eligible for audit while any stub remains).

## Reviewed Commits and Committed File Hashes

- **Candidate commit:** `bbd0e0ee5521afc8842de63b1e2bcdbf65e3ee48` (*Record linked integration for nonpositive curvature*)
- **Canonical link commit:** `b281bead0ebb4a15d451f9c6250504b71b5de016` (*Link GE-S1-nonpositive to Provider.nonpositiveImplication and mark it formalized*)
- **Provider commit:** `14709ced613cd5564486738a8a7865af47290404` (*Prove base rigidity in nonpositive curvature*)
- **Proof-input edges commit (`a329`):** `9e16181560b09623dd8133688380542649a0a487` (*GE-S1-nonpositive proof_inputs += GE-D1-area, -reverse, -sym, GE-D2-cover*)
- **Freeze commit:** `9c9471d899fa1d82830eaf0917b27479ebac2cc2` (*Freeze GE-S1-nonpositive after its independent statement review*)
- **Recorded fingerprint:** `n1:0000000002fddef4` (live equals recorded in `campaign/reviews/special-nonpositive-integration-v1.json`)

Committed blob SHA-256 hashes computed via `campaign_ops.py receipt-hashes --commit bbd0e0ee5521afc8842de63b1e2bcdbf65e3ee48`:

```text
commit bbd0e0ee5521afc8842de63b1e2bcdbf65e3ee48
sha256 9c0397b610a1ccc7a8b49b6cabecc99f386c87e83e6720eaa03197fc0d4ee756  campaign/reviews/special-nonpositive-integration-v1.json
sha256 b80e922d44d762c0434981737360ab5569a6ec814693cc1826aa5ab51f3d9a83  blueprint/nodes/GE-S1-nonpositive.md
sha256 7c90465061f491af58cb4c30deff27997406b221cce654c53e391026d55d2086  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NonpositiveImplication.lean
sha256 8f1e840f30678bef208379d33e9a703a38dfd4605519a692a8dc34b3eb95137f  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NonpositiveImplication.lean
sha256 87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex
sha256 cd5692bda302c8c56f1463892616651949b36398cd557529593540cbb13106fa  formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean
sha256 0528ac115bff1fa9896e8681d82bd3569e47f91b180cc5c2fca66e283c4a7ac8  blueprint/nodes/GE-X-Han.md
sha256 5e682253be198c81e72969bd250b86a31fce70bd37f27d781f917088a25e068d  blueprint/nodes/GE-X-RHW.md
sha256 a34c60e4bb364309aac89c1a11451fe8160e1e761e83c8564a2bb3d705819fae  blueprint/nodes/GE-X-liouville.md
```

Every file hash recorded in `campaign/reviews/special-nonpositive-integration-v1.json` (`file-hashes`) for `GE-S1-nonpositive.md`, the frozen module, the provider module, `paper/sections/01-introduction.tex`, and `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean` matches the candidate commit `bbd0e0ee5521afc8842de63b1e2bcdbf65e3ee48` byte-for-byte.

## Reused Mechanical Integration Evidence

Reused `campaign/reviews/special-nonpositive-integration-v1.json` (verdict `PASS`, `linters: true`, `build: false`):
- `status`: PASS (`GE-S1-nonpositive` formalized, conditional on `GE-X-Han`, `GE-X-RHW`, `GE-X-liouville`).
- `node-gates`, `lean` (`proved`), `fingerprints` (`n1:0000000002fddef4`), `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` (with linters), `joint-import`, `holes` (no `sorry`/`admit`/`axiom` outside frozen stubs), `config-pins`: all PASS.
- Checked `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S1-nonpositive.md ../campaign/reviews/special-rigidity-statement-v1.md`:
  - `OK ../blueprint/nodes/GE-S1-nonpositive.md: 5 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/special-rigidity-statement-v1.md: 8 name(s) resolved, 0 unresolved`
  - (Note: `campaign/reviews/special-research-expansion-v1.md` line 35 backticks a name from the separate `formalization/` tree rather than `formalization_Yangyang/`, which `GE-S1-nonpositive.md` itself avoids at commit `267f80df0` by citing the file path `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean:27–40`.)

## Finding-by-Finding Mathematical and API Review

1. **Source fidelity (`paper/sections/01-introduction.tex:102-113`) — PASS.**
   The paper states that combining Han (Theorem 1.1) and Rodriguez Hertz–Rodriguez Hertz–Wu (Theorem 1.1) yields uniqueness of Liouville measure among flow-invariant probabilities projecting to normalized area on closed surfaces of nonpositive curvature and negative Euler characteristic (passing to the orientation cover when necessary), and that in these cases every base-equidistributed sequence satisfies the Grassmannian equidistribution limit. `GrassmannianYangyang.nonpositiveImplication` takes a closed, connected, smooth 2-dimensional Riemannian manifold without orientability restriction, assumes `surfaceEuler B M < 0` and `∀ x : M, g.scalarCurvature x ≤ 0` (matching $K(x) \le 0$ since `scalarCurvature = 2 K` in dimension 2), and concludes `admissible g = {liouville g}` together with the Grassmannian equidistribution implication for every base-equidistributed sequence `a : ℕ → MarkedOrbit g`.

2. **Exact invariant-set ergodicity hypothesis passed from RHW to Han — PASS.**
   In `Provider/Paper/NonpositiveImplication.lean:98`, `externalRHW g h hk` is passed directly as the `herg` argument of `externalHan g o`. Both `ExternalRHW.lean:33-35` and `ExternalHan.lean:32-34` use the identical type `∀ A : Set S, MeasurableSet A → (∀ t : ℝ, (geodesicFlow g t) ⁻¹' A = A) → (liouville g : Measure S) A = 0 ∨ (liouville g : Measure S) A = 1`, matching the full-flow ergodicity convention in `GE-S1-nonpositive.md`.

3. **Admissible flow invariance and area projection — PASS.**
   Unfolding `admissible g` (`Admissible.lean`, `Paper/Admissible.lean:26-40`), any `hμ : μ ∈ admissible g` provides `hμ.flowInvariant : ∀ t : ℝ, μ.map (geodesicFlow g t) = μ` and `hμ.areaProjection : μ.map (baseProjection g) = areaProbability g`, which match `hinv` and `hbase` of `externalHan` verbatim. Reversal invariance is not needed by `externalHan`, matching the paper.

4. **Liouville membership — PASS.**
   The reverse inclusion `liouville g ∈ admissible g` is supplied directly by `liouvilleMemAdmissible g` (`GE-S2-liouville`, accepted; `Provider/Paper/NonpositiveImplication.lean:100`), completing set extensionality `admissible g = {liouville g}` on an oriented surface (`nonpositive_unique_oriented`).

5. **Connected orientation cover and tautological orientation — PASS.**
   When `¬ Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2))`, `Provider/Paper/NonpositiveImplication.lean:113-120` derives `hno : ¬ Orientable IB M` via `Fact.out (p := finrank ℝ B = 2)`, obtains `ConnectedSpace Mc` from `OrientationLift.connected hno`, `CompactSpace Mc` from `(OrientationCover.isProperMap_proj IB M).compactSpace`, `SecondCountableTopology Mc` from `OrientationLift.secondCountable B M`, and equips `Mc` with `borel Mc` and `BorelSpace Mc`. It then passes the tautological orientation `OrientationLift.canonical B M` to `nonpositive_unique_oriented`.

6. **Two-sheeted Euler identity in arbitrary universes — PASS.**
   `nonpositive_orientationCover_euler` (`Provider/Paper/NonpositiveImplication.lean:53-75`) lifts the target of the covering map to `ULift M` (`p : Mc → ULift M := fun x ↦ ⟨projection B M x⟩`), reconciling potentially distinct universes `{B : Type*}` and `{M : Type*}` where `Mc : Type (max u v)`. It proves `IsCoveringMap p`, finite fibers, and fiber cardinality `Nat.card (p ⁻¹' {y}) = 2` via `quotient B M` and `Fintype.card_units_int`, then combines `eulerChar_eq_mul_of_isCoveringMap` with `eulerChar_ulift` to obtain `surfaceEuler B Mc = 2 * surfaceEuler B M`, whence `surfaceEuler B Mc < 0` by `omega`.

7. **Scalar-curvature transport for the pullback metric — PASS.**
   Lines 124–130 apply `g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj (invertible B M) x` to transport `hk` pointwise from `M` to the pullback metric `OrientationLift.metric g` on `Mc`, yielding `∀ x : Mc, (metric g).scalarCurvature x ≤ 0`.

8. **Descent via `GE-L2.2` — PASS.**
   Lines 131–132 apply `(orientationDoubleCover g).2.2.2.2` (`GE-L2.2`, audited) to `nonpositive_unique_oriented (metric g) (canonical B M) hχ hk_cover`. Since `(orientationCover g).2.2.1 = OrientationLift.metric g`, the fifth conjunct of `orientationDoubleCover g` directly descends `admissible (metric g) = {liouville (metric g)}` to `admissible g = {liouville g}`.

9. **Line limit for the original sequence via `GE-S3-project` and original projection correspondence — PASS.**
   Line 133 returns `⟨hu, fun a ha ↦ (projectUnique g hu a ha).2⟩` (`GE-S3-project`, accepted), giving `ProjectedEquidistributed a (lineProjection g) (lineProbability g)` for the original sequence `a` with unchanged periods and ordering. Verified `Provider/Paper/ProjectUnique.lean` and `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean:27-40`: the Lean correspondence in `GE-S1-nonpositive.md` accurately describes this fixed-metric projection argument.

10. **Approved four proof-input edges (`a329`) — PASS.**
    Commit `9e1618156` added `GE-D1-area`, `GE-D1-reverse`, `GE-D1-sym`, and `GE-D2-cover` to `proof_inputs` of `GE-S1-nonpositive`. All four are accepted frozen definitions required by the provider's imports (`OrientationDoubleCover` and `ProjectUnique`) and pass `import-closure` and `node-gates`.

11. **Exact scope of conditional dependencies — PASS.**
    The proof depends on exactly three registered `external: true` stubs and no other `sorry`, `admit`, or axiom:
    - `GE-X-Han` (`GrassmannianYangyang.externalHan`): statement-frozen, owner-checked PASS (`campaign/reviews/owner-citation-check-v1.md`) and independently statement-reviewed PASS (`campaign/reviews/literature-cleared-statement-v1.md`). Faithfully encodes Han Theorem 1.1 on a closed oriented surface.
    - `GE-X-RHW` (`GrassmannianYangyang.externalRHW`): statement-frozen, owner-checked PASS (`campaign/reviews/owner-citation-check-v1.md`) and independently statement-reviewed PASS (`campaign/reviews/literature-cleared-statement-v1.md`). Faithfully encodes the smooth case of RHW Theorem 1.1.
    - `GE-X-liouville` (`GrassmannianYangyang.externalLiouville`): statement-frozen, independently statement-reviewed PASS (`campaign/reviews/GE-X-liouville-statement.md`), reached transitively via `GE-S2-liouville` (`liouvilleMemAdmissible`).

12. **Provider chronology and code quality — PASS.**
    Verified from `git log --stat`: statement review (`66297b427`) → freeze (`9c9471d89`) → expansion review (`47323cf87`) → provider first committed (`14709ced6`) → proof-input edges `a329` (`9e1618156`) → Lean correspondence citation (`267f80df0`) → canonical link (`b281bead0`) → integration manifest (`bbd0e0ee5`). The frozen module changed only by importing and calling the provider. The provider is concise (135 lines), cleanly decomposed with private helpers, and passed quality checks with linters.

## What Was Not Checked

- Did not run a Lake build, `remote_verify.py`, or `--deep` axiom audit (reused committed scoped integration evidence `campaign/reviews/special-nonpositive-integration-v1.json`, as instructed).
- Did not recursively grep Mathlib or TauCeti.
- Did not re-verify the external arXiv/PSU PDFs directly (already verified in `campaign/reviews/owner-citation-check-v1.md`, `campaign/reviews/literature-cleared-statement-v1.md`, and `campaign/reviews/GE-X-liouville-statement.md`).
