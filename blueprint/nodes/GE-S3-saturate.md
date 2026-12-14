---
id: GE-S3-saturate
kind: step
status: statement-frozen
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:168-174"
package: analytic
statement_inputs: [GE-D2-KS, GE-D2-wave, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-orbit, GE-D1-liouville, GE-D2-mode]
proof_inputs: [GE-S2-liouville]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.saturation
lean_module: GrassmannianYangyang.Frozen.Paper.Saturation
lean_fingerprint: n1:000000007a321d88
---

# GE-S3-saturate: Constancy on weak manifolds

## Statement

Analyticity propagates along flow saturation. The invariant representative equals its orbit value c on both weak manifolds by convergence in the two time directions.

For any invariant distribution analytic near Γ, its analytic representative on the saturation equals the constant orbit value on both weak manifolds.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-KS](GE-D2-KS.md), [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:168–174).

~~~tex
Lemma~\ref{lem:analytic} makes $u$ analytic near $\Gamma$. It is
analytic on the flow saturation of this neighborhood, since flow
maps are analytic and preserve $u$ as a distribution. Invariance
is therefore a pointwise identity there. Write $c$ for the value
on $\Gamma$. Both $W^s(\Gamma)$ and $W^u(\Gamma)$ lie in the
saturation, and $u=c$ on them by convergence to $\Gamma$ in forward
and backward time, respectively.
~~~

Use [GE-S3-realize](GE-S3-realize.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:168-174.

## Lean correspondence

Adapt scalar chart values to one analytic representative on the open saturation. Use the orbit-neighborhood argument for either `Approaches` filter independently of the homoclinic crossing argument.

- Adapt `GrassmannianEquidistribution.Surface.analyticValue_flow` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/InvariantLocus.lean:39` at `836d63c`.
- Adapt `GrassmannianEquidistribution.constant_at_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Homoclinic.lean:25` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
