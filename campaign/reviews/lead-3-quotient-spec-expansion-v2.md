# Independent Expansion Review: `GE-S6-spec` v1 (Revised Canonical GR Quotient Route)

## Reviewer Provenance and Scope

- **Reviewer agent / model / effort:** `antigravity` / `Gemini 4 Neon (Medium)` (`gemini-4-neon-medium`) / `default`
- **Role / stage:** independent `reviewer` / `expansion`
- **Task / Dispatch / Session:** `task_e599270420b3` / `ctx_fcf997937050` / `orca_session_id:ced49a44-9acf-4ba9-a978-6f6f5d2b00c4`
- **Assigning lead source:** Lead 3 (`task_80c9e7134526` / `ctx_f4d29d705b5e`, `run:run_6736d41a99ff`)
- **Coordinator decision:** `a315` (`msg_0fcfbd916b5c`)
- **Independence:** Fresh session; authored no part of `GE-S6-spec` or package `special`.
- **Reviewed candidate:** `9ca790dbe9ba57e57828c3382b995da6b0f048e0` (`Lead 3: expand GE-S6-spec on the canonical GR quotient`)
- **Target node:** `GE-S6-spec` (interface v1, `status: statement-frozen`, `package: special`)

## Per-Node Verdict

| Node | Interface v | Scope | Candidate | Verdict | Edge-Removal Judgment |
| --- | --- | --- | --- | --- | --- |
| `GE-S6-spec` | 1 | `expansion` | `9ca790dbe9ba57e57828c3382b995da6b0f048e0` | **PASS** | Justifies coordinator removing direct `proof_inputs` edges `GE-S6-quotient` and `GE-S6-lift` after publication |

## Candidate Receipts

Computed at immutable candidate `9ca790dbe9ba57e57828c3382b995da6b0f048e0` by `campaign_ops.py receipt-hashes --commit 9ca790dbe9ba57e57828c3382b995da6b0f048e0 ...`:

| Path | SHA-256 at `9ca790dbe9ba57e57828c3382b995da6b0f048e0` |
| --- | --- |
| `blueprint/nodes/GE-S6-spec.md` | `f3aa6b7c6ee8b583ef2643cce81401a7f3cef28e5213267b54254b9aa81ee38a` |
| `blueprint/nodes/GE-X-GR-spec.md` | `331721b3bacae013adc1571bec05e312d4d3d4499b6faf34830606a58a17948f` |
| `blueprint/nodes/GE-X-GR-strip.md` | `a803d5c87300e301d481e216278d52f8bee40fd511a488fdddc242093dfe6e66` |
| `blueprint/nodes/GE-S4-hyp.md` | `2b551bbaae97ea6685640795fb204a6beb9addc5483998de3943182ed634ee0d` |
| `blueprint/nodes/GE-S6-quotient.md` | `62caada906d46805a39b2d34617ab595f2172c89fa6b017accb5304de6d01181` |
| `blueprint/nodes/GE-S6-lift.md` | `33ca2a1c8170d98cebedda654a619c157348da28f50140b8057da3ca54927fda` |
| `blueprint/nodes/GE-S6-convex.md` | `779e117daa0dfbc62e6c6bedd308999d51583a46dc26d988cf46979ab0891b56` |
| `blueprint/nodes/GE-S2-liouville.md` | `67ff569649613c39ab77bbf94e1c32f1c213a70949a20a74f0bf26c0a15158e2` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/QuotientSpecification.lean` | `23aa681a87b86447d023ae2d775f23f3b3c54636429ba82a78774d1f586dc17f` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRSpec.lean` | `d5baca4571aa149a76968dc89a776968a0fc6ff37c4507b1cdc6ad9818a11b4a` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRStrip.lean` | `54ee676095c0c8164770daa220a7e1015901992ce5a783adfca5e07acceebf13` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitBlocks.lean` | `fb042dcc15fac7ae07f6ed7580a4c23b00a6eb5e0cf999158dbc235eff5cd573` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean` | `1fd7af2ab40dbed6f8c47101a2f29c016a0f51954264f8eaced6818060932a5c` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean` | `99da1bf13e38c00e44c39611ce4bbccab8ec933755ac37d6b301976ea0720249` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StripQuotient.lean` | `9050cb5ed8240416a3921940f7ab1aa440a0db36026b6f343e101642b09291c8` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicFibreLift.lean` | `cc030947eacfe76676baac92e5350445844a34b48ac339b21286f7977e1b5c20` |
| `paper/sections/06-conclusion.tex` | `97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75` |

