# angular acceptance review v1

## Reviewer and assignment

- Reviewer session: `structworker_e3d22c78-5db8-43f8-8e5e-28017939ba03` (Orca session `a114a303-e617-4d45-99c7-d7b724bc5fcf`), Dispatch `ctx_7328e0897388`, Task `task_27ca3c8cc0a0`.
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the angular package and supplied no proof contribution.
- Date: 2026-12-13.
- Scope: acceptance of the 7 nodes GE-S4-sine, GE-S4-bigon, GE-S4-jac, GE-S4-fatou, GE-S4-frame, GE-S4-diff and GE-S4-max. All 7 have `conditional_on = {}`, so the verdicts here are unconditional.

## Reviewed commit and hashes

- Candidate commit: `bd806c24c42beac983109c9e09ffa7d53bd875d2`. It only adds `campaign/reviews/angular-integration-batch1.json`.
- Manifest generated at: `85b767abf6efa6b780a5066e2ecaed481c347e7b`.
- I ran `git diff --stat 85b767abf6ef… bd806c24c42b…`. It touches only `blueprint/nodes/GE-L4.2.md`, `blueprint/nodes/GE-S5-moments.md` and the manifest. All 7 node files and all 15 package Lean modules are therefore byte-identical between the two commits. `git status` shows no working-tree changes to them either.

The table below was computed by `campaign_ops.py receipt-hashes --commit bd806c24c42beac983109c9e09ffa7d53bd875d2 …`.

| File | sha256 |
| --- | --- |
| campaign/reviews/angular-integration-batch1.json | f25c50280e48915a762e18369cab473b8101abb05aecc9e62d4786e3d52af8ca |
| paper/sections/04-currents.tex | d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8 |
| blueprint/nodes/GE-S4-sine.md | 59053356cf482544dba24602b524fce0b354263cab6825b2e52e098de92dcd7a |
| blueprint/nodes/GE-S4-bigon.md | 02df87e17bb6f9ee7ab5c59355522082ab8082cd2aab9c820128b5e1a4b96d8e |
| blueprint/nodes/GE-S4-jac.md | a5d5c97ec25b459cee4bf4719cb7606e11901f07f3b60d67903fc6692c5efb41 |
| blueprint/nodes/GE-S4-fatou.md | 070949366f1c5f82c0d0b5b2dc5f3310fc8ee229f5c292b1a0cd773999fde732 |
| blueprint/nodes/GE-S4-frame.md | c30266b97e5ea48552c25a1e67521383d9d937fc0a7a872c2ae0fd931a6f8c1e |
| blueprint/nodes/GE-S4-diff.md | e9a681e4dd225473f3db9e835b234b2820fd6bd2b4cc3ddece0b9239f3ae3b01 |
| blueprint/nodes/GE-S4-max.md | b5c1d2161d57a0aee79e9d995d0bc6ae3086dd3e9acd03dce8665ea3146c5b6a |
| Frozen/Paper/SineSeries.lean | fe5eb191a67dde8a5b8aa8dd1f1922d881752bd83ce3da6bdd9e7fcd141600b1 |
| Frozen/Paper/UniqueCrossing.lean | d009c201b6c7ed4a4feea20aee5434f30933722f84f963ddeda53da5e5e72610 |
| Frozen/Paper/CrossingJacobian.lean | 077e5ec870f7a9fde8100cbd06629a9ecd249acb2aa7b17dfa6cedfcb151c6ee |
| Frozen/Paper/CrossingFatou.lean | c78325d81b0216bc6afd6c1d00804dc95f1d7ccda79d2f4c3ddffc2c1ffe92a7 |
| Frozen/Paper/AngularFrameError.lean | c913189945731440f12972c0d47645c0fa84ea2eb4b00e49152ab04a44b8373f |
| Frozen/Paper/AngularDifferentiation.lean | 64ee1e2a4bbdf12e5cecc0deed4d29bd37bd262ce50147de27d9477e170ec040 |
| Frozen/Paper/AngularMaximum.lean | c9dc8909fa8305b272f5e0642b337abe3c8dc4e66171f221a6009c48ab65bb7e |
| Provider/Paper/SineSeries.lean | 00e48222470c5fc160488bc9a4a09bc54ead20a219fa739aaa2aadfc7bc3285e |
| Provider/Paper/UniqueCrossing.lean | 17f4b1b45bd7a80d2a42fe7f93324c8bc62bd8f0c416be4d244869a53dde0fd4 |
| Provider/Paper/CrossingJacobian.lean | 664a2145b581cbc9ddcb6fb74ef6d615f3fe70473771d74a88cd53c91f043073 |
| Provider/Paper/CrossingFatou.lean | 4cd57034f5b91f62470e0356b2331d7ea026d60a5f340a5ffce86cef5534d7b5 |
| Provider/Paper/AngularFrameError.lean | d2e68e3f9a16e692fd46c0c295b9d25d4c8c1e13f57feea002d8281a62a0b541 |
| Provider/Paper/AngularDifferentiation.lean | a7df7013d556b38dba4dda17ba91025ce8e3110f5d97ad001c821a956cc63739 |
| Provider/Paper/AngularMaximum.lean | 791dcfeaa35e569f11b8b40e786402c110b3a40864fa9803b95a6073275af5f4 |
| Library/Angular/BallDifferentiation.lean | e296d204f36611a40d1a4963a0d65b57c42fe8f5d3f0a541b3b8985381579138 |

