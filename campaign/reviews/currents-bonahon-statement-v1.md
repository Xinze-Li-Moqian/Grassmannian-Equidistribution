# Statement Review: `GE-S4-Bonahon` (`currents-bonahon-statement-v1`)

## Provenance & Candidate

- **Reviewer identity**: Dispatch `ctx_7e0596c3146d`, Task `task_150ad06f76e2`, terminal/session `structworker_142161bb-2ff3-463b-b896-b329d36537fb`
- **Configuration**: `antigravity` / Gemini 4 Neon (Medium) / `default`, role `reviewer`, stage `statement`
- **Independence**: Fresh review session; authored nothing in `currents` or `GE-S4-Bonahon`.
- **Package**: `currents`
- **Target node**: `GE-S4-Bonahon` (`external: true`, `variant: source`, `interface_version: 1`)
- **Lean declaration**: `GrassmannianYangyang.externalBonahon` in `GrassmannianYangyang.Frozen.Paper.ExternalBonahon`
- **Candidate commit**: `0fe4bf7fac5e2471310d955d01699800ed74e5ef`
- **Candidate blob hashes** (computed by `campaign_ops.py receipt-hashes --commit 0fe4bf7fac5e2471310d955d01699800ed74e5ef blueprint/nodes/GE-S4-Bonahon.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalBonahon.lean`):
  - `0564f997f0673c7a2c1bce57e0c0d9687c6d607fd845209fe7d937b1b995c578  blueprint/nodes/GE-S4-Bonahon.md`
  - `f0aac951fc90ac73d98ebd8b64af63166684871aee51ec1d728c9e6b95e70307  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalBonahon.lean`
- **Cited source PDF verified**: `/tmp/bonahon-ends-ctx.pdf` (Bonahon, *Ends of hyperbolic 3–manifolds, chapters IV–VI*, translated by I. Irmer, P. Przytycki, and S. Tapie; `shasum -a 256` = `254f7cee5368c264cba56741662f3f1c38ee33c91d87fc9403888f6dd9454219`, matching the SHA-256 recorded in `GE-S4-Bonahon.md`).
- **Date**: `2026-12-14`

## Verdict Summary

| Node | Scope | Verdict |
| --- | --- | --- |
| `GE-S4-Bonahon` | `statement` (external stub) | **PASS** |

## Mechanical Checks

1. **`check_blueprint.py --root ../blueprint --review GE-S4-Bonahon`** (run from `formalization_Yangyang`):
   - Exit code `0`, `[statement checked]`, complete explicit Lean print with zero elisions (`⋯`) and no fallback markers.
   - Statement inputs recorded status: `GE-D4-curve audited`, `GE-D4-intersection audited`.
   - Flagged operation: `divByZero: x / 0 = 0`. In `externalBonahon`, `/` appears only in `coshSq x y = (1 - (x.val * conj y.val).re) ^ 2 / ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))` for `x, y : D = Metric.ball (0 : ℂ) 1`. Since `‖x.val‖ < 1` and `‖y.val‖ < 1`, `(1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2) > 0` everywhere on `D × D`, so division by zero never occurs.
2. **`check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S4-Bonahon.md`** (run from `formalization_Yangyang`):
   - Exit code `1`: `1 of 4 name(s) unresolved: coshSq (line 45)` (with Lean probe note `error: import TauCeti.Analysis.Calculus.TangentCon`).
   - Assessment: `coshSq` is a local `let`-binding inside `externalBonahon` (line 26 of `ExternalBonahon.lean`), not a top-level Lean declaration, and is referenced in backticks in the prose of `GE-S4-Bonahon.md` line 45. This is a minor documentation formatting artifact, not a Lean statement defect.

## Source Quotations

From Bonahon, *Ends of hyperbolic 3–manifolds, chapters IV–VI* (Irmer–Przytycki–Tapie translation, `/tmp/bonahon-ends-ctx.pdf`):

