---
id: GE-X-greenLine
kind: theorem
status: statement-frozen
source: "Contreras–Mazzucchelli App. A.1 pp. 15–16 before Thm. A.2 · paper/sections/05-selection.tex:62-95"
package: literature
statement_inputs: [GE-D2-return, GE-D1-region, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
lean_target: GrassmannianYangyang.externalGreenLimits
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalGreenLimits
lean_fingerprint: n1:00000000608b03ad
---

# GE-X-greenLine: Contreras–Mazzucchelli App. A.1 pp. 15–16 before Thm. A.2

## Statement

[Contreras–Mazzucchelli, 2407.02995v2, Appendix A.1, pp. 15–16 before Theorem A.2](https://arxiv.org/pdf/2407.02995v2#page=15)

> “Pushing forward $G^\pm$ with the linearized geodesic flow $d\phi_t$, we obtain the so-called Green bundles of $\gamma$, which are well defined even if $\gamma$ is a closed geodesic.”

Let (M,g) be a closed smooth Riemannian manifold of dimension at least two, γ:ℝ→M a unit-speed geodesic without conjugate points anywhere along it, v=γ̇(0), φ the geodesic flow and V=ker dπ on SM. For t≠0 put Gₜ(v)=D_{φₜv}φ_{−t}(V_{φₜv}). In Zᵥ=(dπᵥ)⁻¹(v⊥) each Gₜ is the graph of a symmetric endomorphism Aₜ of v⊥. Both limits A±=lim_{t→±∞}Aₜ exist and G±(v)=graph A± satisfy Dᵥφₛ(G±(v))=G±(φₛv) for all s∈ℝ, including along closed orbits.

## Conventions

Choose a parallel orthonormal normal frame along the lifted time parameter ℝ. In this frame T(s,t) maps (J,J′) at s to the data at t for J″+R(J,γ̇)γ̇=0. The graph at s with endpoint time t is the kernel of the first projection of T(s,t). Take limits at fixed s as t→±∞. For a closed orbit compare the terminal frame with the initial frame by its orthogonal change of basis on both data components. Parallel frames need not be periodic (Appendix A.1, pp. 15–16).

Appendix A.1 p. 15, (A.1)–(A.2) and the paragraph following them. Use the Levi-Civita identification Zᵥ=v⊥⊕v⊥ with normal Jacobi data (J(0),DₜJ(0)) and Vᵥ={0}⊕v⊥. The forward limit uses the pullback of future vertical spaces. The statement is the Green-space construction preceding Theorem A.2, independently of its hyperbolicity criterion.

**Project application outside the stub.** For a surface either graph is a one-dimensional real subspace. At a marked period invariance gives a real invariant line. Identify the contact-plane action with the transverse return derivative before deducing a real eigenvalue. The hypothesis on this one geodesic follows from absence of conjugate points on the whole surface.

Checked PDF SHA-256 `41eeed01a457422b746ca19146f16bd5d0ffff7016054bb256df1adb46336093`.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Owner-approved project route at `2341bde`. The Green line and fixed-orbit perturbation are non-paper inputs. This argument replaces paper 5:62–95. The alternative via GE-S5-Fermi, GE-S5-periodic and GE-L5.1 stays outside the chosen nondegeneracy proof.

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution
open scoped ContDiff Manifold
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [ConnectedSpace M] [Fact (Module.finrank ℝ B = 2)]
variable (B M) in
theorem greenLine : External.GreenLine B M
```

Predicate body in its original local context.

```lean
def GreenLine : Prop :=
  ∀ g : SmoothMetric B M, g.noConjugatePoints → ∀ γ : g.flow.PeriodicTrajectory,
    ∃ a : ℝ, g.HasMultiplier γ.point γ.period a
```

- Adapt `ExternalInputs.greenLine` from `formalization/ExternalInputs/GeodesicReturn.lean:46` at `2341bde`.
- Import `GrassmannianEquidistribution.External.GreenLine` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:35` at `2341bde`.

## Open issues

The construction is unnumbered. The PDF describes equivariance by pushing the spaces along the flow. It can also be checked directly from Dᵥφₛ Gₜ(v)=G_{t−s}(φₛv) for t≠0,s and passage to the limit.

## Review log
- 2026-12-13 | reviewer: ctx_1a861a7d3a9e | scope: statement | verdict: pass | campaign/reviews/literature-eight-statement-v1.md
