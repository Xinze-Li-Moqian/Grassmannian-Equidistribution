---
id: GE-X-morse-ForwardTracking
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Main and final 91η estimate"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentMap, GE-X-morse-Quasi]
proof_inputs: [GE-X-morse-FrameExists, GE-X-morse-PotentialGain, GE-X-morse-Potential, GE-X-morse-TriangleSide, GE-X-morse-Frame]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.continuousForwardTracking
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ForwardTracking
lean_fingerprint: n1:00000000a79ff3b7
provider_target: GrassmannianYangyang.Hyperbolic.Provider.continuousForwardTracking
provider_module: GrassmannianYangyang.Library.Hyperbolic.ForwardTracking
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-ForwardTracking: Continuous path-to-segment bound with coefficient 91

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Main and final 91η estimate. Use induction with length quantum η/(4λ), then the explicit exponential bound. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1193). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem continuousForwardTracking {X : Type*} [MetricSpace X] {δ η a b L C z : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hcont : ContinuousOn f (Icc a b))
    (hc : SegmentMap c (f a) (f b)) (hz : z ∈ Icc a b) :
    Metric.infDist (f z) (c '' Icc 0 (dist (f a) (f b))) ≤ L ^ 2 * (11 * C / 2 + 91 * η)
```

## Conventions

The specified original segment is the image of c, and the real number η is strictly greater than δ. The coefficient on η is exactly 91.

## Proof

Outline. Prove the potential bound for the Gromov product at the fixed parameter by induction on a length bound. Then evaluate the potential and pass from the product to distance from the segment.

### Step 1: Record positivity of the potential parameters

Justification: Write $q=\eta/(4\lambda)$, $K=11\log 2/(2000\eta\lambda)$ and $M=3200\lambda^2\eta\exp(-(459/50)\log 2)/\log 2$. Nonnegative $\delta$ and $\delta<\eta$ give $\eta>0$, so $q,K,M$ are positive. For $t\ge0$, $\exp(-Kt)\le1$. Therefore the potential on a nonnegative span is at least its constant term $\lambda^2(83\eta+11C/2)-2\eta\ge81\eta$, which covers every product at most $18\eta$.

### Step 2: Induct on the number of length quanta

Justification: Fix $z$ and induct on $n$ for every pair $u\in[a,z]$, $v\in[z,b]$ with $v-u\le nq$. At $n=0$, both endpoints equal $z$, and the product is zero. For the successor, if the product at $f(z)$ of the two endpoint images is at most $18\eta$, use Step 1. Otherwise, restrict the quasi-geodesic estimates and continuity to $[u,v]$, and use FrameExists and PotentialGain on that interval. The first alternative of PotentialGain is already the desired bound. In the other alternative the pair $s,t$ still surrounds $z$ and has span at most $nq$. Induction bounds its product by the potential on the new span. Adding the two inequalities in PotentialGain bounds the original product by the old potential.

### Step 3: Verify the coefficient $M\le8\lambda^2\eta$

Justification: With $\ell=\log 2>0$, the scalar inequality is equivalent to $\ell\exp((459/50)\ell)\ge400$. Split $459/50=9+9/50$ and use $\exp(9\ell)=2^9=512$. The certified lower bound on $\log 2$ gives $r=693/1000\le\ell$. Put $x_0=(9/50)r=6237/50000$. The quadratic lower bound for the exponential at this nonnegative rational and monotonicity of the exponential show $\exp((9/50)\ell)\ge1+x_0+x_0^2/2$. Exact rational arithmetic gives
$512r(1+x_0+x_0^2/2)-400=17931917117/9765625000>0$.
Apply the scalar inequality with the nonnegative multiplier $\lambda^2\eta$. The exact Lean API is recorded in the pinned potential report, including the certified logarithm bound and the quadratic inequality.

### Step 4: Convert the induction conclusion to the tracking bound

Justification: Since $q>0$, choose a natural $n$ with $b-a\le nq$ by the Archimedean property. Apply Step 2 with $u=a,v=b$. Positivity of the exponential gives an upper bound of $\lambda^2(83\eta+11C/2)-2\eta+M$ for the potential. TriangleSide bounds the distance to the original specified segment by the product plus $2\delta\le2\eta$. The reserved $-2\eta$ cancels this cost. Step 3 now gives exactly $\lambda^2(11C/2+91\eta)$. [AFP Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1193).

## Lean correspondence

The provider `GrassmannianYangyang.Hyperbolic.Provider.continuousForwardTracking` uses [FrameExists](GE-X-morse-FrameExists.md) and [PotentialGain](GE-X-morse-PotentialGain.md) for induction on the span. It converts the product bound into distance to the segment via [TriangleSide](GE-X-morse-TriangleSide.md).

## Open issues

- [note] The frozen theorem calls the library provider directly.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_fa5506dea4e3 | scope: expansion | verdict: pass | campaign/reviews/lead-10-morse-induction-expansion-review.md
- 2026-12-14 | reviewer: ctx_ed832426b875 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-geodesic-chain-acceptance.md
