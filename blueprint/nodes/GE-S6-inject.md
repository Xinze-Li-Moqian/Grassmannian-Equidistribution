---
id: GE-S6-inject
kind: step
status: accepted
source: "paper/sections/06-conclusion.tex:115-123"
package: special
statement_inputs: [GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D4-chi, GE-D1-flow]
proof_inputs: [GE-X-BLP-genusZero]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.loweringInjective
lean_module: GrassmannianYangyang.Frozen.Paper.LoweringInjective
lean_fingerprint: n1:00000000849b5c21
provider_target: GrassmannianYangyang.Provider.loweringInjective
provider_module: GrassmannianYangyang.Provider.Paper.LoweringInjective
layer: paper
---

# GE-S6-inject: Injectivity of lowering on the sphere

## Statement

On the two-sphere η₋ is injective on each positive degree, by absence of holomorphic k-differentials and elliptic regularity for distributions.

For every smooth metric on S², integer k≥1 and distribution w of fibre degree k, η₋w=0 implies w=0.

## Conventions

BLP arXiv 2301.07391v3, SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`. Use the lowering operator on degree k viewed as a line-bundle operator on the base.

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Prove smoothness by combining the vertical mode equation and the lowering equation into an elliptic system on the unit bundle. Then use the smooth kernel dimension in Bohr–Lefeuvre–Paternain, Lemma 2.2(i), as in paper/sections/06-conclusion.tex:115–123.

### Step 1: Obtain two weak equations with the bilinear signs

Justification: Write $V$ for rotation, $X$ for the geodesic generator and $H=[V,X]$. In an oriented orthonormal frame, $V$ is angular differentiation and $X$ projects to the unit vector of angle $θ$. Hence $H$ projects to its positive quarter turn by differentiation of the projected coefficients. Thus $V,X,H$ form a real smooth frame. Their actions on smooth tests coincide with the three derivatives in the target by the flow chain rule and the displayed bracket.

Write $P_k$ for GrassmannianEquidistribution.Surface.dualMode. Its test character is $e^{ikθ}$, so integrating by parts over a full turn gives $P_k(Vf)=-ikP_k f$ with zero endpoint term. All projections are smooth by differentiation under the compact integral. Applying HasMode first to $Vf$ and then to $f$ and using complex linearity gives
$$
 w(Pf)=w(Qf)=0,\qquad P=V+ik,\quad Q=(X+iH)/2.
$$
Here the second equation is the given hypothesis. No conjugation enters the pairing.

### Step 2: Derive rapid decay for localized tests

Justification: Work in a relatively compact angular chart with coordinates rescaled into $(-π,π)^3$. Extend compactly supported chart tests by zero. On any fixed compact support inside the chart there are $C,m$ bounding $|w(f)|$ by $C$ times the maximum of all coordinate derivatives through order $m$. Otherwise choose tests with value of modulus one and derivatives through order $n$ below $1/n$. This sequence is TestNull by the chain rule on compact overlaps, including the global sup bound, contradicting IsDistribution.

For any smooth compactly supported cutoff $a$ and nonzero integer frequency $ξ$, put $λ=|ξ|$, $ω=ξ/λ$, $E=e^{iξ·x}$. Write $p=iω(V)$ and $q=i(ω(X)+iω(H))/2$ in these coordinates. On the compact support times the unit sphere $D=|p|²+|q|²$ has positive minimum by the frame property. Set $b=\bar p/D$ and $c=\bar q/D$. All their coordinate derivatives of each fixed order are uniformly bounded there. Product differentiation gives
$$
 P(Eba)+Q(Eca)=λEa+E R_ω a,\qquad R_ω a=P(ba)+Q(ca).
$$
The conjugates here only construct a right inverse to the symbol. Both test inputs have the same support bound. By Step 1, iterating yields $w(Ea)=(-1/λ)^N w(E R_ω^N a)$. The finite-order estimate bounds the last value by $C_N(1+λ)^m$ because the differentiated amplitudes have uniform bounds for each fixed $N$. Taking $N$ arbitrarily large proves rapid decay.

### Step 3: Recover a smooth representative

Justification: On the coordinate torus form the series with coefficient $(2π)^{-3}w(a e^{-iξ·x})$ at $ξ$. Step 2 gives absolute uniform convergence after every number of derivatives, hence a smooth density relative to coordinate Lebesgue measure. Its integral against each exponential agrees with $w$ applied to that exponential times $a$. Extend by linearity and approximation to smooth periodic tests, using products of Fejér kernels in the three coordinates. These means converge uniformly for every derivative by convolution with an approximate identity, so the finite-order bound applies after multiplication by $a$.

Take $a=1$ on a smaller patch and divide the density by the strictly positive smooth coordinate density of Liouville probability. This gives a smooth function representing $w$ on tests supported in that patch. On overlaps the differences pair to zero against every supported smooth test, hence vanish by testing with a nonnegative bump times their complex conjugate. Glue and use a finite smooth partition of unity to obtain a global smooth $F$ with $w(f)=∫ Ff\,dm_g$ for all smooth tests.

### Step 4: Identify the smooth kernel and conclude

Justification: In a positive orthonormal frame $e_1,e_2$ write $\nabla e_1=αe_2$, $\nabla e_2=-αe_1$. The volume is proportional to $dA\,dθ$, and $X$ has base component $v=\cos θ\,e_1+\sin θ\,e_2$ and angular component $-α(v)$ by parallel transport. The base divergence at fixed angle is $α(Jv)$ for the quarter turn $J$, cancelling the angular derivative $-α(Jv)$. Thus both $X$ and $V$ have zero divergence, and so does their bracket by the commutator of Lie derivatives. Integration by parts in Step 1 therefore yields $VF=ikF$ and $(X+iH)F/2=0$ pointwise by the same test separation as in Step 3.

Apply [GE-X-BLP-genusZero](GE-X-BLP-genusZero.md) with the supplied Euler equality, orientation and integer $k$. The second kernel characterization puts $F$ in $K_-$, whose basis has index type $\mathrm{Fin}((1-2k).toNat)$. This is empty for $k≥1$, so the basis spans only zero. Thus $F=0$ and its integral against each smooth test vanishes, precisely the requested conclusion.

## Lean correspondence

Native provider `GrassmannianYangyang.Provider.loweringInjective` in `GrassmannianYangyang.Provider.Paper.LoweringInjective`, split into three internal helper submodules:

- **Step 1 (weak vertical and lowering equations in oriented angular charts):** `GrassmannianYangyang.Provider.LoweringInjective.chartDistribution`, `GrassmannianYangyang.Provider.LoweringInjective.extendChartTest`, `GrassmannianYangyang.Provider.LoweringInjective.verticalDerivative_chart`, `GrassmannianYangyang.Provider.LoweringInjective.flowDerivative_chart`, `GrassmannianYangyang.Provider.LoweringInjective.horizontalDerivative_chart`, `GrassmannianYangyang.Provider.LoweringInjective.dualMode_verticalDerivative`, and `GrassmannianYangyang.Provider.LoweringInjective.weak_vertical_mode_eq` pull back the distribution to angular charts, compute the chart formulas for the frame fields, and establish the weak vertical mode equation via periodic integration by parts alongside the given lowering hypothesis.
- **Steps 2–3 (elliptic regularity and smooth representative):** `GrassmannianYangyang.Provider.LoweringInjective.exists_local_smooth_density_in_chart` applies microlocal elliptic regularity from TauCeti to the elliptic first-order system in each chart to deduce empty wave front set and extract a local smooth coordinate density. `GrassmannianYangyang.Provider.LoweringInjective.chartDensity` and `GrassmannianYangyang.Provider.LoweringInjective.chartDensity_change` define the intrinsic positive coordinate volume density directly from the orthonormal frame without external Liouville stubs and establish its Jacobian change-of-variables law so the local densities glue across overlaps into a global smooth function.
- **Step 4 (divergence-free IBP, smooth kernel, and conclusion):** `GrassmannianYangyang.Provider.LoweringInjective.ibp_V_chart`, `GrassmannianYangyang.Provider.LoweringInjective.ibp_X_chart`, and `GrassmannianYangyang.Provider.LoweringInjective.ibp_H_chart` prove zero-divergence integration by parts for the frame fields to pass the weak equations to pointwise smooth equations on the glued representative, `GrassmannianYangyang.externalBLPGenusZero` (`GE-X-BLP-genusZero`) forces the smooth kernel element of degree $k \ge 1$ to vanish, and a finite smooth partition of unity concludes $w(f) = 0$ for every smooth test.

## Open issues

Propose external GE-X-BLP-genusZero for Lemma 2.2(i) p. 9, dim ker(η₋ on smooth degree k)=max(1−2k,0) for every integer k on a closed oriented genus-zero surface. Supply the elliptic regularity bridge internally. The authors of the present paper observe that the induction in the proof of BLP Lemma 5.2, p. 24, (5.3), uses no curvature assumption (paper/sections/06-conclusion.tex:115–123). No second stub for that induction is needed.

## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
- 2026-12-14 | reviewer: ctx_6ebe638ff15a | scope: expansion | verdict: pass | campaign/reviews/special-research-expansion-v1.md
- 2026-12-14 | reviewer: ctx_5b5e8f3d632a | scope: acceptance | verdict: pass | campaign/reviews/special-inject-acceptance-v1.md
