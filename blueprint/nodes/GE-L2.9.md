---
id: GE-L2.9
kind: lemma
status: formalized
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
provider_target: GrassmannianYangyang.Provider.analyticRules
provider_module: GrassmannianYangyang.Provider.Paper.AnalyticRules
layer: paper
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

Outline. Assemble the local and coordinate rules before specializing the operator inclusion (overleaf/sections/02-preliminaries.tex:260–284, paper/sections/02-preliminaries.tex:249–258). Rewrite the cutoff and chart arguments of `Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` and `Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback`. The vector field case `Microlocal.inner_eq_zero_of_analytic_vector_field` illustrates only the first-order specialization.

### Step 1: Read the local criterion in the chart

Justification: At p∈Ω and ξ≠0 use the first part of [GE-S2-WF-local](GE-S2-WF-local.md). The complement is precisely the existence of the bounded family with common compact support, fixed neighborhood of agreement and one cone and constant for all N≥1. [GE-X-swCriterion](GE-X-swCriterion.md) (SW Proposition B.2, p. 33) identifies this convention with the localized Gaussian test of the source. The fixed positive Fourier normalization is absorbed by increasing C. The chart definition already uses the sequence side, so no global extension of u is required for the equivalence.

### Step 2: Recover regularity on an open set

Justification: At each point of the set the empty fiber hypothesis gives the second part of the local rule, since zero covectors are excluded by definition. Its analytic representatives agree on overlaps as distributions, hence pointwise by continuity. They therefore represent u on the entire open set.

### Step 3: Transport covectors in the correct direction

Justification: Apply [GE-S2-WF-map](GE-S2-WF-map.md) to the restriction equality on U with the supplied smooth coordinate map e and inverse, analytic at the two corresponding points. A covector ξ on the source corresponds to η=(D(e⁻¹) at e(p))ᵀξ on the target. Differentiating the inverse identities gives ξ=De(p)ᵀη. Thus the membership equivalence is the asserted pullback formula in either parametrization.

### Step 4: Eliminate the wavefront of the right hand side

Justification: In [GE-X-swOperator](GE-X-swOperator.md) (SW Appendix C, p. 35) take w=0 and the given order m, coefficients and direction lists. For each test use exactly the supplied ψ family. Its summed pairing is zero, hence equals the zero distribution pairing as required. At any wavefront point the alternative involving w is impossible. Indeed the zero sequence on any compact neighborhood inside Ω with the punctured cone and C=1 meets every bound and agrees with zero there. The remaining alternative is the sum over lists of length m of aᵢ(p) times the product of i⟨ξ,d⟩ over their directions, equal to zero. Shorter lists contribute zero, including when all lists are shorter than m.

## Lean correspondence

Provider `GrassmannianYangyang.Provider.analyticRules` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticRules.lean` (`layer: paper`) implements `GE-L2.9` (`GrassmannianYangyang.analyticRules`) by assembling `GrassmannianYangyang.analyticLocal` (`GE-S2-WF-local`), `GrassmannianYangyang.analyticMap` (`GE-S2-WF-map`), and `GrassmannianYangyang.externalWaveOperator` (`GE-X-swOperator`) specialized to `w = 0`, discharging `(p, ξ) ∉ analyticWaveFront 0` directly via the constant zero sequence on a compact ball neighborhood inside `Ω` with the punctured cone and `C = 1`.

Reference declarations in `formalization/` (read as source only):
- `GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:41` at `836d63c`.
- `GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:74` at `836d63c`.
- `GrassmannianEquidistribution.Microlocal.inner_eq_zero_of_analytic_vector_field` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:159` at `836d63c`.

## Open issues

The general operator clause depends on the external operator rule. The transport specialization alone does not prove it.

## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
- 2026-12-14 | reviewer: ctx_a23e8456010b | scope: acceptance | verdict: pass | campaign/reviews/lead2-l29-acceptance-v1.md
