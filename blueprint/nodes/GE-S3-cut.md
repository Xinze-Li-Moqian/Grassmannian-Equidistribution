---
id: GE-S3-cut
kind: step
status: statement-frozen
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:105-118"
package: analytic
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.angularCutoffs
lean_module: GrassmannianYangyang.Frozen.Paper.AngularCutoffs
lean_fingerprint: n1:0000000072846e20
---

# GE-S3-cut: Angular cutoffs

## Statement

Localize with a fixed base cutoff and angular cutoffs ψ_N supported in a common compact interval, equal to one on a common neighborhood, uniformly bounded through order two and with derivative N+2 bounded by C(CN)^N, independent of N≥1.

For every angle in a chart there are ψ_N supported in one compact subinterval, equal to one near the angle on a common neighborhood, uniformly bounded in C² with ‖ψ_N^(N+2)‖∞≤C(CN)ᴺ for all N≥1.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:106–118).

~~~tex
We first exclude $\xi(V)<0$. In analytic base and angle coordinates
take a fixed smooth compactly supported base cutoff $\chi$ equal
to one near the given base point. Choose angular cutoffs $\psi_N$
supported in a common compact subinterval, equal to one on a common
neighborhood of the given angle, with uniformly bounded derivatives
through order two and
\[
 \|\psi_N^{(N+2)}\|_\infty\le C(CN)^N .
\]
Indeed, convolve a fixed smooth cutoff with $N$ copies of a unit-mass
mollifier rescaled to support radius $\varepsilon/N$, for small fixed
$\varepsilon$. Apply two derivatives to the cutoff and one to each
mollifier, whose differentiated $L^1$ norm is $O(N)$.
~~~

The source argument is located at paper/sections/03-conjugate-points.tex:105-118.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.exists_angular_cutoffs` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Cutoff.lean:129` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ad524123e1b0 | scope: statement | verdict: pass | campaign/reviews/analytic-wavefront-statement-v1.md
