# Acceptance review: fourier / GE-D2-mode (v1)

- **Reviewer:** Dispatch `ctx_130eb58ebffe`, Task `task_e1e5c49616f6`, Orca session `40fc9600-619e-4155-8796-7cb1ecb48b39`; agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance. Assigning lead: Lead 7 (review Run `run:run_725f39f66e37`).
- **Independence:** I authored nothing in the fourier package and made no proof contribution.
- **Date:** 2026-12-14
- **Candidate:** `75901014fbf70b46bab01e53a59acfae0270fac8` on `formalize-thm11` (an ancestor of main HEAD `385382ec50fd`).
- **Verdict:** GE-D2-mode **PASS** (unconditional: the integration manifest has `conditional_on: {}`).

## Hashes

Computed by `campaign_ops.py receipt-hashes --commit 75901014fbf70b46bab01e53a59acfae0270fac8 ...`:

| sha256 | path |
| --- | --- |
| `5c3cb3ce63e71dbcfa4976cfa5b36660132193f8d636ad84624aac0076c602b2` | blueprint/nodes/GE-D2-mode.md |
| `b0f6b6290d485a97c4bcf1dba4fb85f156bcadb452173e4d227ad7dd5ce156c3` | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean |
| `e06252603136e112974f2bb97fee678e64b83d684190575788cc860bfd58fd57` | formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean |
| `1074920fd3bc94649d1bafa0ae6aa9d3e25ef987f927f6b9c0fc961945f3db39` | formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean |
| `ff24ed18da6c110576fb012f4793982b6f2374fdbfeed019da3867a300fc01f5` | formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean |
| `ba6e821637f6a216ed2e83445e9e6f9943ba39effbf50d30b402af2c07d700d6` | campaign/reviews/fourier-mode-integration.json |
| `b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376` | overleaf/sections/02-preliminaries.tex |
| `d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99` | paper/sections/02-preliminaries.tex |

The frozen module hash `b0f6b629…` is the one the statement review (`campaign/reviews/fourier-definitions-statement-v1.md`, line 13) bound at `0ebff977d3e2`, so the Lean that was reviewed is the Lean that was frozen and is now accepted.

## Mechanical state (reused, not repeated)

`campaign/reviews/fourier-mode-integration.json` (at commit `0d976915a097`) gives verdict PASS, the `lean` check gives `GE-D2-mode: proved`, and `conditional_on` is empty. I did not rerun `--lean` or any build.

## Source fidelity

Source read at the candidate: overleaf/sections/02-preliminaries.tex:141-158 and 242-243, and paper/sections/02-preliminaries.tex:89-104.

1. **Scalar distributions relative to Liouville probability** (overleaf 143-146: "We view measures as scalar distributions relative to $\LiouvilleProb{g}$"). Lean: `IsDistribution o u` asks for additivity and ℂ-homogeneity on `SmoothTest` functions, plus sequential continuity along `TestNull` sequences. Those sequences are smooth, converge uniformly to 0, and have every chart derivative converging uniformly to 0 on compact subsets of `AngularFrame` charts. On the Fréchet space C∞(S_gM), sequential continuity is the same as continuity, so this matches the node's convention ("continuous complex-linear functional on smooth complex tests with the C∞ topology"). `liouville g` is a `ProbabilityMeasure (UnitSphere g)` (Frozen/Geometry/Liouville.lean), so it is the Liouville probability. **Match.**

2. **Modes and the smooth projection** (overleaf 148-152: $\Omega_k=\ker(V-ik)$, $u_k=a_k e^{ik\theta}$, $a_k=\int u e^{-ik\theta}\,d\theta/2\pi$). Lean: `dualMode o k f z = ∫ θ, AddCircle.fourier k θ * f (turn o θ z) ∂haar`, with period 2π and the probability Haar measure. Here `AddCircle.fourier k θ = e^{ikθ}`, and `turn o θ` agrees with `rotate o θ` (`turn_coe`), which is the positive rotation `cos t • v + sin t • J v` for the orientation's quarter turn J. The frozen smooth projection is `dualMode o (-k)`, which is $(2\pi)^{-1}\int_0^{2\pi} f(R_\theta z)e^{-ik\theta}\,d\theta$, as the node states. I checked the mode property myself. `dualMode_turn` gives `dualMode o (-k) f (turn s z) = e^{iks} · dualMode o (-k) f z`, so the projection lies in $\ker(V-ik)$. In a local frame where $z=(y,\theta_0)$ it equals $a_k(y)e^{ik\theta_0}$, which is the source formula. **Match.**

3. **Distribution modes and duality** (overleaf 155-156: "for the bilinear pairing with smooth tests, the projection onto positive modes is dual to the projection onto negative modes"). Lean: the second component is `fun k f ↦ u (dualMode o k f)`, that is ⟨u_k, φ⟩ = ⟨u, φ_{−k}⟩, because φ_{−k} = `dualMode o (-(-k)) φ` = `dualMode o k φ`. I checked consistency for smooth u acting by ∫uφ dm_g. Substitute z ↦ R_{−θ}z (m_g is rotation-invariant), then θ ↦ −θ. The result is ⟨u, φ_{−k}⟩ = ∫ (smooth projection of u at k)·φ dm_g. So the distribution mode extends the smooth mode, and on tests k goes to −k, as the node says. **Match.**

