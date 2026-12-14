---
id: GE-X-primeReturnPerturbation
kind: theorem
status: statement-frozen
source: "Contreras–Paternain §4 Cor. 4.2 p. 16 and conventions pp. 14–15"
package: literature
statement_inputs: [GE-D2-return, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
lean_target: GrassmannianYangyang.externalPerturbSegments
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalPerturbSegments
lean_fingerprint: n1:00000000baa7bb6b
---

# GE-X-primeReturnPerturbation: Contreras–Paternain §4 Cor. 4.2 p. 16 and conventions pp. 14–15

## Statement

[Contreras–Paternain, author PDF, §4, Corollary 4.2 p. 16](https://www.dpmms.cam.ac.uk/~gpp24/gpe_jdg.pdf#page=16)

> “Let $g_0\in\mathcal G^r$, $r\ge4$. Given a neighborhood $U$ of $g_0$ in $\mathcal G^2$, there exists $\delta=\delta(g_0,U)>0$ such that if $\gamma$ is a prime closed orbit of $\phi_{g_0}$ and $W$ is a tubular neighborhood of $c=\pi\circ\gamma$, then the image of $U\cap\mathcal G^r(\gamma,g_0,W)\to\prod_{k=0}^{m-1}\mathrm{Sp}(1)$ under the map $(S_0,\ldots,S_{m-1})$ contains the product of balls of radius $\delta$ centered at $S_k(g_0)$ for $0\le k<m$.”

Let M be a closed surface, r≥4, g₀ a Cʳ metric with injectivity radius greater than 1 as normalized on p. 15, and U a C² neighborhood of g₀ among C² metrics. There exists δ>0 depending only on g₀,U such that for every prime unit-speed periodic orbit γ of period mτ with integer m>0 and 1/2≤τ≤1, every tubular neighborhood W of its projection and every tuple (B₀,…,B_{m−1}) in Sp(1)^m satisfying ‖Bⱼ−Sⱼ(g₀)‖<δ for all j, there is a Cʳ metric g∈U with supp(g−g₀)⊂W such that the g-orbit β satisfies β(t)=γ(t) in TM for every t, with the same marked period mτ, and Sⱼ(g)=Bⱼ for every j.

## Conventions

Use one parallel unit normal along the parametrized interval and the coordinates (y,y′) of a normal Jacobi field. The segment matrix sends these data at jτ to those at (j+1)τ for y″+Ky=0. Changing the initial normal sign negates both bases and leaves the matrix unchanged. A return to the original frame may require a separate holonomy sign. In dimension two BᵀJB=(det B)J. Test C² closeness by finitely many uniform bounds on chart metric derivatives of orders 0,1,2 on compact chart subsets, restricted to Cʳ metrics (Corollary 4.2, pp. 14–16).

Use the C² topology on the space of metrics, even for a smooth initial metric. The orbit is fixed as a parametrized velocity lift. For 0≤j<m, Sⱼ(g) is the transverse linear Poincaré map along γ from jτ to (j+1)τ in the normal Jacobi coordinates of pp. 14–15. Use the matrix operator norm and Sp(1)={B∈ℝ²ˣ² : BᵀJB=J}, J=[[0,1],[−1,0]].

**Project application outside the stub.** GE-S5-prime needs prescribed nearby traces in every smooth neighborhood. The internal GE-S5-smoothReturn proposal uses three curvature variations on a fixed embedded arc to obtain that result independently.

Checked PDF SHA-256 `448a040142fe44d0b9b42c9c7f3e24c91d21ad0866c24cb6f12bb55c5f5f732d`.

See [GE-D2-return](GE-D2-return.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

The external target is the C² product-of-balls assertion of Corollary 4.2. The historical `External.PrimeReturnPerturbation` in `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:43` at `2341bde` asks for smooth neighborhoods and leaves the new orbit unrelated to the original one. It cannot serve as this stub.

## Open issues

- [note] Replace the current edge from GE-S5-prime with GE-S5-smoothReturn when the internal helper is created. The C² result supplies no smooth-neighborhood estimate.

## Review log
- 2026-12-13 | reviewer: ctx_1a861a7d3a9e | scope: statement | verdict: pass | campaign/reviews/literature-eight-statement-v1.md
