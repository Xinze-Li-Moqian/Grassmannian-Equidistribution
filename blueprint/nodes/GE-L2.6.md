---
id: GE-L2.6
kind: lemma
status: accepted
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:167-176 · overleaf/sections/02-preliminaries.tex:178-220 · paper/sections/02-preliminaries.tex:106-137"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: [GE-S2-low, GE-S2-Szego]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.positiveModes
lean_module: GrassmannianYangyang.Frozen.Paper.PositiveModes
lean_fingerprint: n1:000000003e9cf6e3
provider_target: GrassmannianYangyang.Provider.positiveModes
provider_module: GrassmannianYangyang.Provider.Paper.PositiveModes
layer: paper
---

# GE-L2.6: Lemma 2.6 · Positive Fourier modes

## Statement

Let $u\in\mathcal D'(S_gM)$ be real with $Xu=0$, $u_0=1$ and $u_1=0$.
Set
$$
 F=1+2\sum_{k\ge1}u_k.
$$
Then $\Re F=u$, $XF=0$, $F_0=1$ and $F_1=0$.
In particular, the hypotheses hold for $u=\mu$ whenever
$\mu\in\mathcal P_g$.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Combine the distributional positive-frequency construction with the admissible-measure calculation (overleaf/sections/02-preliminaries.tex:167–220 and paper/sections/02-preliminaries.tex:106–137). Adapt the assembly in `SmoothMetric.positive_modes` and `SmoothMetric.positive_admissible`. The transport recurrence in the first child avoids assuming the stronger commutator used in `ExternalInputs.positive_modes`.

### Step 1: Identify the common test convention

Justification: Use the given metric to install the Riemannian structure on the tangent bundle for both child statements. The symbol 1 means the functional f↦∫f dm_g. Degree k of a functional is evaluation on the opposite test character. Thus the hypotheses on u are exactly the five conjuncts of Low, including reality on complex conjugate tests.

### Step 2: Obtain the positive sum for any such distribution

Justification: Apply [GE-S2-Szego](GE-S2-Szego.md) to u with these conjuncts. Its Series limit runs over k=0,…,n−1 with frequencies k+1, hence gives 1+2∑_{j≥1}uⱼ with no extra zeroth term. Retain the distribution witness F together with the test identity (F(f)+conj(F(conj f)))/2=u(f), weak invariance and both mode identities. This is precisely Positive u and gives the first universal implication.

### Step 3: Supply the hypotheses for every admissible probability

Justification: Fix μ∈P_g. [GE-S2-low](GE-S2-low.md) gives Low for integration against the underlying measure and a separate assertion for every integer mode. Project the Low conjunct to obtain the second universal clause. Applying the first implication to this functional yields the advertised admissible specialization without changing the measure normalization.

## Lean correspondence

The provider uses `GrassmannianYangyang.szego` for reconstruction of a distribution from its low-mode hypotheses and `GrassmannianYangyang.lowModes` to verify those hypotheses for admissible measures. The two clauses have the same test conventions and Liouville normalization.

- Adapt the assembly in `GrassmannianEquidistribution.SmoothMetric.positive_modes` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Proof.lean:38` and `GrassmannianEquidistribution.SmoothMetric.positive_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Series.lean:34` at `836d63c`.

## Open issues

- [note] Overleaf uses u for the original real distribution. The reference uses u for the strictly positive part and F=1+2u. The strict theorem also takes PSU invariance.

## Review log
- 2026-12-13 | reviewer: ctx_5dd555bf6c72 | scope: statement | verdict: pass | campaign/reviews/fourier-positive-statement-v1.md
- 2026-12-14 | reviewer: ctx_f291f8b2c2ea | scope: acceptance | verdict: pass | campaign/reviews/lead-3-positive-modes-acceptance.md
