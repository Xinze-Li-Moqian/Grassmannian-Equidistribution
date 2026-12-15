---
id: GE-X-morseTracking
kind: theorem
status: audited
source: "paper/references.tex Morse · Gouëzel–Shchur arXiv 1810.04579 dated 28 September 2018 Thm. 1.1 pp. 1–2"
package: literature
statement_inputs: []
proof_inputs: [GE-X-morse-SameDeltaExtension, GE-X-morse-GeodesicTracking, GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Quasi, GE-X-morse-SegmentMap]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.externalMorseTracking
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalMorseTracking
lean_fingerprint: n1:000000001f8b6c83
provider_target: GrassmannianYangyang.Hyperbolic.Provider.externalMorseTracking
provider_module: GrassmannianYangyang.Library.Hyperbolic.ExternalMorseTracking
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morseTracking: Quantitative Morse lemma

## Statement

[Theorem 1.1](https://arxiv.org/pdf/1810.04579#page=1). “Consider a $(\lambda,C)$-quasi-geodesic $Q$ in a $\delta$-hyperbolic space $X$, and $G$ a geodesic segment between its endpoints. Then the Hausdorff distance $\mathrm{HD}(Q,G)$ between $Q$ and $G$ satisfies $\mathrm{HD}(Q,G)\le92\lambda^2(C+\delta)$.”

For every metric space (X,d), δ≥0 satisfying (x,z)w≥min((x,y)w,(y,z)w)−δ for all x,y,z,w∈X, real a≤b, λ≥1, C≥0 and map f:[a,b]→X with |s−t|/λ−C≤d(f(s),f(t))≤λ|s−t|+C for all s,t, every geodesic segment G from f(a) to f(b) satisfies d_H(f([a,b]),G)≤92λ²(C+δ).

## Conventions

Gouëzel–Shchur, Theorem 1.1 p. 1 and conventions pp. 1–2. The Gromov product is (x,y)w=(d(x,w)+d(y,w)−d(x,y))/2. A geodesic segment is the image of an isometric compact real interval. Use the maximum of the two suprema of distances to the other set. No continuity assumption on f or general existence of segments in X is needed.

**Project application outside the stub.** Apply in the auxiliary hyperbolic plane with C=0 after proving the comparison bound. The compact segment assertion alone is cited. GE-S4-track must derive the two-sided bounds on rays and lines by exhaustion.

Checked PDF SHA-256 `fa8de4ca01ade563a350edb665f8f2c5edc6b34509593eb9326dd163f5428e35`.

## Proof

Outline. Enlarge the given metric space isometrically to a geodesic space with the same Gromov product parameter. Apply the geodesic-space quantitative Morse estimate there to the two original parametrizations composed with the embedding. Transfer the Hausdorff bound back along the embedding.

### Step 1: Embed the original space in a geodesic space at the same hyperbolicity parameter

Justification: The original space is inhabited by $f(a)$. Equip its tight span with the sup distance between tight functions. The map sending $x$ to $d(x,\cdot)$ is isometric by the evaluation identity, and the projected affine interpolation of tight functions gives segments. The sum version of the given Gromov product inequality has additive error $2\delta$. The tight span preserves that error by Lang’s cross-coordinate characterization of the sup distance, applied to both terms on the left of the sum inequality. Converting back gives the original product parameter $\delta$ in the extension. This is the tight-span route to the ambient extension used by the AFP theorem. The immediate child is [GE-X-morse-SameDeltaExtension](GE-X-morse-SameDeltaExtension.md). [Lang, Proposition 1.3 and §3](https://arxiv.org/pdf/1107.5971v2), [AFP Bonk_Schramm_Extension.thy, Morse_Gromov_theorem'](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L1300).

### Step 2: Carry the given quasi-geodesic and the particular segment into the extension

Justification: Let $i$ be the isometry, and let $f'=i\circ f$ and $c'=i\circ c$. Every pairwise distance in the quasi-geodesic hypotheses is unchanged, so $f'$ satisfies the same two inequalities on $[a,b]$. Also $c'(0)=f'(a)$, and $d(f'(a),f'(b))=d(f(a),f(b))$. The endpoint equality at this last parameter and the distance equality for each pair of parameters follow by applying $i$ to the supplied $c$. Thus $c'$ is a parametrization of a segment between the endpoints of $f'$ on exactly the original parameter interval.

### Step 3: Apply the optimized geodesic-space bound

Justification: Apply [GE-X-morse-GeodesicTracking](GE-X-morse-GeodesicTracking.md) to $f'$ and $c'$. Its forward continuous estimate is $\lambda^2(11C/2+91\eta)$ for every $\eta>\delta$. Taking the limit and adding the reverse cost $\delta$ gives the continuous Hausdorff bound $\lambda^2(11C/2+92\delta)$. When the endpoint distance is at least $2C$, interpolate the path with quasi-geodesic constant $4C$ and Hausdorff loss $2C$ and keep the same endpoints. The resulting bound is at most $\lambda^2(24C+92\delta)$. When the endpoint distance is at most $2C$, the interval length is at most $3\lambda C$, and both images are within $4\lambda^2 C$ of their common initial point. Each case therefore gives the requested upper bound $92\lambda^2(C+\delta)$. [AFP Morse_Gromov_Theorem.thy, Morse_Gromov_theorem](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2471), [Gouëzel–Shchur, Theorem 1.1](https://arxiv.org/abs/1810.04579).

### Step 4: Pull back the Hausdorff bound by the isometry

Justification: Composition sends the original images to $i(f([a,b]))$ and $i(c([0,d(f(a),f(b))]))$. Their Hausdorff distance in the extension equals that of the original sets by `Metric.hausdorffDist_image`. Apply this identity to the bound from Step 3.

## Lean correspondence

The frozen theorem calls `GrassmannianYangyang.Hyperbolic.Provider.externalMorseTracking` in `GrassmannianYangyang.Library.Hyperbolic.ExternalMorseTracking`. It uses the two theorem children [GE-X-morse-SameDeltaExtension](GE-X-morse-SameDeltaExtension.md) and [GE-X-morse-GeodesicTracking](GE-X-morse-GeodesicTracking.md), and the frozen definitions [GE-X-morse-Hyperbolic](GE-X-morse-Hyperbolic.md), [GE-X-morse-Geodesic](GE-X-morse-Geodesic.md), [GE-X-morse-Quasi](GE-X-morse-Quasi.md) and [GE-X-morse-SegmentMap](GE-X-morse-SegmentMap.md). It applies `Metric.gromovProduct_eq` to translate the product normalization and `Metric.hausdorffDist_image` to transport the conclusion. The [child plan](../../campaign/worker-reports/ge-x-morse-tracking-child-plan.md) records the proposed source correspondence and dependency order.

## Open issues

- [rewritten] Lang’s tight span supplies the ambient extension used in the AFP. The input and output product parameter is the same $\delta$, including $\delta=0$.
- [note] Both theorem inputs are proved. The bound retains the constant 92 and applies to the specified segment without a continuity hypothesis on the interval map.

## Review log

- 2026-12-13 | reviewer: ctx_5a844ccc4a16 | scope: statement | verdict: pass | campaign/reviews/geodesics-tracking-statement-v1.md
- 2026-12-14 | reviewer: ctx_8d1a9763741c | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-tracking-root-acceptance.md