All Lean paths are relative to `formalization_Yangyang/GrassmannianYangyang/`.

## Integration manifest (reused, not rerun)

The manifest has schema `campaign-integration-manifest/v2`, overall `verdict: FAIL` and `failed: ["config-pins"]`.

- **config-pins: FAIL.** The single finding is "GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages". This is the declared Lake path package `../formalization`, so the coordinator's standing config-pins disposition covers it. That disposition is cited as msg_784b38b63403. Observation: that message id does not appear literally in `campaign/events.jsonl`. However, the standing config-pins disposition is referenced in earlier events (for example lines 3599, 3618 and 3755). I accept the disposition as stated in the Task.
- **The 13 other non-skipped rows all PASS:** status, node-gates, lean (all 7 `proved`), fingerprints (live equals recorded for all 7), freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality (15 modules, linters included), joint-import and holes.
- **Skipped rows:** integration-baseline, consumer-uses and importers (each SKIP with a stated reason).

Under the standing disposition, integration counts as PASS.

I also spot-checked chronology with `git log --diff-filter=A`. Each provider was first committed after its node's freeze commit:

| Node | Freeze commit | Provider commit |
| --- | --- | --- |
| sine | 64547f1d3 (19:15) | be67e9fd9 (21:49) |
| bigon | 85b1a4f91 (19:36) | ea2266b5b (22:19) |
| jac | 64547f1d3 | a28f3bc2e (22:32) |
| fatou | 8ff0d77e5 (22:20) | 9631bf77f (22:53) |
| frame | 85b1a4f91 | 890720d91 (23:05) |
| diff | 64547f1d3 | a37aa415b (23:12) |
| max | 14c80fb01 (22:19) | 11d7f1757 (23:15) |

The helper `Library/Angular/BallDifferentiation.lean` was first committed in a37aa415b, also after the diff freeze. This agrees with the provider-chronology PASS.

## Source fidelity and mathematics, node by node

Source: `paper/sections/04-currents.tex:248-370`, which covers prop:angular and its proof.

### GE-S4-sine — PASS

- **Source:** eq:sine, `|sin t| = 2/π − (4/π) Σ_{n≥1} cos(2nt)/(4n²−1)`, absolutely convergent.
- **Frozen statement:** for all t, `HasSum (n ↦ (4/π)cos(2(n+1)t)/(4(n+1)²−1)) (2/π − |sin t|)`, together with a summable `b` satisfying `|a n t| ≤ b n` for all n and t. This is the same identity after moving terms across and reindexing n ↦ n+1. The uniform majorant gives the absolute and uniform summability the source uses later, through Tannery's theorem in diff and max.
- **Rewrite-not-link:** the provider imports Mathlib only (Fourier on AddCircle, PSeries, FTC). There are no GrassmannianEquidistribution identifiers and no Section04 references.
- **Proof route:** compute the Fourier coefficients on AddCircle π with the antiderivative `(c sin − cos)e^{ct}`, apply summable inversion, take real parts and pair ±n. This is correct.