External source PDF checked:
- Gelfert–Ruggiero, `https://arxiv.org/pdf/1703.07455v2`: SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4` (matches the SHA-256 recorded in `GE-S6-spec.md`, `GE-X-GR-spec.md`, and `GE-X-GR-strip.md`).

Working-tree-only observation (NOT committed at `9ca790dbe9ba57e57828c3382b995da6b0f048e0`; separate gate):
- `formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/StableLeafRelation.lean` (`??` untracked in `git status`): working-tree SHA-256 `65a85302f649f933614625be7a6395f22e5bbdea0c52262b630303c1ccd45ee5`.

## Mechanical Gate Check

- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S6-spec` at candidate `9ca790dbe9ba57e57828c3382b995da6b0f048e0`:
  `ok GE-S6-spec: Proof layout as the sketch gate requires` (exit code 0).

## Finding-by-Finding Review (Candidate `9ca790dbe9ba57e57828c3382b995da6b0f048e0`)

### 1. Diff Comparison (Step 4 and Open Issues) vs Previous Version and Frozen Statement

At `9ca790dbe9ba57e57828c3382b995da6b0f048e0`, the only changes to `blueprint/nodes/GE-S6-spec.md` are in Step 4 and Open issues:

- **Previous Step 4** invoked `GE-S6-quotient` solely to obtain an auxiliary quotient with the same fibres so that `GE-S6-lift`'s interval/subsingleton premise held for `q`, and invoked `GE-S6-lift` solely to record absence of stationary points for GR Corollary 6.4.
- **Revised Step 4** replaces that detour with:
  1. Invoking the shared theorem `GrassmannianYangyang.Library.Dynamics.grRelated_iff_related` (implementing Steps 1–3 from `GE-X-GR-strip` and `GE-S4-hyp`) to identify the fibres of `q` with those of the canonical GR projection `χ : T₁M → T₁M/∼`, yielding a time-preserving conjugacy (homeomorphism from the compact canonical quotient to Hausdorff `X`).
  2. Supplying all hypotheses of GR Corollary 6.4 directly on the canonical GR quotient (and transporting them via the conjugacy), including nonsingularity via Proposition 4.8 flow boxes on the lifted quotient and the intertwining covering of Theorem 4.3 and Remark 4.9.
  3. Applying the frozen geometric specialization `GE-X-GR-spec` (`GrassmannianYangyang.externalGRSpec`) directly to the given `(ψ, q)` with the covering/surface data, surjectivity, time identity, and fibre equivalence from the shared theorem.
- **Revised Open issues** replaces the stale proposal-language ("Propose external GE-X-GR-spec ... For the GR quotient of GE-S6-quotient ... GE-S6-lift supplies absence of stationary points") with accurate references to the already-frozen stub `GE-X-GR-spec`, its recorded local-product caveat, Step 4's fibre identification and flow-box nonsingularity justification, and the internal equal-block specialization.
- **Frozen statement check (`QuotientSpecification.lean` at `9ca790dbe9ba57e57828c3382b995da6b0f048e0`):** `GrassmannianYangyang.quotientSpecification` takes `(hχ : surfaceEuler B M < 0)`, `(ho : Orientable IB M)`, the normal Jacobi no-focal-points hypothesis `hf`, covering data `(p, hp, hs)`, `(ψ : Flow ℝ X)`, `(q : C(S, X))`, and `(Function.Surjective q ∧ (∀ t z, q (Φ t z) = ψ t (q z)) ∧ (∀ v w, q v = q w ↔ related v w))`, and asks for a single periodic `(x, T > 0)` with `ψ T x = x` approximating `∫ f i (q z) ∂m₀` within `ε` simultaneously for all `i : Fin n`. Every hypothesis and conclusion of Step 4–6 matches this exact Lean signature.

