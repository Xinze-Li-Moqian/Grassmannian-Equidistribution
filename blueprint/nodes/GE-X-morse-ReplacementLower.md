---
id: GE-X-morse-ReplacementLower
kind: lemma
status: statement-frozen
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2910–3150)"
package: literature
statement_inputs: [GE-X-morse-Quasi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.replacementLower
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementLower
lean_fingerprint: n1:00000000a0616828
---

# GE-X-morse-ReplacementLower: Lower quasi-geodesic bound for the interpolant

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz (2910–3150). Lower bound with 4C, using two 3h/5 tests on separated cells. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2910). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem replacementLower {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hwidth : ∀ i : ℕ, i < n → C / L ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3 * (C/L) / 2)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    (hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
      t ∈ Icc (p i) (p (i+1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|)
    (hearly : ∀ i : ℕ, i+2 < n → p (i+1) - p i = C/L)
    (hlip : LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b)) :
    ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → |s-t|/L - 4*C ≤ dist (g s) (g t)
```

## Conventions

The earlier of two separated cells has width exactly C/λ. The threshold in both cells is 3C/(5λ). The conclusion includes parameters on cell boundaries and either order.

## Proof

Outline. Handle same and adjacent cells by their total width. For separated cells choose the endpoints by testing whether the parameter has reached three fifths of the fixed early width.

### Step 1: Reduce to separated cells with a fixed early width

Justification: Let $h=C/\lambda>0$. As the positive cells cover $[a,b]$, choose their indices for $x\le y$. If they are the same or adjacent, then $y-x\le3h$ and $(y-x)/\lambda-4C\le0$ since $\lambda\ge1$. If the cells are separated, write their endpoints as $u,r$ and $v,s$, in increasing order. The first cell has index $i$ with $i+2<n$, and therefore $r-u=h$. The second has width at most $3h/2$.

### Step 2: Compare the endpoint pairs with the two three-fifths tests

Justification: Compare $x-u$ and $y-v$ with $3h/5$. Choose $u$ for the first parameter when $x-u\le3h/5$ and $r$ otherwise. Choose $v$ for the second parameter when $y-v\le3h/5$ and $s$ otherwise. The ordered endpoint pair $(A,B)$ gives
$d(g(x),g(y))\ge (B-A)/\lambda-C-2\lambda(|x-A|+|y-B|)$
by knot agreement, the original lower quasi-geodesic bound, the interpolant Lipschitz bound, and the triangle inequality. In the four cases $(u,v),(r,v),(u,s),(r,s)$ the travel loss in units of $C$ is at most $12/5,2,3,13/5$, respectively. Indeed, the first parameter is within $3h/5$ of $u$ or $2h/5$ of $r$, and the second is within $3h/5$ of $v$ or $9h/10$ of $s$. The corresponding upper bounds on $(y-x)-(B-A)$ in units of $h$ are $3/5,1,0,2/5$, from the signed differences on the two ends. Dividing by $\lambda$ costs at most those same fractions of $C$, since $h/\lambda=C/\lambda^2\le C$. With the original error $C$, each total is at most $4C$. Exchange the two parameters for the opposite order. [AFP Isometries.thy, quasi_geodesic_made_lipschitz](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2910).

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 185 Lean lines. Planned dependencies are [ReplacementMesh](GE-X-morse-ReplacementMesh.md), [ReplacementInterpolation](GE-X-morse-ReplacementInterpolation.md), [Quasi](GE-X-morse-Quasi.md).

## Open issues

- [note] The proof uses the indexed version of the AFP mesh and its published quantitative constants.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
