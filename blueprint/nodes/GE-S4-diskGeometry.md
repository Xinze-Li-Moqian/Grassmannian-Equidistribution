---
id: GE-S4-diskGeometry
kind: step
status: statement-frozen
source: none
package: currents
statement_inputs: []
proof_inputs: [GE-S4-disk]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.diskGeometry
lean_module: GrassmannianYangyang.Frozen.Paper.DiskGeometry
lean_fingerprint: n1:000000000f6a5053
---

# GE-S4-diskGeometry: Lines, rays and hyperbolicity of the Poincaré disk

## Statement

On the open unit complex disk let d(x,y) be the Poincaré distance given by the formula of GE-S4-hyp. It is a proper metric inducing the disk topology. For every center a and unit complex number u, t ↦ m_a⁻¹(tanh(t/2)u), where m_a(z)=(z−a)/(1−conj(a)z), is an isometric real line with its center at t=0; this family is jointly continuous and its ordered ideal ends are m_a⁻¹(−u), m_a⁻¹(u). Every ordered pair of distinct points lies on such a line in that order. Every unit-speed ray starting at a is the nonnegative restriction of that formula and is uniquely determined by its ideal end. For every basepoint o and disk points x,y,z, the Gromov product satisfies (x,z)_o ≥ min((x,y)_o,(y,z)_o)−log 64.

## Conventions

The distance is 2 arsinh(|x−y|/sqrt((1−|x|²)(1−|y|²))), the boundary is the unit circle, and the Gromov product is half the sum of the distances from o minus the distance between the points.

## Proof

To be written by the currents lead. Internal proof child of GE-S4-track Steps 1–2 (paper/sections/04-currents.tex:65–71 and 78–85): it supplies the properness, ray continuity and explicit hyperbolicity hypotheses needed for the compact-segment Morse input and for the two downstream endpoint arguments. It uses the proved disk isometries of GE-S4-disk (or its Mathlib-only Möbius helper).

## Lean correspondence

The candidate fixes the Poincaré distance explicitly and gives a proper metric structure compatible with the original disk topology. It uses one continuous family on the product of disk centers, circle directions and signed time. The ray clause identifies the direction uniquely and gives its formula from the ideal end. It states the Gromov-product inequality with the same sign convention as GE-X-morseTracking.

## Open issues

None.

## Review log
- 2026-12-13 | reviewer: ctx_6270689aa859 | scope: statement | verdict: pass | campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md