**Result:** Pass; no discrepancy.

### 2. Fibre Equivalence (Steps 1–3) and `GrassmannianYangyang.Library.Dynamics.grRelated_iff_related`

- Comparing the exact `let`-bindings in `QuotientSpecification.lean` (lines 46–53) and `ExternalGRSpec.lean` (lines 42–52) at `9ca790dbe9ba57e57828c3382b995da6b0f048e0`:
  - `d`, `lifts`, and all ambient hypotheses (`g`, `p`, `hp`, `hs`, `hχ`, `ho`, `hf`) are identical in both frozen files.
  - `QuotientSpecification.lean` gives `q v = q w ↔ related v w`, where `related v w` is `∃ c b, lifts v c ∧ lifts w b ∧ (∃ C, ∀ t, d (c t) (b t) ≤ C) ∧ Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)`.
  - `ExternalGRSpec.lean` requires `q v = q w ↔ related v w`, where its local `related` predicate (the GR stable-leaf relation) is `(∃ c b, lifts v c ∧ lifts w b ∧ stable c b) ∧ ∀ c b, lifts v c → lifts w b → stable c b → ∃ C, ∀ t, d (c t) (b t) ≤ C` with `stable c b := ∀ u, Tendsto (fun t ↦ d (b u) (c t) - t) atTop (𝓝 (-u))`.
- Steps 1–3 of `GE-S6-spec.md` prove the equivalence between the GR stable-leaf relation and the project relation using only `GE-X-GR-strip` (`externalGRStrip`) and `GE-S4-hyp` (`auxiliaryHyperbolicModel`).
- **Working-tree observation (separate gate):** In the uncommitted working-tree file `formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/StableLeafRelation.lean` (SHA-256 `65a85302f649f933614625be7a6395f22e5bbdea0c52262b630303c1ccd45ee5`), `GrassmannianYangyang.Library.Dynamics.grRelated_iff_related` (lines 314–335) has the exact matching parameters and local `d`, `lifts`, `stable`, GR stable-leaf relation, and project relation definitions and concludes their pointwise equivalence for all `v w : UnitSphere g`, importing `AuxiliaryHyperbolicModel` (`GE-S4-hyp`) and `ExternalGRStrip` (`GE-X-GR-strip`). Formal publication and compilation of `StableLeafRelation.lean` remain a separate gate owned by Lead 2 / intake, independent of this expansion review of `GE-S6-spec`.

**Result:** Pass (modulo the separate publication gate for `StableLeafRelation.lean`).

### 3. Source-Side Quotient Identification and GR Corollary 6.4 Hypotheses (`1703.07455v2`)

