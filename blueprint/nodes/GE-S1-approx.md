---
id: GE-S1-approx
kind: step
status: audited
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:48-54"
package: closing
statement_inputs: [GE-D1-flow, GE-D1-sphere, GE-D2-radial, GE-D1-metric]
proof_inputs: [GE-S3-baire]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.approximatePeriodicMarks
lean_module: GrassmannianYangyang.Frozen.Paper.ApproximatePeriodicMarks
lean_fingerprint: n1:000000001a79a971
provider_target: GrassmannianYangyang.Provider.approximatePeriodicMarks
provider_module: GrassmannianYangyang.Provider.Paper.ApproximatePeriodicMarks
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-approx: Approximation by periodic marks

## Statement

If metrics with dense periodic directions are dense, approximate any unit vector at g by periodic marks for nearby smooth metrics converging to g in the smooth topology.

More precisely for every g and z∈S_gM there exist h_j→g, z_j∈S_{h_j}M with z_j→z and T_j>0 with φ^{h_j}_{T_j}z_j=z_j.

## Conventions

These are auxiliary steps for the Overleaf closing corollary. Convergence of metrics and diffeomorphisms is smooth, and marked vectors converge in TM. A marked period is any positive return time.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-sphere](GE-D1-sphere.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Work in the total tangent bundle as in audit/CLOSING_LEMMA.md:48–54. Adapt the normalization and density choices of GrassmannianEquidistribution.SmoothMetric.exists_normalization, GrassmannianEquidistribution.SmoothMetric.dense_periodic_rescale and GrassmannianEquidistribution.closing_of_dense_periodic_metrics by normalizing the comparison vector itself and keeping the chosen metrics unchanged.

### Step 1: Choose convergent metrics in the given dense set

Justification: Apply [GE-S3-baire](GE-S3-baire.md) to the whole metric space (containing $g$) and the constant family of whole spaces, each residual. Its first conjunct gives complete metrizability, hence a decreasing countable open neighborhood basis at $g$. For every $n$ choose $h_n$ in the $n$th neighborhood with dense periodic vectors by the given density. Nesting proves $h_n→g$ in the prescribed smooth topology.

### Step 2: Produce comparison points in the varying unit spheres

Justification: Write $z=(x,v)$. Evaluation $h↦h_x(v,v)$ is continuous by the order-zero chart seminorm on the singleton at $x$. Thus $h_{n,x}(v,v)→1$, and every value is positive since $v≠0$. The radial image $r_n$ of $z$ from $g$ to $h_n$ has base $x$ and velocity $v/√{h_{n,x}(v,v)}$. It is unit by bilinearity, and its underlying vector tends to $z$ by continuity of scalar multiplication in the fiber and of its inclusion in the tangent bundle.

### Step 3: Select periodic marks in a fixed topology

Justification: Choose a compatible distance on the Hausdorff second-countable tangent manifold, which is regular by local compactness. In $S_{h_n}M$ the preimage under subtype inclusion of the open ball centered at the underlying $r_n$ with radius $1/(n+1)$ contains $r_n$. By Step 1 pick a periodic point $w_n$ there together with a positive return time $T_n$. Make these choices dependently for every $n$. The distance from the underlying $w_n$ to $z$ is bounded by $1/(n+1)$ plus the distance from $r_n$ to $z$, tending to zero. The chosen times retain their exact return identities.

## Lean correspondence

`GrassmannianYangyang.Provider.approximatePeriodicMarks` uses complete metrizability from `GrassmannianYangyang.smoothBaire` and the sequence characterization of closure to choose the nearby metrics. It adapts the original closing argument's normalization through the frozen radial map. The normalized vector now lies on each nearby metric's unit sphere, and continuity of normalization at the original vector gives convergence in the total tangent bundle.

For the periodic marks the proof takes preimages of ambient metric balls of radius $1/(n+1)$ in the varying unit spheres. Density supplies a periodic point in each preimage and a positive return time. The triangle inequality bounds the ambient distance to the original mark by the radius plus the distance from the radially transported mark. The return identities hold at the selected metrics and times.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_f507c956cec4 | scope: statement | verdict: pass | campaign/reviews/closing-helpers-statement-v1.md
- 2026-12-14 | reviewer: ctx_dc53d52521f5 | scope: acceptance | verdict: pass | campaign/reviews/lead1-approximate-periodic-marks-acceptance-v1.md
