# Currents · Endpoint push and intersection v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_06642e28f252`, Dispatch `ctx_22f2fcac1d34`, session `orca_session_id:78c678c8-a930-422d-9171-339833450162`, terminal `structworker_cf1f6cf7-e251-4884-9234-da3ef8401573`, assigning lead Run `run_9f77944b8d22` (source lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).

## Per-node verdicts

- `GE-D4-push` (`GrassmannianYangyang.endpointCurrent`): **PASS**
- `GE-D4-intersection` (`GrassmannianYangyang.currentIntersection`): **PASS**

## Candidate receipt

```
commit 677ec72824495f5fc007d7cee32c5a603243fb51
sha256 ba82dd5daca6456e5cb9fac12246884086bbbaca1f584a789bf883fb71687753  blueprint/nodes/GE-D4-push.md
sha256 ec11ab1c9b64dbee88cc2d3a1ea1226cb3a058822167c554d97ee33fcdcc99e4  blueprint/nodes/GE-D4-intersection.md
sha256 f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean
sha256 7c4b93cdc426cd27780f4f8d12ffa0cd5d9d02b76d090cb9f602ea0ab980ffc3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentIntersection.lean
(computed by: campaign_ops.py receipt-hashes --commit 677ec72824495f5fc007d7cee32c5a603243fb51 blueprint/nodes/GE-D4-push.md blueprint/nodes/GE-D4-intersection.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentIntersection.lean)
```

Working-tree blobs of all four candidate files matched `677ec72824495f5fc007d7cee32c5a603243fb51` (`git diff` empty before appending the two verdict lines).

Validated print logs (checked via `check_blueprint.py --check-print`):

