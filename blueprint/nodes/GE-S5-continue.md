---
id: GE-S5-continue
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:97-104"
package: selection
statement_inputs: [GE-D5-class, GE-D2-return, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D2-radial, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-L5.2]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orbitContinuation
lean_module: GrassmannianYangyang.Frozen.Paper.OrbitContinuation
lean_fingerprint: n1:0000000083751f06
---

# GE-S5-continue: Continuation at a prescribed period

## Statement

Continue a marked orbit by the section implicit function theorem near its given period, also for powers. Obtain continuity in the smooth topology and smooth dependence on each finite-dimensional smooth family. The class is locally constant.

For each fixed nontrivial class and marked period the orbit and period depend continuously on h∈O and smoothly along smooth finite-dimensional families, locally after choosing a section, up to shift and reversal.

## Conventions

Work under the standing χ(M)<0 hypothesis. Fix one nontrivial class, h₀∈O and a marked representative of period T. Choose one direction and section locally. No assertion about a global phase is required.

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Radially identify bundles. Solve the section hit equation near T by transversality, then the fixed point equation on the section by GE-L5.2 applied to that iterate. The flow and its first spatial derivatives depend continuously on the metric on bounded times by the spray and variational equations. Thus the parameter-continuous implicit function theorem applies, and smooth finite-dimensional dependence follows by the smooth version. Rescale the period to [0,1]. Uniformly close loops are homotopic by short geodesic interpolation in a fixed auxiliary metric. Uniqueness identifies the branch.

Reference argument (paper/sections/05-selection.tex:97–104).

~~~tex
For a closed-curve current $c$ denote its geodesic representative at
$h\in\mathcal O$ by $\gamma_c(h)$, including multiplicity. Since the
linearized return has no eigenvalue one, the implicit function theorem
on a transverse section continues the marked geodesic, using the return
near the prescribed period even for a power. The orbit and period
depend continuously on the metric and smoothly in smooth
finite-dimensional families. The class is locally constant, so
uniqueness identifies the local branches up to parametrization.
~~~

Apply the implicit function theorem to a fixed transverse section at the prescribed return. Retain the marked loop by a short homotopy in local charts, then use continuity in the smooth topology.

## Lean correspondence

Statement candidate `GrassmannianYangyang.orbitContinuation` in `GrassmannianYangyang.Frozen.Paper.OrbitContinuation`. Exposes the open neighborhood `U ⊆ O`, local marked orbit branch `b : ∀ k : U, MarkedOrbit k.val`, preserved unoriented free class `Represents k.val δ (b k)`, initial match `(e ▸ b k) = a`, explicit exact hit equation `geodesicFlow k.val (b k).period (b k).point = (b k).point`, continuous period `k ↦ (b k).period`, continuous radially transported section point `k ↦ radial k.val g (b k).point` (satisfying `GE-S5-move` Step 2 note N-2), and `C^∞` dependence along finite-dimensional smooth metric families.

- Adapt `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23` at `836d63c`.

## Open issues

No extension beyond the §5 hypothesis is needed for selection.

## Review log
- 2026-12-13 | reviewer: ctx_034e80d71319 | scope: statement | verdict: pass | campaign/reviews/selection-continue-statement-v1.md
