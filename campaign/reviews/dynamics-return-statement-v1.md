# Statement review: dynamics-return-statement-v1 (GE-D2-return)

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage statement. Dispatch ctx_31816740a1f6, Task task_c9539cf63096, Orca session 6770f782-3a0c-47e0-9062-610d7222f9f1 (terminal handle variable read as `structworker_074a9d44-d64a-42ca-994a-db9d2495f5ef`). I authored nothing in the dynamics package.
- Assigning lead Run: run_8534826cb7b3. Provenance: lead dynamics source Task task_a6897fe1dc43 / Dispatch ctx_dad8d2deef0d (paper Run run_cef001381d97).
- Reviewed candidate commit: 18ac385fed2b014f24dda1f508dfbdf21c16e30f. Main HEAD at review time 29750bc31e4c; `git diff --quiet 18ac385f HEAD` over the target files, `formalization/GrassmannianEquidistribution` and the node file reported no change.
- Candidate blob hashes (computed with `git show <commit>:<path> | sha256sum`, matching the Task):
  - a6cb78c67d04633f47c106e590a2db4f9d8f4ce4673d86ed8bc60b507191d4c6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HasMultiplier.lean
  - 5e3ca7ad5779d577b846820dde1f56ef0bc28071a6ba42d663b444be92d3e945  blueprint/nodes/GE-D2-return.md
- Source working-tree hashes (sha256sum): overleaf/sections/02-preliminaries.tex b211f56488fa9d6d…, paper/sections/02-preliminaries.tex d77e9a84b028787e…
- Not frozen yet (no fingerprint recorded), so no fingerprint line applies.

## Verdict

GE-D2-return: **PASS** (statement scope). There are two advisory findings for consumers (A1, A2). Neither is a defect in the definition.

## Elaborated statement

