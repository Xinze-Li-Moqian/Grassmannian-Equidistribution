# Support · Gap expansion v2 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_a47e77da5711`, Dispatch `ctx_521c0721ae9a`, session `orca_session_id:0d6267a2-42fa-4b1b-a823-7de82d1502c7`, terminal `structworker_94cb7815-8e71-46c4-a233-f2bc2f575ae2` (assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `support`.

## Per-node verdict

- `GE-S3-gap` (`GrassmannianYangyang.gapIdentity`): **PASS**

## Candidate receipt

```
commit 67b6cdff228045eeacd8dfb062701b1911f12290
sha256 f3c0e80962b70686086caa75ce478fa49cd6d66f4cc34ceabc5bdeb2fd1a66f9  blueprint/nodes/GE-S3-gap.md
(computed by: campaign_ops.py receipt-hashes --commit 67b6cdff228045eeacd8dfb062701b1911f12290 blueprint/nodes/GE-S3-gap.md)
```

Prior to appending the `expansion` Review log line, the working-tree blob of `blueprint/nodes/GE-S3-gap.md` matched commit `67b6cdff228045eeacd8dfb062701b1911f12290` (`sha256 f3c0e80962b70686086caa75ce478fa49cd6d66f4cc34ceabc5bdeb2fd1a66f9`).

## Mechanical checks

- `python3 .../check_blueprint.py --proof-layout GE-S3-gap`: exited 0 (`ok GE-S3-gap: Proof layout as the sketch gate requires`).
- `python3 .../check_blueprint.py --root ../blueprint --review` (run from `formalization_Yangyang`) on `GE-S3-gap`, `GE-S2-disint`, and `GE-L2.7`: all three exited 0 (`[statement checked]`).
- `python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-gap.md`: exited 0 (`OK ../blueprint/nodes/GE-S3-gap.md: 9 name(s) resolved, 0 unresolved`).

## Finding-by-finding review (`GE-S3-gap`)

Checked `blueprint/nodes/GE-S3-gap.md` at `67b6cdff228045eeacd8dfb062701b1911f12290` against:
- previous expansion review `campaign/reviews/support-gap-expansion-v1.md` (FAIL);
- source passages `paper/sections/03-conjugate-points.tex:22-48` and `overleaf/sections/03-conjugate-points.tex:24-44`;
- elaborated Lean statements from `check_blueprint.py --review` for `GE-S3-gap` (`GrassmannianYangyang.gapIdentity`), `GE-S2-disint` (`GrassmannianYangyang.disintegrationAdmissible`), and `GE-L2.7` (`GrassmannianYangyang.abelMeans`);
- Lean definitions of `fiberKernel` (`MeasureTheory/Measure/Disintegration.lean`), `SmoothMetric.disintegrate_admissible` and `SmoothMetric.conditional_admissible` (`Paper/Section02/Disintegration/Proof.lean`), `SmoothMetric.modeDensity` (`Paper/Definitions/Fourier/ModeDensity.lean`), `angleCharacter` / `angleCharacter_turn` / `angleCharacter_from_turn` (`Geometry/Manifold/Riemannian/Surface/RelativeAngle.lean`), `angularMoment` (`Analysis/Fourier/Angular/Moments.lean`), `radialHerglotz` (`Analysis/Fourier/Angular/Herglotz.lean`), `angularHerglotzDerivative` (`Analysis/Fourier/Angular/Boundary.lean`), `RepresentsOn` / `verticalDerivative` (`Paper/Definitions/Fourier/Transport.lean`), and `verticalModes` (`Frozen/Paper/VerticalModes.lean`);
- the three reuse-map citations in `## Lean correspondence`.

### Resolution of v1 Blocking Findings

