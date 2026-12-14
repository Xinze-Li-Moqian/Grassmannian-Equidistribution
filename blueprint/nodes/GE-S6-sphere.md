---
id: GE-S6-sphere
kind: step
status: accepted
source: "§6 cor:sphere (overleaf/sections/06-conclusion.tex:9) · paper/sections/06-conclusion.tex:115-126 · paper/sections/01-introduction.tex:97-100"
package: special
statement_inputs: [GE-D1-liouville, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D4-chi]
proof_inputs: [GE-S6-inject, GE-S2-Fourier, GE-S2-low, GE-S2-liouville, GE-L2.2, GE-D1-area, GE-D1-base, GE-D1-normal, GE-D2-cover, GE-D2-mode]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.sphereUniqueness
lean_module: GrassmannianYangyang.Frozen.Paper.SphereUniqueness
lean_fingerprint: n1:000000007b759bb7
provider_target: GrassmannianYangyang.Provider.sphereUniqueness
provider_module: GrassmannianYangyang.Provider.Paper.SphereUniqueness
layer: paper
---

# GE-S6-sphere: Uniqueness on sphere and projective plane

## Statement

Apply transport recursively to μ−m_g from its zero and first modes. All positive modes vanish, then the negative modes by conjugation. Descend uniqueness to the projective plane.

For every smooth g on S² or ℝP² the admissible fibre consists exactly of m_g.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Use the bilinear transport identity to eliminate successive positive degrees and recover the measure by fibrewise approximation (paper/sections/06-conclusion.tex:115–126).

### Step 1: Reduce to the oriented Euler-two case and set up the difference

Justification: A connected closed oriented surface with positive Euler characteristic has Euler characteristic two as follows. Compute Euler characteristic by a finite triangulation over the rationals. Connectedness gives zeroth Betti number one, and a coherent orientation makes the sum of faces a cycle generating all two-cycles since coefficients must agree across edges and the dual graph is connected. Thus the alternating rank sum is two minus the first Betti number. This last Betti number is even since intersection on first homology is alternating and perfect (the dual cell decomposition identifies cycles modulo boundaries with cocycles modulo coboundaries, and swapping two transverse curves negates the pairing). Positivity forces it to be zero. Choose its orientation. By [GE-S2-liouville](GE-S2-liouville.md) Liouville probability itself is admissible. Apply [GE-S2-low](GE-S2-low.md) both to an arbitrary admissible $μ$ and to Liouville. Subtract their integration functionals to obtain $u$. Linearity and convergence on null test sequences pass to this difference, as do reality and weak flow invariance. The two zeroth modes agree and the first modes both vanish. Write $u_j(f)=u(\mathrm{dualMode}_j f)$.

### Step 2: Check the lowering hypothesis for every successive mode

Justification: Each $u_j$ is a distribution. Averaging a smooth test against a fixed circle character is smooth by differentiation under the compact angular integral. Its sup norm is bounded by that of the test, so integration against the difference of two probabilities has absolute value at most twice that norm. This proves continuity on null sequences. Averaging twice at the same character is idempotent by Fubini and translation invariance on the circle, giving the required pure-mode predicate.

Apply [GE-S2-Fourier](GE-S2-Fourier.md) to $u$ and take the forward implication of its last equivalence. For each $k≥1$ the relation on every smooth $f$ is
$$
 u_{k-1}((Xf-iHf)/2)+u_{k+1}((Xf+iHf)/2)=0,
$$
where $H=[V,X]$ in the frozen convention. Both arguments are smooth since the generating fields are smooth. If degrees $k-1,k$ vanish, the first summand vanishes, so the second is precisely the test premise of [GE-S6-inject](GE-S6-inject.md) at degree $k+1$. Apply it with Step 1's Euler equality and the distribution and mode facts above. Starting with $0,1$ proves vanishing at every nonnegative degree.

### Step 3: Recover all tests and descend

Justification: Conjugating the angular integral interchanges degrees $j$ and $-j$. Reality of $u$ therefore gives vanishing at the remaining degrees. For smooth $f$, take the finite Fejér means of its circle averages with weights $1-|j|/(N+1)$ for $|j|≤N$. They converge uniformly to $f$ because rotation is jointly continuous on a compact product, the kernels are positive with integral one and their mass away from any neighborhood of zero tends to zero by the geometric sum formula. Every finite mean pairs to zero, and the sup norm bound passes this to $f$. Smooth tests are uniformly dense by a smooth partition of unity subordinate to a finite cover of small oscillation. Thus the two probabilities agree on continuous tests and are equal.

If the original surface is nonorientable, its orientation cover is connected since otherwise one component supplies a section. It is compact and second countable by lifting a finite evenly covered atlas, and lifting cells doubles the positive Euler characteristic. Apply the oriented argument there and the final descent implication of [GE-L2.2](GE-L2.2.md), as in GrassmannianEquidistribution.OrientationLift.uniqueness_descends.

## Lean correspondence

Native provider `GrassmannianYangyang.Provider.sphereUniqueness` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SphereUniqueness.lean` (module `GrassmannianYangyang.Provider.Paper.SphereUniqueness`), matching the frozen target `GrassmannianYangyang.sphereUniqueness` in `GrassmannianYangyang.Frozen.Paper.SphereUniqueness` with identical universe parameters and definitionally equal type:

- **Step 1 (oriented Euler-two reduction and difference distribution):** transports any closed connected oriented surface with `0 < surfaceEuler B M` into `Type 0` via a finite chart cover (`Small`), pulls back the orientation along a smooth diffeomorphism to apply `TauCeti.Manifold.Orientation.eulerChar_eq_two_sub_two_mul_genus`, and sets up the difference functional of `μ` and `liouville g` using `liouvilleMemAdmissible` (`GE-S2-liouville`) and `lowModes` (`GE-S2-low`).
- **Step 2 (recursive vanishing of nonnegative modes):** verifies `SmoothTest` closure under the vertical, geodesic-flow, and horizontal derivatives, establishes `IsDistribution` and `HasMode` for each mode projection of the difference functional, and proves vanishing of all nonnegative modes by two-step induction combining `transportModes` (`GE-S2-Fourier`) and `loweringInjective` (`GE-S6-inject`).
- **Step 3 (negative modes, Fejér approximation, smooth density, and nonorientable descent):** transfers mode vanishing to negative degrees by complex conjugation, recovers vanishing on all smooth tests via uniform Fejér kernel convergence on `AddCircle (2 * π)`, extends to continuous real tests via a smooth partition of unity from `exists_direction_bump` to deduce `μ = liouville g`, and handles nonorientable surfaces by doubling `surfaceEuler` on the connected orientation cover via `eulerChar_eq_mul_of_isCoveringMap` and descending through `orientationDoubleCover` (`GE-L2.2`).

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_9540dcaf6b52 | scope: statement | verdict: pass | campaign/reviews/special-rigidity-statement-v1.md
- 2026-12-14 | reviewer: ctx_5ac81affac87 | scope: acceptance | verdict: pass | campaign/reviews/special-sphere-acceptance-v1.md
