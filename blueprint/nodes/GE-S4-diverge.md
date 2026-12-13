---
id: GE-S4-diverge
kind: step
status: scaffold
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:91-99 · audit/CLOSING_LEMMA.md:198-199"
package: currents
statement_inputs: [GE-D1-region, GE-D4-current]
proof_inputs: [GE-S4-track, GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: research
variant: project
ml: []
---

# GE-S4-diverge: Intersecting lifts have disjoint endpoints

## Statement

A shared endpoint forces bounded equal-time distance for two rays from the intersection, contradicting divergence of distinct rays on the simply connected cover.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-region](GE-D1-region.md), [GE-D4-current](GE-D4-current.md).

## Proof

Outline. Follow audit/CLOSING_LEMMA.md III.G lines 198–199. In polar coordinates compare the radial Jacobi coefficient $j$ to the positive solution vanishing at time $-1$. The Wronskian makes $j^{-2}$ integrable on $[1,\infty)$. Bounded curvature and positivity at both neighboring times give $|j'|\le Cj$ there. A bounded subsequence would give disjoint intervals contradicting integrability. Along either angular arc between distinct rays, Fatou applied to $\inf_{r\ge R}j(r,\theta)$ now rules out connecting paths of bounded length far from the pole. GE-S4-track and GE-S4-min would give bounded equal-time distance for a shared endpoint.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [note] The direct polar-coordinate proof replaces Green and Mamani–Ruggiero.

## Review log
