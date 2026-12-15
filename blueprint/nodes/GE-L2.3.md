---
id: GE-L2.3
kind: lemma
status: audited
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/02-preliminaries.tex:40-60"
package: jacobi
statement_inputs: [GE-D2-index, GE-D1-jacobi, GE-D1-region, GE-D2-radial, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: [GE-S2-segment, GE-S2-persist, GE-S2-closed, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.indexCriterion
lean_module: GrassmannianYangyang.Frozen.Paper.IndexCriterion
lean_fingerprint: n1:00000000c63872fa
provider_target: GrassmannianYangyang.Provider.indexCriterion
provider_module: GrassmannianYangyang.Provider.Paper.IndexCriterion
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-L2.3: Lemma 2.3 · Index criterion

## Statement

The geodesic $\gamma$ has conjugate points if and only if it admits
a negative compactly supported index variation. If
$I_{\gamma_{x,v}}(b,b)<0$, the inequality persists for the same $b$
under small changes of $(x,v)$ and small $C^2$ changes of $g$,
using radial identification. The directions with conjugate points
form an open invariant set, and $\mathcal C$ is open.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D1-jacobi](GE-D1-jacobi.md), [GE-D1-region](GE-D1-region.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. The finite-segment result gives the complete-line criterion. The
fixed-test persistence statement gives the joint chart C² assertion, and
its restriction to one metric gives the open set of directions. Time-shift
invariance then transfers across the criterion. The metric-locus assertion
is the complement formulation of the closedness result.

### Step 1: Use the complete-line index criterion and joint persistence

Justification: Fix a smooth metric $g$ and a unit direction $z$. By
[GE-S2-segment](GE-S2-segment.md), the complete geodesic through $z$ has
conjugate times if and only if some smooth real compactly supported $b$
has negative index. For any such fixed $b$, the first clause of
[GE-S2-persist](GE-S2-persist.md) gives the eventual negative inequality
in the product of the chart C² metric topology and the reference unit
sphere topology, with radial identification from $g$ to the varied metric.
These are the first two claims of the lemma.

### Step 2: Restrict persistence to a fixed metric

Justification: Suppose $z$ has conjugate times and choose its negative
test by Step 1. The continuous map $w\mapsto(g,w)$ from $S_gM$ to the chart
C² metric space times $S_gM$ pulls the eventual inequality back to a
neighborhood of $z$ at the fixed metric. The radial identification from
$g$ to itself is the identity, so each nearby direction has a negative
test. Step 1 then gives conjugate times for each of those directions. Since
this holds at every witnessing direction, the set of such directions is open.

### Step 3: Transfer time invariance and metric openness

Justification: [GE-S2-persist](GE-S2-persist.md) makes existence of a
negative test invariant under any time map. Apply the two directions of
[GE-S2-segment](GE-S2-segment.md) before and after that map to obtain flow
invariance of conjugacy. In the smooth metric topology,
[GE-S2-closed](GE-S2-closed.md) states that metrics without conjugate points
form a closed set. Its complement is precisely the desired open locus.

## Lean correspondence

Relative to registered literature inputs.

- `GrassmannianYangyang.Provider.indexCriterion` assembles the frozen segment
  criterion, chart C² persistence and time invariance. For openness of the
  directions it pulls the joint neighborhood back along the inclusion of the
  fixed metric, using the radial self-identification. The closedness child
  supplies the open complement in the smooth metric topology.
- The frozen `GrassmannianYangyang.indexCriterion` links to this provider.
  The segment and closedness children carry the external Morse index
  obligation GE-X-morseIndex.
- Import `GrassmannianEquidistribution.SmoothMetric.conjugateDirection_iff_negativeIndex` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.isOpen_conjugateDirection` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:59` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conjugateDirection_flow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.normalIndex_persists` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean:58` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_8de5ed8c76db | scope: statement | verdict: pass | campaign/reviews/jacobi-remaining-theorem-statements.md
- 2026-12-13 | reviewer: ctx_e2f8c2e83136 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-index-acceptance.md
