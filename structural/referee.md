# Mathematical review of the smooth support and density proofs

I reviewed the revised Lemma 3.1, its weak gap, Jacobi probe, minor
and adjoint helpers, the scalar index identity, Corollary 3.2 and the
selection step in Proposition 4.4. This is a mathematical source review.
Compilation and the global axiom audit are separate checks. I worked
on the angular continuation alternative for Proposition 4.2 and do
not count this report as independent review of that part.

## Support for a smooth metric

**Fejér bound.** In the bilinear pairing, let m be the Liouville
integral of a nonnegative smooth real test ψ and let aⱼ be the real
part of the integral of its dual mode j+1 against the admissible law.
The completion u has coefficients doubled. Zero mass on the test
gives m + 2∑aⱼ = 0 by reality of the completion. For |w|=1,
the squared geometric sum of length n+1 dominates
(1−Re(wⁿ⁺¹))/2 since |w−1| ≤ 2. Integrating this inequality against
the rotated test on the product of the law and Haar probability gives

    m − aₙ ≤ 2 ((n+1)m + 2∑_{j<n}(n−j)aⱼ)
           = −4∑ⱼ min(n+1,j+1)aⱼ.

The derivative mode multiplier is −i(j+1), so the limit on the right
is twice Im u(Vψ). The absolute summability needed to pass to the
limit follows by applying the mode expansion also to Vψ. Thus
Im u(Vψ) ≥ m/2. Full support of Liouville probability makes this
strictly positive for any nonzero nonnegative test supported in the
gap. The factor of two and sign match the formal convention. The
quantitative estimate is internal to the argument. The exported
lemma only requires strict positivity.

**Index and jets.** The scalar index identity only needs the solution
to be nonzero on the closed support of the test. Away from it both
quotients involving the test vanish locally, including at additional
zeros of the Jacobi solution. The derivative term integrates to zero
because its primitive is compactly supported and continuously
differentiable. The normalized solution based strictly before the
support must therefore acquire a later zero when the index is negative.
No global nonvanishing hypothesis was used. For
Yₜf = V(f ∘ φ₋ₜ) ∘ φₜ, the initial derivative is −df(H) with H=[V,X].
The initial value is df(V). Independence of the frame allows these
two numbers to be prescribed at one point. A centered coordinate
linear form cut off by a bump realizes the required differential.

**Minors and adjoints.** Choose two probes giving the normalized
fundamental columns A,B at time s along the selected orbit. Their
three cyclic minors at the selected point are
A(l)B(r)−B(l)A(r), −B(r), B(l). Each is positive for the times
provided by the three-time lemma. Multiplication by one nonnegative
bump in the common positivity neighborhood gives globally nonnegative
coefficients a,b,c, positive at the selected point. For every x the
three probe and test trajectories solve a single scalar Jacobi
equation. Hence their three-column evaluation determinant vanishes,
even if the two probes are dependent at x. The resulting identity
aYₛ+bYₗ+cYᵣ=0 acts on all tests.

Each Yₜ integrates to zero against Liouville probability by rotation
and flow invariance. For F=Yₛa+Yₗb+Yᵣc, the product rule and that
operator identity give F²=Yₛ(aF)+Yₗ(bF)+Yᵣ(cF). Integration, continuity
and full support force F=0. On the other hand each summand pairs
with u with positive imaginary part. Indeed f ∘ φ₋ₜ stays nonnegative
and nonzero, with support in the gap by flow invariance of the
admissible support. Invariance of u gives the desired weak-gap pairing.
This contradiction uses smooth metric geometry only. On a nonorientable
surface the connected orientation cover lifts both admissibility and
conjugacy and its support projects into the original support. I found
no sign, support, regularity or orientation defect.

## Selection and density

The conjugate locus is open. On a fixed analytic model, any nonempty
relatively open subset is therefore open in the smooth metric space.
Baire selection intersects the two residual sets for base
equidistribution and jets with transversality. A cumulative orbit
cluster is admissible. The smooth support result forces a hit in the
open conjugate locus on the bundle. Reversal and flow invariance
transport this property to the given mark. A negative test is chosen
there, so there is no need for an unchanged test through reversal or
a time shift.

Nearby hyperbolic selection and the Kupka–Smale and homoclinic inputs
supply a tested marked configuration, upstairs in the nonorientable
case. The marked locus is open by persistence. Analytic approximation
is used once, inside its intersection with the prescribed open set.
This step does not assume that a residual set contains an analytic
metric. Uniqueness descends by the orientation cover when needed.
Pullback identifies the index using scalar curvature and the geodesic
flow, and the metric homeomorphism transports relative density back to
the smooth surface.

This verifies the logical order of the reduction conditional on its
imported theorems. It neither removes the generic dynamical inputs nor
asserts that support at one metric is stable as a pointwise property.
I found no mathematical obstruction in these steps.
