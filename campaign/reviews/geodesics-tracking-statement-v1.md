# Geodesics · Tracking statement v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_957465719f58`, Dispatch `ctx_5a844ccc4a16`, session `orca_session_id:997a975b-f5f4-4e4b-99eb-6eeceff1fa76`, terminal `structworker_fd75ce7a-3320-4a67-927c-ff844ebd02e7`, Run `run_539726ab26c3` (coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`). Authored nothing in `geodesics` or `literature`.

## Per-node verdicts

- `GE-D5-class` (`GrassmannianYangyang.Represents`): **PASS**
- `GE-X-morseTracking` (`GrassmannianYangyang.externalMorseTracking`, `external: true`): **PASS**

## Candidate receipt

```
commit 8470c6c54eb3f443d4df4debcb256ad8adbd979b
sha256 88c64a705f07839bcc2f9af195100321caad15016cad82a31278fe66e147e906  blueprint/nodes/GE-D5-class.md
sha256 6f8f7e08cd564783fc556a78ebca9f119aed65d913984b297f1347b882c6073c  blueprint/nodes/GE-X-morseTracking.md
sha256 a030f90949b2fef9300eb713e99c1aa36acbb4f05b06cdc4d25569340db381f0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Represents.lean
sha256 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean
(computed by: campaign_ops.py receipt-hashes --commit 8470c6c54eb3f443d4df4debcb256ad8adbd979b blueprint/nodes/GE-D5-class.md blueprint/nodes/GE-X-morseTracking.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Represents.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean)
```

Working-tree blobs of all four candidate files matched `8470c6c54eb3f443d4df4debcb256ad8adbd979b` (`git diff 8470c6c54eb3f443d4df4debcb256ad8adbd979b -- ...` empty prior to appending the two Review log lines).