The print in `formalization_Yangyang/.lake/logs/GE-D2-return.review.log` (from the lead's `check_blueprint.py --review GE-D2-return`, exit 0) is complete: there is no `⋯` and no fallback marker. Type:
`{B} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] {M} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ⊤ M] [CompactSpace M] [T2Space M] (g : GrassmannianYangyang.SmoothMetric B M) → GrassmannianYangyang.UnitSphere g → ℝ → ℂ → Prop`.
Body: `GrassmannianEquidistribution.SmoothMetric.HasMultiplier g p T z`. I reused this validated print and did not rerun the checker.

Unfolded through the library at the candidate commit:
- `HasMultiplier p T z := ∃ e : FlowCoordinates g.flow p (ℝ×ℝ), g.ReturnChart T e ∧ Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z` (Multipliers.lean).
- `ReturnChart T e := e.Regular 𝓘.tangent (↑·) ∧ DifferentiableAt ℝ (e.poincare T) 0`.
- `Planar.Multiplier A z := End.HasEigenvalue (A.baseChange ℂ) z`, an eigenvalue of the complexification.
- `FlowCoordinates φ p B` is an open partial homeomorphism `N → ℝ × B` with `p` in its source, centre `p ↦ 0`, and the flow-box identity `invFun (t,y) = φ t (invFun (0,y))` near 0.
- `poincare T y := project (φ T (slice y))` and `returnTime T y := T − clock (φ T (slice y))`.
- `Regular`: `j ∘ slice` is differentiable at 0 into TM, and near p `project = F ∘ j` for some `F` differentiable at `j p`.
- `GrassmannianYangyang.UnitSphere g = g.Sphere` and `geodesicFlow g = g.flow` are transparent abbrevs (accepted inputs GE-D1-sphere and GE-D1-flow).

## Finding-by-finding comparison

Source (overleaf/sections/02-preliminaries.tex:299-305, quoted from the file): "The first return germ $\Phi$ on a disk transverse to a prime orbit preserves the area form … The multipliers of the $q$th iterate are the eigenvalues of $D\Phi^q$ at the fixed point. A return is nondegenerate if neither multiplier is $1$, hyperbolic if both lie off the unit circle, and elliptic if they are nonreal and lie on it. In the elliptic case irrationality means that neither multiplier is a root of unity."
paper/sections/02-preliminaries.tex:151-159 uses these notions (Contreras G₀, "multipliers are simple for every iterate", "multipliers are reciprocal", "a root of unity would give a repeated eigenvalue 1 for some power"). It does not define them again.

1. **Return germ, "hit near T".** In the node, (P,τ) satisfies P(0)=0, τ(0)=T and e(P(u)) = φ_{τ(u)}(e(u)). In Lean, `poincare T` flows for exactly time T and then projects along the flow box. By `flow_slice`, slice(poincare T u) = φ_{returnTime T u}(slice u), where returnTime = T − clock and clock ≈ 0. So this is the hit near T, and τ(0)=T and P(0)=0 hold when φ_T p = p (`poincare_zero` and `returnTime_zero`). Only the germ at 0 enters, through `fderiv … 0`. **Match.**
2. **Multiplier, "eigenvalue of the complexification of DP(0) in some such chart with differentiable return".** The definition is literally ∃ a regular chart with `DifferentiableAt (poincare T) 0`, plus `HasEigenvalue (baseChange ℂ)`. **Match.** The definition is chart-independent for an actual period: `hasMultiplier_iff (ht : g.flow T p = p) (hd : ReturnChart T d)` reduces it to any fixed regular chart by conjugacy (`transition_equiv` and `deriv_commutes`). This agrees with the node's Proof outline and with the source's tacit use of "the" multipliers.
3. **Regular disk.** The node asks for rank two, with tangent plus X spanning T_z S_gM. Lean's `Regular` asks for differentiability of the slice at 0 and a differentiable left-inverse-type projection near p. Since `project ∘ slice = id` near 0 and `project` is constant along short orbit arcs (`project_orbit`), D(slice)(0) is injective and its image meets ℝX only in 0. In dimension 3 this is the spanning condition. Lean's condition is a pointwise-differentiable variant: smooth disks are a sub-class, and the multiplier set is the same by item 2. **Acceptable and faithful.**
4. **Nondegenerate**, `¬ HasMultiplier p T 1`, against the source's "neither multiplier is 1". **Match.**
5. **Hyperbolic**, `∀ z, HasMultiplier p T z → ‖z‖ ≠ 1`, against "both lie off the unit circle". **Match.**
6. **Irrationally elliptic**, `∀ z, HasMultiplier → z.im ≠ 0 ∧ ‖z‖ = 1 ∧ ∀ n>0, z^n ≠ 1`, against the source's "nonreal and on the unit circle, neither multiplier a root of unity" and the node's "λⁿ=1 excluded for every n≥1". Given one ReturnChart, the 2×2 real matrix has a complex eigenvalue (`Planar.exists_multiplier`). If every eigenvalue is nonreal, they form a conjugate pair, so the two nonreal unit multipliers the node asks for are present. **Match.**
7. **SaddleReturn** (Saddle.lean) is not in the quoted source lines. It is a re-exported companion: ∃ a regular chart in which D(poincare T)(0) = diag(a,b) with 0<|a|<1<|b|. Differentiability is forced: a non-differentiable map has fderiv 0, which contradicts |a|>0. For an actual period, hasMultiplier_iff identifies the multipliers as {a,b}, so SaddleReturn implies HyperbolicReturn with real multipliers. This is consistent with the hyperbolic notion of the source. **No issue.**
8. **Iterates and prime orbits.** The source defines multipliers of the qth iterate via DΦ^q of the prime return. Lean uses the specified time T = qT₀ directly. The node's Conventions record that the germ at nT₀ is the iterate of the first return. That is true for these flow-box germs, because project is locally flow-invariant. It is a consumer lemma, not part of this definition. **Consistent.**
9. **(a) API shape.** HasMultiplier.lean contains exactly one declaration, a transparent `abbrev`. It `public import`s Multipliers.lean, so `ReturnChart`, `NondegenerateReturn`, `HyperbolicReturn`, `IrrationalElliptic`, `SaddleReturn` (through Multipliers → Saddle) and `hasMultiplier_iff` resolve by dot notation on `g : GrassmannianYangyang.SmoothMetric B M`. The consumer-uses block elaborates, and the `Iff.rfl` examples show that the companions are definitionally stated in terms of `GrassmannianYangyang.HasMultiplier`. **Sensible.**

## Advisory findings (consumers; not a FAIL)

- **A1 (b): universal companions are vacuous without a ReturnChart.** `HyperbolicReturn`, `IrrationalElliptic` and `NondegenerateReturn` hold trivially when no `FlowCoordinates g.flow p (ℝ×ℝ)` exists. B is an arbitrary finite-dimensional space. When dim M ≠ 2, S_gM has dimension 2n−1 ≠ 3, so invariance of domain rules out such a chart, and all three predicates are true. This is my reasoning, not Lean-checked. For closed surfaces (the paper's setting, node Conventions) a regular chart with differentiable return exists by the flow-box theorem. I did not check here whether External.SymplecticReturn (GE-X-symplecticReturn) supplies it as the Task states. With such a chart the predicates are non-vacuous, because `exists_multiplier` gives a multiplier. Consumers that conclude "hyperbolic or irrationally elliptic" must therefore carry a dimension-two hypothesis or an explicit ReturnChart. Otherwise a statement such as GE-D2-KS would be trivially satisfiable in the wrong dimension. Reviewers of those consumers should check this.
- **A2: off-period junk.** The predicate takes (p,T), not a `MarkedOrbit`. When φ_T p ≠ p, `poincare T` reads the chart outside its source and the "multipliers" are junk, and `hasMultiplier_iff` needs `ht`. The node's Statement quantifies over marked orbits, and the consumer block instantiates with `γ.point γ.period` and `γ.apply_period`. Consumers must keep passing a genuine period (T>0 comes from MarkedOrbit). This is a standard junk-value convention, so I record it as advisory only.

## What I did not check

- I did not rerun `lake build`, quality_report or `check_blueprint.py --review`. I relied on the lead's receipts and the existing review log, and confirmed that the log's print is complete.
- No proof verdict. I did not check whether `hasMultiplier_iff` and the transition lemmas are sorry-free or what their axioms are.
- I did not check that a ReturnChart exists in dimension two, or that GE-X-symplecticReturn provides one.
- I did not compare against Contreras directly. No external target was reviewed.
- No cited report or packet names were quoted, so `--check-names` did not apply.
