# GE-L3.1 acceptance review (support package)

- Reviewer: Dispatch ctx_86c0f29a278a, terminal structworker_cc8df511-bc69-4e62-94da-fb7e3f5193ab, Task task_e3483a61f642; agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance. I authored nothing in the support package.
- Date: 2026-12-14
- Candidate: c75c2e7e2f59b6514f357cd54f9e8d2d729901e4 (Lead 2: add GE-L3.1 scoped integration manifest (PASS)). Integration manifest PASS at 318d2dfbc7dc.
- Verdict: **GE-L3.1 PASS**, conditional on external stubs GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville and GE-X-morseIndex. This is not a complete or audited result.

## Hashes

From `campaign_ops.py receipt-hashes --commit c75c2e7e2f59b6514f357cd54f9e8d2d729901e4 ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-L3.1.md | e014661ec6a74ae3c3d7028f88fd0dad14f30f09b144c76fbad8cdd610841d20 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SupportInclusion.lean | b1fe6dbb2b8f35e0451a98d07e42c0faee1cb57027b2dcbdc1e5f26db3b834ec |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SupportInclusion.lean | ffa200db04a3c2eb217d308c1c7c0d6fb6894aa7d8410bc4ef2661640295e99c |
| campaign/reviews/lead2-l31-integration-v1.json | 7b968b7f7912076b0b0756e09d0f7e191e7b517def170946286cb423af7fb8b0 |
| paper/sections/03-conjugate-points.tex | 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8 |
| overleaf/sections/03-conjugate-points.tex | f75aef7e406b953aa35994dd6c8540cd3234420f5243d73cbcee7475eb7536db |

`git diff --quiet c75c2e7e2 --` on the node, frozen and provider files exits 0, so the working tree is identical to the candidate at those paths. Between the candidate and the working tree, the only Lean changes are to `ConjugateHit` (GE-S3-hit), which is not in GE-L3.1's import cone.

## Commands run

- `check_blueprint.py --root ../blueprint --lean GE-L3.1`, run from formalization_Yangyang on the main working tree (HEAD ed2a373f0): exit 0, output `OK   GE-L3.1: proved, conditional on external stub(s) GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete)`. Log: formalization_Yangyang/.lake/logs/l31-acceptance/lean.log. I first ran it from the repository root by mistake, which exited 1 because the module files were not found there. That was the wrong directory, not a finding.
- `check_blueprint.py --check-names ../campaign/reviews/lead2-l31-integration-v1.json ../blueprint/nodes/GE-L3.1.md`: exit 0, `OK check-names: 2 file(s), 18 distinct name(s), 18 found in sources, 0 by Lean probe, 0 unresolved`. Log: formalization_Yangyang/.lake/logs/l31-acceptance/names.log.

## Findings

1. **Statement fidelity: PASS.** Source paper/sections/03-conjugate-points.tex:8-12: "Let $g$ be a smooth metric on a closed connected surface and let $\mu\in\mathcal P_g$. Every direction whose complete geodesic has conjugate points belongs to $\supp\mu$." The Overleaf version (overleaf/sections/03-conjugate-points.tex:3-9) is the set inclusion. The frozen `GrassmannianYangyang.supportInclusion` takes a smooth `SmoothMetric B M` on a compact, T2, second-countable, connected smooth manifold modelled on a 2-dimensional real inner-product space. It does not require orientability, as the source allows. It also takes `μ ∈ admissible g` and concludes `{z | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))} ⊆ (μ : Measure S).support`. The complete geodesic is the base projection of the flow orbit over all of ℝ. `HasConjugatePoints` (GE-D1-jacobi) is a nonzero Jacobi field vanishing at two distinct real times. `support` is the closed measure support. `admissible` (GE-D1-admissible) means invariant, reversal-symmetric and with normalized area marginal, which is $\mathcal P_g$. The `Nonempty M` that `admissible` needs follows from `ConnectedSpace`. Both versions say the same thing. I agree with the earlier statement review (support-first-statement-v1).

2. **History: PASS.** The frozen statement entered at efb52328b with `by sorry`, and the freeze is af296dbe3 (2026-12-13 20:28). The expansion review was published at b7bca8ac9 (2026-12-14 04:33). The provider's first commit is 1c9253323 (2026-12-14 05:22), so the provider does not predate the freeze or the expansion. The only change to the frozen file afterwards, at 2f2dddbe1, adds `import GrassmannianYangyang.Provider.Paper.SupportInclusion` and replaces `by sorry` with `Provider.supportInclusion g μ h`. The statement text is unchanged byte for byte.

3. **Route against the source: PASS.** The Lean route follows the paper's proof (lines 14-66):
   - *Oriented case.* For a fixed orientation `o`, `GrassmannianYangyang.regular` (GE-S3-regular) gives an open set W containing the whole orbit, disjoint from the support, and an F satisfying `recOn F W`, which is the Abel/series representation that the paper calls "F smooth near every point of the orbit". `GrassmannianYangyang.positiveJacobi` (GE-S3-J) is applied with exactly that F, W, orbit inclusion and `recOn` witness. The `recOn` bodies in the two frozen statements are textually identical. It gives j = −Im(V F(φ_t z)), which is smooth with j ≥ 1/2 and j'' + (scal/2) j = 0. That is the paper's gap inequality (eq:gap) together with the Jacobi equation, since scalar curvature is 2K on surfaces. `GrassmannianYangyang.positiveJacobiSolutions` (GE-L2.4) needs `ContDiff ℝ 2 j`, `0 < j t` and `j'' = −(scal/2) j` along the same z. The provider gets these by `ContDiff.of_le`, by 0 < 1/2 ≤ j and by `linarith`. Its second conclusion contradicts `hz`. This is the paper's step "This contradicts eq:positive-jacobi", and each cited frozen input states exactly the case used.
   - *Nonorientable case.* `GrassmannianYangyang.liftSupport` (GE-S3-cover) takes `¬Orientable` and admissibility. It gives conjugacy transfer from p(w) to w and p(supp μ̂) ⊆ supp μ, the paper's "Conjugate points lift by local isometry and the image of the lifted support lies in supp μ". The first conjunct of `GrassmannianYangyang.orientationDoubleCover` (GE-L2.2) gives μ̂ admissible upstairs. The instances `Nonempty`/`ConnectedSpace` of the cover come from `GrassmannianEquidistribution.OrientationLift.twoSheeted` and `GrassmannianEquidistribution.OrientationLift.connected`, the canonical orientation from `GrassmannianEquidistribution.OrientationLift.canonical`, and surjectivity of the sphere projection from `GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted`. The oriented helper is stated for an arbitrary closed connected surface, so it applies upstairs without recursion, as the node's outline says.

4. **Conditional stubs: PASS.** The checker's list is GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville and GE-X-morseIndex. It equals the brief's list and the manifest's `conditional_on`. Each is a node with `external: true` and status statement-frozen, frozen as `by sorry`, with a passing statement review (literature-seven-statement-v2 for the three BLP stubs, GE-X-liouville-statement and GE-X-morseIndex-statement). GE-T2.8 is the paper's own Theorem 2.8, which is BLP Cor. 4.2 cited verbatim, so it is properly external. Its frozen Lean (`externalSingularSupport`) has the closed, invariant, conjugate-point-free singular support shape of the quotation. The frozen Lean of the two BLP mode stubs matches their node statements in outline. I did not re-derive their full faithfulness; I rely on their statement reviews (see "Not checked"). The checker reports no other `sorry`.

5. **API and clarity: PASS, with nits that do not block.**
   - (nit) The provider docstring on `exists_orientation_fin2` says "Step 2 helper", but the helper is used to choose the orientation in the orientable branch, which the node places at the end of Step 2. That is acceptable.
   - (nit) The frozen docstring "Support of an admissible probability." is terse. "Conjugate directions lie in the support of every admissible probability" would read better.
   - (nit) The node's "Registered scope of the proposed route" sentence lists reference-library externals, including a Szegő input that the actual route does not use. The real conditional list is the checker's five stubs, so this sentence is historical and not a correctness issue.

## Not checked

- I did not unfold the predicates `GrassmannianEquidistribution.External.Liouville` and `GrassmannianEquidistribution.External.MorseIndex`, and I did not re-review the source faithfulness of the five external stubs beyond the outline comparison above. I rely on their recorded statement reviews.
- I did not re-review the internal proofs of GE-S3-regular, GE-S3-J, GE-S3-cover, GE-L2.2 or GE-L2.4, which are accepted or audited inputs, or the reference-library `OrientationLift` lemmas beyond what the checker establishes.
- I ran no full build or axiom audit (`remote_verify.py`). The `--lean` run is the checker's own single-target Lean check.
