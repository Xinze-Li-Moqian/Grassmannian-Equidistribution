---
id: GE-L2.9
kind: lemma
status: scaffold
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:260-284 · paper/sections/02-preliminaries.tex:249-258"
package: fourier
statement_inputs: [GE-D2-wave]
proof_inputs: [GE-S2-WF-local, GE-S2-WF-map, GE-S2-WF-X]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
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

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Use [GE-S2-WF-local](GE-S2-WF-local.md), [GE-S2-WF-map](GE-S2-WF-map.md), [GE-S2-WF-X](GE-S2-WF-X.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:249-258.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:41` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:74` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Microlocal.inner_eq_zero_of_analytic_vector_field` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:159` at `836d63c`.

## Open issues

- [doubt] General homogeneous analytic differential operators exceed the vector-field case used in Lemma 3.3. SW B.2 and §2.3/App. C are distinct from the registered D.2.

## Review log
