# Currents · Selection-priority current length v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_8a37c661d322`, Dispatch `ctx_7168a0e2f220`, session `orca_session_id:90da840f-cff9-423b-b2d7-154d7ad7c932`, terminal `structworker_81de3e1f-e624-4097-876f-0ce98f1818fc`, assigning lead Run `run_9f77944b8d22` (source lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).

## Per-node verdicts

- `GE-D4-length` (`GrassmannianYangyang.currentLength`): **PASS**

## Candidate receipt

```
commit f7e76d4382f8c9b078f7f9a183cd0676a96625f6
sha256 2f95f9a771eecae752a5ab52369c799977a7e932a94c55266a2c377f68a0712a  blueprint/nodes/GE-D4-length.md
sha256 898265c17773f0ecc9c3086dc9237ae9153a1843dc4ac8b7d04f257baf50db8c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentLength.lean
(computed by: campaign_ops.py receipt-hashes --commit f7e76d4382f8c9b078f7f9a183cd0676a96625f6 blueprint/nodes/GE-D4-length.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentLength.lean)
```

Working-tree blobs of both candidate files matched `f7e76d4382f8c9b078f7f9a183cd0676a96625f6` before appending the verdict line to `blueprint/nodes/GE-D4-length.md`.

Validated print log (checked via `check_blueprint.py --root blueprint --check-print formalization_Yangyang/.lake/logs/currents-GE-D4-length-review.log`):

