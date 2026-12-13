# Statement review: GE-S2-frame v1 (GrassmannianYangyang.orientedFrameBrackets)

- Reviewer: ctx_d29a13c8a1ef (Dispatch); Task task_66a73c6ffd7b; agent claude / claude-opus-5-5 / effort medium; role reviewer, scope statement. Terminal env handle: structworker_3d300da9-1db5-4a4b-a245-b59b921ca21b (not a `term_` id, so the Dispatch id is used as identity).
- Independence: authored nothing in the jacobi package; no proof contribution.
- Assigning lead Run run:run_ddd112c20fc9 (lead Task task_4932eea95e05, Dispatch ctx_ecf3b2e00f26).
- Reviewed commit: 1cc9fe37b2307ec56156172403bba89330704e66 (formalize-thm11). Working-tree node file unmodified vs the commit.
- Verdict: **GE-S2-frame: PASS**

## Hashes

Pasted from `campaign_ops.py receipt-hashes --commit 1cc9fe37b2307ec56156172403bba89330704e66 ...`:

```
sha256 403be8a5e20cf9465c12a2a78b1fc158061c65ef63a8e3c42198b9a97e7d3fb0  blueprint/nodes/GE-S2-frame.md
sha256 34dd014eb9a858f8e7288668ebf8cfb72672d5701605c9f5840334357a0ce4f4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 c836bcc13f8f5a36557506cd04dcba37b42b37418537d0f2708faa4767ea397c  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularFrame.lean
sha256 e4157b738e60d0462dc63f055dea470051f6015823deb60ab9fb7c3de9005793  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/ChartFields.lean
sha256 74bab792dba0dc2f31ff223204c63ee54434e10771b3fd0c6340910ce51739c6  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularChart.lean
sha256 34bdfd397ee31ebccf55e5ff26cd1d048c5fc59dfddd9ff4f944f28b5349c6d9  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Intrinsic.lean
```

Logs (shasum -a 256, untracked build artefacts):
- `formalization_Yangyang/.lake/logs/jacobi/frame-review-candidate.log` 88f8a34631f420e7f20b49bb2f3b3f868999bbad73d391ba4dd89b3004fcdbac
- `formalization_Yangyang/.lake/logs/jacobi/frame-review-explicit-ctx_d29a13c8a1ef.log` c522c968c578866b0660cfdc6c56229feafaa854025d08c68c7df50ccef3ffc4 (my targeted `pp.explicit` statement print, `pp.proofs false`; exit 0)

## Checker

Executed from `formalization_Yangyang/`: `check_blueprint.py --root ../blueprint --no-build --review GE-S2-frame`, exit 0; output byte-identical (`diff`) to the supplied `.lake/logs/jacobi/frame-review-candidate.log`; header `[statement checked]`, no `⋯`, no fallback marker. The typed print omits instance arguments, so I added a targeted `#check @GrassmannianYangyang.orientedFrameBrackets` with `pp.explicit true`, `pp.proofs false` (only Prop/proof arguments elided as `⋯`). All 29 `Bundle.RiemannianBundle.mk` occurrences (the instance used by `UnitTangent`, `AngularFrame`, `AngularFrame.source/chart/X/H` and `gaussianCurvature`) end in `ContMDiffRiemannianMetric.toRiemannianMetric … g`, i.e. the metric is the given `g` everywhere. The `IsContMDiffRiemannianBundle` argument is a Prop instance (elided proof), so it cannot change meaning. `UnitSphere g` unfolds to `SmoothMetric.Sphere g`; membership `z ∈ c.source` typechecks without coercion, so it is the same unit tangent bundle.

## Source

overleaf/sections/02-preliminaries.tex:112-118: "On an oriented surface let $V=\partial_\theta$ generate positive rotation in the fibers, where $\theta$ is the angle in a local oriented orthonormal frame. As in \cite[(2.1)]{BLP}, put $H=[V,X]$. The frame $X,H,V$ satisfies [X,H]=(K_g\circ\pi)V,\qquad [H,V]=X."
paper/sections/02-preliminaries.tex:74-77: "With $H=[V,X]$, the fields $X,H,V$ form a frame and $[X,H]=K_g V$, $[H,V]=X$ \cite[Section~2.1]{BLP}."

## Finding-by-finding comparison

