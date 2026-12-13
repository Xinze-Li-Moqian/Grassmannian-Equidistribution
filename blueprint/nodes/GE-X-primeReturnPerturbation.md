---
id: GE-X-primeReturnPerturbation
kind: theorem
status: statement-specified
source: "Contreras-Barandiarán–Paternain §4 Cor. 4.2, proof of Thm. 4.1 pp. 14–25 (24)–(26),(31) · paper/sections/05-selection.tex:62-95"
package: literature
statement_inputs: [GE-D2-return, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
---

# GE-X-primeReturnPerturbation: Contreras-Barandiarán–Paternain §4 Cor. 4.2, proof of Thm. 4.1 pp. 14–25 (24)–(26),(31)

## Statement

[Contreras-Barandiarán–Paternain, author PDF, §4, Corollary 4.2 p. 16, proof of Theorem 4.1 pp. 16–25](https://www.dpmms.cam.ac.uk/~gpp24/gpe_jdg.pdf#page=16)

> “Let $g_0\in\mathcal G^r$, $r\ge4$. Given a neighborhood $U$ of $g_0$ in $\mathcal G^2$, there exists $\delta=\delta(g_0,U)>0$ such that if $\gamma$ is a prime closed orbit of $\phi_{g_0}$ and $W$ is a tubular neighborhood of $c=\pi\circ\gamma$, then the image of $U\cap\mathcal G^r(\gamma,g_0,W)\to\prod_{k=0}^{m-1}\mathrm{Sp}(1)$ under the map $(S_0,\ldots,S_{m-1})$ contains the product of balls of radius $\delta$ centered at $S_k(g_0)$ for $0\le k<m$.”

Let M be a closed surface, r≥4, g₀ a Cʳ metric with injectivity radius greater than 1 as normalized on p. 15, and U a C² neighborhood of g₀ among C² metrics. There exists δ>0 depending only on g₀,U such that for every prime unit-speed periodic orbit γ of period mτ with integer m>0 and 1/2≤τ≤1, every tubular neighborhood W of its projection and every tuple (B₀,…,B_{m−1}) in Sp(1)^m satisfying ‖Bⱼ−Sⱼ(g₀)‖<δ for all j, some Cʳ metric g∈U retains γ as a parametrized orbit, has supp(g−g₀)⊂W and satisfies Sⱼ(g)=Bⱼ for every j.

## Conventions

Corollary 4.2 p. 16, with the conventions on pp. 14–15. Sp(1)={B∈ℝ²ˣ² : BᵀJB=J}, J=[[0,1],[−1,0]]. Sⱼ is the time-τ transverse linear Poincaré map from γ(jτ) to γ((j+1)τ), expressed in normal Jacobi coordinates using the segment frames. Use the matrix operator norm. The fixed-segment derivative input in the proof of Theorem 4.1 is Lemma 4.3 pp. 20–21 and (24)–(26), (31)–(32) pp. 22–25. For the source Fermi family g_A=g₀+ϕε(x)β_A(t)x²dt² of (31), F(A)=S(g_A), A=[[b,c],[a,−b]], (32) bounds ‖D₀F(A)‖ below by ‖A‖/(2k₁³), with k₁ the fixed positive bound of (4), for the embedded unit segment and the choices in (3)–(11), pp. 17–18. In particular h is smooth, takes values in [0,1], vanishes near the designated intersections and the boundary of supp Δλ, and satisfies the L¹ bound (10). The constant k₁>1 bounds the derivative of the flow and its inverse for 0≤t≤1. The family on p. 24 is written with regularity C^(r−2).

**Project application outside the stub.** For the smooth project result, fix one prime orbit, an embedded arc avoiding all other passages through its interior, its tube and smooth cutoffs. Verify the Fermi family is jointly smooth for smooth data and preserves the orbit and period. Use the derivative estimate for local openness, shrink the parameter ball into the prescribed smooth neighborhood, then compose with the fixed complementary maps including any normal-frame sign. For a full matrix P, left rotation by (u,v) yields trace u tr(P)+v(P₁₂−P₂₁).

Checked PDF SHA-256 `448a040142fe44d0b9b42c9c7f3e24c91d21ad0866c24cb6f12bb55c5f5f732d`.

See [GE-D2-return](GE-D2-return.md), [GE-D1-metric](GE-D1-metric.md).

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
theorem primeReturnPerturbation : External.PrimeReturnPerturbation B M
```

Predicate body in its original local context.

```lean
def PrimeReturnPerturbation : Prop :=
  ∀ (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory),
    γ.period = g.flow.minimalPeriod γ.point →
    ∀ U ∈ 𝓝 g, ∃ τ κ : ℝ, g.HasReturnTrace γ τ ∧
      ∀ᶠ r : P in 𝓝 (1,0), r.1 ^ 2 + r.2 ^ 2 = 1 →
        ∃ h ∈ U, ∃ β : h.flow.PeriodicTrajectory, h.HasReturnTrace β (r.1 * τ + r.2 * κ)
```

- Adapt `ExternalInputs.primeReturnPerturbation` from `formalization/ExternalInputs/GeodesicReturn.lean:50` at `2341bde`.
- Import `GrassmannianEquidistribution.External.PrimeReturnPerturbation` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:43` at `2341bde`.

## Open issues

The PDF gives uniform C² control only. The registered smooth-neighborhood predicate needs its own fixed-orbit bridge, including arc rescaling, the extension of (31) at zeros of the cutoff denominator and continuity in every smooth seminorm. Corollary 4.2 alone cannot discharge it.

## Review log
