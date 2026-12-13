---
id: GE-L4.2
kind: lemma
status: scaffold
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · overleaf/sections/04-currents.tex:55-64 · paper/sections/04-currents.tex:207-216 · paper/sections/04-currents.tex:218-241"
package: currents
statement_inputs: [GE-D4-length, GE-D4-mass, GE-D1-region, GE-D5-conformal]
proof_inputs: [GE-S4-count]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-L4.2: Lemma 4.2 · Length comparison

## Statement

If $g$ and $h$ have no conjugate points, then
$$
 \ell_h(C_g)\le\int_{S_gM}|v|_h\,d\mathcal{L}_{g}(x,v).
$$
In particular, whenever $g$ and $e^{2f}g$ have no conjugate points,
$$
 \ell_{e^{2f}g}(C_g)\le\int_M e^f\,dA_g .
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-length](GE-D4-length.md), [GE-D4-mass](GE-D4-mass.md), [GE-D1-region](GE-D1-region.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Use [GE-S4-count](GE-S4-count.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:218-241.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