```
OK formalization_Yangyang/.lake/logs/currents-GE-D4-push-review.log: 9866 bytes uncompressed, sha256 1824ae636139f776a6db50f279e21c82c87e568d0e44537b69377079b4d838cc; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/currents-GE-D4-intersection-review.log: 18468 bytes uncompressed, sha256 62b138853fc073102488741eff035e48a70e5733f60dcdf77f3b8e1648fc2420; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Source passages

- `overleaf/sections/04-currents.tex:20-27`:
  "Let $g\in\mathcal N$ and let $\nu$ be a finite measure on $S_gM$ invariant under the flow and reversal. Its local lift to $S_g\widetilde M$ assigns to each lift of an evenly covered set the mass of that set. We use the transverse measure on oriented lifted $g$-geodesics whose product with arclength in flow boxes is this local lift. Denote its pushforward to unordered ideal endpoint pairs by $\mathcal C_g(\nu)$, adding the masses of both orientations."
- `paper/sections/04-currents.tex:104-117`:
  "Let $\nu$ be a finite measure on $S_gM$ invariant under the flow and reversal. Lift it locally to $S_g\widetilde M$, with the same mass on each lift of an evenly covered set. In flow boxes the lifted measure is the product of a transverse measure and arclength $dt$, by translation invariance. These transverse measures agree under transport and define a measure on actual oriented lines. Indeed, the lifted flow acts freely and properly, since a segment with both ends in a compact set has bounded time by minimization. Forget orientation, adding the two transverse measures, and push forward by the endpoint map. Denote the resulting current by $\mathcal C_g(\nu)$."
- `overleaf/sections/04-currents.tex:10-14`:
  "Two pairs are \emph{linked} if their four endpoints alternate. Following Bonahon \cite[Section~4.2]{Bonahon}, we define $i(\alpha,\beta)$ as the $\alpha\otimes\beta$ mass of a Borel fundamental domain for the diagonal deck action on \emph{ordered} pairs of linked unoriented lines."
- `paper/sections/04-currents.tex:13-22`:
  "Call two pairs \emph{linked} if their four endpoints alternate. The intersection $i(\alpha,\beta)$ is the mass for $\alpha\otimes\beta$ of \emph{ordered} pairs of linked unoriented lines modulo the diagonal deck action. Equivalently, restrict the product to a Borel fundamental domain on linked pairs. In the hyperbolic plane each such pair has a unique crossing, so one may use a fundamental domain for the crossing point. This is Bonahon's convention \cite[proof of Proposition~4.5]{Bonahon}. In particular a transverse self-crossing contributes twice to $i(c,c)$."

## Finding-by-finding review

### GE-D4-push (`GrassmannianYangyang.endpointCurrent`) — PASS

Compared the elaborated type and full definition body in `currents-GE-D4-push-review.log` (lines 1–133, 0 elisions) against `overleaf/sections/04-currents.tex:20-27`, `paper/sections/04-currents.tex:104-117`, `blueprint/nodes/GE-D4-push.md`, and frozen/audited inputs `GE-D4-current`, `GE-D1-region`, `GE-D1-flow`, `GE-D1-reverse`, `GE-D1-base`, `GE-D1-metric`, `GE-D1-sphere`.

- **Three-projection interface and carrier alignment.** `endpointCurrent g p hp` returns a triple of predicates `(lifted, transverse, graph)` parameterized by a smooth metric `g : SmoothMetric B M` and a universal-disk covering `p : C(Metric.ball (0 : ℂ) 1, M)` with `IsCoveringMap p`. The target endpoint-pair type `E := {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}` is definitionally identical to the carrier of `GE-D4-current` (`geodesicCurrents`). On `C(ℝ, disk)`, both the type and body install `borel C(ℝ, disk)` (the Borel σ-algebra of the compact-open topology), which is standard Borel and makes joint evaluation `(c, t) ↦ c t` continuous and Borel measurable.
- **Projection 1 (`lifted`) — full sheet restrictions.** A measure `μ : Measure (disk × UnitSphere g)` satisfies `lifted ν μ` iff (a) `∀ᵐ y ∂μ, p y.1 = baseProjection g y.2` (so `μ` is supported on the fiber-product model of `S_g \widetilde M`, which is closed and Borel), and (b) for every open `W : Set disk` with `InjOn p W`, `(μ.restrict (W ×ˢ univ)).map Prod.snd = (ν : Measure (UnitSphere g)).restrict (baseProjection g ⁻¹' (p '' W))`. Since `p` is an open covering map, `p|_W : W → p '' W` is a homeomorphism and this enforces full mass on every injective sheet with no normalization factor, uniquely characterizing the local lift on the countable open cover of `disk`.
- **Projection 2 (`transverse`) — actual oriented continuous lifted lines and first closest-point time origin.** A measure `τ : Measure C(ℝ, disk)` satisfies `transverse ν τ` iff `SigmaFinite τ` and there exists a measurable `initial : C(ℝ, disk) → UnitSphere g` such that:
  1. For `τ`-a.e. `c`, `∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t (initial c))`, so `c` is an actual continuous lifted unit-speed oriented `g`-geodesic (with `initial c` uniquely determined as its velocity at `t = 0`);
  2. For `τ`-a.e. `c`, `∀ t : ℝ, ‖(c 0).val‖ ≤ ‖(c t).val‖ ∧ (‖(c 0).val‖ = ‖(c t).val‖ → 0 ≤ t)`, fixing `t = 0` to the earliest global minimizer of `t ↦ ‖c(t)‖` and thereby selecting a unique representative of each time-shift class;
  3. `lifted ν ((τ.prod volume).map (fun z ↦ (z.1 z.2, geodesicFlow g z.2 (initial z.1))))`. Because `volume : Measure ℝ` is `SFinite`, `τ.prod volume` is the true product measure (never hitting Mathlib's non-`SFinite` zero fallback), and the evaluation-flow map is measurable (continuous evaluation + measurable `initial` + continuous `Flow`), so `Measure.map` never hits the non-`AEMeasurable` zero fallback. Thus `τ ⊗ dt` pushes forward to the full local lift `lifted ν`.
- **Projection 3 (`endpointCurrent.2.2`) — invariance requirements and single unordered push.** The graph predicate on `(ν : FiniteMeasure (UnitSphere g))` and `(α : Measure E)` requires `NoConjugatePoints g`, reversal invariance `(ν : Measure (UnitSphere g)).map (reversal g) = ν`, flow invariance `∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν`, and the existence of `τ` and measurable `ends : C(ℝ, disk) → E` such that `transverse ν τ`, `∀ᵐ c ∂τ, ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧ Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val`, and `τ.map ends = α`. Because `ends c : E` forces the unordered pair `{a, b}` of limits to lie on `S¹` with `a ≠ b` (by uniqueness of monic quadratic roots in `ℂ`), and because `τ` carries both oriented lifts separately in `C(ℝ, disk)`, pushing `τ` once through `ends` sums both orientations (and any multiple actual lines sharing the same endpoints) without double-counting or dropping a factor of 2. Existence of `τ` and Radon/`Γ`-invariance of `α` are intentionally left as proof obligations (`GE-S4-lift`, `GE-S4-radon`). The consumer-use block in `GE-D4-push.md` elaborates downstream per the validated log.

No defects found.

### GE-D4-intersection (`GrassmannianYangyang.currentIntersection`) — PASS

Compared the elaborated type and full definition body in `currents-GE-D4-intersection-review.log` (lines 1–297, 0 elisions) against `overleaf/sections/04-currents.tex:10-14`, `paper/sections/04-currents.tex:13-22`, `blueprint/nodes/GE-D4-intersection.md`, and frozen input `GE-D4-current`.

- **Projection 1 (`linked : Set (E × E)`) — determinant alternation test.** Using `det z w := z.re * w.im - z.im * w.re`, a pair `x : E × E` belongs to `linked` iff there exist `a, b, c, d : ℂ` on the unit circle with `(a + b, a * b) = x.1.val`, `(c + d, c * d) = x.2.val`, and `det (b - a) (c - a) * det (b - a) (d - a) < 0`. Because `x.1, x.2 : E` already enforce `a ≠ b` and `c ≠ d`, and a line meets `S¹` in at most two points, the strict negative sign of the product holds iff `c` and `d` lie in the two opposite open half-planes bounded by the line through `a` and `b` — equivalently, all four endpoints `a, b, c, d` are strictly distinct and alternate cyclically on `S¹`. The test is invariant under swapping `a ↔ b` (both determinants negate) and `c ↔ d` (factors swap), and symmetric in `(x.1, x.2)`. Since `linked ⊆ E × E` consists of *ordered* pairs of unoriented endpoint pairs, both `(x₁, x₂)` and `(x₂, x₁)` belong to `linked`, so a transverse self-crossing counts twice.
- **Projection 2 — Borel transversal, ordered product mass, and `ℝ≥0∞` range.** The transversal argument `D` has subtype `{S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧ ∀ e : E × E, e ∈ linked → ∃! z : E × E, z ∈ S ∧ ∃ a : Γ, z = (action a e.1, action a e.2)}`. Since `E` is second-countable and `BorelSpace`, `MeasurableSet S` is exact Borel measurability in `E × E`, and the `∃!` clause asserts that `S ⊆ linked` meets every diagonal `Γ`-orbit in `linked` in exactly one point. For `α, β : (geodesicCurrents action).1`, the output is `(α.val.prod β.val) D.val : ℝ≥0∞`. Because `E` is locally compact and second-countable (`SigmaCompactSpace`) and `Measure.Regular` implies `IsFiniteMeasureOnCompacts`, `β.val` is `SigmaFinite` and hence `SFinite`, so `Measure.prod` computes the true product measure `α ⊗ β` without hitting Mathlib's non-`SFinite` zero fallback. Returning extended nonnegative mass `ℝ≥0∞` cleanly defers finiteness and transversal-independence to `GE-S4-domain`. The consumer-use block in `GE-D4-intersection.md` elaborates downstream per the validated log.

No defects found.

## Evidence and limits

- Checked candidate blobs at `677ec72824495f5fc007d7cee32c5a603243fb51`, source passages in `overleaf/sections/04-currents.tex` and `paper/sections/04-currents.tex`, target nodes `GE-D4-push`, `GE-D4-intersection`, input nodes `GE-D4-current`, `GE-D1-region`, `GE-D1-flow`, `GE-D1-reverse`, `GE-D1-base`, `GE-D1-metric`, `GE-D1-sphere`, and Mathlib's `MeasureTheory.Measure.prod` definition in `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Prod.lean`.
- Reused prevalidated mechanical statement prints `currents-GE-D4-push-review.log` and `currents-GE-D4-intersection-review.log` after confirming both with `check_blueprint.py --check-print`.
- Per the task constraints, ran no Lake builds, cache fetches, or package updates. Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
