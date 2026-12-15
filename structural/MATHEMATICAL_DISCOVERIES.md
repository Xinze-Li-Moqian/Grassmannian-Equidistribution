# Mathematical discoveries

## An exact rotation formula and an optimal constant

The manuscript proves the gap estimate by Abel regularization, conditional disintegration over a coordinate rectangle and uniform convergence of the differentiated kernel on smaller arcs. The following replacement uses a single function on the circle.

For real smooth ψ ≥ 0 with μ(ψ) = 0 set A(t) = μ(ψ ∘ Qₜ). The function A is smooth, nonnegative, π-periodic and vanishes to order at least two at 0 and π. Its mean is m(ψ). The exact formula is

    Im F(Vψ) = ∫ A(t) / sin²(t) dt/(2π) ≥ m(ψ).

The finite geometric square of length N has integral against A equal to −2∑ min(k,N) aₖ for k ≥ 1, where aₖ are cosine moments. This follows by expanding the square and subtracting N times Fourier inversion at zero. Take the limit using absolute summability after one differentiation. The other expression for that square is (1−cos Nt)/(1−cos t). Average the limiting quotient at t and t+π to obtain the displayed identity. The lower bound is strict for a nonzero test, and the antipodal flat torus law with ψ = sin²ⁿ θ gives ratios 2n/(2n−1). The constant cannot increase uniformly.

The main path uses the smaller finite inequality giving half the Liouville integral and exports just strict positivity. The independent [sharpGap](sharp/Sharp.lean) multiplies the geometric square by sin² t ≤ 1. Its first two moments give the full Liouville constant. It only requires zero test mass and uses no admitted mathematics. The exact integral formula, strict improvement at a fixed nonzero test and optimality example above are mathematical proofs. Lean verifies the inequality with constant one. Compare 291 lines and 35,166 theorem objects for the stronger standalone variant with 283 lines and 30,370 for the active variant. The full proof and the accompanying support argument are in [support.tex](support.tex).

## A relation built from two test jets

The manuscript already transports the vertical derivative. Its three coefficients can be constructed without any differential statement about a family of fundamental matrices. Realize two scalar Jacobi solutions at a single point using two first jets. The three minors of the evaluation matrix vanish in the required linear combination at every point by rank at most two, even when both probes become dependent. A common bump localizes all three coefficients. The global product rule tested against the divergence defect itself gives its squared integral equal to zero. This explains why the coefficient derivatives cancel. The proof applies to all smooth metrics, without choosing pointwise values of a distribution on any orbit.

## Angular continuation and phase

The exponential damping argument for a continuous holomorphic disk function uses the maximum principle on one cap. Lean also checks the zero-boundary reflection proof in isolation. A Fourier-only argument with products of translates is included as a mathematical alternative. See [the comparison](arc-candidates/README.md). For the phase, [real jets](phase/phase.tex) replace the complex Taylor extension by a real Leibniz estimate. Transporting the differential operator back into the cutoff coordinates gives a separate [written proof](phase/transport.tex) which avoids composition estimates altogether. The general weighted Leibniz principle is already present in the original Lean library.

## Simultaneous angular differentiation

For the angle kernel use the whole potential v ↦ ∫ |Im(v conjugate(w))| dκₓ(w) in C(closed disk, ℝ). Differentiation in this Banach space yields a common exceptional set for all v. Evaluation at v depending on the first vector is now legitimate. The independent mathematical interest lies in the uniform conclusion. This change simplifies the Lean treatment of the regularized integrals. The manuscript uses a different short-segment argument, so the [currents note](currents.tex) is an alternative and makes no page-count claim.
