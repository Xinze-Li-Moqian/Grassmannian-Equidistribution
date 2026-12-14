---
id: GE-S3-trace
kind: step
status: audited
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:233-246"
package: cycles
statement_inputs: [GE-D2-return]
proof_inputs: [GE-S3-scale, GE-S3-iterate, GE-S3-resonance, GE-S3-action]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.positiveTrace
lean_module: GrassmannianYangyang.Frozen.Paper.PositiveTrace
provider_target: GrassmannianYangyang.Provider.positiveTrace
provider_module: GrassmannianYangyang.Provider.Paper.PositiveTrace
layer: paper
lean_fingerprint: n1:000000004aa55092
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-trace: Sign of a nondegenerate crossing

## Statement

The determinant of the iterate minus identity is −Θₛδ′. At a crossing with negative determinant the trace exceeds two. Nondegeneracy and a signed extremum of the primitive supply this sign. Hyperbolicity descends to the least period.

For every sufficiently large q there exists a closing point with trace greater than two for the qth derivative return, and all points of its cycle have radius O(q^(−1/2)).

## Conventions

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Follow paper/sections/02-preliminaries.tex:215–246. Adapt `GrassmannianEquidistribution.Elliptic.small_cycle` to every sufficiently large q, using the signed minimum argument of `GrassmannianEquidistribution.Elliptic.action_minimum`, the area-coordinate version of `GrassmannianEquidistribution.Elliptic.crossing_identity` and the determinant argument of `GrassmannianEquidistribution.Elliptic.derivative_hyperbolic`.

### Step 1: Choose a lift with room for differentiation

Justification: Take C=√(12π/|b|)>0. Apply [GE-S3-scale](GE-S3-scale.md) on [π/(4|b|),7π/|b|], whose interior contains the entire enlarged strip of [GE-S3-iterate](GE-S3-iterate.md). Intersect the eventual bounds for these two inputs, [GE-S3-resonance](GE-S3-resonance.md) and [GE-S3-action](GE-S3-action.md) with q>0. For each such q choose a lift G on this wider strip and restrict its hypotheses to the enlarged strip. For every starting p=(θ,s) with s∈J, every prefix G^[j]p through q remains in the enlarged strip by the iteration result. Thus chart q (G^[j]p)=F^[j](chart q p) by induction, and these images belong to D and have norm ≤C/√q. The identities hold on a neighborhood of p as well. Indeed each of the finitely many prefixes is continuous there after shrinking inductively, since its value is interior to the wider strip where the next map is smooth. Thus the final conjugacy can be differentiated.

### Step 2: Obtain a periodic displacement

Justification: Write G^[q]=(Θ,S). Take m,h from the resonance result. On p(t)=(t,h(t)) the angle is t+2πm, and bΘₛ>0. Set δ(t)=S(p(t))−h(t), smooth by Step 1. The initial chart image is periodic by periodicity of h, hence so is its F^[q] image. The squared norm of this image is 2S(p(t))/q by positivity. Thus δ is periodic. The action result applied to this lift and graph gives integral zero over [0,2π].

### Step 3: Find a signed crossing

Justification: Define A(t)=b∫₀ᵗδ(s) ds. By periodicity and zero mean this is 2π-periodic. A minimum on the closed period interval is a global minimum on ℝ, including when attained at an endpoint. At a minimizing t, A′(t)=bδ(t)=0 and A″(t)=bδ′(t)≥0. Since b≠0, the radial coordinate closes. Put x=chart q p(t). It is nonzero since h(t)>0. The final angle differs by 2πm, so F^[q]x=x. Step 1 supplies the remaining closing and radius conditions.

### Step 4: Conjugate the derivatives and compute the sign

Justification: The polar chart derivative is invertible for positive s and unchanged by adding 2πm to θ. Differentiating Step 1 at p(t) therefore makes M=D(G^[q]) there similar to D(F^[q]) at x. Both have determinant one by the chain rule and the determinant hypothesis at each prefix. Differentiating the angular equation gives Θₜ−1=−Θₛh′, while δ′=Sₜ+(Sₛ−1)h′. Expanding the two-by-two determinant gives det(M−I)=−Θₛδ′≤0 by bΘₛ>0 and bδ′≥0. The supplied nondegeneracy at this closing iterate excludes equality. Thus 2−tr M=det(M−I)<0, proving the required trace inequality in the original plane.

### Step 5: Interpret the marked iterate

Justification: The estimates already hold at the requested q with a constant independent of q. For the least-period consequence in the paper, the least positive return divides q by division with remainder. The derivative at q is a power of that at the least period. A unit-modulus eigenvalue would stay on the unit circle under powering, impossible for a determinant-one matrix of trace greater than two.

## Lean correspondence

Adapt `crossing_identity` and `action_minimum` from radii to the lifted angular equation and the periodic primitive of signed area displacement. `derivative_hyperbolic` excludes unit-modulus multipliers. Here the conclusion requires trace strictly above two for every sufficiently large q.

- Adapt `GrassmannianEquidistribution.Elliptic.crossing_identity` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:47` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.action_minimum` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:51` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.derivative_hyperbolic` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:28` at `836d63c`.

The provider uses all four frozen inputs. It proves smooth prefix conjugacy on a neighborhood
of each graph point and recovers periodicity of the radial displacement from the norm of the
projected orbit. It applies `GrassmannianEquidistribution.periodic_minimum` to the signed
primitive. The polar derivative gives the similarity of the lifted and original returns, and
`GrassmannianEquidistribution.Planar.displacement_det` turns the strictly negative crossing
determinant into the trace inequality. The frozen conclusion is at the marked iterate, so it
finishes with the uniform radius bound in Step 5.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_82d0d730fc0b | scope: statement | verdict: pass | campaign/reviews/cycles-estimates-statement-v1.md
- 2026-12-14 | reviewer: ctx_348ed130e80d | scope: expansion | verdict: pass | campaign/reviews/cycles-trace-expansion-v1.md
- 2026-12-14 | reviewer: ctx_75a7f49b1b5d | scope: acceptance | verdict: pass | campaign/reviews/lead-3-positive-trace-acceptance.md
