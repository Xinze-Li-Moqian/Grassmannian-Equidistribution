# Currents · Selection-priority Crofton statement v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_2f2ea4cb4630`, Dispatch `ctx_d7a69267d556`, session `orca_session_id:9cae4cce-6801-497f-bc90-0fdea83196e9`, terminal `structworker_83cccaea-6451-48a6-834a-4d9816435cf5`, assigning lead Run `run_9f77944b8d22` (source lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).

## Per-node verdicts

- `GE-S4-crofton` (`GrassmannianYangyang.crofton`): **PASS**

## Candidate receipt

```
commit 690435c4a1ce5cfdd71955d6ec6572288bf55f30
sha256 167d249a446abf4a27506f6872e658ab3972abdfb7cd94c8de9eb494e2426750  blueprint/nodes/GE-S4-crofton.md
sha256 0c1f4a15c9fbac32c2ca009d12a381906a7ca423d38a785bfebadc4cb4a65f10  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean
(computed by: campaign_ops.py receipt-hashes --commit 690435c4a1ce5cfdd71955d6ec6572288bf55f30 blueprint/nodes/GE-S4-crofton.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean)
```

Working-tree blobs of both candidate files matched `690435c4a1ce5cfdd71955d6ec6572288bf55f30` before appending the verdict line to `blueprint/nodes/GE-S4-crofton.md`.

Validated print log (checked via `check_blueprint.py --root blueprint --check-print formalization_Yangyang/.lake/logs/currents-GE-S4-crofton-review.log`):

```
OK formalization_Yangyang/.lake/logs/currents-GE-S4-crofton-review.log: 11917 bytes uncompressed, sha256 b18f76be77969a96184bb99acc1b273d882482f220d16047266e64afb9a33348; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Source passages

- `paper/sections/04-currents.tex:9-22`:
  Auxiliary hyperbolic metric fixing one boundary circle $\partial_\infty \widetilde M$; geodesic currents as $\pi_1(M)$-invariant Radon measures on unordered pairs of distinct boundary points $E = ((\partial_\infty \widetilde M)^2 \setminus \Delta)/\text{swap}$; ordered linked-pair intersection $i(\alpha, \beta) = (\alpha \otimes \beta)(D)$ for a Borel fundamental domain $D$ of the diagonal deck action on ordered pairs of linked unoriented lines (Bonahon's convention, where a transverse self-crossing contributes twice).
- `paper/sections/04-currents.tex:130-160`:
  Unnormalized Liouville measure $dL_g = dA_g\,\frac{d\theta}{2\pi} = A_g\,dm_g$ and current $C_g = \mathcal C_g(L_g)$ (`eq:liouville-current`); transverse density $\frac{1}{\pi}\sin\theta\,d\theta\,ds$ on $(0,\pi)$ (`eq:crofton-density`); Crofton identities (`eq:crofton`)
  $$i(c, C_g) = \frac{2}{\pi}\ell_g(c), \qquad i(C_g, C_g) = \frac{2}{\pi}A_g,$$
  and length functional (`eq:length-current`) $\ell_g(\alpha) = \frac{\pi}{2}i(\alpha, C_g)$, extending marked length and giving $\ell_g(C_g) = A_g$.

## Finding-by-finding review

### GE-S4-crofton (`GrassmannianYangyang.crofton`) — PASS

Compared the elaborated type in `currents-GE-S4-crofton-review.log` (lines 1–166, 0 elisions) and `Crofton.lean` against `paper/sections/04-currents.tex:9-22` and `130-160`, `blueprint/nodes/GE-S4-crofton.md`, audited/frozen statement inputs (`GE-D1-area`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-region`, `GE-D1-sphere`, `GE-D4-current`, `GE-D4-intersection`, `GE-D4-L`, `GE-D4-curve`, `GE-D4-length`), frozen auxiliary/minimizer interfaces (`GE-S4-hyp`, `GE-S5-exist`, `GE-L5.1`), and downstream consumers (`GE-P4.3`, `GE-S5-current`, `GE-S5-variation`).

