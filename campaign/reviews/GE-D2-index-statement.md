# GE-D2-index statement review (interface version 1)

- Reviewer: Dispatch `ctx_44b5648dadaf`, Task `task_9a53f720df23`, Orca session `a893c6f3-efb2-4d24-b373-da448ce0b4e9`; agent claude / model claude-opus-5-5 / effort medium; role reviewer, stage statement. I authored nothing in the jacobi package.
- Assigning lead: run:run_ddd112c20fc9 (lead Task task_4932eea95e05, Dispatch ctx_ecf3b2e00f26).
- Date: 2026-12-13. Scope: statement only; no proof verdict.
- Verdict: **GE-D2-index: PASS**

## Reviewed bytes

Candidate commit 2a34d364b2a3c30c351644eb0758d54f5d1347ac. Both files in the working tree match the candidate (`git diff --quiet 2a34d364b` gave no output).

```
commit 2a34d364b2a3c30c351644eb0758d54f5d1347ac
sha256 80d33f44c58d1ad0cd2c47d632c594b3ef3e98cd85038b1fae3b89dc90fed3fc  blueprint/nodes/GE-D2-index.md
sha256 e958827241f46d29f52d57dc2d69978ffe319b65713c201cfb77413a9c1f2ac5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
(computed by: campaign_ops.py receipt-hashes --commit 2a34d364b2a3c30c351644eb0758d54f5d1347ac blueprint/nodes/GE-D2-index.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex)
```

## Mechanical receipts I ran myself

- In `formalization_Yangyang`: `check_blueprint.py --root ../blueprint --no-build --review GE-D2-index` exited 0. Its print is the same as `.lake/logs/jacobi/normal-index-review-candidate.log`; the only difference is the temporary consumer-uses directory name. The print has zero `⋯` and no printer fallback. It reports that 1 consumer-use block elaborates downstream.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-D2-index.md` printed `OK check-names: 1 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.
- I did not build anything. I relied on the lead's report and the checker for the single-file compile and the quality checks.

## Elaborated statement (from the typed print)

`normalIndex : {B} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] {M} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ⊤ M] [CompactSpace M] [T2Space M] (g : SmoothMetric B M) → UnitSphere g → (ℝ → ℝ) → ℝ`

Body: `∫ t : ℝ, (deriv b t)^2 − (g.scalarCurvature (baseProjection g ((geodesicFlow g).toFun t z)) / (2:ℝ)) * (b t)^2`. Here `scalarCurvature` is `Bundle.ContMDiffRiemannianMetric.scalarCurvature`.

## Finding-by-finding comparison

