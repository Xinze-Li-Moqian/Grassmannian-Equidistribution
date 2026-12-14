# Statement Review: `angular-statement-v2`

## Provenance

- **Reviewer identity (Review log `<ID>`)**: `ctx_5850d6ea4704` (`$ORCA_TERMINAL_HANDLE` is `structworker_adf9a0b8-d61d-43a3-8f4c-267defaff5bb`, not a `term_` handle, so the Dispatch ID `ctx_5850d6ea4704` is the registered reviewer identity).
- **Agent / model / effort**: `antigravity` / `gemini-4-neon-medium` / `default`
- **Role / stage / package**: `reviewer` / `statement` / `angular`
- **Task / Dispatch / Session / Terminal**: `task_81c8d7d20518` / `ctx_5850d6ea4704` / `orca_session_id:007bd068-6110-47e9-b442-e9af5267dce2` / `structworker_adf9a0b8-d61d-43a3-8f4c-267defaff5bb`
- **Independence**: Confirmed. Recorded contributors to the package are `codex` (`codex/gpt-6.3-astra`); this reviewer authored nothing in the `angular` package and made no proof contribution.
- **Review date**: `2026-12-13`

## Reviewed Commit and File Hashes

Candidate commit: `1064461022842e4eb9baf6deae0ec77954cb577f` (`Prepare angular statement candidates for review`, on `formalize-thm11`, contained in `HEAD`). `git diff 1064461022842e4eb9baf6deae0ec77954cb577f -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-frame.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean` was empty before appending the review log lines.

Hashes pasted from `campaign_ops.py receipt-hashes --commit 1064461022842e4eb9baf6deae0ec77954cb577f blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-frame.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean`:

| Path | SHA256 |
| --- | --- |
| `blueprint/nodes/GE-S4-bigon.md` | `938791c1277cad63b27cec6ca6ec5455f4943a4026b3a7e4a173025bfc344171` |
| `blueprint/nodes/GE-S4-frame.md` | `0aa21a475945df6c050d488e287f1662def8900023473e2d55ca238d6db79c1f` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean` | `ac33e01b2923f607a12cba7664a0fa56a18f4fa1d8b79c871665031ceb65a2f5` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean` | `dc1b1d86bd7ce12f6ad448e98212b1e0b35d03932067b4beb4d951061e49f0c6` |

## Summary of Verdicts

| Node | Declaration | Mechanical `--review` | Verdict | Summary |
| --- | --- | --- | --- | --- |
| `GE-S4-bigon` | `GrassmannianYangyang.uniqueCrossing` | `[statement checked]`, exit 0, 0 elisions | **PASS** | Resolves the `angular-statement-v1.md` FAIL: adds embeddedness of both segments (`Topology.IsEmbedding`) and existence + uniqueness of the pair of intersecting lifts at the crossing up to a unique common deck transformation in any simply connected covering space. |
| `GE-S4-frame` | `GrassmannianYangyang.angularFrameError` | `[statement checked]`, exit 0, 0 elisions | **PASS** | Resolves the `angular-statement-v1.md` FAIL: removes the arbitrary-`F` hypothesis and concludes the existence of a finite smooth partition of unity subordinate to smooth local orthonormal frame charts with `O(d(p z, p w))` frame-determinant angle error (`|sin(θ - φ)|`) and vanishing integrated error uniformly over measures with area marginal `A₀`. |

---

## Node-by-Node Review

### 1. `GE-S4-bigon` — `GrassmannianYangyang.uniqueCrossing` — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-bigon` (run from the Lake directory) exited 0 (`[statement checked]`), zero elisions (`⋯`), zero printer failures/fallbacks. All 6 `statement_inputs` (`GE-D1-region`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`, `GE-D4-chi`) are `audited`. Checker flag: `Real.sqrt: √x = 0 for x < 0` (harmless because `z, w ∈ UnitSphere g` have `|dot z w| ≤ 1`, so `1 - dot z w ^ 2 ≥ 0`).
- **Resolution of `angular-statement-v1.md` FAIL**:
  - `angular-statement-v1.md` failed `GE-S4-bigon` because the Lean statement omitted embeddedness of each segment and uniqueness of the pair of intersecting lifts up to a common deck transformation (`paper/sections/04-currents.tex:270-272`).
  - Candidate `1064461022842e4eb9baf6deae0ec77954cb577f` adds all missing conclusions directly to the statement.