### GE-S4-bigon — PASS

- **Source:** lines 266-272. Two forward s-segments with s < inj/3 cross transversely at most once, each segment is embedded, and a crossing fixes the pair of lifts up to a common deck transformation.
- **Frozen statement:** under `Short s` the theorem gives three things:
  - each closed segment is an embedding;
  - `hits` (interior times in `Ioo 0 s`, a common base point, `0 < sine`) is a subsingleton;
  - for any simply connected covering `q : X → M`, intersecting lifts exist and are unique up to a unique deck homeomorphism.
- **Encoding of the injectivity radius:** `Short s` means there is r > 3s such that geodesics from one point with times in (0, r) meet only when they are equal. This is exactly the injectivity property of exp_x on the r-ball, i.e. inj ≥ r > 3s. This hypothesis form is a faithful substitute for "s < inj/3", and it is satisfiable for small s on a compact M.
- **Proof route:** it rules out a second crossing by recentering and reversing, which forces `u₀ = ±v₀` and hence sine 0. It proves the deck statement by covering-map lifting. Both are correct.
- **Normal-ball bigon:** the source's normal-ball bigon argument is replaced by direct use of `Short`. This is legitimate, because `Short` already encodes the uniqueness of segments.

### GE-S4-jac — PASS

- **Source:** lines 288-315, the kernel `K_ε = 1_{d<ε}/(πε²)`, `I_ε(v,w)` over `(0,s)²` with the transported sine, and `1_{crossing} ≤ liminf I_ε`.
- **Frozen definitions:**
  - `ball ε x y = 1_{d x y < ε}/(πε²)`;
  - `d` is the infimum of geodesic times. On a compact connected M this equals the Riemannian distance, by Hopf–Rinow.
  - `kernel T ε z w = ball ε (p z)(p w) · sine z (T (p z) w)`.
- **Encoding of parallel transport:** `Transport T` asks that T moves w along a minimizing geodesic from `p w` to x. It does so through a continuous field with constant inner product against the geodesic velocity. In dimension 2, constant angle with the velocity plus continuity characterizes parallel transport, so this is faithful to `P_{y→x}`.
- **Conclusion:** `(if hits nonempty then 1 else 0) ≤ liminf_{ε→0+} ∫_{(0,s)}∫_{(0,s)} ofReal(kernel …)`. This is exactly the source display.
- **Proof route:** the provider uses a localized linear ellipse minorant instead of a nonlinear change of variables. It rests on the zero-section differential `(ξ,η) ↦ (ξ, ξ+η)` of `(proj, exp)`, which gives columns −u and v and |det| = sine. This matches the source's Jacobian computation and is correct.

### GE-S4-fatou — PASS

- **Source:** eq:fatou, `P_s ≤ s² liminf ∬ K_ε|sin∠(v,P w)| dν dν`, with P_s the ν⊗ν mass of interior transverse crossings.
- **Frozen statement:** `(ν⊗ν){hits nonempty} ≤ ofReal(s²) · liminf ofReal(∫∫ kernel dν dν)`. The hypotheses (ν finite, flow and reversal invariant, `ν.map p = A₀`) match the proposition.
- **Proof route:** Fatou plus GE-S4-jac, with Tonelli and flow invariance in t and a factoring out s². This is the source route. Openness and measurability of the crossing set are proved, and in the source they are implicit.

### GE-S4-frame — PASS

- **Source:** lines 325-340. The three claims are:
  - ball mass `1+O(ε²)` uniformly in x;
  - finitely many frame charts with a partition of unity, ε below the Lebesgue number, and an angle error O(ε);
  - the integrated error tends to 0 using `π_*ν = dA_g`.
