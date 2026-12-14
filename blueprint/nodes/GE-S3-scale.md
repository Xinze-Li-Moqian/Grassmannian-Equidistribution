---
id: GE-S3-scale
kind: step
status: audited
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:183-197"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.annularScaling
lean_module: GrassmannianYangyang.Frozen.Paper.AnnularScaling
lean_fingerprint: n1:000000002eff427d
provider_target: GrassmannianYangyang.Provider.annularScaling
provider_module: GrassmannianYangyang.Provider.Paper.AnnularScaling
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-scale: Cubic normal form and rescaling

## Statement

For nonzero twist b the map on a fixed positive s-annulus in z=√(2s/q) exp(iθ) is (θ+α+bs/q,s) up to a C¹ error O(q^(-3/2)), uniformly on the annulus.

For each fixed compact interval of positive s the lifted map is (θ+α+bs/q,s)+O_{C¹}(q^(−3/2)).

## Conventions

Use the smooth source germ. The C¹ norm includes both real derivatives in (θ,s), with the lift fixed by proximity to θ+α.

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Rescale the Cartesian error before lifting the angular coordinate (paper/sections/02-preliminaries.tex:183–197). Adapt `Elliptic.rescaled_twist` with twist coefficient b/2 and strengthen the qualitative `scaled_tangent_error` estimate by using a bounded fourth derivative.

### Step 1: Get quantitative bounds from the vanishing jet

Justification: Let P(z)=exp(i(a+b‖z‖²/2))z and R=F−P. Take a closed disk about zero of positive radius inside D. The continuous fourth derivative of R is bounded there by M. Along the segment from zero to z integrate successively using vanishing derivatives through order three at zero. This gives ‖DR(z)‖≤M‖z‖³/6 and ‖R(z)‖≤M‖z‖⁴/24. Both are real derivative estimates.

### Step 2: Work on a fixed enlarged annulus

Justification: Fix 0<l≤r and enlarge [l,r] to [l/2,2r]. For p=(θ,s) write w=√(2s) exp(iθ). The norm of w is bounded above and away from zero and its first derivatives are uniformly bounded for all θ. For q large and positive w/√q lies strictly in the disk. In √q F(w/√q)=Z+E the model is Z=exp(i(a+bs/q))w and the error E=√q R(w/√q). Its derivative in p is DR(w/√q)Dw. Thus ‖E‖+‖DE‖≤C₀ q^(−3/2). Both Z and 1/Z have bounded values and first derivatives uniformly in q and p.

### Step 3: Choose one smooth branch of the correction

Justification: Set d=E/Z. By the product rule its value and first derivative satisfy the same order estimate. Increase the lower threshold on q so |d|<1/2. Then 1+d is in the right half-plane, with smooth principal logarithm. For l/2<s<2r put G(p)=(θ+a+bs/q+Im log(1+d), s|1+d|²) and extend arbitrarily outside this open strip. The second coordinate is positive and the polar identity for 1+d gives chart_q(G(p))=F(chart_q(p)). Smoothness holds on a neighborhood of every target point, including the endpoints of [l,r]. For large q the sum of |b|r/q and the uniform logarithmic correction is less than π.

### Step 4: Bound both parts of the lifted error

Justification: On the disk |d|≤1/2 the functions Im log(1+d) and |1+d|²−1 vanish at zero and have uniformly bounded real derivatives. Their values are bounded by a constant times |d| and their derivatives in p by a constant times ‖Dd‖. Multiplying the second by s costs at most another fixed factor by the product rule. Enlarge one positive constant to control the sum of the plane and operator norms by C/(q√q). The estimates and threshold are uniform in θ and s, and the construction includes l=r.

## Lean correspondence

Provider: `GrassmannianYangyang.Provider.annularScaling` in
`GrassmannianYangyang.Provider.Paper.AnnularScaling`. The proof is native
and unconditional (axioms `propext`, `Classical.choice`, `Quot.sound` only,
no `Section*` imports), implementing Steps 1–4 directly via iterated mean
value estimates from the vanishing 3-jet, explicit annular derivative
bounds on the enlarged strip `Ioo (l / 2) (2 * r)`, the principal
logarithm branch `Im log(1 + d)` on `‖d‖ ≤ 1 / 2`, and `C¹` lifted error
bounds.

Earlier ingredient references at `836d63c`:
- `GrassmannianEquidistribution.scaled_tangent_error` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/Rescaling.lean:48`).
- `GrassmannianEquidistribution.Elliptic.rescaled_twist` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/Twist.lean:64`).

## Open issues

The quantitative estimate requires this smooth Taylor step beyond qualitative jet flatness.

## Review log
- 2026-12-13 | reviewer: ctx_82d0d730fc0b | scope: statement | verdict: pass | campaign/reviews/cycles-estimates-statement-v1.md
- 2026-12-14 | reviewer: ctx_5df80ab6753c | scope: expansion | verdict: pass | campaign/reviews/cycles-scale-expansion-v1.md
- 2026-12-14 | reviewer: ctx_357fc6108f72 | scope: acceptance | verdict: pass | campaign/reviews/cycles-scale-acceptance-v1.md