1. **v1 Blocking Finding 1 (Step 2 `fiberKernel` identification) — RESOLVED.**
   - Step 2 now explicitly introduces both `Pₓ` (the existential disintegration kernel from `GE-S2-disint`) and `Qₓ = fiberKernel g.base μ x` (the specific conditional distribution `condDistrib id g.base μ` used inside `SmoothMetric.modeDensity`).
   - It proves the joint law `m(dx) Qₓ(dz) = (π, id)_* μ`, second marginal `m.bind Q = μ`, and fiber concentration `π(z) = x` directly from `StandardBorelSpace` (`SmoothMetric.sphereStandardBorel`), measurability of `π = g.base`, and `π_* μ = m` (`h.areaProjection`), matching `SmoothMetric.disintegrate_admissible` (`Proof.lean:46`) and `SmoothMetric.conditional_admissible` (`Proof.lean:61`).
   - It establishes the same rectangle integral `μ(B ∩ π⁻¹ A)` for `Pₓ` (via fiber concentration and binding from `GE-S2-disint`) and for `(rₓ)_* νₓ` on `A ⊆ U` (from Step 1's local Borel identity), then uses a countable generating `π`-system containing the whole bundle to discard one countable union of null sets and conclude `Qₓ = Pₓ = (rₓ)_* νₓ` as measures simultaneously for a.e. `x ∈ U`.
   - Step 3 then accurately evaluates `g.modeDensity o μ (k + 1) (rₓ θ)` against `Qₓ = (rₓ)_* νₓ` using `angleCharacter_turn` (`RelativeAngle.lean:62`) in the second argument and `angleCharacter_from_turn` (`RelativeAngle.lean:70`) in the first, obtaining `AddCircle.fourier (k + 1) θ * AddCircle.fourier (-(k + 1)) φ`, whose `νₓ`-integral is `angularVector θ ^ (k + 1) * angularMoment νₓ (k + 1)` — matching `GE-L2.7`'s first `Abel` conjunct verbatim.

2. **v1 Blocking Finding 2 (Reuse-map citations & Outline alignment) — RESOLVED.**
   - The Outline no longer cites `Surface.pairing_on_gap` or `Surface.derivative_pairing_on_gap`, and accurately summarizes Steps 1–5.
   - `## Lean correspondence` lists exactly three `Adapt` entries, all verified at their exact paths and line numbers and all genuinely used by the written proof:
     - `GrassmannianEquidistribution.SmoothMetric.disintegrate_admissible` (`Proof.lean:46`) — used in Step 2;
     - `GrassmannianEquidistribution.SmoothMetric.conditional_admissible` (`Proof.lean:61`) — used in Step 2;
     - `GrassmannianEquidistribution.angularIntegral_distribution_eq` (`BoundaryValue.lean:104`) — adapted in Step 4 to Liouville probability on `W`.

### Step-by-step verification

- **Step 1 (sound):** Quotient `q : ℝ → ℝ/(2πℤ)`, open `G = q '' J`, pushforward `νₓ = q_* κₓ`, continuous trivialization `U × Θ ≃ π⁻¹ U` sending `U × G` to `W`, finite Borel measure identification on compact metrizable `S` from continuous real tests, `μ(W) = 0` from `Disjoint W μ.toMeasure.support` and second countability, yielding `νₓ(G) = 0` and `κₓ(J) = 0` for `area g`-a.e. `x ∈ U` (even when `q` is many-to-one on `J`).
- **Step 2 (sound):** Directly bridges `GE-S2-disint` and `SmoothMetric.modeDensity`'s `fiberKernel g.base μ`, establishing `Qₓ = Pₓ = (rₓ)_* νₓ` for `area g`-a.e. `x ∈ U` simultaneously for all tests via a countable generating `π`-system. Note that `[ConnectedSpace M]` in `GE-S3-gap` provides the `[Nonempty M]` instance required by `GE-S2-disint`.
- **Step 3 (sound):** Correct sign check on `angleCharacter_turn` and `angleCharacter_from_turn`; exact match of `recOn` (moving `2` outside the finite sum and unfolding `verticalModes` / `dualMode`) to `GE-L2.7`'s `Series (pairing μ.toMeasure) u` premise; exact substitution of the fiber Herglotz formula into `GE-L2.7`'s distributional convergence.
- **Step 4 (sound):** Compact angular projection `K_f ⊆ G` of `tsupport f ⊆ W` via continuity of the inverse trivialization; uniform convergence from `GE-L2.7` passes to `νₓ`-integrals on the full-measure base set; dominated/uniform error integration against `‖f‖` and `liouville g` identifies the distributional limit with `functionPairing (liouville g) F f` via `RepresentsOn`; local uniqueness of `L¹_loc` representatives yields `F = B` `liouville g`-a.e. on `W` without requiring smoothness of `e` in the base.
- **Step 5 (sound):** Product form of `liouville g` in the trivialization by rotation invariance of the fiber angular law; Fubini gives a.e. `x ∈ U`, a.e. `θ ∈ G`; continuity of both sides on `G` and open-positivity of `haarAddCircle` upgrade to all `θ ∈ G` on one full-measure base set; uniform derivative bound off `G` on a compact neighborhood justifies differentiation under the integral sign; exact `r = 1` formulas `i cot((θ − φ)/2)` and `−i / (2 sin²((θ − φ)/2))`, `2π`-periodicity, zero conditional mass of poles, pullback to `κₓ`, rotation group law for `verticalDerivative o F (turn o θ (e x))`, and restriction to `K ⊆ J`.

No blocking findings remain; the expansion is mathematically sound, faithful to the source and frozen Lean interfaces, and detailed enough for a Lean sketch without consulting the paper.

## What was not checked

- No Lean sketch, proof, or compiler experiment was written or compiled (`scope: expansion`).
- No full Lake build, milestone audit (`--deep`), or axiom-closure check was run.
- No Git commit was created; only `campaign/reviews/support-gap-expansion-v2.md` and the single `expansion` Review log line in `blueprint/nodes/GE-S3-gap.md` were written.
