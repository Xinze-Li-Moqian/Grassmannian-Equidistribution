# Independent Expansion Review v2: `GE-S4-pair` (`currents`)

## Reviewer Provenance

- **Role / Stage:** independent `reviewer`, stage `expansion`
- **Package:** `currents`
- **Agent / Model / Effort:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / `default`
- **Task:** `task_1c4bebf21a7d`
- **Dispatch:** `ctx_44e13a679953`
- **Terminal / Session handle:** `structworker_db2c600e-5f1e-4f34-8276-880e31e32e2e`
- **Orca session ID:** `orca_session_id:e6e412d8-d2b3-4a8a-b1b1-4fd5eebfc3d8`
- **Independence:** Fresh review session; authored no code, blueprint text, or drafts in `currents`.
- **Date:** `2026-12-14`

## Verdict

| Node | Declaration | Proof Layout | Verdict |
| --- | --- | --- | --- |
| `GE-S4-pair` | `GrassmannianYangyang.orientationCoverIntersection` | `ok` | **PASS** |

## Reviewed Candidate and Checked Receipts

- **Candidate commit:** `17034533504b2e171e920b42a6e5c051b0500ec7` (`Publish currents-orientation-cover-expansion-v1 (GE-S4-density PASS, GE-S4-pair FAIL)`), incorporating the math orchestrator's revision at `8c43cdab4751e1c399cda059f22d97e0bee54b95` (`orchestrator: expansion GE-S4-pair`).
- **Working-tree verification:** `git diff 17034533504b2e171e920b42a6e5c051b0500ec7 -- blueprint/nodes/GE-S4-pair.md` returned empty prior to appending the Review log line, and `shasum -a 256 blueprint/nodes/GE-S4-pair.md` matched `28e8f6cde0774df0c34508a4db2201ffe9d5faaef7f3dc6a7601899bfcb85330`.
- **Proof-layout check:** `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-pair` exited `0`:
  - `ok GE-S4-pair: Proof layout as the sketch gate requires`
- **Frozen statement inspection:** Ran `check_blueprint.py --root ../blueprint --no-build --review <ID>` from `formalization_Yangyang` for `GE-S4-pair`, `GE-D2-cover`, `GE-D4-current`, `GE-D4-intersection`, and `GE-S4-domain` (all exited `0`, `[statement checked]`), and read the frozen Lean files `OrientationCoverIntersection.lean`, `IntersectionFundamentalDomain.lean`, `OrientationCover.lean`, `GeodesicCurrent.lean`, and `CurrentIntersection.lean`.

Committed blob hashes at `17034533504b2e171e920b42a6e5c051b0500ec7` (computed by `campaign_ops.py receipt-hashes --commit 17034533504b2e171e920b42a6e5c051b0500ec7 ...`):