- **Source, Node & Consumer comparison**:
  - **Hypotheses and domain**: Closed, connected, smooth 2-manifold (`finrank ℝ B = 2`, `IsManifold 𝓘(ℝ, B) ∞ M`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `ConnectedSpace M`), `g : SmoothMetric B M`, `surfaceEuler B M < 0`, `NoConjugatePoints g`, `Short s` (`0 < s ∧ ∃ r > 3 * s, ∀ z w, p z = p w → ∀ a b ∈ Ioo 0 r, p (Φ a z) = p (Φ b w) → z = w ∧ a = b`). Under `NoConjugatePoints g`, `Short s` accurately captures `0 < s < inj_g(M)/3`.
  - **Embeddedness**: `segment v (t : Icc 0 s) := p (Φ t.val v)` with `Topology.IsEmbedding (segment z) ∧ Topology.IsEmbedding (segment w)` faithfully formalizes "each segment is embedded" (injective continuous map on compact `[0, s]` into Hausdorff `M`).
  - **Interior transverse crossing uniqueness**: `hits s z w = {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧ p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}` excludes endpoints and tangential coincidences; `(hits s z w).Subsingleton` formalizes "at most one transverse crossing".
  - **Common deck action for `GE-S4-short`**: For any `(a, b) : Icc 0 s × Icc 0 s` with `(a.val, b.val) ∈ hits s z w` and any simply connected covering `q : X → M` (`SimplyConnectedSpace X`, `IsCoveringMap q`, `Function.Surjective q`), defining `lifts c d := Continuous c ∧ Continuous d ∧ q ∘ c = segment z ∧ q ∘ d = segment w ∧ c a = d b`, the statement asserts `∃ c d, lifts c d ∧ ∀ c' d', lifts c' d' → ∃! e : X ≃ₜ X, q ∘ e = q ∧ e ∘ c = c' ∧ e ∘ d = d'`.
    - This is mathematically true (path lifting on contractible `[0, s]` gives `c, d` meeting at any preimage `x₀ ∈ q⁻¹(segment z a)`; for any other pair `c', d'` meeting at `(a, b)`, simple connectivity of `X` and the covering property of `q` yield a unique deck homeomorphism `e : X ≃ₜ X` with `q ∘ e = q` sending `c a` to `c' a`, hence `e ∘ c = c'` and `e ∘ d = d'` by uniqueness of lifts).
    - It matches `paper/sections/04-currents.tex:270-272` ("A crossing therefore specifies a unique pair of intersecting lifts of the two segments up to a common deck transformation, by lifting both at the crossing") and provides the exact common deck-action uniqueness needed by consumer `GE-S4-short` for any universal cover model `(X, q)`.
    - No conclusion is hidden in a hypothesis; no orientation assumption is improperly added.

---

### 2. `GE-S4-frame` — `GrassmannianYangyang.angularFrameError` — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-frame` (run from the Lake directory) exited 0 (`[statement checked]`), zero elisions (`⋯`), zero printer failures/fallbacks. All 8 `statement_inputs` (`GE-D1-angle`, `GE-D1-area`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-region`, `GE-D4-chi`) are `audited`. Checker flags: `divByZero: x / 0 = 0` (harmless: `ball ε` divides by `π * ε^2 > 0` on `𝓝[>] 0`) and `Real.sqrt: √x = 0 for x < 0` (harmless: `|dot z w| ≤ 1`).
- **Resolution of `angular-statement-v1.md` FAIL**:
  - `angular-statement-v1.md` failed `GE-S4-frame` because it assumed an arbitrary measurable `F` with an `O(d(p z, p w))` angle-error bound as a hypothesis instead of asserting the existence of the finite smooth orthonormal frame partition and its `O(ε)` error bound (`paper/sections/04-currents.tex:332-338`).
  - Candidate `1064461022842e4eb9baf6deae0ec77954cb577f` removes that hypothesis completely and proves the existence of the partition, smooth local orthonormal frames, angle-error bound, and integrated error limit as conclusions.
