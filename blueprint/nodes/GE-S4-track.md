---
id: GE-S4-track
kind: step
status: scaffold
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:65-71 · paper/sections/04-currents.tex:78-85"
package: currents
statement_inputs: [GE-D1-region, GE-D4-current]
proof_inputs: [GE-S4-min, GE-S4-hyp, GE-X-morseTracking]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
---

# GE-S4-track: Uniform tracking and ideal endpoints

## Statement

For smoothly converging metrics and their limit all in the no-conjugate-points locus, the metrics have common comparison bounds. Every lifted geodesic is a uniform quasigeodesic with distinct ideal endpoints and bounded Hausdorff distance to its hyperbolic line. Rays track with a common bound.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-region](GE-D1-region.md), [GE-D4-current](GE-D4-current.md).

## Proof

Outline. Compactness and smooth convergence give one bilipschitz bound relative to GE-S4-hyp. By GE-S4-min each lifted segment meets GE-X-morseTracking with C = 0. Exhaust rays and lines, extracting convergent hyperbolic segments by properness. Both Hausdorff bounds survive on compact sets. Opposite ends are distinct by the lower quasigeodesic inequality.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [doubt] Gouëzel–Shchur Thm. 1.1 is cited for segments. Derive rays by exhaustion. Constantine Cor. 2.5 and Prop. 2.6 are comparison references, not an unrestricted no-conjugate-points interface. GE-X-morseTracking covers only compact segments.

## Review log
