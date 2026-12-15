---
id: GE-X-morse-GeodesicTracking
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Quasi, GE-X-morse-SegmentMap]
proof_inputs: [GE-X-morse-ContinuousReplacement, GE-X-morse-ContinuousTracking]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.geodesicMorseTracking
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.GeodesicTracking
lean_fingerprint: n1:000000004b6a39c8
provider_target: GrassmannianYangyang.Hyperbolic.Provider.geodesicMorseTracking
provider_module: GrassmannianYangyang.Library.Hyperbolic.GeodesicTracking
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-GeodesicTracking: Quantitative Morse tracking in geodesic spaces

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem. Apply the continuous result and handle endpoint separation ≤2C directly. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2471). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem geodesicMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92 * L^2 * (C+δ)
```

## Conventions

The input map is arbitrary with the interval-local quasi-geodesic bounds. Ambient geodesicity is the only additional assumption compared with the original paper theorem.

## Proof

Outline. For nearby endpoints use the common starting point as the witness in both image directions. For separated endpoints use the Lipschitz replacement and the continuous theorem with the same specified segment.

### Step 1: Track by the initial point when the endpoints are within $2C$

Justification: Write $d_0=d(f(a),f(b))$. If $d_0\le2C$, the lower quasi-geodesic bound at $a,b$ implies $b-a\le3\lambda C$. For $t\in[a,b]$, the upper bound gives $d(f(t),f(a))\le\lambda(b-a)+C\le4\lambda^2C$. Every point on the segment is within $d_0\le2C\le4\lambda^2C$ of $f(a)$ by the segment map property. The point $f(a)=c(0)$ belongs to both images. It is a witness in the two directed bounds, so their Hausdorff distance is at most $4\lambda^2 C$, which is at most the target bound.

### Step 2: Replace the map when the endpoint distance is at least $2C$

Justification: Apply ContinuousReplacement to get $g$ with the same endpoint values, continuous on $[a,b]$, with quasi-geodesic parameters $\lambda,4C$. Its image lies at Hausdorff distance at most $2C$ from the original image. Since its endpoints coincide with those of $f$, the original $c$ still satisfies the segment-map condition with exactly the same parameter interval. ContinuousTracking gives Hausdorff distance at most $\lambda^2(22C+92\delta)$ from the replacement image to the segment.

### Step 3: Combine the two image estimates

Justification: The replacement image is compact because $g$ is continuous on the compact interval. The specified segment is compact as an isometric image of its compact parameter interval. Both are nonempty by their endpoint identities, so the extended Hausdorff distance between them is finite. Apply the real Hausdorff triangle inequality in the form using this finite second leg. The result is at most $2C+\lambda^2(22C+92\delta)\le\lambda^2(24C+92\delta)\le92\lambda^2(C+\delta)$ by $\lambda\ge1$, $C\ge0$. [AFP Morse_Gromov_Theorem.thy, Morse_Gromov_theorem](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2471).

## Lean correspondence

The library provider `GrassmannianYangyang.Hyperbolic.Provider.geodesicMorseTracking` uses [ContinuousReplacement](GE-X-morse-ContinuousReplacement.md) and [ContinuousTracking](GE-X-morse-ContinuousTracking.md). The nearby-endpoint estimate and boundedness of the specified segment image are private lemmas in the provider module.

## Open issues

- [note] The frozen theorem calls the library provider directly.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_ed832426b875 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-geodesic-chain-acceptance.md
