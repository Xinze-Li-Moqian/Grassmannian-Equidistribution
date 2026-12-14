---
id: GE-S3-stable
kind: step
status: accepted
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:176-181"
package: analytic
statement_inputs: [GE-D2-return, GE-D2-KS, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-X-abbondandoloMajer, GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.stableChart
lean_module: GrassmannianYangyang.Frozen.Paper.StableChart
lean_fingerprint: n1:00000000b71fe44a
provider_target: GrassmannianYangyang.Provider.stableChart
provider_module: GrassmannianYangyang.Provider.Paper.StableChart
layer: paper
---

# GE-S3-stable: Analytic stable germ

## Statement

At the hyperbolic orbit pass to a regular analytic section with saddle return and straighten its analytic stable curve.

At each mark of a hyperbolic periodic orbit there is an analytic transverse chart with return fixed point (0,0) and local stable curve y=0.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-return](GE-D2-return.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Expand paper/sections/03-conjugate-points.tex:176–181. Adapt `GrassmannianEquidistribution.SmoothMetric.hyperbolic_saddle` by comparing two transverse germs and `GrassmannianEquidistribution.stableGraph_of_saddle` by tracking the trapping condition through the change of coordinates.

### Step 1: Construct regular analytic flow coordinates

Justification: Write p=a.point and T=a.period. The unit bundle is the analytic level set g(v,v)=1 in the tangent bundle, regular since the radial derivative is 2. Its geodesic vector field X is analytic by the Christoffel formula and nonzero since its base projection is the unit vector. Local analytic dependence for the geodesic ODE gives the analytic flow germ at time zero and, by finitely many compositions along the compact time segment, at time T near p. In local analytic coordinates choose a plane complementary to X(p) and parametrize it by an analytic slice s with s(0)=p. The map (t,y)↦φₜs(y) has invertible derivative at zero. Its analytic local inverse e gives FlowCoordinates, with clock and projection π. The slice into the ambient tangent bundle is analytic. Extend π locally to nonzero tangent vectors by first normalizing v↦v/√g(v,v), and arbitrarily elsewhere. This verifies the ambient extension in Regular. The map R=π∘φ_T∘s fixes zero and is analytic there, hence e is a ReturnChart.

### Step 2: Transfer the determinant to this section

Justification: Use [GE-X-symplecticReturn](GE-X-symplecticReturn.md) at the given marked period to get σ,P,δ with σ(Pu)=φ_{δ(u)}σ(u) near zero and δ(0)=T. Put H=π∘σ. The prescribed horizontal and covariant vertical derivatives of σ identify its tangent image with p⊥⊕p⊥ in the connection splitting. This is complementary to the flow line spanned by (p,0) in velocity notation. Thus DH(0) is invertible since Dπ kills precisely that line. Write σ(u)=φ_{τ(u)}s(Hu) with τ the box clock. Then H(Pu)=R(Hu) near zero, since the extra time δ(u)−T+τ(u) tends to zero and projection is unchanged by small time shifts near p. Differentiation conjugates DP(0) to DR(0). The given symplectic form is nonzero in dimension two, so preservation forces determinant one and hence det DR(0)=1.

### Step 3: Apply the analytic graph theorem in an eigenbasis

Justification: HyperbolicReturn excludes every unit-modulus multiplier of this regular chart. Nonreal roots would be conjugate with product one and a repeated real root would be ±1. Thus there are distinct real eigenvalues λ,ν with 0<|λ|<1<|ν|. Change the transverse coordinates linearly to the corresponding eigenbasis, leaving time unchanged. Denote the new analytic return by f. Its derivative is diagonal and invertible. Restrict by the analytic inverse function theorem to an open partial homeomorphism with analytic inverse. Apply [GE-X-abbondandoloMajer](GE-X-abbondandoloMajer.md) at order ω with real factors and the maximum norm. The stable and inverse unstable norms are |λ| and 1/|ν|. Choose an allowed radius R₀>0 within the germ agreement domain. The graph y=w(x) on |x|≤R₀ equals the points trapped in the closed R₀-ball and converging to zero. The restricted return and the actual return have identical iterates as long as they stay in this ball. Also w is analytic near zero with w(0)=w′(0)=0.

### Step 4: Straighten the graph without changing the flow time

Justification: Use Ψ(x,y)=(x,y+w(x)) from new transverse coordinates to old ones, with inverse subtracting w. Compose the inverse flow box in the eigenbasis with (t,u)↦(t,Ψu) on sufficiently small open sets. The new slice is the previous slice composed with Ψ, and its projection is Ψ⁻¹ composed with the previous projection. This preserves the flow-coordinate law, analytic ambient slice and differentiable ambient extension. Its return G agrees with Ψ⁻¹∘f∘Ψ near zero. Hence it is analytic at zero, with the same diagonal derivative since DΨ(0)=I.

### Step 5: Verify both trapping implications at one radius

Justification: Choose r>0 so the closed r-ball lies in the conjugacy neighborhood and Ψ maps it inside the R₀-ball. If u is trapped there under G and converges to zero, induction transports all iterates by Ψ. The graph criterion implies Ψu lies on the graph, hence u₂=0. Conversely for small |x|, Ψ(x,0) belongs to the graph. Its f-image remains trapped and convergent by dropping the first iterate, so G(x,0)=(a(x),0) locally. Since a(0)=0 and a′(0)=λ, choose |λ|<c<1 and 0<ε<r with |a(x)|≤c|x| for |x|<ε. Induction traps every such axis point inside the r-ball and gives convergence by the geometric bound. This proves the required equivalence in a neighborhood of zero for that single r.

## Lean correspondence

The symplectic input supplies a smooth transverse section. Transfer the linear return to a separate analytic flow box before diagonalizing. Straighten the stable graph and compare trapping radii for `trappedStable` in the new coordinates.

The provider constructs the analytic box and ambient projection on the orientation cover and pushes them down through a local analytic inverse. Analyticity of the lifted time map suffices for the projected return at the marked period, including when the lifted point changes sheet. The existing symplectic-return bridge transfers its determinant to this regular chart. A continuous extension of the stable graph from the closed interval gives a global shear whose germ is analytic. Its exact conjugacy transports trapped iterates, and the derivative bound on the straightened axis yields trapping and convergence in the opposite direction.

- Adapt `GrassmannianEquidistribution.SmoothMetric.hyperbolic_saddle` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Multipliers.lean:29` at `836d63c`.
- Adapt `GrassmannianEquidistribution.stableGraph_of_saddle` from `formalization/GrassmannianEquidistribution/Paper/External/AbbondandoloMajer.lean:61` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
- 2026-12-14 | reviewer: ctx_f5b74c2fafc8 | scope: expansion | verdict: pass | campaign/reviews/analytic-stable-expansion-v1.md
- 2026-12-14 | reviewer: ctx_6445b8b76532 | scope: acceptance | verdict: pass | campaign/reviews/analytic-stable-acceptance-v1.md