```
OK formalization_Yangyang/.lake/logs/currents-GE-D4-length-review.log: 15577 bytes uncompressed, sha256 4f39aea93f4aee23fda4c0d82d599a8de0c413e6a25fd76070cec28ac5f4af7a; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Source passages

- `overleaf/sections/04-currents.tex:39-42`:
  "For any current $\alpha$ put `\ell_g(\alpha)=\frac{\pi}{2}i(\alpha,C_g).`" (`eq:length-current`)
- `paper/sections/04-currents.tex:156-160`:
  "For any current $\alpha$ put `\ell_g(\alpha)=\frac{\pi}{2}i(\alpha,C_g).` This extends marked length and gives $\ell_g(C_g)=A_g$." (`eq:length-current`)
- Context in `paper/sections/04-currents.tex:13-22` and `130-155`:
  Ordered pairs of linked unoriented lines modulo the diagonal deck action (`i(\alpha,\beta)` as the `\alpha \otimes \beta` mass of a Borel fundamental domain on linked pairs, with a transverse self-crossing contributing twice); unnormalized Liouville current `C_g = \mathcal C_g(L_g)` normalized to `2/\pi` times the customary Liouville current with unit marked-length intersection, giving `i(c, C_g) = (2/\pi)\ell_g(c)` and `i(C_g, C_g) = (2/\pi)A_g`.

## Finding-by-finding review

### GE-D4-length (`GrassmannianYangyang.currentLength`) — PASS

Compared the elaborated type and full definition body in `currents-GE-D4-length-review.log` (lines 1–220, 0 elisions) against `paper/sections/04-currents.tex:156-160` (with context `13-22`, `130-155`), `overleaf/sections/04-currents.tex:39-42`, `blueprint/nodes/GE-D4-length.md`, audited/frozen inputs `GE-D1-metric`, `GE-D4-L`, `GE-D4-current`, `GE-D4-intersection`, and downstream consumer blueprints `GE-S4-domain`, `GE-S4-crofton`, `GE-L4.2`, `GE-S5-current`, and `GE-S5-variation`.

- **Exact formula and normalization.** The definition body is `HMul.hMul (HDiv.hDiv Real.pi (2 : ℝ)) ((Sigma.snd (currentIntersection action) D α C).toReal)`, i.e. `(Real.pi / 2) * ((currentIntersection action).2 D α C).toReal`. Real division `Real.pi / 2` avoids any integer-division pitfall and matches `\frac{\pi}{2} i(\alpha, C_g)` in `eq:length-current` verbatim, compensating the `2/\pi` normalization of `liouvilleCurrent` (`GE-D4-L`, frozen at `n1:000000000f639e5c:00000000e826d4c7`).
- **Ordered intersection convention and domain parameter.** `currentLength` takes a Borel transversal `D` of the exact subtype required by `currentIntersection action` (`GE-D4-intersection`, frozen at `n1:00000000c0bf7b6d:00000000d3bf6b7b`: measurable subset of the ordered linked-pair set `(currentIntersection action).1` meeting every linked diagonal `Γ`-orbit in a unique point) and evaluates `(currentIntersection action).2 D α C` in the exact argument order `(\alpha, C_g)`.
- **Coercion `.toReal` from `ℝ≥0∞` to `ℝ`.** `(currentIntersection action).2 D α C` has type `ℝ≥0∞`, and `ENNReal.toReal` maps finite values faithfully to `ℝ` while sending `⊤` to `0`. This is appropriate for the real-valued consumers (`GE-L4.2`, `GE-S4-crofton`, `GE-S5-current`, `GE-S5-variation`) and is explicitly paired with `GE-S4-domain`, which supplies finiteness and transversal independence of the intersection mass for hyperbolic deck actions.
- **Full domain of currents.** The first current argument `α` ranges over all `(geodesicCurrents action).1` (`GE-D4-current`, frozen at `n1:00000000b39408f3:000000005cf8f95c`), i.e. all `action`-invariant regular measures on the unordered endpoint-pair carrier `E`, with no restriction to closed-curve or normalized currents; this includes arbitrary positive multiples of one curve as well as `C_g` itself.
- **Liouville current witness and no-conjugate-points condition.** The second current argument `C : (geodesicCurrents action).1` is accompanied by `_hC : liouvilleCurrent g p hp C.val` on the definitionally identical carrier `E`. Via `GE-D4-L` and `GE-D4-push`, this retains the source requirement that `g` has no conjugate points and that `C` realizes the unnormalized Liouville current of `g` in the disk covering `p`, without introducing `Classical.choose` or baking unproved existence/uniqueness into the definition.
- **Marked-length agreement obligation.** Consistent with the blueprint split and essential invariants, `GE-D4-length` defines `\ell_g(\alpha) = (\pi/2) i(\alpha, C_g)` without encoding marked-length agreement as a hypothesis or structure field; `GE-D4-length.md` (`Lean correspondence`) accurately records that `GE-S4-crofton` supplies agreement with marked minimum length on closed-curve currents (and `\ell_g(C_g) = A_g`), and `GE-S4-domain` supplies finiteness and transversal independence.
- **Surface hypotheses and conventions.** The ambient parameters `{B : Type u}` (`Fact (finrank ℝ B = 2)`), `{M : Type v}` (compact, Hausdorff, second-countable, smooth, Borel, nonempty, no orientation fixed), `{Γ : Type w}` (`Group Γ`), `g : SmoothMetric B M`, and `p : C(Metric.ball (0 : ℂ) 1, M)` with `hp : IsCoveringMap p` match `GE-D1-metric` and `GE-D4-L` and permit non-orientable closed surfaces. The `consumer-uses` block elaborates downstream per the validated print log.

No defects found.

## Evidence and limits

- Checked candidate blobs at `f7e76d4382f8c9b078f7f9a183cd0676a96625f6`, source passages in `paper/sections/04-currents.tex:156-160` (and `13-22`, `130-155`) and `overleaf/sections/04-currents.tex:39-42`, target node `GE-D4-length`, input nodes `GE-D1-metric`, `GE-D4-L`, `GE-D4-current`, `GE-D4-intersection`, frozen Lean files `CurrentLength.lean`, `LiouvilleCurrent.lean`, `CurrentIntersection.lean`, `GeodesicCurrent.lean`, and consumer nodes `GE-S4-domain`, `GE-S4-crofton`, `GE-L4.2`, `GE-S5-current`, `GE-S5-variation`.
- Reused prevalidated mechanical statement print `formalization_Yangyang/.lake/logs/currents-GE-D4-length-review.log` after confirming it with `check_blueprint.py --root blueprint --check-print`.
- Per the task constraints, ran no Lake builds, compilation, or shared cache writes. Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
