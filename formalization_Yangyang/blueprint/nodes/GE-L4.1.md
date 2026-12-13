---
id: GE-L4.1
kind: lemma
status: scaffold
source: "§4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · overleaf/sections/04-currents.tex:44-52 · paper/sections/04-currents.tex:162-170 · paper/sections/04-currents.tex:172-205"
package: currents
statement_inputs: [GE-D4-push, GE-D4-L, GE-D2-radial, GE-D1-region]
proof_inputs: [GE-S2-weak, GE-S2-cont, GE-S4-test, GE-S4-local]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
---

# GE-L4.1: Lemma 4.1 · Continuity of the endpoint current

## Statement

Suppose $g_j\to g$ smoothly in $\mathcal N$ and the finite measures
$\nu_j$ on $S_{g_j}M$, invariant under the corresponding flows and
reversal, converge weakly to $\nu$ after radial identification. Then
$$
 \mathcal C_{g_j}(\nu_j)\longrightarrow\mathcal C_g(\nu).
$$
In particular $C_{g_j}\to C_g$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D4-L](GE-D4-L.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Use [GE-S2-weak](GE-S2-weak.md), [GE-S2-cont](GE-S2-cont.md), [GE-S4-test](GE-S4-test.md), [GE-S4-local](GE-S4-local.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:172-205.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