- **Common auxiliary disk and hyperbolic metric.** The theorem quantifies over a smooth metric `h : SmoothMetric B M`, basepoint `o : M`, homeomorphism `e : UniversalCover o ≃ₜ disk` (`disk = Metric.ball (0 : ℂ) 1`), and covering map `p : C(disk, M)` (`hp : IsCoveringMap p`) satisfying `p (e x) = UniversalCover.proj x` and identifying `Manifold.riemannianEDist` for `h.universalCover o` with the exact curvature `-1` Poincaré disk distance `ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / √((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))`. This matches `GE-S4-hyp` (`auxiliaryHyperbolicModel`), forces `h` to be hyperbolic (hence $\chi(M) < 0$), and ensures `p` is the same disk covering used in `liouvilleCurrent g p hp` and `currentLength g p hp`. No orientability assumption is imposed on `M`.
- **All three action levels.** The three homomorphisms `deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk)`, `boundary : FundamentalGroup M o →* (circle ≃ₜ circle)`, and `action : FundamentalGroup M o →* (E ≃ₜ E)` are chained compatibly from the same `e`: `deck δ` agrees with `e (δ • x)` on `disk`, `boundary δ` is the restriction of `deck δ` to `circle = Metric.sphere (0 : ℂ) 1`, and `action δ` acts on `E` (unordered distinct pairs encoded via `(a + b, a * b)`) by applying `boundary δ` to both endpoints. Because `q : E` guarantees `a ≠ b`, the third compatibility clause uniquely determines `action` on all of `E`.
- **Ordered pair convention and Borel transversal.** `D` has the exact subtype required by `currentIntersection action`: a measurable subset of the ordered linked-pair set `(currentIntersection action).1` meeting every diagonal `FundamentalGroup M o`-orbit in a unique point. Both `C` and `α` lie in `(geodesicCurrents action).1`, and the pairings `(currentIntersection action).2 D C C` and `(currentIntersection action).2 D α C` preserve the exact ordered convention $i(C_g, C_g)$ and $i(\alpha, C_g)$ used by `currentLength`.
- **Factors `2 / π` and `π / 2`, and `.toReal` finiteness.** The self-intersection and marked-curve intersection conclusions use real division `2 / Real.pi` (no integer-division pitfall), giving `((currentIntersection action).2 D C C).toReal = (2 / Real.pi) * ((area g).mass : ℝ)` and `((currentIntersection action).2 D α C).toReal = (2 / Real.pi) * γ.period`. The corresponding `currentLength` conclusions give `currentLength g p hp action D C C hC = ((area g).mass : ℝ)` and `currentLength g p hp action D α C hC = γ.period`, matching `eq:crofton` and `eq:length-current` (`(Real.pi / 2) * (2 / Real.pi) = 1`). Since `M` is nonempty (`o : M`), compact, and smooth (`(area g).mass > 0`) and every `MarkedOrbit` has `γ.period > 0`, both right-hand sides are strictly positive, so the `.toReal` equalities cannot be vacuous at `⊤`.
- **Full marked period and minimality.** For any `γ : MarkedOrbit g` and `α : (geodesicCurrents action).1` with `(closedCurveCurrent g o boundary).2 γ α.val`, `closedCurveCurrent` binds `α` via `Represents g δ γ` to the full marked traversal (preserving multiplicity `m ≥ 1` and invariance under inversion/conjugation), and `Crofton.lean` equates `currentLength` to `γ.period` (the full marked period). Under `hg : NoConjugatePoints g`, `GE-S5-exist` supplies a closed geodesic representative in every nontrivial class and `GE-L5.1` identifies every such `γ.period` with the minimum length $\ell_g(c)$ of the class, so the statement faithfully captures `eq:crofton` and `eq:length-current` for all nontrivial classes (including powers and one-sided curves on nonorientable surfaces).
- **Partial operations flagged by the review log.** Both `divByZero` (`(1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)` under `Real.sqrt`, and `2 / Real.pi`) and `Real.sqrt` (`(1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)`) are evaluated strictly on positive arguments (`z, w ∈ Metric.ball (0 : ℂ) 1`, `Real.pi > 0`) and are intended.
- **No smuggling or unproved assumptions.** The theorem takes `C` and `hC : liouvilleCurrent g p hp C.val` as inputs rather than baking existence into a definition, and uses only frozen/audited statement inputs. Its `by sorry` body is the expected pre-freeze stub (proof will be conditional on external stubs `GE-S6-GB`, `GE-X-liouville`, `GE-X-morseTracking` as recorded).

No defects found.

## Evidence and limits

- Checked exact candidate blobs at `690435c4a1ce5cfdd71955d6ec6572288bf55f30` (`blueprint/nodes/GE-S4-crofton.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean`), source passages `paper/sections/04-currents.tex:9-22` and `130-160`, frozen Lean definitions (`CurrentLength.lean`, `ClosedCurveCurrent.lean`, `LiouvilleCurrent.lean`, `CurrentIntersection.lean`, `GeodesicCurrent.lean`, `EndpointCurrent.lean`, `UnnormalizedLiouville.lean`, `Represents.lean`, `AuxiliaryHyperbolicModel.lean`), input blueprint nodes (`GE-D4-length`, `GE-D4-curve`, `GE-D4-L`, `GE-D4-current`, `GE-D4-intersection`, `GE-D1-orbit`, `GE-D1-area`, `GE-S4-hyp`, `GE-L5.1`, `GE-S5-exist`, `GE-S4-densityAngle`, `GE-S4-actual`), and consumer nodes (`GE-P4.3`, `GE-S5-current`, `GE-S5-variation`).
- Reused prevalidated mechanical statement print `formalization_Yangyang/.lake/logs/currents-GE-S4-crofton-review.log` after confirming it with `check_blueprint.py --root blueprint --check-print`.
- Per the task constraints, ran no Lake builds, compilation, or shared cache writes. Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