- **Frozen statement, part 1:** `∃C, eventually ∀x, |∫ ball ε x · dA₀ − 1| ≤ Cε²`.
- **Frozen statement, part 2:** there exist a finite smooth partition of unity `φ_i`, open `U_i` with compact `tsupport φ_i ⊆ U_i`, smooth orthonormal frames `(e_i, f_i)` on `U_i` and a radius r such that `d < r` keeps y in `U_i`. These satisfy the following.
  - Pointwise: `|angular_i z w − sine z (T(p z) w)| ≤ C·d(p z, p w)`. Here angular_i is the frame determinant, i.e. `|sin(θ−φ)|` in the frame.
  - Integrated: uniformly over all finite ρ with marginal A₀, `|total ρ T ε − ∫∫ ball·F dρ dρ| < δ` eventually.
- These are precisely the source's three claims. The uniformity over ρ is what the source's "displayed masses are uniformly bounded" supplies.

### GE-S4-diff — PASS

- **Source:** lines 347-357. With the sine series, Lebesgue differentiation, dominated convergence and absolute summability, the limit of the eq:fatou integral is `∫_M ∬ |sin(θ−φ)| dν_x dν_x dA`, including singular conditional laws.
- **Frozen statement:** `Tendsto (total ν T) (𝓝[>]0) (𝓝 (energy κ))`, where `energy κ = ∫ x, ∫∫ sine dκ_x dκ_x dA₀`.
- **Hypotheses:** `Disintegration ν κ` (Markov, `A₀.bind κ = ν`, fibre-concentrated a.e.), together with the invariance and marginal hypotheses.
- No density or regularity of κ is assumed, which matches "also for singular conditional measures".
- **Proof route:** the provider uses frozen GE-S4-frame and GE-S4-sine (both imported, as the `angularFrameError` and `sineSeries` uses show). It then applies Vitali-family Lebesgue differentiation with doubling and Tannery's theorem. This is the source route.
- **Not needed:** GE-S2-disint is not needed, because κ is a hypothesis. This is disclosed in the node.

### GE-S4-max — PASS

- **Source:** eq:angular-fourier and lines 359-370. The source says:
  - the fibre identity `∬|sin(θ−φ)| dν_x dν_x = 2/π − (4/π) Σ |ν̂_x(2n)|²/(4n²−1)`;
  - the second inequality `≤ (2/π)A_g`;
  - equality forces the even modes to vanish, reversal kills the odd modes, and Fourier uniqueness then gives ν = L_g.
- **Frozen statement, part 1:** for a.e. x and every orthonormal pair (e, f) at x, with `coeff n = ∫ (⟨z,e⟩ − i⟨z,f⟩)ⁿ dκ_x = ν̂_x(n)`, we have `HasSum ((4/π)‖coeff(2(n+1))‖²/(4(n+1)²−1)) (2/π − energy x)`. This is eq:angular-fourier, valid in any orthonormal frame, which matches the node's Conventions on the frame-change phase.
- **Frozen statement, part 2:** `J ≤ (2/π)·A₀(univ)`.
- **Frozen statement, part 3:** `J = bound ↔ κ_x = angularLaw a.e.` and `J = bound ↔ ν = unnormalizedLiouville`.
- The equality characterization is the source's "equality ⇒ ν = L_g", together with the trivial converse. The step from `C_g(ν) = C_g` to equality belongs to GE-P4.3 and is outside this node.
- **Rewrite-not-link:**
  - The provider calls `GrassmannianYangyang.sineSeries` (frozen GE-S4-sine) and `GrassmannianYangyang.disintegrationAdmissible` (frozen GE-S2-disint).
  - Its only GrassmannianEquidistribution dependencies are general library definitions and lemmas, which I located with grep in `formalization/`:
    - `Analysis/Fourier/Angular/Moments.lean`: `angularMoment`, `angularMoment_haar`, `angularMoment_of_antipodal`, `angularMeasure_eq_haar`, `fourier_radians` and `norm_angularMoment_le`. This file imports only CircleMeasure and Mathlib.
    - `Geometry/Manifold/Riemannian/UnitTangent/*`: angular coordinates, `absoluteSine` and `angularLaw_projection`.
    - `MeasureTheory/Measure/Mixture.lean`: `measurable_conditional_law`.
  - None of these is a Section04 theorem.
  - The three Section04 declarations named in the node (`hasSum_sineAverage_self`, `meanSine_bound_and_rigidity` and `angularEnergy_bound`) are cited as read-only references only. grep finds no use of them and no `Section04` string in any of the 8 provider or library files.
  - This complies with rewrite-not-link.

