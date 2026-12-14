---
id: GE-S6-parallel
kind: step
status: statement-frozen
source: "§6 rem:torus (overleaf/sections/06-conclusion.tex:16) · paper/sections/06-conclusion.tex:130-134"
package: special
statement_inputs: [GE-D1-normal, GE-D1-admissible, GE-D1-angle, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D1-reverse, GE-D1-liouville, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.parallelLaw
lean_module: GrassmannianYangyang.Frozen.Paper.ParallelLaw
lean_fingerprint: n1:000000008a095e54
---

# GE-S6-parallel: Parallel two-direction measure

## Statement

On any flat torus take normalized area times the equally weighted opposite parallel directions. Translation invariance and reversal give admissibility. Atomic fibres distinguish the result from Liouville.

The law belongs to P_g and differs from m_g.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-normal](GE-D1-normal.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-angle](GE-D1-angle.md).

## Proof

Outline. Construct one global parallel field using the oriented flat universal cover, then average the two opposite section laws (paper/sections/06-conclusion.tex:130–134).

### Step 1: Produce a parallel unit section

Justification: In dimension two zero scalar curvature gives zero Gaussian curvature and therefore zero curvature tensor. The lifted metric on the universal cover is complete by lifting the complete base geodesics. Flatness gives path-independent parallel transport upstairs: in a fixed-end homotopy the covariant variation of a parallel field has derivative along the path equal to a curvature term, hence zero from its zero initial value. Simple connectivity therefore extends an orthonormal basis at one point to a smooth parallel frame. Its fields commute by torsion freeness and are complete since their integral curves are unit geodesics. Their commuting flows give a transitive plane action, since each orbit is open by the frame property and the cover is connected. The stabilizer is discrete by local invertibility, so the orbit map is a covering by translations (translate a small ball disjoint from its nontrivial stabilizer translates). Simple connectivity makes this a global isometry from the Euclidean plane.

Every deck map preserves the lifted orientation and is a Euclidean isometry, hence an affine rotation followed by translation. A nonidentity rotation part would make identity minus that rotation invertible and yield a fixed point, impossible for a nontrivial deck map. Thus every constant unit vector descends to a smooth parallel section $v$ with the required base identity. This construction already follows from orientability and flatness.

### Step 2: Verify both invariances and the base projection

Justification: Let $R$ denote reversal. Each field $v,-v$ has geodesic integral curves since it is parallel. Their velocities remain the corresponding field values at all times, giving in particular the asserted flow equation for $v$. The two base flows lift to translations and therefore preserve area, hence normalized area. Define $μ$ as the half sum of its images under $v$ and $R∘v$. This is a probability and change of variables gives exactly the specified integral identity. Each image is flow invariant by intertwining with its base flow. Reversal exchanges the images and the footpoint sends both to normalized area. These are the three clauses of GrassmannianEquidistribution.SmoothMetric.admissible.

### Step 3: Separate the law from Liouville probability

Justification: The union of the two compact section images is Borel and has full $μ$-mass. At each base point its fibre has just two points and thus zero uniform angular measure. Integration over normalized area gives zero Liouville mass, proving the required inequality.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [note] The flat-plane analytic regression is not the torus example.

## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
