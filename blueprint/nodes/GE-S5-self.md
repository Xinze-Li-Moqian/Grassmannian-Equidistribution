---
id: GE-S5-self
kind: step
status: audited
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:50-56"
package: geodesics
statement_inputs: [GE-D1-orbit, GE-D1-line, GE-D1-metric, GE-D1-flow, GE-D1-base, GE-D1-lines, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.selfPairs
lean_module: GrassmannianYangyang.Frozen.Paper.SelfPairs
provider_target: GrassmannianYangyang.Provider.selfPairs
provider_module: GrassmannianYangyang.Provider.Paper.SelfPairs
layer: paper
lean_fingerprint: n1:00000000ae600ad8
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-self: Finitely many transverse self-crossings of a prime orbit

## Statement

Coincident unit tangents give a shorter period and opposite tangents force zero midpoint velocity. Local embeddedness excludes the diagonal, so compactness and transverse isolation give finite self-pairs.

For every primitive closed unit geodesic the off-diagonal self-pairs modulo T₀ form a finite set, each with distinct tangent lines.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. This generalizes the standing hypothesis of paper/sections/05-selection.tex:3. The local self-intersection assertion uses primeness alone for every χ(M), by paper/sections/05-selection.tex:50–56. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-line](GE-D1-line.md).

## Proof

Outline. Work on the parameter circle to include meetings across the period seam (paper/sections/05-selection.tex:50–56). Adapt the velocity comparison in `SmoothMetric.line_eq_of_meet` by rewriting it for the project line projection.

### Step 1: Equal tangent lines would identify the two unit velocities up to sign

Justification: Let c be the base geodesic and v its velocity lift. Both descend to ℝ/Tℤ since the marked hit returns the velocity. Choose representatives 0≤s<t<T for a pair of distinct parameters at the same base point, interchanging them if needed. Equality of their line projections identifies the one-dimensional spans in that tangent space. Both vectors have norm one, so their real proportionality factor has absolute value one.

### Step 2: Neither sign can occur

Justification: If v(s)=v(t), flow by −s to obtain a return at t−s strictly between zero and the minimal period T. If the velocities are opposite, the geodesics r↦c(s+r) and r↦c(t−r) have identical initial data and hence agree everywhere. Differentiate at r=(t−s)/2. The velocity at (s+t)/2 equals its negative, contradicting unit speed. Thus the lines differ, and in dimension two these velocities are independent.

### Step 3: Isolate every off-diagonal meeting

Justification: Use disjoint parameter charts about the two times and a single surface chart q about the common image. The difference map (a,b)↦q(c(a))−q(c(b)) has derivative with columns the first coordinate velocity and the negative second coordinate velocity. Independence makes it invertible. The inverse function theorem isolates the zero, hence the ordered meeting in the parameter torus.

### Step 4: Prove compactness before passing to half-open representatives

Justification: At every parameter a coordinate component of the immersed curve has nonzero derivative. On a sufficiently short circle arc it is injective. The union of the squares of these arcs is open, contains the diagonal and has no off-diagonal meeting. Intersect its closed complement with the closed coincidence set, the inverse image of the surface diagonal. This gives exactly the off-diagonal meetings as a compact subset of the torus. The isolating neighborhoods admit a finite subcover, each containing one meeting. Taking the unique representatives in [0,T) in both coordinates gives the desired finite set of ordered pairs with the line inequality already proved.

## Lean correspondence

The provider adapts the local exponential calculation from the original orbit proof. At a coincidence, small offsets in each geodesic arc give scaled vectors in a single normal neighborhood. A second meeting gives equality of those scaled vectors. Equal orientations force equal offsets, and opposite orientations would make the flow velocity at the midpoint equal to its reversal. The prime period excludes equality of lifted velocities for distinct parameters in the half-open interval.

For finiteness the proof covers the compact closed coincidence set in the closed parameter rectangle. Each neighborhood from the exponential calculation meets the half-open self-pair set only at its center, if at all. This covers the diagonal and both sides of the period seam using the same argument. A finite subcover gives finitely many ordered pairs. Equality of line projections would give equality or reversal of the two unit velocities, so both alternatives are ruled out.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_4ffc05e95680 | scope: statement | verdict: pass | campaign/reviews/geodesics-smooth-return-statement-v1.md
- 2026-12-14 | reviewer: ctx_d4c3e8042234 | scope: expansion | verdict: pass | campaign/reviews/geodesics-self-expansion-v1.md
- 2026-12-14 | reviewer: ctx_88acbf491bf5 | scope: acceptance | verdict: pass | campaign/reviews/geodesics-self-pairs-acceptance-v1.md
