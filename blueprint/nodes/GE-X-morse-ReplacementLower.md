---
id: GE-X-morse-ReplacementLower
kind: lemma
status: audited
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
provider_target: GrassmannianYangyang.Library.Hyperbolic.replacementLower
provider_module: GrassmannianYangyang.Library.Hyperbolic.ReplacementLower
layer: library
audited_by: 20261215T0519Z-ddfa5701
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

Outline. Locate both parameters in the indexed mesh. Use the total width for same and adjacent cells. For separated cells choose knot endpoints with the two three-fifths tests, then transfer the original lower bound using the Lipschitz estimates and the signed parameter offsets.

### Step 1: Locate the parameters in ordered mesh cells

Justification: Write $h=C/\lambda>0$, using $C>0$ and the frozen quasi-geodesic assumption $\lambda\ge1$. Each width is at least $h$, so the knots through $p(n)$ are increasing, by induction on the index difference. In particular all these knots are in $[a,b]$. The cells are closed and cover the full interval. For a proof by induction, the first $m+1$ cells cover $[p(0),p(m+1)]$ because the last cell covers any parameter at or above $p(m)$ and the first $m$ cells cover the parameters below it. The first cell is the base case. This gives indices $i,j<n$ containing $x,y$. Treat $x<y$ first. If $j<i$, then $y\le p(j+1)\le p(i)\le x$, a contradiction. Thus $i\le j$ even for a parameter at a shared knot.

### Step 2: Bound the parameter gap in the same or adjacent cells

Justification: If $i=j$, then $y-x\le p(i+1)-p(i)\le 3h/2$. If $j=i+1$, then $y-x\le p(j+1)-p(i)$ and the latter is the sum of two widths, at most $3h$. In either case $(y-x)/\lambda\le y-x\le3h\le 3C$ by $\lambda\ge1$. This gives the desired lower bound by nonnegativity of metric distance. [AFP Isometries.thy, lower bound cases 1 and 2](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2942).

### Step 3: Bound the cost of the two endpoint choices in separated cells

Justification: Now $i+2\le j<n$. Write $u=p(i)$, $r=p(i+1)$, $v=p(j)$ and $w=p(j+1)$. Then $u\le x\le r\le v\le y\le w$. The early-width hypothesis gives $r-u=h$, and $w-v\le3h/2$. Choose $A=u$ if $x-u\le3h/5$ and $A=r$ otherwise. Choose $B=v$ if $y-v\le3h/5$ and $B=w$ otherwise. Equality at the threshold uses the left endpoint in either test.

For the first choice, bound $d(g(A),g(x))+(A-x)/\lambda$ by $6C/5$. If $A=u$, Lipschitz continuity bounds the distance by $2\lambda(3h/5)=6C/5$ and the signed offset is nonpositive. If $A=r$, then $0\le r-x\le2h/5$, the distance is at most $4C/5$, and $(r-x)/\lambda\le r-x\le2C/5$ since $h\le C$. For the second choice, bound $d(g(y),g(B))+(y-B)/\lambda$ by $9C/5$. If $B=v$, the distance is at most $2\lambda(3h/5)=6C/5$ and the offset is at most $3C/5$. If $B=w$, then $0\le w-y\le3h/2-3h/5=9h/10$, the distance is at most $9C/5$, and the signed offset is nonpositive. Thus the sum of both costs is at most $3C$. This groups the AFP four cases by the two endpoint choices and uses the supplied Lipschitz bound on the full interval for each distance estimate. [AFP Isometries.thy, separated-cell tests](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2991).

### Step 4: Transfer the lower bound from the knots

Justification: The two chosen knots satisfy $A\le B$ and belong to $[a,b]$. The lower half of the frozen quasi-geodesic predicate gives $(B-A)/\lambda-C\le d(f(A),f(B))$. By knot agreement the distance on the right is $d(g(A),g(B))$, at most $d(g(A),g(x))+d(g(x),g(y))+d(g(y),g(B))$ by two triangle inequalities. Use $(y-x)-(B-A)=(A-x)+(y-B)$ to add the signed offsets from Step 3. This yields $(y-x)/\lambda\le d(g(x),g(y))+4C$. For $x=y$ the conclusion follows from $C>0$ and nonnegativity. For $x>y$, exchange $x$ and $y$ and use symmetry of absolute difference and metric distance. [AFP Isometries.thy, transfer and symmetry](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L3009).

## Lean correspondence

The library provider `GrassmannianYangyang.Library.Hyperbolic.replacementLower` uses the frozen [Quasi](GE-X-morse-Quasi.md) definition. Its private mesh helpers apply `Fin.monotone_iff_le_succ` to the bounded mesh and use induction for closed-cell coverage. The ordered case handles the same and adjacent cells directly. For separated cells, `LipschitzOnWith.dist_le_mul` and `Real.coe_toNNReal` convert the full-interval Lipschitz hypothesis into the distance bound used in the two signed endpoint estimates. Knot agreement and the lower half of the quasi-geodesic predicate then supply the comparison between the selected knots.

## Open issues

- [note] The frozen cell-speed hypothesis is available to consumers. This lower estimate uses the Lipschitz bound that the AFP proof obtained from its interpolant, so the cell-speed equality is redundant here.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_6571476a1c3f | scope: expansion | verdict: pass | campaign/reviews/lead-18-replacement-lower-expansion.md
- 2026-12-14 | reviewer: ctx_a159ad579b74 | scope: acceptance | verdict: pass | campaign/reviews/lead-18-replacement-lower-acceptance.md
