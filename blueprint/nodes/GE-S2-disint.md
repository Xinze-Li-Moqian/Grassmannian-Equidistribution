---
id: GE-S2-disint
kind: step
status: accepted
source: "§2 eq:disintegration (overleaf/sections/02-preliminaries.tex:9) · overleaf/sections/02-preliminaries.tex:5-16 · paper/sections/02-preliminaries.tex:106-117"
package: measures
statement_inputs: [GE-D1-admissible, GE-D1-angle, GE-D1-normal, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-reverse, GE-D1-area]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.disintegrationAdmissible
lean_module: GrassmannianYangyang.Frozen.Paper.Disintegration
provider_target: GrassmannianYangyang.Provider.disintegrationAdmissible
provider_module: GrassmannianYangyang.Provider.Paper.Disintegration
layer: paper
lean_fingerprint: n1:00000000b6bf7458
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-S2-disint: Disintegration with antipodal conditionals

## Statement

Every admissible probability has probability conditionals supported on the corresponding fibres and invariant under reversal almost everywhere for area.

There is a measurable kernel x↦μ_x such that ∫F dμ=∫∫F(x,v)dμ_x(v)dA_g(x)/A_g for every bounded Borel F, with ι∗μ_x=μ_x for almost every x.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-angle](GE-D1-angle.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Disintegrate $\mu \in \mathcal P_g$ over the footpoint projection $\pi : S_g M \to M$ on the compact metrizable (hence standard Borel) unit tangent bundle using the regular conditional probability kernel `fiberKernel`, then use almost-everywhere uniqueness of disintegration and reversal invariance of $\mu$ to obtain antipodal invariance and fibre/support concentration for $dA_g$-almost every base point.

### Step 1: Construct the Markov disintegration kernel over the base projection

Justification: Because $M$ is compact, Hausdorff, and second countable, $S_g M$ is compact metrizable and hence a standard Borel space (`SmoothMetric.sphereStandardBorel`). Set $\kappa = \mathrm{fiberKernel}(\pi, \mu) : \mathrm{Kernel}(M, S_g M)$, which is a Markov kernel by `fiberKernel_markov`.

### Step 2: Recover the measure and Bochner integrals by binding over normalized area

Justification: Since $\mu \in \mathcal P_g$ satisfies $\pi_*\mu = dA_g / A_g$, `SmoothMetric.disintegrate_admissible` gives $(dA_g / A_g).\mathrm{bind}(\kappa) = \mu$, and `SmoothMetric.integral_disintegrate_admissible` specialized to $E = \mathbb R$ gives $\int_{S_g M} f\,d\mu = \int_M \int_{S_g M} f\,d\kappa(x)\,d(A_g/A_g)(x)$ for every $\mu$-integrable real function $f$.

### Step 3: Deduce area-almost-everywhere reversal invariance and fibre/support concentration

Justification: Normalized area $dA_g/A_g$ and unnormalized area $dA_g$ have the same null sets (`SmoothMetric.areaProbability_ae`). Applying `SmoothMetric.conditional_admissible` to $h_\mu : \mu \in \mathcal P_g$ yields for $dA_g$-almost every $x \in M$ that $\iota_*\kappa(x) = \kappa(x)$ (by pushing the disintegration along the fibrewise reversal $\iota$ and invoking a.e. uniqueness) and that $\kappa(x)$-almost every $z \in S_g M$ satisfies $\pi(z) = x$ and $z \in \mathrm{supp}\,\mu$.

The source argument is located at paper/sections/02-preliminaries.tex:106-117.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.disintegrationAdmissible` in `GrassmannianYangyang.Frozen.Paper.Disintegration`. Strict library implementation exposing an existential Markov kernel over normalized area with integral disintegration, area-a.e. reversal invariance, and fibre/support concentration.

- Import `GrassmannianEquidistribution.SmoothMetric.disintegrate_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:46` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.integral_disintegrate_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:52` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conditional_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:61` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
- 2026-12-13 | reviewer: ctx_f634db6d161c | scope: acceptance | verdict: pass | campaign/reviews/measures-acceptance-v1-limits.md
