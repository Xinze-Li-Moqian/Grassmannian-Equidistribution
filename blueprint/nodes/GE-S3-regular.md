---
id: GE-S3-regular
kind: step
status: statement-frozen
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:10-62 · paper/sections/03-conjugate-points.tex:14-20"
package: support
statement_inputs: [GE-D1-admissible, GE-D2-mode, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-jacobi]
proof_inputs: [GE-L2.6, GE-T2.8, GE-L2.3, GE-X-liouville]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.regular
lean_module: GrassmannianYangyang.Frozen.Paper.Regular
lean_fingerprint: n1:000000005798b881
---

# GE-S3-regular: Smooth locus along a missing orbit

## Statement

For a conjugate direction outside the support the entire orbit avoids the support and the positive-mode reconstruction F is smooth near every point of that orbit.

If M is oriented and z is such a direction, F is smooth and satisfies XF=0 on an open neighborhood of the full orbit disjoint from supp μ.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-mode](GE-D2-mode.md), [GE-D2-index](GE-D2-index.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Construct the reconstruction on the complement of its singular support and restrict to a support-free neighborhood of the orbit (paper/sections/03-conjugate-points.tex:14–20, overleaf/sections/03-conjugate-points.tex:10–24). Rewrite `SmoothMetric.support_flow_iff` and the reduction `SmoothMetric.admissible_regular`. Its former `ExternalInputs.admissible_regular` is replaced here by the explicit low-mode argument.

### Step 1: Choose a single invariant distribution

Justification: Use the admissible clause of [GE-L2.6](GE-L2.6.md) for the pairing with μ, then its positive-mode clause. Denote the resulting distribution by u. Its partial sums have constant Liouville pairing and twice the modes indexed k+1 for k starting at zero. Distribute the scalar two over the finite sum and unfold each mode as pairing with the dual test. This gives exactly the convergence required by recOn. Retain weak invariance and the two low modes.

### Step 2: Exclude the entire orbit from the singular support

Justification: Apply [GE-T2.8](GE-T2.8.md) to u with smooth functions identically one and zero. Their Liouville function pairings are the supplied zeroth and first modes. The singular support is closed and contains no direction with conjugate points. By [GE-L2.3](GE-L2.3.md) the set C of directions whose complete geodesic has conjugate points is open and invariant, so the full orbit through z lies in C and avoids that singular support.

### Step 3: Separate the measure support

Justification: For any open null neighborhood of z its image by φ_t is open by the inverse φ_{−t} and remains μ-null by admissibility. Thus every orbit point lies outside supp μ. Set W=C∩(supp μ)ᶜ. It is open, contains the entire orbit, is disjoint from the measure support and lies in the regular set of u.

### Step 4: Glue the smooth representatives on W

Justification: At each point take a neighborhood inside W with a smooth representative relative to Liouville probability, by the definition of singular support. On overlaps their difference integrates to zero against all supported smooth tests. If nonzero at a point, rotate its complex phase to have positive real part there and test with a nonnegative bump supported where that persists. Positive smooth Liouville density gives a contradiction. Thus the functions agree pointwise and define a smooth F on W. Extend arbitrarily off W. A smooth partition of unity over the compact support of each test in W gives the representation identity for u on W.

### Step 5: Convert weak transport into a pointwise identity

Justification: For a smooth test f supported in W the generator derivative Xf is supported there too, so ∫F Xf dm=u(Xf)=0. The product Ff extended by zero is globally smooth. Invariance of Liouville probability gives ∫X(Ff) dm=0 by differentiation on the compact bundle. Equivalently this invariance follows from preservation of Hamiltonian volume and energy on the unit level. The product rule leaves ∫(XF)f dm=0. The same positive-density bump argument gives XF=0 on W. Use u with the original partial sums and this representative for recOn.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.admissible_regular` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/RegularLocus.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.support_flow_iff` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:78` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
- 2026-12-14 | reviewer: ctx_ee7586211337 | scope: expansion | verdict: fail | campaign/reviews/support-regular-expansion-v1.md
