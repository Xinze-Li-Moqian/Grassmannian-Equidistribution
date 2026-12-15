---
id: GE-X-morse-ReplacementMesh
kind: lemma
status: audited
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2529–2642)"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsReplacementMesh
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementMesh
lean_fingerprint: n1:00000000cb9e745d
provider_target: GrassmannianYangyang.Library.Hyperbolic.existsReplacementMesh
provider_module: GrassmannianYangyang.Library.Hyperbolic.ReplacementMesh
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-ReplacementMesh: Parameter mesh for Lipschitz replacement

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz (2529–2642). Fixed-width early cells, followed by two equal tail cells. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2529). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem existsReplacementMesh (a b h : ℝ) (hh : 0 < h) (hab : a + 2*h < b) :
    ∃ n : ℕ, ∃ p : ℕ → ℝ, 0 < n ∧ p 0 = a ∧ p n = b ∧
      (∀ i : ℕ, i < n → h ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3*h/2) ∧
      ∀ i : ℕ, i+2 < n → p (i+1) - p i = h
```

## Conventions

Early cells have width exactly h. The two equal final widths are at least h and at most 3h/2; both are included in the positive width bound. Only indices through n are used.

## Proof

Outline. Take the natural floor of the ratio of the full parameter length to the desired step size. Use that many cells, with equal-width early cells and the final tail cut in half.

### Step 1: Choose the number of cells and the last equally spaced knot

Justification: Write $R=(b-a)/h$, $n=\lfloor R\rfloor_+$, and $N=n-2$. The hypotheses imply $R>2$. The two natural floor inequalities give $n\le R<n+1$, where $n$ is cast to the reals. In particular $2\le n$, so $N+2=n$ before casting. Let $q_i=a+ih$ for all $i\in\mathbb N$. Multiplying the floor inequalities by $h>0$ gives $2h\le b-q_N<3h$. This includes $n=2$, when $N=0$.

### Step 2: Place the knots and check every cell width

Justification: For indices through $N$ put $p_i=q_i$. Set $p_{N+1}=(q_N+b)/2$ and $p_i=b$ for every $i\ge N+2$. The endpoint identities are $p_0=q_0=a$ and $p_n=b$. If $i<N$, then $i+1\le N$ and $p_{i+1}-p_i=h$. If $i=N$ or $i=N+1$, the difference is $(b-q_N)/2$, which lies between $h$ and $3h/2$. These cases exhaust $i<n$ because $n=N+2$. The early-cell condition $i+2<n$ forces $i<N$, so it gives the promised exact width. [AFP Isometries.thy, quasi_geodesic_made_lipschitz](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2529).

## Lean correspondence

The library provider `GrassmannianYangyang.Library.Hyperbolic.existsReplacementMesh` implements both steps. It uses the natural floor for the cell count, subtracts two in the naturals before casting, and gives the mesh by a piecewise formula. The two tail-cell branches use the same half-tail estimate.

## Open issues

- [note] The indexed formulation uses the two final width bounds. The construction also supplies equality of the final widths.

## Review log

- 2026-12-14 | reviewer: ctx_95a81ff11068 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-mesh-statement-review.md
- 2026-12-14 | reviewer: ctx_9c9324c6eb63 | scope: acceptance | verdict: pass | campaign/reviews/lead-16-morse-mesh-acceptance.md
