# Mathematical findings

## Testing the angular gap by a finite trigonometric sum

For a real nonnegative test supported off the measure, its angular response f is smooth, nonnegative and vanishes at the origin. Its constant coefficient is the Liouville integral by the prescribed marginal. The geometric sum bounds 1−cos(Nθ) above by twice the squared modulus of the first N exponentials. Integrating and using f(0)=0 changes the triangular Fourier weights into min(k,N). The derivative pairing supplies the summable majorant k times the absolute cosine coefficient. This yields the lower bound of half the Liouville integral without choosing versions of any conditional density.

The exact calculation is in [A.tex](A.tex). The Lean proof in [WeakGap](../../formalization/Grassmannian/Paper/Theorem_1_3/Lemma_3_1/WeakGap.lean) establishes the quantitative inequality internally. Its exported conclusion is strict positivity for a nonzero test. The sign follows from bilinear pairing with the angular derivative of the test.

## Recovering a smooth relation from two scalar probes

At the reference point one can prescribe the two Jacobi data by prescribing a differential on V and −H. Multiply coordinate functions by a bump equal to one near that point. The existing cotangent transport calculation turns each test into a scalar solution. Evaluate two such probes at the three selected times and take their signed two-by-two minors. They are smooth functions of the initial point. They have the required signs near the reference point. A third test produces a dependent row by the two-dimensional solution space, even if the probes cease to be independent elsewhere. This only uses smooth dependence of transported **tests**. No smooth dependence theorem for families of fundamental matrices is required here.

For a nonnegative local bump ψ put bᵢ=cᵢψ. If D is the sum of Yᵢbᵢ, then the product rule gives D²=Σ Yᵢ(bᵢD). Integration and full support force D=0 everywhere. This provides the formal adjoint identity with variable weights and avoids restricting a distribution to a single orbit. See [A.md](A.md).

## One scalar obstruction in two arguments

A negative index test forces a later zero of the normalized solution starting before its support. Otherwise the localized square inequality contradicts the test. In the support proof the resulting three times yield a positive linear dependence for all tests. In the analytic proof a nonzero characteristic covector would give a nontrivial scalar solution nonnegative at every time. The same three times give a strictly negative value. This removes the separate argument through strict positivity and the complete-line positive-solution identity. It retains the proved finite-interval inequality and the intrinsic Morse theorem.

## Real phase estimate and continuation

[The real-variable estimate](B.tex) puts the density in the initial amplitude and differentiates by the transported angular field divided by the normalized slope. In angular coordinates the density Jacobian converts the divergence into an ordinary angular derivative. Fubini avoids differentiating the measurable base coefficients. There are two independent Lean estimates, described in [B.md](B.md). The complete direct flow-box route is a paper argument.

[The disk argument](C.tex) rotates an arc to cover the circle and applies the maximum principle to a finite product. Isolation of zeros rules out a nonzero factor function. Evaluating at the center removes the constant immediately for the strictly positive modes. This proof and the propagation argument are integrated into Lean.