- **§4.1 Definitions (p. 1)**: "Let $S$ be a surface of finite type without boundary, with negative Euler characteristic. We are interested in the set of homotopy classes of non–oriented homotopically nontrivial closed curves on $S$. To give a specific representative in each such homotopy class, it is convenient to equip $S$ with an arbitrary hyperbolic metric without cusps."
- **§4.1 Geodesic currents and weak topology (pp. 2, 4–5)**:
  - p. 2: "The convex core $C(S)$ of $S$, in the sense of §1.5, is the compact part of $S$ delimited by the closed geodesics corresponding to the ends of $S$. Denote by $\mathbb{P}C(S)$ the compact set in $\mathbb{P}(S)$ formed by the lifts of geodesics on $S$, which are completely contained in this convex core."
  - p. 2: "By definition, a *geodesic current* $\alpha$ on $S$ is a positive transverse invariant measure for the geodesic foliation $\mathcal{F}$, whose support is contained in $\mathbb{P}C(S)$."
  - p. 2: "To a given closed geodesic $\alpha$ on $S$ corresponds a compact leaf $\tilde{\alpha}$ of $\mathcal{F}$. We associate to it the geodesic current, which induces on each transverse manifold $V$ the Dirac measure at the point $V \cap \tilde{\alpha}$"
  - pp. 4–5: "let $G(\widetilde{S})$ be the manifold of non–oriented geodesics on the universal cover $\widetilde{S}$ of $S$. If $\widetilde{S}$ is identified with the hyperbolic plane $\mathbb{H}^2$, then $G(\widetilde{S})$ is diffeomorphic to the Moebius strip $(S^1_\infty \times S^1_\infty \setminus \Delta)/(\mathbb{Z}/2)$ ... The subset $GC(\widetilde{S})$ formed by geodesics contained in the preimage of the convex core $C(S)$ corresponds to $(\Lambda \times \Lambda \setminus \Delta)/(\mathbb{Z}/2)$, where $\Lambda$ is the limit set of $\pi_1(S)$ acting on $\widetilde{S} \cong \mathbb{H}^2$. Observing that the projection $\mathbb{P}(\widetilde{S}) \to G(\widetilde{S})$ is a submersion, we easily get that a geodesic current is the same thing as a $\pi_1(S)$–invariant measure on $G(\widetilde{S})$ whose support is contained in $GC(\widetilde{S})$. Moreover, the topology on $\mathcal{C}(S)$ corresponds to the classical weak topology on measures on a locally compact space."
- **Proposition 4.4 (p. 5)**: "The homotheties of the geodesic currents defined by closed geodesics on $S$ are dense in $\mathcal{C}(S)$."
- **Proposition 4.5 (pp. 7–8)**: "The function 'intersection number' defined on the set of closed geodesics on $S$ extends to a continuous symmetric bilinear mapping $i : \mathcal{C}(S) \times \mathcal{C}(S) \to \mathbb{R}^+$."
  - Proof, p. 7: "The geometric intersection number of two closed geodesics $\alpha_1, \alpha_2$ is equal to the number of triples $(x, \lambda_1, \lambda_2)$, where $x \in \alpha_1 \cap \alpha_2$ and $\lambda_1, \lambda_2$ are two distinct lines in $T_x(S)$ tangent to $\alpha_1, \alpha_2$ respectively."
  - Proof, p. 8: "Consider then the product measure $p_1^*(\alpha_1) \times p_2^*(\alpha_2)$ on $\mathbb{P}(S) \oplus \mathbb{P}(S) \setminus \Delta$. We define the intersection number $i(\alpha_1, \alpha_2)$ as the volume of this measure."

Citing paper (`paper/sections/04-currents.tex:20-29`): uses Bonahon's convention for ordered pairs of linked unoriented lines (self-crossings counted twice) and cites Propositions 4.4 and 4.5 for single-curve density and continuity, symmetry, and bilinearity of $i$.

## Explicit Review Questions

### (1) Faithfulness of the Klein-disk transversal, group, core, and weak topology

**Faithful.** Every component of the model accurately represents the setting of Bonahon §4.1:

- **Perpendicular foot and squared direction (`L`, `onLine`)**:
  - `L := {l : ℂ × ℂ // ‖l.1‖ < 1 ∧ ‖l.2‖ = 1 ∧ l.2 * conj l.1 = -l.1}`. Writing `l = (p, q)` with `q = v^2` (`‖v‖ = 1`), the relation `q * conj p = -p` is equivalent to `Re(v * conj p) = 0`, i.e., `p ⊥ v`. For `p ≠ 0`, `q = -p / conj p` is uniquely determined; for `p = 0` (diameters), `q = v^2 ∈ S¹` uniquely records the unoriented direction `±v`.
  - `onLine l z := q * conj (z - p) = z - p` holds iff `z - p ∈ ℝ · v`, i.e., `z ∈ D` lies on the open Klein chord with foot `p` and direction `±v`.
  - `L` is canonically homeomorphic to the open Möbius strip `E = {(a + b, a * b) | ‖a‖ = ‖b‖ = 1, a ≠ b}` via the explicit algebraic homeomorphism `Ψ : E ≃ₜ L`, `Ψ(s, π) = (s / 2, -π)` (since for `a, b ∈ S¹` with `a ≠ b`, the perpendicular foot is `(a + b)/2` and `((a - b) / |a - b|)^2 = -a * b`). Thus `L` is a faithful global model of `G(S̃)`, the space of unoriented hyperbolic geodesics (complete lifted transversal).
