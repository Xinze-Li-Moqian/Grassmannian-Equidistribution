---
id: GE-X-morse-SameDeltaExtension
kind: lemma
status: audited
source: "Lang Prop"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic]
proof_inputs: [GE-X-morse-TightGeodesic, GE-X-morse-TightFourPoint, GE-X-morse-TightMetric, GE-X-morse-FourPoint, GE-X-morse-TightFunction, GE-X-morse-SegmentMap]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.sameDeltaGeodesicExtension
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SameDeltaExtension
lean_fingerprint: n1:00000000a898db4e
provider_target: GrassmannianYangyang.Hyperbolic.Provider.sameDeltaGeodesicExtension
provider_module: GrassmannianYangyang.Library.Hyperbolic.SameDeltaExtension
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-SameDeltaExtension: Geodesic extension with the original hyperbolicity parameter

## Statement

Lang Prop. 1.3 and AFP Bonk_Schramm_Extension.thy, Bonk_Schramm_extension_hyperbolic and to_Bonk_Schramm_extension_isometry. Explicit metric instance, same δ and embedding. [AFP companion theories](https://www.isa-afp.org/entries/Gromov_Hyperbolicity.html).

```lean
theorem sameDeltaGeodesicExtension (X : Type u) [MetricSpace X] [Nonempty X]
    {δ : ℝ} (hδ : ProductBound X δ) :
    ∃ Y : Type u, ∃ m : MetricSpace Y,
      letI : MetricSpace Y := m
      ∃ i : X → Y, Isometry i ∧ ProductBound Y δ ∧ HasSegments Y
```

## Conventions

Nonemptiness is used to form the tight span and is supplied by f(a) in the paper theorem. All distances in Y use the displayed metric. Its product parameter equals the original δ.

## Proof

Outline. Form Lang's tight span with its sup metric, embed by distance functions, use the retracted affine paths for geodesicity, and transfer the four-point bound at parameter $2\delta$.

### Step 1: Assemble the metric on the tight functions

Justification: Put $Y=\{f:X\to\mathbb{R}\mid f\text{ is tight}\}$ and give it distance $D(f,g)=\sup_x|f(x)-g(x)|$. TightMetric supplies the finite supremum and the uniform coordinate criterion. Reflexivity and symmetry follow by evaluating the absolute difference. For the triangle inequality, the difference at each coordinate is bounded by the sum of the two intermediate sup distances, and the criterion passes the bound to $D$. If $D(f,g)=0$, the same criterion makes their values equal at every coordinate. Function extensionality and subtype extensionality give $f=g$. These four properties supply the metric structure on $Y$.

### Step 2: Construct the isometry and the ambient segments

Justification: Map $x$ to the tight function $d(x,\cdot)$, using the first part of TightMetric. Its evaluation identity gives $D(d(x,\cdot),d(y,\cdot))=d(x,y)$, so the map is an isometry. For any two tight functions use TightGeodesic. Lift its total real-parameter map into $Y$ with the stated tightness proof at each parameter. The endpoint identities pass through subtype extensionality and the specified distance equation is precisely the segment condition for the chosen metric.

### Step 3: Preserve the product parameter

Justification: FourPoint converts the hypothesis on $X$ to the four-point distance sum inequality with error $2\delta$. TightFourPoint transfers it to $D$ on $Y$ at the same value. The reverse implication of FourPoint recovers the product inequality on $Y$ with parameter $\delta$, using the nonnegativity already supplied by the original ProductBound assumption. Return the metric, embedding, product bound and segment witnesses together. [Lang, Proposition 1.3 and §3](https://arxiv.org/pdf/1107.5971v2).

## Lean correspondence

The library provider `GrassmannianYangyang.Hyperbolic.Provider.sameDeltaGeodesicExtension` applies the axiom-checked tight-span assembly to [TightGeodesic](GE-X-morse-TightGeodesic.md) and [TightFourPoint](GE-X-morse-TightFourPoint.md). The assembly uses [TightMetric](GE-X-morse-TightMetric.md), the equivalence [FourPoint](GE-X-morse-FourPoint.md), and the frozen [TightFunction](GE-X-morse-TightFunction.md) and [SegmentMap](GE-X-morse-SegmentMap.md) definitions.

## Open issues

- [note] The provider sketch compiles and depends on the frozen tight-span segment and four-point theorems.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_42c774488f62 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-samedelta-acceptance.md