4. **Singular support** (overleaf 242-243: "the complement of the largest open set on which u is smooth"). Lean: `singularSupport o (liouville g) u` is the set of points z with no open U ∋ z and no F, smooth at every point of U, such that u f = ∫ F f dm_g for every test with `tsupport f ⊆ U`. The union of such open sets is the largest open set where u is smooth, and its complement is the Lean set. Using the probability measure rather than the raw Liouville measure changes F only by a constant, so the set is the same. **Match.**

5. **Measures act by φ ↦ ∫φ dν** (node statement, last sentence). This is a convention, not a component of `verticalModes`. The library provides it as `pairing` in Functional.lean, with `pairing_distribution` and `pairing_real`. It is consistent with item 1 and is not part of the frozen body. **Match (as convention).**

6. **paper/sections/02-preliminaries.tex:89-104.** This passage restates $\Omega_k$, $\eta_\pm$ and eq:fourier, and the BLP regularity statement. The $\eta_\pm$ identities of eq:fourier are not part of this definition node; they belong to downstream nodes such as GE-S2-Fourier. Nothing in GE-D2-mode conflicts with it.

The node's sign conventions are consistent with the Lean: the dual test uses e^{+ikθ}, and the node says to use the negative Fourier phase.

## Definition body and consumer-uses

The body is a 4-tuple `(IsDistribution o u, k ↦ u ∘ dualMode o k, k ↦ dualMode o (-k), singularSupport o (liouville g) u)`. The `RiemannianBundle` instance comes from `g.toRiemannianMetric`, as for the geometry inputs. The `consumer-uses` block exercises all four projections, and the integration manifest reports that it elaborates downstream. The docstring correctly says that "the two projections use opposite test characters for the bilinear pairing". The tuple packaging is unusual but transparent, and each component is a named library definition that consumers can reach directly.

## Reuse and freeze immutability

- Frozen module history at the candidate: one commit, `09a8148d1` (2026-12-13 19:14, "Prepare fourier statement candidates for review"). That is before the statement review (`90349940b`, 19:46) and the freeze (`5cd0d268a`, 19:49). It has not changed since, and the working tree at main HEAD has no diff on it.
- Library definitions: the three Fourier definition files were last changed in `7f9e95840` (2026-12-13 12:18). `git diff --stat 836d63c 75901014f` over `Paper/Definitions/` is empty, so the bytes are exactly those cited at `836d63c` (an ancestor) in the Lean correspondence section. These files predate the freeze by design: the node declares "Definition available in the existing library". They are reused definitions, not a proof or provider written ahead of a frozen statement. A definition node with a direct body has no provider, so the "provider predates freeze" failure condition does not apply.
- Node file after freeze: `git diff 5cd0d268a 75901014f` touches only `status: statement-frozen → formalized` and adds `layer: paper`. The statement, conventions and Lean target are unchanged since review. (The main working tree also shows `status: accepted`, an uncommitted coordinator edit. It is outside my scope, and I reviewed the committed candidate blob.)

## Findings

- **F1 (non-blocking, evidence tooling).** `check_blueprint.py --root blueprint --check-names campaign/reviews/fourier-mode-integration.json campaign/reviews/fourier-definitions-statement-v1.md` printed `OK` for the manifest (0 names) and `FAIL` for the statement review: 14 of 15 names unresolved. The tool also printed "NOTE no build output, so the Lean probe does not import: GrassmannianYangyang.Frozen.Paper.VerticalModes, …", so the failures come from a probe that had no build output, not from missing declarations. I confirmed by `git grep` at the candidate that the GE-D2-mode names the review cites are defined: `verticalModes`, `singularSupport`, `RepresentsOn`, `dualMode_turn`, `turn_coe` and `fourier_radians` (Analysis/Fourier/Angular/Moments.lean); `AddCircle.haarAddCircle` and `MeasurableSpace` are Mathlib. I did not check the GE-D2-wave names, which are out of scope. A coordinator with built oleans should rerun check-names to close this mechanically.
- **F2 (non-blocking, API note).** The Lean type `D = (S → ℂ) → ℂ` is defined on all functions, so Lean equality of two such values is stronger than the source's equality "tested on all smooth tests". Mode identities should therefore be stated test-wise, as `HasMode`/`IsSzego` already are. Consumers should not rely on equality of the mode functionals on non-smooth inputs.
- **F3 (non-blocking, observation).** "Modes satisfy Vu_k = ik u_k" is not a theorem in this node. For the smooth projection it follows from `dualMode_turn`; for distribution modes it follows test-wise from the definition and `dualMode_turn`, since V acts by negative transpose. Consumers that need it in Lean will have to prove it, which is acceptable for a definition node.

None of these affects the verdict.

## Not checked

- I did not rerun the build, axioms or `--lean` (I reused the integration manifest).
- I did not check the downstream consumers' own statements, only that the four projections serve them.
- I did not re-check the BLP citation content.
- I did not check the correctness of the geometry inputs, which are audited separately. In particular, I did not independently check that `quarterTurn o` is the positive rotation for the orientation; I relied on GE-D1-angle.
- I did not cover the names from GE-D2-wave in the statement review.