Checked directly against `1703.07455v2` (SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`):

- **Standing surface hypotheses (Theorem A p. 3, §3 p. 9):** Closed, connected, smooth, orientable surface with `χ(M) < 0` gives genus `g ≥ 2` (`> 1`); the normal Jacobi condition `hf` gives absence of focal points.
- **Quotient identification (§4 p. 10, Theorem A pp. 3–4, Proposition 4.2 p. 10):** `χ : T₁M → T₁M/∼` is the quotient map for Definition 4.1 (the GR stable-leaf relation). Since `q : T₁M → X` is a continuous surjection with the same fibres (via `grRelated_iff_related`), `q` descends to a continuous bijection from the compact quotient `T₁M/∼` to the Hausdorff metric space `X`, hence a homeomorphism. The two flow-intertwining identities (`q ∘ Φ_t = ψ_t ∘ q` and `χ ∘ Φ_t = ψ^{GR}_t ∘ χ`) make it a time-preserving conjugacy.
- **Corollary 6.4 hypotheses (p. 28):**
  1. *Compact metric space:* Given for `X`; holds on `T₁M/∼` by Theorem A (p. 4), Theorem 4.3 (p. 11), and Remark 4.9 (p. 18).
  2. *Continuous flow:* Given for `ψ`; holds on `T₁M/∼` by Proposition 4.2 (p. 10), Theorem 4.3 (p. 11), and Remark 4.9 (p. 19).
  3. *Expansive:* Theorem 5.1(i) (p. 19).
  4. *Local product structure:* Theorem 5.1(iv) (p. 20), subject to the documented scope caveat in `GE-X-GR-spec` (see Finding 4).
  5. *Topologically mixing:* Theorem 5.1(vii) (p. 20).
  6. *Without singular (stationary) points:* Checked specifically against Proposition 4.8 (pp. 16–18), Theorem 4.3 (pp. 11, 18), and Remark 4.9 (pp. 18–19):
     - Proposition 4.8 constructs, around every lifted quotient point `χ̄(θ̄) ∈ X̄`, an open flow box `χ̄(A) = ⋃_{|t|<τ} ψ̄_t(χ̄(U))` homeomorphic to `(a, a') × (b, b') × (-τ, τ)` via `(r, s, t) ↦ ψ̄_t(h(r, s))` (p. 18). Hence for `x̄ = h(r, s) ∈ χ̄(U)` and `0 < |t| < τ`, `ψ̄_t(x̄)` has nonzero third (time) coordinate `t ≠ 0`, so `ψ̄_t(x̄) ≠ x̄`.
     - Theorem 4.3 and Remark 4.9 (pp. 18–19) give the covering map `Π : X̄ → X`, `Π(χ̄(θ̄)) = χ(π̄(θ̄))`, which intertwines `ψ̄_t` and `ψ_t` since `π̄ ∘ φ̃_t = φ_t ∘ π̄`.
     - Restricting the flow box around `x̄` to an open neighborhood `W ⊆ χ̄(A)` on which `Π` is injective (a covering sheet) and taking `0 < |t|` small enough that `ψ̄_t(x̄) ∈ W` gives `ψ_t(Π(x̄)) = Π(ψ̄_t(x̄)) ≠ Π(x̄)`. Thus no point of `T₁M/∼` is stationary.
- **Transport to `(X, ψ)`:** Conjugacy by a homeomorphism between compact metric spaces is uniformly continuous in both directions, transporting all dynamical properties (including nonsingularity and periodic specification, with metric tolerances transferred by uniform continuity) to `(X, ψ)`.

**Result:** Pass; all source citations, page anchors, and mathematical arguments match `1703.07455v2`.

### 4. Frozen Geometric Specialization `GE-X-GR-spec` and Local-Product Scope Caveat

- `GE-X-GR-spec.md` (at `9ca790dbe9ba57e57828c3382b995da6b0f048e0`) explicitly records in Open issues (lines 61–63) that the printed local-product definition on p. 19 of GR is defective (a small shift need not be unique) and that the restricted orbit statement alone does not establish the hypothesis needed by Thomas [44]; hence `GE-X-GR-spec` is frozen directly as the geometric specialization of Corollary 6.4 to the Section 4 quotient (`ExternalGRSpec.lean`).
- Revised Step 4 and Open issues of `GE-S6-spec.md` respect this scope caveat faithfully: they do not claim to deduce Thomas's local-product hypothesis from a weakened orbit definition, they apply `GE-X-GR-spec` directly to `(X, ψ, q)` once the fibre equivalence is matched via `grRelated_iff_related`, and Open issues points explicitly to `GE-X-GR-spec` for the local-product hypothesis record.

**Result:** Pass.

### 5. Quantifier Order and Block-Approximation Arithmetic (Steps 4–6 and Open Issues)

Checked against `ExternalGRSpec.lean` (lines 56–63), `OrbitBlocks.lean` (lines 20–24), and `GE-S6-spec.md` (Steps 4–6 and Open issues):

- **Quantifier order:** `ε > 0` → `δ > 0` (uniform continuity for the finite list `f_i` at `ε/3`) → `T_0 > 0` (from `externalGRSpec` at `δ`) → `T > max(T_0, δ)` and `L > 0` with `4B(T + δ)/L < ε/3` → `k ≥ 3` and `x_0, …, x_{k-1}` (from `GE-S6-convex` / `orbitBlocks` at `ν = q_* m_g`, `L`, `ε/3`) → `t_j = j(L + T)` (satisfying `t_{j+1} - t_j = L + T > T_0`) → final-prefix `n = k - 1 ≥ 2` of `externalGRSpec` yielding `r_0 = 0`, `|r_{j+1} - r_j| < δ`, `y : X`, `τ > 0`, `ψ_τ y = y`, `|τ - k(L + T)| ≤ kδ`, and `d_X(ψ_{t_j + r_j + t} y, ψ_t x_j) < δ` for `0 ≤ j < k`, `0 ≤ t ≤ L` (since `t_{j+1} - T_0 = t_j + L + T - T_0 ≥ t_j + L`).
- **Invariance of `ν = q_* m_g`:** Supplied by `GE-S2-liouville` (`liouvilleMemAdmissible`) and `q ∘ Φ_t = ψ_t ∘ q`.
- **Error bounds (Step 6):** Disjointness (`T - δ > 0`), internal gaps `≤ (k - 1)(T + δ)`, endpoint difference `|E - τ| ≤ T + |r_{k-1}| + kδ ≤ T + (2k - 1)δ`, total gap + endpoint error `≤ (kT + (3k - 2)δ)B ≤ 3kB(T + δ)`, normalization error `|I/τ - I/(kL)| ≤ B(T + δ)/L`, total `≤ 2ε/3 + 4B(T + δ)/L < ε`.

**Result:** Pass.

### 6. Justification for Removing `GE-S6-quotient` and `GE-S6-lift` from `proof_inputs`

- At `9ca790dbe9ba57e57828c3382b995da6b0f048e0`, `GE-S6-spec.md` deliberately retains `proof_inputs: [GE-S6-quotient, GE-S6-lift, GE-S2-liouville, GE-S6-convex, GE-X-GR-spec, GE-X-GR-strip, GE-S4-hyp]`.
- Under the revised expansion, neither `GE-S6-quotient` (`stripQuotient`) nor `GE-S6-lift` (`periodicFibreLift`) is invoked anywhere in Steps 1–6 or Open issues, and `ExternalGRSpec.lean` takes `(X, ψ, q)` directly without needing either node.
- The active proof inputs of the revised route are exactly `[GE-S2-liouville, GE-S6-convex, GE-X-GR-spec, GE-X-GR-strip, GE-S4-hyp]` (with `GE-X-GR-strip` and `GE-S4-hyp` consumed through Steps 1–3 / `grRelated_iff_related`).
- **Judgment:** The revised route **fully justifies** the coordinator removing the two direct edges `GE-S6-quotient` and `GE-S6-lift` from `GE-S6-spec`'s `proof_inputs` after this PASS is published.

## What Was Not Checked

- No full or partial `lake build` was run (excluded by assignment scope).
- `StableLeafRelation.lean` was inspected as an uncommitted working-tree file only; its Lean proof body and compilation are not certified by this expansion review and remain a separate publication/verification gate.
- Steps 1–3 were checked for exact interface compatibility with `QuotientSpecification.lean`, `ExternalGRSpec.lean`, and Step 4, rather than re-auditing their internal Riemannian geometry proofs from scratch.
- No Lean files, frozen statements, source files, or `proof_inputs` edges were edited.