Validated print logs (generated via `check_blueprint.py --root ../blueprint --review <ID>` from `formalization_Yangyang` and validated via `check_blueprint.py --root blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/geodesics-GE-D5-class-review.log: 2185 bytes uncompressed, sha256 3b685027ed890c52ff06140349aeb3ef0e765b0971171b9edec15152a7c3e563; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-X-morseTracking-review.log: 2803 bytes uncompressed, sha256 599bf0095c36a54dd46b34e43b051f6351a5d2475988071542da3fec2478e9ac; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-D5-class (`GrassmannianYangyang.Represents`) — PASS

Compared the elaborated type and definition body in `formalization_Yangyang/.lake/logs/geodesics-GE-D5-class-review.log` (0 elisions, 1 consumer-use block elaborated downstream) against `blueprint/nodes/GE-D5-class.md`, source passages (`overleaf/sections/05-selection.tex:3-4,21`, `paper/sections/04-currents.tex:24-26`, `paper/sections/05-selection.tex:3-7,9-26,97-104`), audited statement inputs (`GE-D1-orbit`, `GE-D1-base`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`), underlying library definitions (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean`, `formalization/GrassmannianEquidistribution/Topology/Covering/Loop.lean`), and consumers (`GE-D4-curve`, `GE-L5.1`, `GE-L5.2`, `GE-S5-axis`, `GE-S5-exist`, `GE-S5-match`).

- **Elaborated type and ambient hypotheses.** `Represents` takes `{B : Type u_1}` (`NormedAddCommGroup`, `InnerProductSpace ℝ`, `FiniteDimensional ℝ`), `{M : Type u_2}` (`TopologicalSpace`, `ChartedSpace B`, `IsManifold 𝓘(ℝ, B) ∞`, `CompactSpace`, `T2Space`), `(g : SmoothMetric B M)`, `{o : M}`, `(δ : FundamentalGroup M o)`, `(γ : MarkedOrbit g)` and returns `Prop`. Dropping unused surface-only section variables (`finrank ℝ B = 2`, `SecondCountableTopology`, `MeasurableSpace`, `BorelSpace`, `ConnectedSpace`) matches `GE-D1-orbit` and supports generalized consumers (`GE-L5.1`, `GE-S5-exist`, etc.) that omit `χ(M) < 0`.
- **Full marked period without multiplicity division.** `g.represents δ γ` applies `HasMonodromy` to `fun t : unitInterval ↦ g.traversal γ t.val`, where `g.traversal γ s = g.base (g.flow (s * γ.period) γ.point)`. Because `γ : MarkedOrbit g` carries its full positive marked period `γ.period > 0` without dividing out multiplicity, `s ∈ [0, 1]` traverses the entire marked period (`π φ_{sT}(z)`), retaining powers (`δⁿ` for `n`-fold iterates).
- **Arbitrary initial lift and conjugacy.** `HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ g.traversal γ t.val)` is `∃ l : C(unitInterval, UniversalCover o), UniversalCover.proj ∘ l = (fun t ↦ g.traversal γ t.val) ∧ l 1 = δ • l 0`. The lift `l` may start on any sheet over `γ(0)`, and the left deck action satisfies `HasMonodromy.conj` and `HasMonodromy.conjugate`, so changing the initial lift by `a` replaces `δ` by `a * δ * a⁻¹`.
- **Unoriented class / inversion.** The definition body `g.represents δ γ ∨ g.represents δ⁻¹ γ` allows `δ` or its inverse `δ⁻¹` when comparing, matching the unoriented free homotopy class (conjugacy class of `δ` modulo inversion). The `consumer-uses` block (`Represents g δ γ ↔ g.represents δ γ ∨ g.represents δ⁻¹ γ := Iff.rfl`) elaborates cleanly.

No defects found.

### GE-X-morseTracking (`GrassmannianYangyang.externalMorseTracking`, `external: true`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-X-morseTracking-review.log` (0 elisions) against `blueprint/nodes/GE-X-morseTracking.md`, `paper/references.tex:67-71`, consumer `GE-S4-track`, and the cited source paper itself: Sébastien Gouëzel and Vladimir Shchur, *A corrected quantitative version of the Morse lemma*, arXiv:1810.04579, dated September 28, 2018, Theorem 1.1 and conventions pp. 1–3 (fetched PDF verified SHA-256 `fa8de4ca01ade563a350edb665f8f2c5edc6b34509593eb9326dd163f5428e35`, matching the node's recorded PDF hash).

- **Cited source statement (p. 1, Theorem 1.1; p. 2, Isabelle/HOL `Morse_Gromov_theorem'`).**
  - Page 1: "Consider a $(\lambda, C)$-quasi-geodesic $Q$ in a $\delta$-hyperbolic space $X$, and $G$ a geodesic segment between its endpoints. Then the Hausdorff distance $HD(Q, G)$ between $Q$ and $G$ satisfies $HD(Q, G) \le 92\lambda^2(C + \delta)$."
  - Page 2 Isabelle/HOL statement: `theorem (in Gromov_hyperbolic_space) Morse_Gromov_theorem': fixes f::"real ⇒ 'a" assumes "lambda C-quasi_isometry_on {a..b} f" "geodesic_segment_between G (f a) (f b)" shows "hausdorff_distance (f`{a..b}) G ≤ 92 * lambda^2 * (C + deltaG(TYPE('a)))"`.
- **Metric space and Gromov-product $\delta$-hyperbolicity.** `{X : Type u_1} [MetricSpace X]`, `0 ≤ δ`, and `∀ x y z w : X, min ((dist x w + dist y w - dist x y) / 2) ((dist y w + dist z w - dist y z) / 2) - δ ≤ (dist x w + dist z w - dist x z) / 2` match Gouëzel–Shchur p. 2 verbatim. As confirmed by both the Isabelle/HOL class `Gromov_hyperbolic_space` (p. 2) and the Bonk–Schramm reduction (p. 3), `X` is not required to be a geodesic metric space; only the existence of the geodesic segment `G` between `f a` and `f b` is assumed.
- **Discontinuous $(\lambda, C)$-quasi-geodesic.** `a ≤ b`, `1 ≤ L`, `0 ≤ C`, `f : ℝ → X`, and `∀ s t ∈ Icc a b, |s - t| / L - C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L * |s - t| + C` match p. 1 verbatim (`λ ≥ 1`, `C ≥ 0`, compact interval `[a, b]`, no continuity assumption on `f`; p. 3 explicitly reduces discontinuous quasi-geodesics to continuous ones via Lemma 2.1).
- **Geodesic segment between endpoints.** `c : ℝ → X` with `c 0 = f a`, `c (dist (f a) (f b)) = f b`, and `∀ s t ∈ Icc 0 (dist (f a) (f b)), dist (c s) (c t) = |s - t|` defines an isometric compact interval image (`(1, 0)`-quasi-geodesic, p. 1) from `f a` to `f b`, equivalent up to domain translation to any geodesic segment `G` between `f a` and `f b`.
- **Hausdorff distance and exact constant `92`.** Because `a ≤ b` and `0 ≤ dist (f a) (f b)`, both `f '' Icc a b` and `c '' Icc 0 (dist (f a) (f b))` are nonempty and bounded (`dist (f s) (f t) ≤ L * (b - a) + C` and `c` is an isometry on a compact interval). Hence Mathlib's `Metric.hausdorffDist` is finite and agrees with the exact Hausdorff distance (smallest `r` such that each set lies in the closed `r`-neighborhood of the other, p. 2). The upper bound `92 * L ^ 2 * (C + δ)` matches the exact constant `92` of Theorem 1.1.
- **Checker flag.** The `divByZero` flag from `check_blueprint.py --review` is harmless: `1 ≤ L` ensures `L ≠ 0` in `|s - t| / L`, and the Gromov product divides by the nonzero constant `2`.

No defects found.

## Evidence and limits

- Checked candidate blobs at `8470c6c54eb3f443d4df4debcb256ad8adbd979b` (`blueprint/nodes/GE-D5-class.md`, `blueprint/nodes/GE-X-morseTracking.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Represents.lean`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean`).
- Checked source passages in `paper/sections/04-currents.tex`, `paper/sections/05-selection.tex`, `overleaf/sections/05-selection.tex`, `paper/references.tex`, and the cited Gouëzel–Shchur PDF arXiv:1810.04579 (28 September 2018, pp. 1–10, SHA-256 `fa8de4ca01ade563a350edb665f8f2c5edc6b34509593eb9326dd163f5428e35`).
- Checked audited input nodes (`GE-D1-orbit`, `GE-D1-base`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`), library definitions (`FreeClass.lean`, `Loop.lean`), and representative consumer nodes (`GE-D4-curve`, `GE-L5.1`, `GE-L5.2`, `GE-S5-axis`, `GE-S5-exist`, `GE-S5-match`, `GE-S4-track`).
- Incremental verdicts sent to intake `dispatch:ctx_6b3063b291d6` (`GE-D5-class`: `msg_1c49249b2ea8`; `GE-X-morseTracking`: `msg_8ad189898360`). Direct cross-Run copy to `run:run_cef001381d97` from active Dispatch `ctx_5a844ccc4a16` (in `run_539726ab26c3`) returned `dispatch_run_mismatch` (request ID `5983ec63-5fcc-4513-955e-16c7c942209f`); final_result copy will be sent after settling `worker_done`.
- Did not run any full Lake build, parallel build, `lake update`, `cache get`, or edit `formalization/`. Did not create a Git commit in the shared checkout (per reviewer role rules; coordinator integrates). Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
