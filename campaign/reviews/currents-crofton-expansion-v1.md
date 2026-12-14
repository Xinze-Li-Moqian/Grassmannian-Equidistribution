# Currents · Crofton expansion v1 — expansion review

2026-12-13. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_c9ef2c96d051`, Dispatch `ctx_3413e124d64d`, session `orca_session_id:66ca2533-34e6-42d4-b210-834b6fdeab15`, terminal `structworker_a1c2f5ec-31ca-4dbb-8ad9-45033f53da6f`, assigning lead Run `run_9f77944b8d22` (lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).

## Per-node verdicts

- `GE-S4-crofton` (`GrassmannianYangyang.crofton`): **FAIL**

## Candidate receipt

```
commit 336e8680f124db1fc11faa7f96e18967492dd680
sha256 31bd9b4c1ef67af9124f19ec1811111ac4d846f55d032521e87fc886d1ef4b28  blueprint/nodes/GE-S4-crofton.md
sha256 0c1f4a15c9fbac32c2ca009d12a381906a7ca423d38a785bfebadc4cb4a65f10  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean
sha256 e821cb4a39a216717b98ebeb9c492d9440d75ef57b39decb8b6b6e33c68c9b75  blueprint/nodes/GE-S4-densityAngle.md
sha256 1bad2717b93ee9a6b995643038cd699ae8a2b4f1ad7a3724eb6899b681331c44  blueprint/nodes/GE-S4-actual.md
sha256 05e2efe56228dff3fbd12a6e5a4fe3e2d968ed8676ba56decfcbf823332354a3  blueprint/nodes/GE-S4-orbit.md
sha256 14a93ef3153787727e33d0ea0bde414a7f4e132ff2df18204d686b1f206bd0c2  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitalCurrent.lean
(computed by: campaign_ops.py receipt-hashes --commit 336e8680f124db1fc11faa7f96e18967492dd680 blueprint/nodes/GE-S4-crofton.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean blueprint/nodes/GE-S4-densityAngle.md blueprint/nodes/GE-S4-actual.md blueprint/nodes/GE-S4-orbit.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitalCurrent.lean)
```

Working-tree `blueprint/nodes/GE-S4-crofton.md` matched `31bd9b4c1ef67af9124f19ec1811111ac4d846f55d032521e87fc886d1ef4b28` before appending the verdict line.

Proof layout check:
- Ran `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-crofton`: exit code `0`, output `ok GE-S4-crofton: Proof layout as the sketch gate requires`.
- Matches `formalization_Yangyang/.lake/logs/currents-GE-S4-crofton-expansion-layout.log` (`sha256 e6e66d0765a913a409be9746893bf857220d51d3503202514c4639ff968ae1e8`).

## Finding-by-finding review

### Finding 1 (FAIL) — Restricted angular marginal and countable-arc gluing in Step 1 (`GE-S4-densityAngle`)

1. **Missing frozen contract and oriented/unoriented mismatch.** `GE-S4-densityAngle` is still `statement-specified` with no Lean declaration, and its blueprint statement only gives the unoriented crossing density $\frac{1}{\pi}\sin\theta\,d\theta\,ds$ on $(0,\pi)$ for a short arc. In the frozen `EndpointCurrent.lean` (`GE-D4-push`), however, the transverse law $\tau_2 : \mathrm{Measure}\; C(\mathbb{R}, \mathrm{disk})$ is a measure on **oriented** lifted unit-speed geodesics (whose pushforward under `ends : C(ℝ, disk) → E` already sums both orientations; locally $d\tau_2 = \frac{1}{2\pi}|\sin\theta|\,d\theta\,ds$ on $(0,\pi)\cup(\pi,2\pi)$, integrating to $2/\pi$). Step 1 asserts "It already adds the contributions of the two orientations of the second line" without bridging from the unoriented angle density on $(0,\pi)$ to the oriented transverse law $\tau_2$ on $C(\mathbb{R}, \mathrm{disk})$.
2. **Missing unique-crossing justification for countable additivity.** Step 1 claims: *"Use countably many short arcs on any complete first line and disjoint arclength restrictions to count each parameter once."* Partitioning $\mathbb{R} = \bigsqcup_{n \in \mathbb{Z}} [s_n, s_{n+1})$ into disjoint parameter intervals only partitions the **set of crossing lines** $c_2 \in C(\mathbb{R}, \mathrm{disk})$ into pairwise disjoint sets because under `NoConjugatePoints g` (`hg`), (i) every lifted $g$-geodesic $c_1 : \mathbb{R} \to \mathrm{disk}$ is injective and (ii) two distinct lifted $g$-geodesics intersect in at most one point, transversely, and do so if and only if their ideal endpoints are linked (`paper/sections/04-currents.tex:91–102`, `GE-S4-linked`). Without citing unique crossing and linkedness, disjoint parameter intervals do not yield disjoint crossing-line sets (they would count multiplicities rather than the $\tau_2$-measure of the crossing set).
3. **Borel-restricted marginal not exposed in `ℝ≥0∞`.** Step 2 applies Step 1 to the Borel subset $S = c_1^{-1}(W) \subseteq \mathbb{R}$ for an arbitrary Borel fundamental domain $W \subseteq \mathrm{disk}$, and evaluates the inner integral in `ℝ≥0∞` for the exact crossing predicate used by `GE-S4-actual`. Neither `GE-S4-densityAngle` nor Step 1 states this exact `ℝ≥0∞` restricted-marginal contract on the linked/transverse crossing set.

### Finding 2 (FAIL) — Crossing-point transversal, joint measurability, and open-to-Borel lift reduction in Step 2 (`GE-S4-actual`)

1. **Missing frozen contract and joint measurability for Tonelli.** `GE-S4-actual` is still `statement-specified` with no Lean declaration. Step 2 applies Tonelli's theorem (`Measure.prod_apply` on `τ₁.prod τ₂`) to the crossing set $X_W \subseteq C(\mathbb{R}, \mathrm{disk}) \times C(\mathbb{R}, \mathrm{disk})$ over a base fundamental domain $W \subseteq \mathrm{disk}$, and requires the exact `ℝ≥0∞` equality `(currentIntersection action).2 D α β = (τ₁.prod τ₂) X_W` for the existential witnesses `(τ₁, ends₁)` and `(τ₂, ends₂)` unpacked from `(endpointCurrent g p hp).2.2`. Neither `GE-S4-actual` nor Step 2 states **joint measurability** `MeasurableSet X_W` (which `Measure.prod_apply` requires alongside `SigmaFinite τ₂`, already supplied by `(endpointCurrent g p hp).2.1`).
2. **Unconstructed base Borel fundamental domain $W$.** `Crofton.lean` takes only the linked-pair transversal `D : Set (E × E)` as an argument; it does not take a base fundamental domain `W : Set disk`. Step 2 says *"Fix a Borel fundamental domain on the universal cover for the crossing point"* without constructing $W$ from `hp : IsCoveringMap p` and compactness/second-countability of $M$ (e.g., cover $M$ by finitely many evenly covered open sets $U_1, \dots, U_n$ with open injective sheets $V_k \subseteq \mathrm{disk}$ where $p(V_k) = U_k$, disjointify $A_k := U_k \setminus \bigcup_{j<k} U_j$, set $W_k := V_k \cap p^{-1}(A_k) \subseteq V_k$, and $W := \bigsqcup_k W_k$).
3. **Missing open-to-Borel reduction for the local-lift predicate `(endpointCurrent g p hp).1`.** In `EndpointCurrent.lean` lines 39–44, the local-lift predicate `lifted ν μ` asserts only:
   - `∀ᵐ y ∂μ, p y.1 = baseProjection g y.2`, and
   - `∀ V : Set disk, IsOpen V → InjOn p V → (μ.restrict (V ×ˢ univ)).map Prod.snd = ν.restrict (baseProjection g ⁻¹' (p '' V))`.
   It does **not** directly assert the pushforward identity on arbitrary Borel subsets $W_k \subseteq V_k$. Step 2 says *"Partition $W$ measurably inside countably many covering sheets, using local lift restrictions on those sheets"* without supplying the reduction: on each open injective sheet $V_k$ with Borel piece $W_k = V_k \cap p^{-1}(A_k)$ ($A_k = p(W_k) \subseteq p(V_k)$ Borel), evaluate `(μ.restrict (V_k ×ˢ univ)).map Prod.snd` on the measurable set `baseProjection g ⁻¹' A_k` and use `∀ᵐ y ∂μ, p y.1 = baseProjection g y.2` together with `InjOn p V_k` to equate `(V_k ×ˢ univ) ∩ Prod.snd ⁻¹' (baseProjection g ⁻¹' A_k)` with `W_k ×ˢ univ` up to a $\mu$-null set, giving $\mu(W_k \times \mathrm{univ}) = \nu(\mathrm{baseProjection}\; g^{-1}(A_k))$. Step 2 should also note measurability of `(c, s) ↦ (c s, geodesicFlow g s (initial c))` (from compact-open evaluation continuity and `Measurable initial`) and `SigmaFinite τ₁` (from `transverse`) when applying Tonelli to `τ₁.prod volume`.

### Finding 3 (PASS with readiness/metadata notes) — Marked-period orbital identification and mass evaluation in Step 3 (`GE-S4-orbit`, `GE-D4-mass`)

1. **Mathematical and type-level alignment of `GE-S4-orbit`.** The committed candidate `GrassmannianYangyang.orbitalCurrent` in `OrbitalCurrent.lean` matches `Crofton.lean` binder-for-binder (same `g, h, hg, o, e, p, hp, deck, boundary, γ, α`, same Poincaré disk distance and action compatibilities). Given `(closedCurveCurrent g o boundary).2 γ α.val`, it yields `(endpointCurrent g p hp).2.2 (Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure) α.val`. Because `symmetrizedOrbit` is a `ProbabilityMeasure` (`GE-D1-sym`), the total mass of the scaled measure is `Real.toNNReal γ.period`, and since `γ : MarkedOrbit g` satisfies `0 < γ.period`, its real value is `γ.period` (including repeated traversals and one-sided curves on nonorientable surfaces).
2. **Readiness and minor metadata notes.**
   - `GE-S4-orbit` is currently `statement-specified` (unfrozen); it must be statement-reviewed and frozen before `GE-S4-crofton` can be sketched.
   - Step 3 cites `[GE-D4-mass](GE-D4-mass.md)`, which is a transitive statement input via `GE-D4-L` rather than an explicit entry in `GE-S4-crofton`'s `proof_inputs` (similarly `GE-D4-push` and `GE-D1-sym` are unfolded transitively). Explicitly noting `0 < γ.period` (from `MarkedOrbit g`) and `0 ≤ ((area g).mass : ℝ)` ensures clean conversion between `ℝ≥0∞` and `ℝ`.

### Finding 4 (PASS) — Length evaluation and marked minimum in Step 4 (`GE-D4-length`, `GE-S5-exist`, `GE-L5.1`)

- Unfolding `currentLength g p hp action D α C hC = (Real.pi / 2) * ((currentIntersection action).2 D α C).toReal` and cancelling `(Real.pi / 2) * (2 / Real.pi) = 1` via `Real.pi > 0` yields both length conclusions immediately from Step 3's finite `ℝ≥0∞` masses.
- Note for the sketcher: `GrassmannianYangyang.crofton` quantifies directly over `γ : MarkedOrbit g` and concludes `currentLength ... = γ.period`; thus `GE-S5-exist` (`classMinimizer`) and `GE-L5.1` (`minimizingPeriod`) are not needed in the Lean proof term of `crofton` itself, and serve in Step 4 to justify that `γ.period` realizes the marked minimum $\ell_g(c)$ of every nontrivial free homotopy class (after aligning monodromy orientations between `Represents` and `g.represents`).

## Missing contracts required before a faithful sketch (exact mathematical wording)

To unblock a faithful sketch of `GrassmannianYangyang.crofton`, freeze `GE-S4-orbit` (already aligned in `OrbitalCurrent.lean`), expand Steps 1–2 of `GE-S4-crofton.md` as above, and freeze `GE-S4-actual` and `GE-S4-densityAngle` with the following exact contracts:

1. **Contract for `GE-S4-actual` (crossing-point transversal identity):**
   > Let $M$ be a closed, connected, smooth Riemannian surface with smooth metrics $g, h$ such that $g$ has no conjugate points, with basepoint $o \in M$, universal disk homeomorphism $e : \widetilde{M}_o \simeq_t \mathbb{D}$, covering map $p : \mathbb{D} \to M$ with $p \circ e = \mathrm{proj}$, $h$-distance equal to the curvature $-1$ Poincaré disk distance, and compatible deck, boundary, and endpoint-pair actions $(\mathrm{deck}, \mathrm{boundary}, \mathrm{action})$ of $\pi_1(M, o)$.
   > Let $\alpha, \beta \in \mathcal{C}(\mathrm{action})$ be geodesic currents realized by finite flow- and reversal-invariant measures $\nu_1, \nu_2$ on $S_g M$ via `(endpointCurrent g p hp).2.2`, with arbitrary representing oriented transverse measures and endpoint maps $(\tau_1, \mathrm{ends}_1)$ and $(\tau_2, \mathrm{ends}_2)$ satisfying `(endpointCurrent g p hp).2.1`.
   > Let $D \subseteq E \times E$ be a Borel fundamental domain for the diagonal $\mathrm{action}$ on linked pairs, and let $W \subseteq \mathbb{D}$ be a Borel fundamental domain for $p$ (i.e., $W$ is Borel measurable and for every $x \in M$ there is a unique $z \in W$ with $p(z) = x$).
   > Define the actual crossing set over $W$ by
   > $$X_W := \{(c_1, c_2) \in C(\mathbb{R}, \mathbb{D}) \times C(\mathbb{R}, \mathbb{D}) : (\mathrm{ends}_1(c_1), \mathrm{ends}_2(c_2)) \in \mathrm{linked} \;\wedge\; \exists s, t \in \mathbb{R},\; c_1(s) = c_2(t) \in W\}.$$
   > Then $X_W$ is Borel measurable in $C(\mathbb{R}, \mathbb{D}) \times C(\mathbb{R}, \mathbb{D})$ and
   > $$(\mathrm{currentIntersection}\;\mathrm{action}).2\; D\; \alpha\; \beta \;=\; (\tau_1 \otimes \tau_2)(X_W) \quad \text{in } \mathbb{R}_{\ge 0\infty}.$$

2. **Contract for `GE-S4-densityAngle` (restricted angular marginal for the oriented Liouville transverse law):**
   > Under the same disk model $(g, h, \mathrm{hg}, o, e, p, \mathrm{hp}, \mathrm{deck}, \mathrm{boundary}, \mathrm{action})$, let $(\tau_2, \mathrm{ends}_2)$ be any witness for `liouvilleCurrent g p hp C.val` (so `(endpointCurrent g p hp).2.1 (unnormalizedLiouville g) τ₂` and `τ₂.map ends₂ = C.val`).
   > For every unit-speed lifted $g$-geodesic $c_1 \in C(\mathbb{R}, \mathbb{D})$ with ideal endpoints $\mathrm{ends}_1(c_1) \in E$ (in particular for $\tau_1$-a.e. $c_1$ of any transverse law $\tau_1$) and every Borel subset $S \subseteq \mathbb{R}$,
   > $$\tau_2\bigl(\{c_2 \in C(\mathbb{R}, \mathbb{D}) : (\mathrm{ends}_1(c_1), \mathrm{ends}_2(c_2)) \in \mathrm{linked} \;\wedge\; \exists s \in S,\; \exists t \in \mathbb{R},\; c_2(t) = c_1(s)\}\bigr) \;=\; \mathrm{ENNReal.ofReal}\!\left(\frac{2}{\pi}\right) \cdot \mathrm{volume}(S).$$
   > (Equivalently, if `GE-S4-densityAngle` first states the short-arc density $\frac{1}{\pi}\sin\theta\,d\theta\,ds$ on $(0,\pi)$ and proves the Borel-restricted marginal on complete lifted $g$-lines as its exported theorem or second conclusion, the oriented-to-unoriented factor and unique-crossing countable additivity must be discharged there or explicitly supplied in Step 1 of `GE-S4-crofton` using `NoConjugatePoints g` and `GE-S4-linked`.)

## Evidence and limits

- Checked exact committed blobs at `336e8680f124db1fc11faa7f96e18967492dd680` (`blueprint/nodes/GE-S4-crofton.md`, `Crofton.lean`, `GE-S4-densityAngle.md`, `GE-S4-actual.md`, `GE-S4-orbit.md`, `OrbitalCurrent.lean`), frozen Lean sources (`EndpointCurrent.lean`, `LiouvilleCurrent.lean`, `UnnormalizedLiouville.lean`, `CurrentIntersection.lean`, `CurrentLength.lean`, `ClosedCurveCurrent.lean`, `GeodesicCurrent.lean`, `Represents.lean`, `ClassMinimizer.lean`, `MinimizingPeriod.lean`, `Area.lean`, `MarkedOrbit.lean`, `Liouville.lean`), blueprint input nodes (`GE-D4-L`, `GE-D4-length`, `GE-D4-curve`, `GE-D4-intersection`, `GE-D4-push`, `GE-D4-mass`, `GE-D1-sym`, `GE-S5-exist`, `GE-L5.1`), prior statement review `campaign/reviews/currents-crofton-statement-v1.md`, and source paper `paper/sections/04-currents.tex:1–250`.
- Verified proof layout with `check_blueprint.py --proof-layout GE-S4-crofton` and checked `GE-D4-length` with `check_blueprint.py --root ../blueprint --no-build --review GE-D4-length`.
- Per the task instructions, ran no Lake builds or Lean compilation. Expansion review only: no status change, freeze, or Git commit was performed.