- **Hyperbolic metric and orientation (`coshSq`, `area`)**:
  - In the Klein disk `D`, `cosh d_Klein(x, y) = (1 - Re(x * conj y)) / sqrt((1 - ‖x‖^2)(1 - ‖y‖^2)) > 0`, so preserving `coshSq` on `D` is exact hyperbolic isometry (curvature `-1`, matching the Poincaré metric `2 * arsinh(‖z - w‖ / sqrt((1 - ‖z‖^2)(1 - ‖w‖^2)))` via `z ↦ 2z / (1 + ‖z‖^2)`).
  - Preserving `0 < area (y - x) (z - x)` selects orientation-preserving Klein isometries. This adds orientability of `S = D / Γ` as a hypothesis (strictly weaker than Bonahon's general statement, which allows non-orientable `S`, and matches the node's scope "on oriented surfaces").
- **Group and convex core (`Γ`, `d`, `a`, `Λ`, `core`)**:
  - Countable `Γ`, free action (`d b x = x → b = 1`), properly discontinuous action (`{b | (d b '' K ∩ K).Nonempty}.Finite` for compact `K`), and incidence compatibility (`onLine (a b l) (d b x) ↔ onLine l x`) ensure `S = D / Γ` is a complete connected orientable hyperbolic surface without boundary and `a` is the induced geodesic action on `L`.
  - `Λ = S¹ ∩ closure (range (fun b ↦ (d b o).val))` is the limit set of `Γ`. Because hyperbolic convexity in the Klein disk is Euclidean convexity, `core = {x : D | x.val ∈ closure (convexHull ℝ Λ)}` is the preimage of the convex core `C(S)`.
  - `(interior core).Nonempty` rules out elementary groups (`|Λ| ≤ 2`), forcing `|Λ| ≥ 3` and strictly positive hyperbolic area of `C(S)` (hence `χ(S) < 0` by Gauss–Bonnet).
  - Compact quotient of `core` (`∃ K, IsCompact K ∧ K ⊆ core ∧ ∀ x ∈ core, ∃ b, d b x ∈ K`) makes `Γ` convex-cocompact: `S` has no cusps (a parabolic fixed point in `Λ` would yield a non-compact cusp end in `core / Γ`) and has finite topological type (homeomorphic to the interior of the compact surface `C(S)`).
- **Current cone `C` and weak topology**:
  - Because `Λ ⊆ S¹` is closed and `S¹` consists of extreme points of `closedBall 0 1`, `closure (convexHull ℝ Λ) ∩ S¹ = Λ`. Hence a chord `l` satisfies `∀ x : D, onLine l x → x ∈ core` iff both its ideal endpoints lie in `Λ`, defining the closed subset `GC(S̃) ⊆ L`.
  - For a `Regular` measure `α` on the locally compact second-countable space `L`, `∀ᵐ l ∂α, l ∈ GC(S̃)` is equivalent to `supp(α) ⊆ GC(S̃)`.
  - `TopologicalSpace.induced (fun α : Measure L ↦ fun f : L →C_c ℝ ↦ ∫ l, f l ∂α) inferInstance` is the exact vague/weak topology of Bonahon pp. 2–3, 5 (and matches `GeodesicCurrent.lean`).

### (2) Strength of conclusions relative to Propositions 4.4 and 4.5

**No stronger than Propositions 4.4 and 4.5.**

- **Single-leaf neighborhood density (Proposition 4.4)**:
  - `closedLeaf l := ∃ b : Γ, b ≠ 1 ∧ a b l = l`. Because `d b` is orientation-preserving and fixed-point-free on `D`, it cannot reverse `l` (which would fix a point on `l`), so `d b` translates `l` nontrivially; `l` is a hyperbolic axis projecting to a closed geodesic on `S`, and its endpoints lie in `Λ` (so `l` stays in `core` and `leaf l ∈ C`).
  - `leaf l := Measure.count.restrict (lifts l)` assigns mass `1` to each distinct translate of `l`, matching Bonahon's transverse Dirac counting measure for a primitive closed geodesic (p. 2).
  - The conclusion `∀ α ∈ C, ∀ U ∈ 𝓝 α, ∃ (w : ℝ≥0) (l : L), 0 < w ∧ closedLeaf l ∧ leaf l ∈ C ∧ (w : ℝ≥0∞) • leaf l ∈ U` uses strictly positive weights `w > 0` (matching the proof of Prop. 4.4, p. 7, where `w = D⁻¹ > 0`) and holds even at `α = 0 ∈ C` (since `Γ` is non-elementary so at least one closed leaf exists, and scaling by arbitrarily small `w > 0` enters any weak neighborhood of `0`).
