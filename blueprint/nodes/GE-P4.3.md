---
id: GE-P4.3
kind: proposition
status: scaffold
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · overleaf/sections/04-currents.tex:67-81 · paper/sections/04-currents.tex:249-263 · paper/sections/04-currents.tex:265-371"
package: angular
statement_inputs: [GE-D4-intersection, GE-D4-push, GE-D4-L, GE-D4-mass, GE-D1-area]
proof_inputs: [GE-S4-first, GE-S4-max, GE-S4-crofton]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
---

# GE-P4.3: Proposition 4.3 · Angular bound and rigidity

## Statement

Let $g$ have no conjugate points. Suppose $\nu$ is a finite measure
on $S_gM$ invariant under the flow and reversal, with
$\pi_*\nu=dA_g$. Write $d\nu=dA_g(x)\,d\nu_x(\theta)$, where
$\nu_x$ is a probability. Then
$$
 \begin{aligned}
 i(\mathcal C_g(\nu),\mathcal C_g(\nu))
 &\le\int_M\iint|\sin(\theta-\phi)|\,
      d\nu_x(\theta)\,d\nu_x(\phi)\,dA_g(x)\\
 &\le\frac{2}{\pi}A_g .
 \end{aligned}
$$
If $\mathcal C_g(\nu)=C_g$, then $\nu=\mathcal{L}_{g}$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D4-push](GE-D4-push.md), [GE-D4-L](GE-D4-L.md), [GE-D4-mass](GE-D4-mass.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Use [GE-S4-first](GE-S4-first.md), [GE-S4-max](GE-S4-max.md), [GE-S4-crofton](GE-S4-crofton.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:265-371.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.angularEnergy_bound` from `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:86` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.angularEnergy_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:47` at `836d63c`.

## Open issues

- [doubt] The sharp second inequality and its equality case are available. The first inequality and Crofton input are open. Reconcile the same conditional kernel via almost-everywhere uniqueness.

## Review log