1. **Full-line real index formula.** The source is overleaf 02-preliminaries.tex:82 (eq:index): `I_γ(b,b)=∫_ℝ((b')²−K_g(γ(t))b²)dt, b∈C_c^∞(ℝ)`. The paper copy (paper/…:45) is the same, with `γ_z(t)=π(φ_t^g z)`. The Lean integral runs over all of ℝ with Lebesgue measure. Nothing is divided by a period and nothing is restricted to a segment. The curve is `t ↦ baseProjection g (φ_t z)`, which is `γ_z` (GE-D1-flow and GE-D1-base, both accepted). The test is a real function `ℝ → ℝ`, and the integrand is `(b')² − K·b²` with the correct sign. **Agrees.**
2. **Junk values.** `deriv b` is 0 where `b` is not differentiable, but every negative test is required to be `ContDiff ℝ ∞`, so this never comes up. The Bochner integral would be 0 for a non-integrable integrand. For a smooth `b` with compact support, though, the integrand is continuous: TauCeti's `contMDiff_scalarCurvature`/continuity of the scalar curvature (Scalar/Basic.lean:309-316), continuity of the projection, and the continuity built into `Flow`. It also has compact support, so the integral really is the source integral. Proving this is a proof obligation for consumers. It does not affect the statement. **No issue.**
3. **Half scalar curvature on a surface, and its sign.** TauCeti at c7c4564a2d2b (the pinned rev in lake-manifest) uses `R(X,Y)σ = ∇_X∇_Yσ − ∇_Y∇_Xσ − ∇_{[X,Y]}σ` (Curvature/Basic.lean:88-97), `Ric(u,v)=tr(w ↦ R(w,u)v)` (Ricci.lean:77-82), and scalar curvature = metric trace of Ricci. Its constant-curvature lemma (Scalar/Basic.lean:212-222) gives `scal = n(n−1)κ` for `R(w,u)v = κ(⟨u,v⟩w − ⟨w,v⟩u)`, so the round sphere is positive. In dimension 2, `scal/2 = K`. The predecessor library proves this for the sectional curvature `⟨R(u,v)v,u⟩/Gram` (`Surface.sectionalCurvature_eq_gaussian`, Surface/Intrinsic.lean:62-75, where `gaussianCurvature := scalarCurvature/2`). So `scal/2` is the Gaussian curvature `K_g` of the Jacobi equation `j''+K_g j=0`, with the correct sign. **Agrees.**
4. **Smooth compact existential test convention.** The node defines "negative variation" as ∃ b ∈ C_c^∞(ℝ) with I<0, and the source says "A compactly supported index variation b is negative if I_γ(b,b)<0". The consumer-use block spells it `∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0`. Under `open scoped ContDiff`, `∞` is `(⊤ : ℕ∞)`, i.e. C^∞ smoothness, not analyticity. This is exactly C_c^∞(ℝ;ℝ). It is the same as the predecessor's `negativeIndex` (formalization/…/Index.lean:33). **Agrees.**
5. **Parallel normal, non-descending normal.** The normal frame does not appear in the formula: the diagonal scalar index in a parallel unit normal frame is exactly the expression above. Because the definition takes the full line, it does not depend on whether the normal descends to a closed orbit. That matches the source ("even along a one-sided closed geodesic"). **Agrees.**
6. **Consumer-use shapes.** I checked these only as statements: whether they mean what they should, not whether they are true. The flow-translation example `normalIndex g (φ_t z) (b(·+t)) = normalIndex g z b` holds by the group law and a change of variables, so the time convention is consistent. The Wronskian/Picone shape and the identification-persistence implication are typed `Prop`s, as consumers need. **No issue.**

## Non-blocking observations (no change required for PASS)

- O1. **Dimension.** `normalIndex` does not require `finrank ℝ B = 2`, unlike, for example, `angularLaw`, which takes `[Fact (finrank ℝ B = 2)]`. The value `scal/2` equals the Gaussian curvature of the normal Jacobi equation only on surfaces. The node's Conventions limit surface statements to dimension 2, and the paper works only with surfaces. So this extra generality is harmless as long as consumers carry the dimension hypothesis. Consumers should not read the definition as a general n-dimensional normal index.
- O2. **No frozen negativity predicate.** The node's second sentence ("a negative variation means ∃ b …") has no frozen Lean predicate of its own. Consumers write it out inline, as the consumer-use block does. I found no other current Lean use of `normalIndex` in `formalization_Yangyang` or the blueprint nodes besides the predecessor imports cited in GE-S2-persist and GE-L2.3. A shared `negativeIndex` abbreviation would keep the C_c^∞ test class from drifting across the 21 consumers. That is a design suggestion and does not affect this statement.

## Not checked

- I did not compile or rebuild anything. The single-file compile, the quality checks and the consumer-uses elaboration rest on the checker run above and on the lead's log.
- The accepted inputs GE-D1-flow, GE-D1-base, GE-D1-metric and GE-D1-sphere were not reviewed again; they passed their own gates.
- I did not trace TauCeti's `sectionalCurvature`/`hasSectionalCurvatureAt_scalarCurvature_div_two` proofs. I checked their definitions and statements only.
- No proof review: the node is a definition.