- **Intersection pairing (Proposition 4.5)**:
  - For any Borel fundamental set `W : Set D` (`MeasurableSet W` and unique orbit representative in `W`), two distinct Klein chords `q.1 ≠ q.2` cross in at most one point, and the crossing point varies continuously on the open crossing locus. Thus `X = {q : L × L | q.1 ≠ q.2 ∧ ∃ x ∈ W, onLine q.1 x ∧ onLine q.2 x}` is Borel measurable and is a Borel fundamental domain for the diagonal `Γ`-action on the off-diagonal Whitney sum `ℙ(D) ⊕ ℙ(D) \ Δ`, projecting bijectively onto `ℙ(S) ⊕ ℙ(S) \ Δ`.
  - On `C`, every `α ∈ C` is `Regular` on the locally compact second-countable space `L`, hence `SigmaFinite` and `SFinite`, so `α.prod β` is the genuine product measure, and `(α.prod β) X` is independent of the choice of Borel fundamental set `W` and equals Bonahon's volume `(p_1^* α × p_2^* β)(ℙ(S) ⊕ ℙ(S) \ Δ)` (p. 8).
  - Finiteness (`i α β ≠ ⊤`), symmetry (`i α β = i β α`), joint continuity on `C ×ˢ C` (`ContinuousOn`, which on finite `ℝ≥0∞` values is equivalent to continuity into `ℝ≥0`), and nonnegative bilinearity (additivity and `ℝ≥0`-homogeneity in each argument) match Proposition 4.5 exactly.
  - Closed-leaf agreement `i (leaf l) (leaf k) = Measure.count (X ∩ (lifts l ×ˢ lifts k))` counts ordered pairs of distinct crossing lifts over `W`, which is in bijection with Bonahon's ordered triples `(x, λ₁, λ₂)` with `λ₁ ≠ λ₂` (p. 7), counting transverse self-crossings twice and matching `paper/sections/04-currents.tex:20-22`.

### (3) Consumer usability (`GE-S4-pair`, `GE-S5-current`, `GE-S4-density`)

**All three consumers can use these exact binders and conclusions with no stub defect.**

- **Stub defects**: None. Universe polymorphism `{Γ : Type u}` accommodates `FundamentalGroup Cover x` and `FundamentalGroup M o`; all hypotheses are provable in the closed oriented setting of the consumers (`core = Set.univ`, compact `K` from finitely many evenly covered base charts, `d` obtained by conjugating `deck|_D` by the Poincaré-to-Klein radial isometry `Φ(z) = 2z / (1 + ‖z‖^2)`, `a` obtained by conjugating `action` / `upstairs` by `Ψ : E ≃ₜ L`, `(s, π) ↦ (s / 2, -π)`).
- **Internal consumer proof-sketch edits (not stub defects)**:
  1. **`GE-S4-pair` Step 1 & Step 3**:
     - Step 1 (or the entry to Step 3) needs the explicit conjugation from Poincaré `deck ∘ j` to Klein `d` via `Φ`, verification of `coshSq`, positive `area` preservation (from orientation-preservation of `j`), `core = Set.univ`, and conjugation of `upstairs` by `Ψ : E ≃ₜ L` to `a` with `onLine` equivariance.
     - Step 3's current prose passes through local foliation transversals in `ℙ(Cover)` and partitions of unity; with `externalBonahon` stated directly on `L` with `L →C_c ℝ` tests and a base fundamental set `W : Set D`, Step 3 simplifies to pushing forward currents along `Ψ`, constructing a Borel base fundamental set `W` from finitely many disjointized evenly covered charts of `Cover`, pulling back `X` via `Ψ × Ψ` to an upstairs linked-pair transversal `D_W`, and equating `m(D_W) = m(Dhat)` by the existing countable-partition argument.
  2. **`GE-S5-current` Step 1 (oriented / disconnected orientation-cover branch)**:
     - Same internal simplification: apply `externalBonahon` directly with `Γ := FundamentalGroup M o`, `d` via `Φ`, `a` via `Ψ`, orientation preservation from the section/orientation of `M`, `core = Set.univ`, and a Borel base fundamental set `W` from finitely many disjointized evenly covered charts of `M`; compare `(Ψ × Ψ)⁻¹(X)` with the supplied `D` via `GE-S4-domain`; and transfer neighborhood density on `L` to sequential density of primitive `closedCurveCurrent`s (`m = 1`) on `E` via `Ψ⁻¹` and a countable dense test family with compact-exhaustion cutoffs.
  3. **`GE-S4-density` Step 1**:
     - Same internal simplification: replace local foliation transversals and partitions of unity in `ℙ(Cover)` with direct transfer along `Ψ : E ≃ₜ L` and `Φ : D_Poincaré ≃ₜ D_Klein`, then extract the sequence and identify primitive classes in Step 2.

## What Was Not Checked

- No proof body was checked (`external: true` stub with `sorry`).
- No full Lake build, `--lean` proof check, or `--deep` axiom audit was run (out of scope for a statement review).
- Consumers (`GE-S4-pair`, `GE-S5-current`, `GE-S4-density`) were read for binder/conclusion compatibility only and were not edited or compiled.
