---
id: GE-S3-hyper
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:229-243"
package: density
statement_inputs: [GE-D2-index, GE-D2-return, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D2-jet]
proof_inputs: [GE-S3-disk, GE-L3-local, GE-S2-persist, GE-S2-spectrum, GE-D1-reverse, GE-D2-radial]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.nearbyHyperbolic
lean_module: GrassmannianYangyang.Frozen.Paper.NearbyHyperbolic
provider_target: GrassmannianYangyang.Provider.nearbyHyperbolic
provider_module: GrassmannianYangyang.Provider.Paper.NearbyHyperbolic
layer: paper
lean_fingerprint: n1:000000005d4b43e4
---

# GE-S3-hyper: Hyperbolic mark retaining the same variation

## Statement

Keep an already hyperbolic mark. Otherwise choose a sufficiently near hyperbolic cycle in the disk at the same metric, keeping the strict compact test.

At the selected generic metric every neighborhood of the original mark contains a hyperbolic periodic mark satisfying the same negative test.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-index](GE-D2-index.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Shrink the target neighborhood to where the original test stays negative. Keep the initial mark if hyperbolic, and otherwise use the elliptic twist return at its prime phase to produce a hyperbolic disk cycle inside this neighborhood.

### Step 1: Preserve the given test in a neighborhood of its phase

Justification: Apply [GE-S2-persist](GE-S2-persist.md) at the given metric, mark and compact test. Restrict the joint metric-sphere neighborhood to the constant metric by continuity of the map $z\mapsto(g,z)$ and the radial identity on one sphere. Intersect with the given phase neighborhood $U$. Every point of this resulting neighborhood satisfies the same strict test.

### Step 2: Reduce the nonhyperbolic alternative to the prime elliptic twist return

Justification: Take the primitive marked trajectory with the same initial point. Apply [GE-S2-spectrum](GE-S2-spectrum.md) to the metric and the first conjunct of the generic data, which gives two distinct multipliers for every marked period. At the prime mark this yields the hyperbolic or irrationally elliptic dichotomy and excludes root-of-unity multipliers. In the hyperbolic case the prime mark already belongs to $U$ because it has the original initial point, and its index is identical because the test uses that point. In the elliptic case apply the jet conjunct of the generic data at that prime orbit, obtaining the symplectic disk-return witness and a nonzero cubic twist coefficient. In a dimension-one center block its determinant is that coefficient.

### Step 3: Apply the disk cycle theorem and transfer the new mark

Justification: Pull the phase neighborhood from Step 1 back along the continuous centered slice. Intersect the resulting disk neighborhood with that supplied by [GE-S3-disk](GE-S3-disk.md) and the open germ where the disk return is smooth and area preserving. At the elliptic center the twist three-jet has the form of [GE-L3-local](GE-L3-local.md) with angle $2\pi a$ and quadratic phase coefficient $2\pi\beta$. In the target convention with coefficient $b/2$, use $b=4\pi\beta\ne0$. The root of unity exclusion from Step 2 applies to the linear complex rotation because the hit derivative represents a multiplier at the prime mark. Any closing cycle in the disk is nondegenerate by [GE-S3-disk](GE-S3-disk.md), which makes the real determinant of $DF^{n}-I$ nonzero by the multiplier equivalence. Use [GE-L3-local](GE-L3-local.md) to choose a cycle with absolute trace greater than two and starting point in the selected disk neighborhood. The marked point and positive time from [GE-S3-disk](GE-S3-disk.md) give a closed geodesic mark, with hyperbolicity by the trace conclusion and the strict original test by inclusion in the phase neighborhood.

## Lean correspondence

Port the elliptic and test-preserving constructions in `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean:33–84`, retaining the requested neighborhood and applying the project disk and local cycle results.

## Open issues

- [filled] The frozen simple-spectrum result applies pointwise at the given metric using the first conjunct of the generic jets. Primitivization preserves the phase and the strict index inequality.



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_a8e9ef54f790 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-dynamics-ports-v1.md
- 2026-12-14 | reviewer: ctx_12f56872a20d | scope: acceptance | verdict: pass | campaign/reviews/density-hyper-acceptance-v1.md