## Frozen inputs cited by proofs

- **diff:** cites `angularFrameError` and `sineSeries`. Their frozen statements supply exactly the uniform ball mass, the frame cover with the O(d) angle error, the integrated frame error and the uniform cosine majorant that the route needs.
- **max:** cites `sineSeries` (pointwise identity and majorant) and `disintegrationAdmissible`, which is existential. The node's Step 1 derives a.e. uniqueness of the disintegration through `condKernel_compProd`, to transfer reversal invariance. The route is sound.
- **fatou:** cites `crossingJacobian` with the same `Short` and `Transport` and the same kernel definitions, which are syntactically identical across the frozen files.

## Findings

There are no blocking findings. The non-blocking documentation notes below are for the lead and require no re-review:

- **N1 (bigon, Lean correspondence):** it still says "Planned provider", but the provider exists and is proved. Also, `proof_inputs: [GE-S4-min]` is unused (the Open issues note says so). Consider dropping it from proof_inputs at the next edit.
- **N2 (diff, Lean correspondence):** the sentence "Once GE-S4-frame is linked and formalized, GE-S4-diff promotes directly from sketched to formalized" is stale.
- **N3 (sine, Conventions):** it carries the package-wide crossing-estimate paragraph, which is irrelevant to a pure trigonometric identity. This is harmless.
- **N4 (several statements):** they carry the unused hypotheses `χ < 0` and `NoConjugatePoints g`. These are harmless for consumers, who have them available.
- **N5:** the config-pins disposition message id msg_784b38b63403 is not literally present in `campaign/events.jsonl`. The standing disposition is referenced there in prose.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S4-sine | PASS |
| GE-S4-bigon | PASS |
| GE-S4-jac | PASS |
| GE-S4-fatou | PASS |
| GE-S4-frame | PASS |
| GE-S4-diff | PASS |
| GE-S4-max | PASS |

All 7 are unconditional, with no external stubs.

## check-names receipt

I ran `check_blueprint.py --root blueprint --check-names campaign/reviews/angular-acceptance-v1.md` (with and without `--import` of the AngularMaximum, AngularDifferentiation and CrossingFatou modules). It exits with code 1 and reports every name unresolved, including `GrassmannianYangyang.sineSeries`, which is declared in `Frozen/Paper/SineSeries.lean`. The output reads "0 found in sources, 0 by Lean probe". The Lean probe log (`formalization_Yangyang/.lake/blueprint-check/report-names-*/report-names.log`) shows an environment failure: "import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt'". This is a failure of the checker's environment, not missing names; I recorded it as a skill_issue. To compensate, I confirmed by grep that the declarations exist:
- `sineSeries`, `disintegrationAdmissible`, `angularFrameError` and `crossingJacobian` under `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/`;
- `angularMoment`, `angularMoment_haar`, `angularMoment_of_antipodal`, `angularMeasure_eq_haar`, `fourier_radians`, `norm_angularMoment_le`, `absoluteSine`, `angularLaw_projection` and `measurable_conditional_law` in the `formalization/` library files named above;
- the three Section04 reference theorems in `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/`.

`condKernel_compProd` is a Mathlib name that I did not grep for.

## Not checked

- I did not rerun the integration check, the Lean build, `check_blueprint.py --lean` or the axiom audit. I relied on the manifest rows above.
- I read the provider proofs at the level of imports, cited declarations and the route in the node's Proof sections. I did not check them line by line, since Lean has proved them.
- I did not check the satisfiability of `Transport T` by a concrete construction. That obligation falls on the consumers, GE-S4-first and GE-P4.3.
- I did not compare against `overleaf/sections/04-currents.tex`. I used `paper/sections/04-currents.tex` only.