1. **Global frame ↔ universal angular cover plus overlap compatibility.** Conjunct 1: every `z : UnitSphere g` lies in `c.source` of some `c : AngularFrame o ∞`. Conjunct 3: for any two angular frames and any `w` in the transition source, `fderiv transition w` carries `c.X`, `c.H`, `V` to `d.X`, `d.H`, `V` at `transition w`. Together with the per-chart frame property this says the local representatives glue to three global fields which form a frame at every point: the source's "global frame". The charts are genuine (`AngularChart.chart`: `toFun z = read z = (chartAt center z.proj, polarAngle s z.proj δ z.snd)`, source `c.source`, target `c.target e`), i.e. the standard (base chart, fiber angle) coordinates. Since the charts are not linked to a separately given manifold structure on `UnitSphere g`, the smooth structure is the one this atlas induces; if a transition were not differentiable, `fderiv = 0` would force `d.X = 0`, contradicting linear independence, so no vacuous escape. Acceptable.
2. **Data carry no identities.** `AngularFrame` fields: center, open `U` inside the base chart, `s : Fin 2 → Π x, T_xM`, `IsLocalFrameOn … order s U`, orthonormal on U, `riemannianVolumeForm o x (s ·) = 1` on U, and `δ : ℝ`. No flow, bracket or curvature field. Confirmed.
3. **Positive angular coordinate; V = ∂θ.** `direction s x θ = cos θ • s 0 x + sin θ • s 1 x`, `polarAngle = δ + arctan(⟨normal δ, v⟩/⟨direction δ, v⟩)` on the half circle `⟨direction δ, v⟩ > 0`, and `pos` makes `s 1 = quarterTurn o (s 0)` (`normal_eq_quarterTurn`), so θ increases in the positive sense of `o`. With `e = refl (B × ℝ)`, `V = fun _ ↦ (0,1)` is ∂θ; conjunct 3 checks it is chart-invariant. Matches "V=∂θ generates positive rotation".
4. **X is the actual frozen geodesic generator.** `HasDerivAt (fun t ↦ c.chart e (geodesicFlow g t z)) (X w) 0`, with `geodesicFlow` the accepted GE-D1-flow (`g.flow`). This pins `c.X e` at every point of the open `c.target e` (each target point is the chart image of a source point, `read_decode`), so the brackets below, which depend on germs on the target, concern the true generator. The library definition of `X` does not matter.
5. **H = [V,X].** `lieBracket ℝ V X w = H w`. Mathlib: `lieBracket 𝕜 V W x = fderiv W x (V x) − fderiv V x (W x)`, the coordinate form of `[V,W]f = V(Wf) − W(Vf)`, the node's convention. Holds at every chart point, so H is the source's H.
6. **[X,H] = (K_g∘π)V.** `lieBracket ℝ X H w = gaussianCurvature 𝓘(ℝ,B) z.val.proj • V w`: curvature at the footpoint π(z) of the same `z` with `w = chart z`. `gaussianCurvature = scalarCurvature(Levi-Civita of g)/2`, the node's "Gaussian curvature equal to half scalar curvature" (= sectional curvature in dim 2, `sectionalCurvature_eq_gaussian`). Matches.
7. **[H,V] = X.** `lieBracket ℝ H V w = X w`. Matches. Sanity check: X = horizontal lift of (cos θ, sin θ), ∂θX = H, ∂θH = −X gives [H,V] = −∂θH = X, consistent with BLP (2.1).
8. **Linear independence and spanning.** `LinearIndependent ℝ ![X w, H w, V w]` and `span {X w, H w, V w} = ⊤` in `B × ℝ` (dimension 3). Both stated, so they are a basis of each tangent space.
9. **Hypotheses.** `Fact (finrank ℝ B = 2)`, smooth (`∞`) manifold, compact, T2, `g : SmoothMetric` (accepted GE-D1-metric), every orientation `o`. The source assumes closed, connected and oriented. Connectedness is omitted, which only weakens the hypotheses of a local identity; the conclusion is not stronger than the source. Quantifying over all orientations is right because H and V depend on `o`.
10. **Statement inputs.** GE-D1-flow, GE-D1-metric and GE-D1-sphere are used through `geodesicFlow`, `SmoothMetric` and `UnitSphere`, all accepted (checker line).

## Not checked

- No proof verdict. I did not check that the library `X`/`H` definitions satisfy these identities; the statement pins them anyway.
- I did not open BLP itself. The comparison is against the paper's text and the node; the bracket conventions were checked by the computation in item 7.
- The node's "Lean correspondence" section cites library lemmas at `836d63c`; I did not review it (proof stage).
- No `--check-names` run: this report cites no report or packet.
