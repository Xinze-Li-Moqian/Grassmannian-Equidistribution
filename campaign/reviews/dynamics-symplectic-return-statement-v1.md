# GE-X-symplecticReturn v1 — statement FAIL

2026-12-13. Independent noncontributing reviewer codex / gpt-6.3-astra / medium, literature, Task task_1fc22a8044f6, Dispatch ctx_1da7bf969964, session orca_session_id:343ee472-8874-439b-a16d-e345e2a647cb, terminal structworker_21e9e77c-4b9e-4102-9861-cd4a56aff0f2. Assigning Run run_8534826cb7b3.

## Candidate receipt

```
commit d0100cad0b4afeda03c671f3a8a3f8608d37c590
sha256 5a1e721e215db3dd68734b7c963f9da84b8323cb3fc996e655ef0d47fac2537c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean
sha256 9f6bf56ec11ee07d7b1b3dd7d80f62ecccd0719a06ef92d97f6227d28c54b822  blueprint/nodes/GE-X-symplecticReturn.md
sha256 25030b40107bf4625ab9d51768165652f03db39029dc14e3b2bf991e39110dac  formalization/GrassmannianEquidistribution/Paper/External/SymplecticReturn.lean
(computed by: campaign_ops.py receipt-hashes --commit d0100cad0b4afeda03c671f3a8a3f8608d37c590 formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean blueprint/nodes/GE-X-symplecticReturn.md formalization/GrassmannianEquidistribution/Paper/External/SymplecticReturn.lean)
```

## Blocking finding

The external conclusion already supplies the regular flow box that the node's Conventions explicitly assign to separate project work. Unfolding GrassmannianEquidistribution.External.SymplecticReturn, the existential e in the same witness as G and δ extends an open partial homeomorphism onto local time and plane coordinates with the flow identity near zero (Dynamics/Flow/TransverseSection.lean, lines 20–30). Its Regular conjunct (Dynamics/Flow/DifferentiableSection.lean, lines 27–30) requires both a differentiable embedded slice and a map on the ambient tangent bundle differentiable at the marked vector whose restriction agrees locally with the flow projection. The ambient extension in particular is additional mathematical content beyond choosing coordinates on the transverse hypersurface. Contreras supplies the transverse section and differentiable return on it. Those paragraphs do not construct this extension or the project flow box. Their standard local availability does not discharge a step explicitly reserved to the project. This affects actual use because the imported exists_area_return directly takes regularity from the external witness to construct the GE-D2-return chart.

Keep the regular box construction and ambient extension in an internal bridge from the cited transverse return, or provide separate source coverage and reconcile the node's boundary before freezing. This is an attribution and interface issue. I found no counterexample to the geometric conclusion.

## Source and remaining comparisons

I read Gonzalo Contreras, [Geodesic flows with positive topological entropy, twist maps and hyperbolicity](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=7), Annals of Mathematics 172 (2010), §2, unnumbered construction pp. 766–767. Exact central clause on p. 767, with mathematical typography transcribed as in the candidate node:

> The linearized Poincaré map $P_g(θ):=d_θ P_g(Σ,θ)$ is an $ω$-symplectic linear map on $N(θ)$

The node's longer quotation also records the normal Jacobi data in initial and terminal order, with covariant derivative. The source chooses the contact kernel as tangent plane at the mark, uses ω = dλ and identifies the kernel with two normal factors. The Lean specialization retains only existence of one section and its linear preservation property. It exports neither a Jacobi identity nor a particular canonical form. These omissions weaken the output. In dimension two pulling back the nondegenerate form gives a nonzero alternating form, with no sign or scale choice needed.

I read the complete supplied --review print in formalization_Yangyang/.lake/logs/GE-X-symplecticReturn.review.log, with no elision or printer failure, and the candidate theorem and imported predicate. GrassmannianYangyang.externalSymplecticReturn has independent model and manifold universes, a finite-dimensional real inner product model of rank two by Fact, a smooth boundaryless manifold in that model, compact and Hausdorff. This is the closed surface case n = 1. Compactness allows a finite chart cover. The construction is local to the orbit's component and needs no orientation, genericity or prime period. The smooth metric and positive marked periodic trajectory are quantified inside the predicate. The preliminary injectivity radius normalization on p. 766 plays no role in this local construction.

The origin is fixed, δ at zero is the supplied period, and both maps are differentiable there. Continuity selects the hit near that period. The neighborhood equality only constrains the germs. The alternating form is preserved on all pairs by the actual derivative at zero. No nonlinear preservation is assumed, consistent with campaign/reviews/orchestrator-drafts-adoption.md lines 58–59 and 72–73. Contreras also mentions preservation on the section just before the jets paragraph. The first-return and iterate discussion in overleaf/sections/02-preliminaries.tex lines 299–305 and the variable-time argument in paper/sections/03-conjugate-points.tex lines 231–237 use additional geometry. The linear conclusion supports the determinant and reciprocal multiplier step of paper/sections/02-preliminaries.tex lines 155–157 after chart comparison.

From formalization_Yangyang I ran check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/orchestrator-drafts-adoption.md. Result: OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved.

Statement only. I reused the supplied mechanical print, did not rerun builds or linters, did not independently hash the online PDF, and give no proof or downstream acceptance verdict. The candidate body remains sorry.
