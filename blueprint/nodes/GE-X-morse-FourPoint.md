---
id: GE-X-morse-FourPoint
kind: lemma
status: audited
source: "Gromov_Hyperbolicity.thy, hyperb_quad_ineq and Gromov_hyperbolic_subsetI2"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.productBound_iff_fourPoint
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.FourPoint
lean_fingerprint: n1:0000000092c51169
provider_target: GrassmannianYangyang.Library.Hyperbolic.productBound_iff_fourPoint
provider_module: GrassmannianYangyang.Library.Hyperbolic.FourPoint
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-FourPoint: Equivalent four-point sum inequality

## Statement

Gromov_Hyperbolicity.thy, hyperb_quad_ineq and Gromov_hyperbolic_subsetI2. Equivalent sum inequality with additive 2δ. [AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L187).

```lean
theorem productBound_iff_fourPoint {X : Type*} [MetricSpace X] (δ : ℝ)
    (hδ : 0 ≤ δ) :
    ProductBound X δ ↔ ∀ x y z w : X,
      dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ
```

## Conventions

The product predicate includes nonnegativity. The raw sum inequality carries additive 2δ.

## Proof

Outline. Compare the two formulations on the same ordered quadruple, then quantify over the four points. The algebra follows AFP's `Gromov_hyperbolic_subsetI2` and `hyperb_ineq`, with the distance sums ordered as in the frozen statement. [AFP theory](https://www.isa-afp.org/browser_info/current/AFP/Gromov_Hyperbolicity/Gromov_Hyperbolicity.html)

### Step 1: The product and distance inequalities agree on each quadruple

Justification: Fix points $x,y,z,w$, and write $p_{ab}$ for the Gromov product of $a,b$ at $w$. Set $T=d(w,x)+d(w,y)+d(w,z)$ and let

$$
L=d(x,z)+d(y,w),\qquad A=d(x,y)+d(z,w),\qquad B=d(x,w)+d(y,z).
$$

The product formula and distance symmetry give $2p_{xz}=T-L$, $2p_{xy}=T-A$, and $2p_{yz}=T-B$. The product bound is equivalent to $\min(p_{xy},p_{yz})\le p_{xz}+\delta$, or to the disjunction $p_{xy}\le p_{xz}+\delta$ or $p_{yz}\le p_{xz}+\delta$. Multiplying by two and canceling $T$ transforms these alternatives into $L\le A+2\delta$ and $L\le B+2\delta$, respectively. Their disjunction is equivalent to $L\le \max(A,B)+2\delta$. Each transformation is reversible.

### Step 2: Quantification gives the frozen equivalence

Justification: By the definition in [Hyperbolic](GE-X-morse-Hyperbolic.md), the second conjunct of the product predicate states the pointwise product inequality of Step 1 for all $x,y,z,w$. Apply the forward implication of Step 1 at each quadruple. Conversely, apply the reverse implication at each quadruple and combine the result with the supplied $0\le\delta$ to construct the product predicate. This works without choosing any point of the ambient metric space.

## Lean correspondence

The library provider uses the frozen product predicate from [Hyperbolic](GE-X-morse-Hyperbolic.md), Mathlib's `Metric.gromovProduct_eq` and `dist_comm`, and real linear arithmetic. The local pointwise equivalence implements Step 1, and the final pair of implications implements Step 2.

## Open issues

- [filled] The AFP proof leaves the min/max algebra to simplification. Step 1 supplies the three common-sum identities and shows why the additive term becomes $2\delta$.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_81d8358ef113 | scope: acceptance | verdict: pass | campaign/reviews/lead-12-four-point-acceptance.md
