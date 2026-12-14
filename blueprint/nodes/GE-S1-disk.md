---
id: GE-S1-disk
kind: step
status: statement-frozen
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:47-53"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-sphere, GE-D1-lines, GE-D1-area, GE-D1-sym, GE-D1-reverse]
proof_inputs: [GE-S1-frame]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.diskLimit
lean_module: GrassmannianYangyang.Frozen.Paper.DiskLimit
lean_fingerprint: n1:00000000c34cb039
---

# GE-S1-disk: Disk and angle continuity sets

## Statement

For a sequence satisfying the continuous-test limit and a smoothly bounded framed disk D, the length fraction with line angle in an interval I modulo π tends to Area(D)|I|/(π A_g). Boundaries have zero limiting mass.

Here |I| is angular length on ℝ/πℤ. The assertion holds for any inclusion or exclusion of the interval endpoints.

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md).

## Proof

Outline. In the interior of D the frame identifies the line bundle with a product, so only angles in ∂I can be boundary points there. Over the exterior of the closure there are none. Smooth boundary arcs have zero area by local straightening and absolute continuity of the area density. Thus π⁻¹(∂D) is Λ_g-null. On each interior fibre ∂I is finite and has zero dθ/π mass, so disintegration kills the remaining frontier even if the frame does not extend to the boundary. The continuity-set theorem now applies to the full-length cumulative line laws (paper/sections/01-introduction.tex:47–53).

Apply the continuity-set criterion. The boundary is contained in fibres over the disk boundary and the two angular endpoint graphs. Area and angular probability respectively annihilate these sets.

Use [GE-S1-frame](GE-S1-frame.md) for this implication. The detailed argument is located at paper/sections/01-introduction.tex:47-53.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_7f92fae9ca38 | scope: statement | verdict: pass | campaign/reviews/main-lineapplications-statement-v1.md
