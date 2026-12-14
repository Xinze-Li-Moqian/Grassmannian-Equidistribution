# Currents · Selection-priority Liouville current v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_f0e35e4a3f77`, Dispatch `ctx_7c61c04af67c`, session `orca_session_id:74e22461-d658-4f20-8885-ecc773c0bdd0`, terminal `structworker_78405732-cdbc-48d3-bf3c-cbc70fd6692f`, assigning lead Run `run_9f77944b8d22` (source lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).

## Per-node verdicts

- `GE-D4-L` (`GrassmannianYangyang.liouvilleCurrent`): **PASS**

## Candidate receipt

```
commit fda3f7089dd987bd5455d266eba4a39af3016d8e
sha256 c9d8863f15fe292869decd764cb7124fc8b24a8f897868c94605a15818bcb973  blueprint/nodes/GE-D4-L.md
sha256 f45a626617b119c0ba5381f9a69e050b3ec9c287265404cc26c5ae061ff1d2c3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCurrent.lean
(computed by: campaign_ops.py receipt-hashes --commit fda3f7089dd987bd5455d266eba4a39af3016d8e blueprint/nodes/GE-D4-L.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCurrent.lean)
```

Working-tree blobs of both candidate files matched `fda3f7089dd987bd5455d266eba4a39af3016d8e` before appending the verdict line to `blueprint/nodes/GE-D4-L.md`.

Validated print log (checked via `check_blueprint.py --root blueprint --check-print formalization_Yangyang/.lake/logs/currents-GE-D4-L-review.log`):

```
OK formalization_Yangyang/.lake/logs/currents-GE-D4-L-review.log: 3357 bytes uncompressed, sha256 7458013f958a1d214d6654fce241f4729e62d3d7f4c0c70a918ea7066ecdc019; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Source passages

- `overleaf/sections/04-currents.tex:31-35`:
  "Define the unnormalized Liouville measure and its current by `d\Liouville{g}=dA_g\,\frac{d\theta}{2\pi}=A_g\,d\LiouvilleProb{g}, \qquad C_g=\mathcal C_g(\Liouville{g}).`"
- `paper/sections/04-currents.tex:130-154`:
  "Define the unnormalized Liouville measure and its current by `dL_g=dA_g\,\frac{d\theta}{2\pi}=A_g\,dm_g, \qquad C_g=\mathcal C_g(L_g).` For unoriented lines crossing a short arc parametrized by $g$-arclength $s$, the transverse density in the crossing angle is `\frac{1}{\pi}\sin\theta\,d\theta\,ds, 0<\theta<\pi.` Indeed, contraction with the flow gives the normal speed $|\sin\theta|$ and summing the two orientations doubles $1/(2\pi)$. ... Integration in angle gives `i(c,C_g)=\frac{2}{\pi}\ell_g(c), i(C_g,C_g)=\frac{2}{\pi}A_g.` ... Arclength times this measure has total mass $L_g(S_gM)=A_g$ downstairs. Thus $C_g$ is $2/\pi$ times the customary Liouville current with intersection equal to marked length."

## Finding-by-finding review

### GE-D4-L (`GrassmannianYangyang.liouvilleCurrent`) — PASS

Compared the elaborated type and full definition body in `currents-GE-D4-L-review.log` (lines 1–43, 0 elisions) against `paper/sections/04-currents.tex:130-154`, `overleaf/sections/04-currents.tex:31-35`, `blueprint/nodes/GE-D4-L.md`, frozen/audited inputs `GE-D4-push`, `GE-D4-mass`, `GE-D1-metric`, `GE-D1-sphere`, and downstream consumer blueprints `GE-D4-length` and `GE-S4-crofton`.

- **Exact formula and normalization.** The definition body is `(GrassmannianYangyang.endpointCurrent.{u, v} g p hp).2.2 (GrassmannianYangyang.unnormalizedLiouville.{u, v} g)`. Here `unnormalizedLiouville g` (`GE-D4-mass`, frozen at `n1:0000000086b59cac:00000000cfc7b352`) is `(area g).mass • (liouville g).toFiniteMeasure`, i.e., $L_g = A_g m_g$ with total mass $A_g$ and angular factor $d\theta/(2\pi)$. Applying `(endpointCurrent g p hp).2.2` (`GE-D4-push`, frozen at `n1:000000000b3e4c81:00000000429d2fa0`) with no additional scalar factor matches $C_g = \mathcal C_g(L_g)$ in `eq:liouville-current` verbatim. Because `endpointCurrent` takes the oriented transverse measure whose product with unit-speed $dt$ is the full local lift (same mass per sheet) and pushes it once to unordered endpoint pairs `E`, both orientations are retained and summed automatically, matching the factor of $2$ in the crossing-angle density $\frac{1}{\pi}\sin\theta\,d\theta\,ds$ and the $2/\pi$ marked-length normalization proved downstream in `GE-S4-crofton` and used in `GE-D4-length`.
- **Graph-predicate interface and hypotheses.** `liouvilleCurrent g p hp` has type `Measure E → Prop`, where `E := {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}` matches the carrier of `GE-D4-push` and `GE-D4-current` definitionally with the same subspace Borel `MeasurableSpace` instance and universe levels `{u, v}`. Inheriting `(endpointCurrent g p hp).2.2` retains the exact source side conditions on `g` and `L_g`: `NoConjugatePoints g`, reversal invariance `(L_g).map (reversal g) = L_g`, and flow invariance `∀ t : ℝ, (L_g).map (geodesicFlow g t) = L_g`. There are no hidden coercions, truncations, or `sorry` subterms.
- **Surface hypotheses and conventions.** The ambient parameters `{B : Type u}` with `Fact (finrank ℝ B = 2)` and `{M : Type v}` (`IsManifold 𝓘(ℝ, B) ∞ M`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, `Nonempty M`, no orientation assumption) match `GE-D4-mass` and `GE-D4-push` and allow non-orientable closed smooth surfaces. As in `GE-D4-push`, `ConnectedSpace M` and $\chi(M) < 0$ are not required on the raw definition beyond the fixed disk covering `p : C(Metric.ball (0 : ℂ) 1, M)` with `IsCoveringMap p`, and are supplied by theorems that invoke hyperbolic deck-group properties. The `Conventions` and `Lean correspondence` sections in `GE-D4-L.md` accurately describe the carrier, normalization, and graph-predicate interface, and the `consumer-uses` block elaborates downstream per the validated print log.

No defects found.

## Evidence and limits

- Checked candidate blobs at `fda3f7089dd987bd5455d266eba4a39af3016d8e`, source passages in `paper/sections/04-currents.tex:130-154` and `overleaf/sections/04-currents.tex:31-35`, target node `GE-D4-L`, input nodes `GE-D4-push`, `GE-D4-mass`, `GE-D1-metric`, `GE-D1-sphere`, frozen Lean files `LiouvilleCurrent.lean`, `EndpointCurrent.lean`, `UnnormalizedLiouville.lean`, and consumer nodes `GE-D4-length` and `GE-S4-crofton`.
- Reused prevalidated mechanical statement print `formalization_Yangyang/.lake/logs/currents-GE-D4-L-review.log` after confirming it with `check_blueprint.py --root blueprint --check-print`.
- Per the task constraints, ran no Lake builds, compilation, or shared cache writes. Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
