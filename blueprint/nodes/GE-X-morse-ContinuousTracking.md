---
id: GE-X-morse-ContinuousTracking
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentMap, GE-X-morse-Quasi]
proof_inputs: [GE-X-morse-ForwardTracking, GE-X-morse-ReverseTracking]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.continuousMorseTracking
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ContinuousTracking
lean_fingerprint: n1:00000000456fc246
provider_target: GrassmannianYangyang.Hyperbolic.Provider.continuousMorseTracking
provider_module: GrassmannianYangyang.Library.Hyperbolic.ContinuousTracking
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-ContinuousTracking: Continuous Hausdorff tracking with coefficient 92

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2. Take η down to δ and assemble the two directed bounds. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2345). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem continuousMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hcont : ContinuousOn f (Icc a b))
    (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤
      L ^ 2 * (11 * C / 2 + 92 * δ)
```

## Conventions

The hypothesis is continuity on the compact interval. The segment is supplied by the caller and is preserved. The bound applies at δ=0.

## Proof

Outline. Lower the auxiliary parameter in the forward estimate to the space's hyperbolicity parameter. Use the reverse estimate at the resulting radius and combine the two directions.

### Step 1: Take the forward bound at the original parameter

Justification: Put $D=\lambda^2(11C/2+91\delta)\ge0$. For a parameter $t\in[a,b]$ let $r$ be the distance from $f(t)$ to the supplied segment. For every $\eta>\delta$, ForwardTracking gives $r\le\lambda^2(11C/2+91\eta)$. If $r>D$, set $\eta=\delta+(r-D)/(182\lambda^2)$. Since $\lambda\ge1$, this is strictly larger than $\delta$ and the right-hand side becomes $(D+r)/2<r$, a contradiction. Hence $r\le D$, including when $\delta=0$.

### Step 2: Bound the other direction and assemble the result

Justification: ReverseTracking with radius $D$ gives distance at most $D+\delta$ from each segment point to the continuous image. Both one-sided bounds are at most $D+\lambda^2\delta=\lambda^2(11C/2+92\delta)$ because $\lambda\ge1$ and $\delta\ge0$. Apply the real Hausdorff bound from the two one-sided infimum-distance bounds. [AFP Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2345).

## Lean correspondence

The library provider `GrassmannianYangyang.Hyperbolic.Provider.continuousMorseTracking` invokes [ForwardTracking](GE-X-morse-ForwardTracking.md) and [ReverseTracking](GE-X-morse-ReverseTracking.md). It takes the forward radius at the exact parameter before applying the reverse estimate.

## Open issues

- [note] The frozen theorem calls the library provider directly.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_ed832426b875 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-geodesic-chain-acceptance.md