- `28e8f6cde0774df0c34508a4db2201ffe9d5faaef7f3dc6a7601899bfcb85330` — `blueprint/nodes/GE-S4-pair.md`
- `d4e0b64ee142c4d8c667244181765d6358e3d0a86c75bd17d0e29a855fd97b3b` — `blueprint/nodes/GE-S4-domain.md`
- `f9b145c855a944f2e396f9aff598bf5a4dce8a49121b331e4aaebfbd7816940e` — `blueprint/nodes/GE-S4-Bonahon.md`
- `d005e5b47ccdbfe38d6a4ad62d9a534ccdf6ee057d8df369ad8763f37efc20de` — `blueprint/nodes/GE-D2-cover.md`
- `f2c71b5e0f853a2d5f204122c6e60665fc40ae3171dde708d36eac7a1809b13a` — `blueprint/nodes/GE-D4-current.md`
- `d4a505c1a5d89a3849fe262329134d5321084b73a5753d82dca0062621ea918d` — `blueprint/nodes/GE-D4-intersection.md`
- `207d4b9e4971d26f77e7fc225f8b8e0fc533869cfd0d35e91cc17959798eb5e9` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverIntersection.lean`
- `b4c6dad2e7fd32503695a6e1a5c112f9c2e05a8a20b389c5b05a49f94c22ff1b` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean`
- `51faa953b035226cece86e2ec07caf65d8d1571330818ee5f4fd919f4211eb14` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean`
- `763d08eae7c04bb2a66e15acefec2c100aa168fc4544bf35f23844af9dd0ad44` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeodesicCurrent.lean`
- `7c4b93cdc426cd27780f4f8d12ffa0cd5d9d02b76d090cb9f602ea0ab980ffc3` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentIntersection.lean`

Source file hash (`shasum -a 256`):

- `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` — `paper/sections/04-currents.tex` (reviewed lines 9–30 and 52–57).

## Resolution of v1 Findings (`currents-orientation-cover-expansion-v1.md`)

All three FAIL findings and all Required Revisions from v1 are resolved:

1. **v1 Finding 1 (Uncovered citations to `GE-S4-domain`) — RESOLVED:**
   - *Freeness on `linked`*: Step 2 now proves freeness of the diagonal `Γ`-action on `linked` directly from the unique crossing point in Klein coordinates, hyperbolic isometry of `deck`, equivariance of the crossing, compatibility with `e`, and freeness of the based deck action on `UniversalCover o`, plus upstairs freeness by injectivity of `j` (Step 1).
   - *Unique crossing point*: Step 2 constructs the unique transverse crossing directly from the determinant sign condition in `currentIntersection` via Klein coordinates `z ↦ 2z / (1 + |z|²)`.
   - *Upstairs transversal independence*: Step 3 proves upstairs transversal independence directly from countability of `FundamentalGroup Cover x` (Step 1), freeness of `upstairs` on `linked` (Step 2), `SFinite` + `Measure.map_prod_map`, and countable additivity on the Borel partition `U ∩ T_a⁻¹ V`. `GE-S4-domain` (`intersectionFundamentalDomain`) is now invoked **only downstairs** in Step 4, matching its frozen signature verbatim.
2. **v1 Finding 2 (Missing derivation of `ConnectedSpace Cover`, `SecondCountableTopology Cover`, `CompactSpace Cover`, Borel structure) — RESOLVED:**
   - Step 1 explicitly derives `ConnectedSpace Cover` (using `b ∉ H` to join the two points of the fiber over `o` and lifting paths in connected, locally path-connected `M`), `T2Space Cover`, `SecondCountableTopology Cover`, `CompactSpace Cover`, and the Borel measurable structure `borel Cover`.
3. **v1 Finding 3 (Missing `bD ⊆ linked`, `b² ∈ range j`, `SFinite`, bilinearity details) — RESOLVED:**
   - Step 2 proves `T_a(linked) = linked` for all `a` (including orientation-reversing `b`) using that `boundary a : circle ≃ₜ circle` permutes the two complementary arcs of the two deleted endpoints, combined with the endpoint compatibility hypothesis.
   - Step 4 explicitly establishes `Γ = H ⊔ bH`, normality of `H`, and `b² ∈ H`, and uses `T_b z = T_{b² j(γ)} q` for the `H`-orbit representative in `T_b D`.
   - Step 3 proves σ-compactness of `E`, hence σ-finiteness and `SFinite` of `.Regular` measures for `Measure.map_prod_map` (used in Steps 3 and 4).
   - Step 5 establishes closure of `Downstairs` under `+` and `(r : ℝ≥0∞) •` for `r : ℝ≥0` (including `r = 0`) and derives the four exact product-measure bilinearity equations evaluated on `D` using `SFinite`.

## Step-by-Step Verification (`GE-S4-pair`)

- **Source correspondence (`paper/sections/04-currents.tex:52–57`) & reuse map:** Faithfully expands `eq:double-intersection` (`i_{\widehat M}(J\alpha, J\beta) = 2 i_M(\alpha, \beta)`) and the descent of joint continuity, symmetry, and bilinearity to `i_M`. No reuse-map citations (`ml: []`).
- **Step 1 (Closed oriented surface and countable deck group):** Sound and complete. Loop/path/homotopy lifting for the 2-sheeted covering `projection = (orientationCover h).1` yields injectivity of `j`, `ConnectedSpace Cover`, `T2Space Cover`, `SecondCountableTopology Cover`, `CompactSpace Cover`, and `borel Cover`. Lifting the universal projection through `x` makes `Cover` a closed, connected, canonically oriented hyperbolic surface with no boundary or cusps, `χ(Cover) < 0` (angle-defect sum `πF - 2πV = -2πχ` with `3F = 2E_edges`), and full convex core (cocompactness). Discreteness of the fiber over `o` in the second-countable disk gives countability of `Γ`, `H`, and (by injectivity of `j`) `FundamentalGroup Cover x`.
- **Step 2 (Equivariance of crossing and freeness on `linked`):** Sound and complete. The Klein map `z ↦ 2z / (1 + |z|²)` fixes `S¹` and maps orthogonal circles `2 u · z = 1 + |z|²` to lines `u · w = 1`; the determinant condition in `currentIntersection` is equivalent to opposite open arcs / unique interior transverse crossing, continuous locally via ordered roots. Homeomorphism `boundary a` preserves separation into complementary arcs, giving `T_a(linked) = linked` for all `a` including orientation-reversing `b`. Local isometry of the universal projection and the Poincaré distance formula make `deck δ` a hyperbolic isometry on `disk` extending continuously to `boundary δ` on `circle`, giving equivariance of the crossing and freeness of `Γ` (and `FundamentalGroup Cover x`) on `linked`.
- **Step 3 (Upstairs transversal independence and Bonahon identification):** Sound and complete. Local compactness, second countability, and σ-compactness of `E` give `SFinite` for `.Regular` measures, justifying `Measure.map_prod_map` and the countable-partition proof of `m(U) = m(V)` for any two Borel upstairs transversals without assuming total finiteness. The transverse-chart correspondence and off-diagonal fiber-product identification match the conventions of `GE-S4-Bonahon` (Proposition 4.5, translation pp. 7–8) and identify `(currentIntersection upstairs).2 Dhat` with the finite, jointly continuous, symmetric Bonahon pairing embedded into `ℝ≥0∞`.
- **Step 4 (Index-two doubling and downstairs finiteness):** Sound and complete. From `Γ = H ⊔ bH`, `b² ∈ H`, `T_b(linked) = linked`, and freeness on `linked`, `D ⊔ T_b D` is a disjoint Borel upstairs transversal (`UpstairsDomain`). By `T_b`-invariance of `m = α.val.prod β.val` (via `Measure.map_prod_map` and `SFinite`), Step 3 yields `(currentIntersection upstairs).2 Dhat (J α) (J β) = m(D ⊔ T_b D) = 2 * pairing α β`. Downstairs application of `GE-S4-domain` (`intersectionFundamentalDomain`) to `h, o, e, ..., deck, boundary, action, α, β, D, D` matches its frozen signature exactly and gives `pairing α β ≠ ⊤`.
- **Step 5 (Descent of pairing laws and topology):** Sound and complete. `J` is continuous because `(geodesicCurrents action).2` and `(geodesicCurrents upstairs).2` induce the same vague topology on `Measure E`. Multiplication by `(2 : ℝ≥0∞)⁻¹` is continuous and cancels the factor `2`, transferring joint continuity and symmetry from Step 3 via `J × J`. Closure of `Downstairs` under `+` and `(r : ℝ≥0∞) •` (`r : ℝ≥0`, including `r = 0`) and the four `SFinite` product-measure identities evaluated on `D.val` match lines 83–87 of `OrientationCoverIntersection.lean` verbatim.
- **Sketch readiness:** Detailed enough for a Lean worker to write the sketch and formalize each step without consulting the paper.

## What Was Not Checked

- **External stub `GE-S4-Bonahon`:** `GE-S4-Bonahon` remains `status: statement-specified` (`external: true`) with no frozen Lean declaration yet; exact Lean signature matching against `GE-S4-Bonahon` could not be checked and will need verification once `GE-S4-Bonahon` is frozen.
- **No Lake build or proof compilation:** No `lake build`, sketch compilation, or provider proof experiments were run (out of scope for expansion review).
- **No `--check-names` run on external reports:** `GE-S4-pair.md` cites no external review reports or evidence packets in its Proof section.
