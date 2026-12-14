---
id: GE-S1-frame
kind: step
status: audited
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:15-23 · paper/sections/01-introduction.tex:19-28"
package: main
statement_inputs: [GE-D1-line, GE-D1-law, GE-D1-angle, GE-D1-normal, GE-D1-sphere, GE-D1-lines, GE-D1-metric, GE-D1-base]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.halfTurn
lean_module: GrassmannianYangyang.Frozen.Paper.HalfTurn
lean_fingerprint: n1:00000000386caa61
provider_target: GrassmannianYangyang.Provider.halfTurn
provider_module: GrassmannianYangyang.Provider.Paper.HalfTurn
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-frame: Frame independence and the half-circle formula

## Statement

Frame changes preserve the uniform directional law. Integrating a line test over a full turn equals its average over a half turn by π-periodicity.

In any orthonormal frame the fibre measure is dθ/π modulo π, integrated over dA_g/A_g. Every nonempty open subset has positive mass.

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-angle](GE-D1-angle.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Compute the fibre integral in an arbitrary orthonormal frame, then prove full support by localizing over a base patch (paper/sections/01-introduction.tex:19–28).

### Step 1: Compare the full and half turns

Justification: Fix $x,e,f$ and use the function $h$ of the statement. Adding $π$ negates the framed unit vector. The line projection is unchanged by reversal, as in GrassmannianEquidistribution.SmoothMetric.line_reverse, so $h(t+π)=h(t)$. It is continuous. Split its integral at $π$ and translate the second interval back by $π$. Both terms equal the integral from zero to $π$, proving the first normalized identity.

### Step 2: Identify the angular law

Justification: Any two orthonormal frames differ by a real orthogonal map of the plane. On the circle this is a translation of angle or a translation after reflection. Either preserves normalized full-turn integration by change of variables and periodicity. Thus the pushforward of normalized angle by the given framed direction agrees with the angular probability at $x$, as in GrassmannianEquidistribution.UnitTangent.framedLaw_eq. Apply the pushforward integral formula to the continuous line test composed with the projection and use Step 1 to obtain the second identity.

### Step 3: Obtain positive mass on every nonempty open set

Justification: Adapt GrassmannianEquidistribution.SmoothMetric.grassmannian_open_pos and GrassmannianEquidistribution.SmoothMetric.integral_liouville. Choose a line in the open set and a unit representative. In a local orthonormal frame the inverse image of the open set contains a product of a nonempty open base patch and an angular interval of positive length less than $π$. Each fibre over this patch assigns at least the interval length divided by $2π$ to the inverse image. The patch has positive normalized area because the chart density is continuous and strictly positive. Integrating the fibre probabilities over normalized area gives strictly positive mass for the line law. Equivalently one can integrate a continuous nonnegative bump supported in the open set and bounded below by a positive constant on a smaller such product.

## Lean correspondence

The provider proves the normalized half-turn identities and open-set positivity of the projected measure.

- The half-turn split adapts `GrassmannianEquidistribution.SmoothMetric.line_reverse` using the line equality criterion after shifting the framed direction by π. Translating the second interval gives the same integral as the first.
- Frame independence adapts `GrassmannianEquidistribution.UnitTangent.framedLaw_eq` by comparing the two maps from the normalized circle measure using the measure-preserving reparametrization. The pushforward integral yields the full-turn formula before the half-turn split.
- Positivity adapts `GrassmannianEquidistribution.SmoothMetric.integral_liouville` and `GrassmannianEquidistribution.SmoothMetric.grassmannian_open_pos`. The mixture has full support because normalized area has full support and each unit vector lies in its conditional circle law's support. Pulling a nonempty open set back along the continuous surjective line projection preserves nonemptiness and openness.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_7f92fae9ca38 | scope: statement | verdict: pass | campaign/reviews/main-lineapplications-statement-v1.md
- 2026-12-14 | reviewer: ctx_a214ef3a1add | scope: acceptance | verdict: pass | campaign/reviews/main-frame-acceptance-v1.md
