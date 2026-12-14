---
id: GE-L2.9
kind: lemma
status: statement-frozen
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:260-284 · paper/sections/02-preliminaries.tex:249-258"
package: fourier
statement_inputs: [GE-D2-wave]
proof_inputs: [GE-S2-WF-local, GE-S2-WF-map, GE-X-swCriterion, GE-X-swOperator]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticRules
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticRules
lean_fingerprint: n1:0000000080bbf842
---

# GE-L2.9: Lemma 2.9 · Analytic wavefront set

## Statement

Let $u$ be a distribution on a real-analytic manifold $Z$.
In analytic coordinates, $(x_0,\xi_0)$ with $\xi_0\ne0$ lies outside
$\mathrm{WF}_A(u)$ if and only if there is a bounded sequence $(u_N)$ in
the space $\mathcal E'$ of compactly supported distributions in the
chart, agreeing with $u$ on a fixed neighborhood of $x_0$, such that
on an open cone about $\xi_0$
$$
 |\xi|^N|\widehat u_N(\xi)|\le C\bigl(C(N+1)\bigr)^N
 \qquad(N\ge1)
$$
for a constant $C$ independent of $N$ and $\xi$
\cite[Proposition B.2]{SW}.

If $\mathrm{WF}_A(u)$ has no covectors over an open set, then $u$
is analytic there. For an analytic
diffeomorphism $f:Z'\to Z$ one has
$$
 \mathrm{WF}_A(f^*u)=
 \{(x,(D_x f)^*\xi):(f(x),\xi)\in\mathrm{WF}_A(u)\}.
$$
If $Pu=0$ for a linear differential operator with analytic coefficients,
then $\mathrm{WF}_A(u)$ lies in the zero set of the principal symbol of $P$
\cite[Section 2.3 and Appendix C]{SW}.

## Conventions

SW arXiv 2302.02709v2 p. 4 uses exp(−ix·ξ). A fixed Fourier normalization factor is absorbed into C. Use the bounded compactly supported sequence of Prop. B.2 p. 33 as in GE-D2-wave, with scalar absolute value.

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Apply GE-X-swCriterion locally. For the final clause use GE-X-swOperator (Appendix C p. 35) with f=0. The zero sequence witnesses empty wavefront of zero. Thus only the principal-symbol zero set remains for every analytic-coefficient operator. Analytic regularity and coordinate covariance use GE-S2-WF-local and GE-S2-WF-map.

Reference argument (paper/sections/02-preliminaries.tex:249–265).

~~~tex
For the analytic part of the argument we use the analytic wavefront
set $\WF_A$ in the sense of H\"ormander
\cite[Sections~8.4--8.6]{Hormander}. We recall the following facts
from Strohmaier and Witten \cite[Section~2.3 and Appendix~C]{SW}.
The analytic wavefront set transforms covariantly under analytic
diffeomorphisms. For a distribution solving a homogeneous linear
differential equation with analytic coefficients it lies in the
characteristic set of the operator. Its absence over an open set
implies analyticity there. We use the bounded-sequence criterion
of \cite[Proposition~B.2]{SW} and the following consequence of
H\"ormander's support theorem \cite[Theorem~8.5.6$'$]{Hormander},
as stated in \cite[Proposition~D.2]{SW}. If $Z$ is a connected
real-analytic manifold and $w\in\mathcal D'(Z)$ satisfies
\begin{equation}\label{eq:unique-continuation}
 \WF_A(w)\cap\bigl(-\WF_A(w)\bigr)=\varnothing ,
\end{equation}
then vanishing on a nonempty open set implies $w=0$ on $Z$.
~~~

Use GE-X-swCriterion to identify the source convention with the chart sequence criterion, GE-S2-WF-local for regularity, GE-S2-WF-map for coordinate changes, and GE-X-swOperator with zero right hand side for general analytic operators.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:41` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:74` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Microlocal.inner_eq_zero_of_analytic_vector_field` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:159` at `836d63c`.

## Open issues

The general operator clause depends on the external operator rule. The transport specialization alone does not prove it.

## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
