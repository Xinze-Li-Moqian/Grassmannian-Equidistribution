---
id: GE-T1.3
kind: theorem
status: formalized
source: "§1 thm:rigidity (overleaf/sections/01-introduction.tex:97) · overleaf/sections/01-introduction.tex:97-102 · paper/sections/01-introduction.tex:142-152 · paper/sections/03-conjugate-points.tex:331-360"
package: main
statement_inputs: [GE-D1-region, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-base, GE-D1-normal, GE-D1-lines, GE-D1-sphere]
proof_inputs: [GE-P3.5, GE-S3-Gdelta, GE-S3-project, GE-D1-reverse, GE-D1-sym, GE-D2-radial]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.theorem13
lean_module: GrassmannianYangyang.Frozen.Paper.Theorem13
provider_target: GrassmannianYangyang.Provider.theorem13
provider_module: GrassmannianYangyang.Provider.Paper.Theorem13
layer: paper
lean_fingerprint: n1:000000000fe2dab4
---

# GE-T1.3: Theorem 1.3 · Generic rigidity on C

## Statement

There is a residual subset of $\mathcal C$ such that for every metric
$g$ in this subset, $\mathcal P_g=\{\mathfrak{m}_{g}\}$.
Consequently, for such a metric every base-equidistributed sequence
of closed geodesics satisfies the Overleaf §1 lines 28–43 limit for every $H\in C(G_1(M))$,
$$
\lim_{N\to\infty}
\frac{\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}H(\gamma_j(s),[\dot\gamma_j(s)])\,ds}
{\sum_{j=1}^N\ell_g(\gamma_j)}
=\int_{G_1(M)} H\,d\Lambda_g .
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity.

See [GE-D1-region](GE-D1-region.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Use paper/sections/01-introduction.tex:142–152 and paper/sections/03-conjugate-points.tex:331–360. Rewrite the assembly in `GrassmannianEquidistribution.theorem13` and `GrassmannianEquidistribution.theorem13_of_density`, adapting the specialization `ExternalInputs.theorem13` to the registered children.

### Step 1: Choose a weak metric only on a nonempty domain

Justification: Write C for the subtype of metrics with conjugate points. If C is empty, every element satisfies the target by elimination and hence so does the residual filter. Otherwise take one r from C and use its underlying smooth metric as reference. Its unit bundle is compact metrizable since it is a compact circle bundle over the closed second-countable surface. Probabilities on it are metrizable for weak convergence. For example take a countable dense sequence of continuous real functions in the uniform unit ball and sum differences of their integrals in absolute value with weights 2^{−j−1}. This sum is continuous by uniform convergence, symmetric, nonnegative and subadditive. Vanishing forces agreement on the dense sequence, hence on every continuous test by uniform approximation and scaling, so the measures agree.

### Step 2: Restrict uniqueness to C and prove residuality

Justification: Apply [GE-S3-Gdelta](GE-S3-Gdelta.md) with r and this distance, using the preceding properties. Its last clause says the ambient singleton locus {g | P_g={m_g}} is Gδ. Pull back by the continuous subtype inclusion of C. The resulting set is exactly the relatively dense set from [GE-P3.5](GE-P3.5.md). Write it as a countable intersection of relatively open sets. Each contains the dense locus and so is dense in C. Their complements are nowhere dense in C, making the complement of the intersection meagre there. This gives eventual uniqueness in the relative residual filter.

### Step 3: Quantify over sequences after fixing the metric

Justification: Fix g in that intersection and retain the singleton equality as the first conjunct. For any sequence γ of marked orbits at g satisfying the base convergence, apply [GE-S3-project](GE-S3-project.md) with this equality and the supplied convergence. Its first conclusion gives convergence of the entire period-weighted symmetrized averages. Its second gives precisely convergence after line projection, since the line identifies opposite velocities. The numerator uses the original traversals through index n and the denominator their summed periods. Return the second conclusion for this γ. This implication holds for every γ at the chosen g and therefore on the single residual set of Step 2.

## Lean correspondence

Draft `GrassmannianYangyang.theorem13` in `GrassmannianYangyang.Frozen.Paper.Theorem13`. Source conclusion. Density is a proof obligation. Both cumulative tests use the same sequence and the same total length.

- Import `GrassmannianEquidistribution.theorem13_of_density` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:60` at `836d63c`.
- Import `GrassmannianEquidistribution.theorem13` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Rigidity.lean:34` at `836d63c`.
- Adapt `ExternalInputs.theorem13` from `formalization/ExternalInputs/DensityApplications.lean:64` at `836d63c`.
- Provider implementation: `GrassmannianYangyang.Provider.theorem13` in `GrassmannianYangyang.Provider.Paper.Theorem13`, assembling `GE-P3.5` (`GrassmannianYangyang.proposition35`), `GE-S3-Gdelta` (`GrassmannianYangyang.uniquenessGdelta`), and `GE-S3-project` (`GrassmannianYangyang.projectUnique`).

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-14 | reviewer: ctx_c4fe6d5d43f9 | scope: expansion | verdict: pass | campaign/reviews/main-T1.3-expansion-v1.md
- 2026-12-14 | reviewer: ctx_1748d69be424 | scope: acceptance | verdict: pass | campaign/reviews/lead2-t13-acceptance-v1.md
