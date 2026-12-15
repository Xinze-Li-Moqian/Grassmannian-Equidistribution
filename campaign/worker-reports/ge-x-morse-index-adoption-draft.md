# GE-X-morseIndex • proposed Proof and lemma contracts

Draft for Lead 11, ctx_1a7e69e3ec16. Preserve the frozen statement. Use the two-dimensional normal line and the scalar Dirichlet test theorem. This proves the strict sign criterion without developing multiplicities or spectral flow.

## Source boundaries

In formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian, Jacobi/Conjugate/Basic gives isConjugateOn_iff. Jacobi/Conjugate/Shortening gives IsConjugateOn.exists_isPiecewiseContMDiffOn_indexForm_neg on [a,b] for a<c<b. Its output is a piecewise smooth field. IndexForm/Kernel detects endpoint degeneracy and IndexForm/ShortSegment gives short-interval positivity. Neither implies global positivity from the absence of interior conjugacy by itself. IndexForm/Normal supplies the tangential splitting pattern. The route below implements the corner perturbation in Shortening directly on smooth scalar tests, avoiding a new density theorem for piecewise fields.

Project paths under formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian are Jacobi/Segment.lean (conjugate_segment_iff), IndexForm/Dirichlet.lean (dirichletIndex_neg_iff, dirichletIndex_test), and IndexForm/Scalar.lean (localize the private square identity). Use the latter as a proof pattern. Its global positivity hypothesis fails at a.

## Proof

Fix g,γ,a,b,P,C as in the predicate. Write T=γ′ and e_i=⟨T(a),P_i(a)⟩. Metric compatibility and parallelism give the same components throughout [a,b]. The frame spans by finrank, hence e is unit. Set n=(−e₁,e₀) and N=Σ n_i P_i. Then T,N are parallel orthonormal on the interval. Put K=Σ n_i n_j C_ij in bounded continuous functions. Curvature antisymmetry kills T in the input and the output pairing of R(·,T)T. Expanding in T,N yields C_ij=n_i n_j K on [a,b]. No bound or geometric identity outside the interval beyond the supplied bounded continuity is used.

For V in the frozen product space put u=Σ e_i V_i and v=Σ n_i V_i. Linearity of gradient and value, orthogonality and expansion of the L² pairings give

    segmentIndex C V = ‖gradient u‖² + dirichletIndex K v.val.

For the potential term work almost everywhere on restricted volume using coeFn_mulLpL. Conversely V_i=n_i v gives u=0. Thus strict negativity is equivalent by dirichletIndex_neg_iff to Q(w)<0 for some smooth test compactly supported in (a,b), where Q(w)=∫(w′²−Kw²). Both w and w′ vanish off the support.

Take the global Jacobi field J with J(a)=0, DJ(a)=N(a) by Jacobi/Existence on univ. Jacobi/Tangential, IsJacobiFieldOn.inner_curveVelocityWithin_eq, gives J perpendicular to T. Write j=⟨J,N⟩, so J=jN on [a,b]. By Jacobi/Smoothness and the frame assumptions j is smooth at every interval point. Metric compatibility gives j′=⟨DJ,N⟩, and Jacobi/Basic, IsJacobiFieldOn.hasDerivWithinAt_inner_alongCurveWithin, gives j″=−Kj on the interior. Here j(a)=0 and j′(a)=1. At each interior zero c we have j′(c)≠0 by Jacobi uniqueness, since DJ(c)=j′(c)N(c). For a<c<b, j(c)=0 iff a,c are conjugate. For the reverse implication extend the witness to univ by conjugate_segment_iff. Its tangential component is affine and zero at both ends, hence its initial derivative is perpendicular to T(a). It is a scalar multiple of J by uniqueness, with nonzero multiplier by nontriviality. Conversely J is nontrivial by its initial derivative, so apply the same equivalence back to the segment.

If j has no zero inside, enclose the test support strictly inside [p,q]⊂(a,b). On that compact interval

    w′²−Kw² = (w² j′/j)′ + (w′−w j′/j)².

Integrate by FTC. Both boundary terms vanish. This implies Q(w)≥0 even if j(b)=0.

Suppose j(c)=0 with a<c<b. Choose a smooth test h supported in (a,b) with h(c)=−j′(c). Choose a fixed smooth step σ equal to zero on (−∞,1] and one on [2,∞), valued in [0,1], with |σ′|≤D. For ε>0 with 4ε<c−a set χ=σ((s−a)/ε)σ((c−s)/ε), wε=χj. This is a smooth test supported in [a+ε,c−ε], since the product vanishes locally outside the smooth region. Integrating the derivative of χ²jj′ gives Q(wε)=∫χ′²j². The derivative is zero except on two strips of length ε. There |χ′|≤2D/ε and |j|≤2εM with M bounding |j′| on [a,c]. Thus 0≤Q(wε)≤32D²M²ε.

For B the polarization with B(w,w)=Q(w), move the derivative onto h to obtain B(wε,h)=∫_[a,c] χj(−h″−Kh). Replacing χ by 1 changes this by at most 4ε times the supremum of |j(−h″−Kh)| on [a,c]. Integrating the Wronskian derivative (j′h−jh′)′ gives limit j′(c)h(c)=−j′(c)²<0. It suffices that the ODE holds on (a,c) for interval FTC. Choose λ>0 with λ|Q(h)|<j′(c)²/2. Then take ε small with B(wε,h)<−j′(c)²/2 and Q(wε)<λj′(c)²/2. Expansion gives Q(wε+λh)<0. The freedom to take h(c) nonzero uses c<b exactly. Apply the scalar test equivalence and lift via n.

## Proposed independent child statements

1. ParallelReduction returns constant orthonormal e,n, N=Σ n_i P_i parallel and smooth on [a,b], T=Σ e_i P_i and C_ij=n_i n_j K there, with K as above.
2. SobolevRotation takes any real orthonormal pair e,n and the restricted rank-one coefficient equality. It returns (∃ V, segmentIndex C V<0) ↔ (∃ w : 𝓓((a,b),ℝ), Q(w)<0). Only the project Dirichlet API and linear algebra are needed.
3. JacobiDetector takes 1 and returns j smooth at each interval point with j(a)=0, j′(a)=1, j″=−Kj on (a,b), and for every c in (a,b), both j(c)=0 ↔ IsConjugateOn IB γ (Icc a c) a c and j(c)=0 → j′(c)≠0.
4. InteriorSquare takes j smooth on (a,b) satisfying the scalar equation and nowhere zero there, and gives Q(w)≥0 for every such test.
5. CutoffCorner takes a<c<b, j smooth at each point of [a,c] with the interior equation, j(a)=j(c)=0 and j′(c)≠0. It returns a test in (a,b) with Q<0. Split the cutoff bound and the mixed Wronskian bound into separate private lemmas.
6. Assemble 1 and 3 with the independent 2,4,5. No assumption that γ is minimizing, that b is nonconjugate, or that P was chosen adapted to velocity enters the proof.

These are mathematical drafts only. The cutoff estimates and frame-to-Sobolev identity are new proof obligations. No Lean compilation is claimed.