- **Source, Node & Consumer comparison**:
  - **Uniform ball mass**: `∃ C : ℝ, ∀ᶠ ε in 𝓝[>] 0, ∀ x : M, |(∫ y, ball ε x y ∂A₀) - 1| ≤ C * ε^2` matches `∫_M K_ε(x, y) dA_g(y) = 1 + O(ε^2)` uniformly in `x` (`paper/sections/04-currents.tex:327-331`).
  - **Existence of the smooth frame partition**: Asserts `∃ (n : ℕ) (U : Fin n → Set M) (φ : Fin n → M → ℝ) (e f : Fin n → M → S) (C r : ℝ)` with `0 < C`, `0 < r`, `∑ i, φ i x = 1`, `IsOpen (U i)`, `ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ (φ i)`, `0 ≤ φ i x`, `IsCompact (tsupport (φ i))`, `tsupport (φ i) ⊆ U i`, smooth sections `ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e i x).val) (U i)` and similarly for `f i`, orthonormal frame condition `∀ x ∈ U i, p (e i x) = x ∧ p (f i x) = x ∧ dot (e i x) (f i x) = 0` (unit norm is built into `UnitSphere g`), and Lebesgue-number/chart-margin condition `∀ x y, x ∈ tsupport (φ i) → d x y < r → y ∈ U i`. This exists on every closed smooth 2-manifold (including non-orientable surfaces) by compactness, local Gram-Schmidt frames, and smooth partitions of unity.
  - **Determinant equals absolute sine**: `angular i z w := |dot z (e i (p z)) * dot w (f i (p w)) - dot z (f i (p z)) * dot w (e i (p w))|`. When `p z, p w ∈ U i`, `(e i (p z), f i (p z))` and `(e i (p w), f i (p w))` are orthonormal bases of `T_{p z} M` and `T_{p w} M`. Writing `z = cos θ e_i(p z) + sin θ f_i(p z)` and `w = cos φ e_i(p w) + sin φ f_i(p w)`, the determinant is `cos θ sin φ - sin θ cos φ = sin(φ - θ)`, whose absolute value is `|sin(θ - φ)|`, independent of frame orientation.
  - **Uniform `O(ε)` angle error**: `∀ i z w, p z ∈ tsupport (φ i) → d (p z) (p w) < r → |angular i z w - sine z (T (p z) w)| ≤ C * d (p z) (p w)` accurately expresses that parallel transport changes the frame angle difference by `O(d(p z, p w))` uniformly across the finite family of compactly supported cutoffs.
  - **Uniform integrated error and consumer compatibility (`GE-S4-diff`)**: With `F z w := ∑ i, φ i (p z) * angular i z w` (for `ε < r`, `ball ε (p z) (p w) ≠ 0` and `φ i (p z) ≠ 0` forces `p z ∈ tsupport (φ i) ⊆ U i` and `p w ∈ U i`, so the integrand depends only on the smooth restriction of `(e i, f i)` to `U i`), the final conjunct `∀ δ > 0, ∀ᶠ ε in 𝓝[>] 0, ∀ ρ : Measure S, IsFiniteMeasure ρ → ρ.map p = A₀ → |total ρ T ε - ∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ρ ∂ρ| < δ` is uniform over all finite measures `ρ` with area marginal `A₀` (including singular conditional laws). All local helper definitions (`dot`, `sine`, `d`, `Transport`, `ball`, `kernel`, `total`) match frozen consumer `GrassmannianYangyang.angularDifferentiation` (`GE-S4-diff`) verbatim, and exposing `(n, U, φ, e, f)` gives `GE-S4-diff` the frame coordinates needed for the Fourier-series differentiation step.

---

## What Was Not Checked

- Proofs (both declarations are pre-freeze `sorry` stubs; no `--lean` proof check or `--deep` axiom audit was run).
- Lean statement of downstream consumer `GE-S4-short`, which is not yet frozen (`blueprint/nodes/GE-S4-short.md` has no Lean file yet); checked against its blueprint Statement, Proof outline, and source lines `paper/sections/04-currents.tex:274-286`.
