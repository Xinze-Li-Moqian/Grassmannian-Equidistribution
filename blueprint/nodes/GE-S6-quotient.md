---
id: GE-S6-quotient
kind: step
status: statement-frozen
source: "paper/sections/06-conclusion.tex:48-61"
package: special
statement_inputs: [GE-D4-chi, GE-D1-flow, GE-D1-metric, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-X-GR-model, GE-X-GR-strip, GE-S4-hyp]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.stripQuotient
lean_module: GrassmannianYangyang.Frozen.Paper.StripQuotient
lean_fingerprint: n1:000000005d93c507
---

# GE-S6-quotient: No-focal-points quotient

## Statement

For a fixed oriented no-focal-points surface with χ<0 use a compact time-preserving expansive mixing quotient. Nearby points have a common local center-stable and center-unstable intersection, unique up to the flow orbit (GR Theorem 5.1(iv) p. 20 and paper/sections/06-conclusion.tex:53–56). Its fibres arise from transverse intervals of parallel vectors in maximal flat strips, or are singletons.

For each such metric there exists a continuous surjection q from the unit bundle to this compact metric flow, intertwining all times.

## Conventions

For lifts c,d use synchronous bounded distance for all real times and fix their relative origin by lim_{t→∞}(dist(d(0),c(t))−t)=0. This is the forward Busemann level through c(0). In flat strip coordinates (s,t), t is unit flow time and the transverse fibre is taken at fixed t. In the quotient compare the forward orbit of a proposed intersection with that of x for t≥0 and its backward orbit with that of y for t≤0. The intersection set must be nonempty and contained in one orbit, with no choice of distinguished time along it (GR Definition 4.1 p. 10 and Theorem 5.1(iv) p. 20).

Use GR Definition 1.1 p. 2. There is ε>0 such that for every x,y and every continuous surjection ρ:ℝ→ℝ fixing zero, if d(ψ_t x,ψ_{ρ(t)}y)≤ε for all real t, then y=ψ_s x for some |s|<ε. This time comparison occurs only in expansivity. The quotient map itself intertwines identical times.

GR arXiv 1703.07455v2, SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`. Use the specific relation of Def. 4.1 p. 10, namely membership in the same strong stable leaf with bi-asymptotic geodesics for lifts on the same lifted stable leaf.

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Use the quotient of this relation throughout. Theorem A pp. 3–4 and Thm. 5.1(i),(iv),(vii) pp. 19–20 give its dynamical properties. Thm. 3.2 and Lemmas 3.4–3.5 p. 9 identify the lifted fibre with the bounded closed transverse interval in a maximal flat strip, allowing zero width. Leave injectivity of projection to GE-S6-lift.

Reference argument (paper/sections/06-conclusion.tex:50–61).

~~~tex
We justify the assertion in Section~\ref{sec:previous} for a fixed
metric without focal points on a closed surface with $\chi(M)<0$.
Assume first that $M$ is oriented, so its genus is greater than one.
Gelfert and Ruggiero \cite[Theorem~A and Theorem~5.1(i),(iv),(vii)]{GR}
construct a time-preserving quotient of the geodesic flow which is
expansive and topologically mixing and has local product structure
on a compact metric space.

The fibers of the quotient are singletons or compact intervals.
Indeed, by \cite[Theorem~3.2, Lemmas~3.4--3.5 and Definition~4.1]{GR}
a nontrivial fiber is the projection of a transverse interval of
parallel vectors cut out by a horosphere in a maximal flat strip.
~~~

The source argument is located at paper/sections/06-conclusion.tex:48-61.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

The project deliberately reads the local product condition of GR p. 19 up to the flow orbit. Literal uniqueness of the small time shift fails for x=y. Uniform continuity on the compact flow makes the displacement by any sufficiently small shift uniformly small at all times, so y itself belongs to both local center sets. Statement review must check this interpretation against GR pp. 19–20, especially Theorem 5.1(iv).

Confirm the one-ε formulation with continuous surjective time change against GR Definition 1.1 p. 2 during statement review.

Propose external GE-X-GR-model for compact metrizability and the continuous expansive mixing flow with local product structure induced by all real times on this quotient of a closed oriented smooth genus>1 surface without focal points. Propose GE-X-GR-strip for the flat strip and bounded convex horosphere section assertions on its cover. An abstract semiconjugacy alone does not identify the fibres.
- [note] Citation support (owner check msg_1e7fc15f972a): although the statement cites only Gelfert–Ruggiero Theorem 5.1(iv), uniqueness up to orbit uses Lemma 5.9 on the cover, transported through the locally isometric covering of Remark 4.9 below the covering scale (see GE-X-GR-model).

## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
