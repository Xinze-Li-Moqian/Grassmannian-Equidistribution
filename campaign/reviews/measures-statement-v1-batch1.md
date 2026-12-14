# measures statement review, interface version 1, batch 1

## Identity and scope

- Reviewer: Dispatch `ctx_96513bc5d4e0`, Task `task_c0ad15eee62d`, Orca session `orca_session_id:836e3510-b52a-4d93-a46c-f246dfcf644a`, terminal handle `structworker_d6a45ae2-6eb0-4ba4-ab80-8d3be502317d`. Agent `claude`, model `claude-opus-5-5`, effort `medium`, role `reviewer`, stage `statement`.
- Independence: I authored nothing in the measures package. I wrote no proof, proof scratch or compiler proof experiment.
- Assigning lead: Task `task_4458ab425f65`, Dispatch `ctx_842d321192f9`, lead Run `run_31f10e353a83`. Report copy goes to paper coordinator Run `run_cef001381d97`.
- Scope: statement review only. I give no proof verdict.
- Reviewed candidate: `7f021187aa1940e3fa814afad3e71122a1b3128c`. It is an ancestor of main HEAD `18487cd3a92e4e7521d0b62fd89d0d4c93f86bf2`. `git diff 7f021187a HEAD` is empty for all 8 node files and all 8 Lean modules, so the working tree shows the candidate bytes.
- Commit `59d0375b9` (GE-S2-generator limit clause) is an ancestor of the candidate.

## Candidate blobs

Prefixes of `git show 7f021187a:<path> | shasum -a 256`. Each matches the prefix given in the Task.

| Node | Lean module file | sha256 prefix |
| --- | --- | --- |
| GE-D2-cover | `Frozen/Paper/OrientationCover.lean` | `51faa953b035226c` |
| GE-S2-liouville | `Frozen/Paper/LiouvilleAdmissible.lean` | `e0b56ec74a1397dd` |
| GE-S2-cont | `Frozen/Paper/WeakContinuity.lean` | `ba6c35ad0c5c29c5` |
| GE-S2-weak | `Frozen/Paper/WeakLimits.lean` | `f656eef6f13d7fc5` |
| GE-S2-graph | `Frozen/Paper/ClosedGraph.lean` | `e0b3a3e707f90253` |
| GE-S2-disint | `Frozen/Paper/Disintegration.lean` | `da71036b32a1b85d` |
| GE-S2-generator | `Frozen/Paper/GeneratorInvariance.lean` | `063ca3129171f992` |
| GE-L2.1 | `Frozen/Paper/Lemma21.lean` | `378c3a3f45aa0733` |

## Mechanical receipts I ran

- I ran `python3 …/check_blueprint.py --root ../blueprint --no-build --review <ID>` once for each of the 8 IDs. All 8 exited 0 with `[statement checked]`. Logs are in `formalization_Yangyang/.lake/logs/measures/review-ctx_96513bc5d4e0/<ID>.log`. I did not run `lake build`.
- Elisions: the 7 theorem statements contain no `⋯`. GE-D2-cover contains one `⋯`, in its definition body, at `GrassmannianEquidistribution.TwoSheeted.lift ⋯ μ`. That argument is `OrientationLift.sphereTwoSheeted g : TwoSheeted …`, and `TwoSheeted` is a `structure … : Prop` (`formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean:21`). So the `⋯` is an elided proof term, which the rule allows. The statement type of GE-D2-cover has no elision. No print has a failure or fallback marker.
- The GE-D2-cover consumer-use block elaborates. Log: `.lake/blueprint-check/consumer-uses-ah8y8sxt/consumer-uses.log`, reported by the lead's earlier review log. I did not rerun it.
- Note on the lead's log `formalization_Yangyang/.lake/logs/measures/batch1-review.log`: it holds only an argparse usage error, because several IDs were passed to one `--review`. The per-ID logs beside it, and my own reruns, are the valid receipts.
- Upstream "Import/Adapt" citations: in the current `formalization/` checkout, every declaration named in the Lean correspondence sections of the 8 nodes exists at the cited file and line (30 of 30 lines match). I did not check the pinned `836d63c` revision separately.
- check-names on cited evidence:
  - OK: `measures-expansion-steps-prepare.md`, `measures-generator-proof-route.md` and `measures-statement-interface-proposal.md`.
  - FAIL: `measures-orientation-cover-prepare.md` has 14 unresolved names. They are namespace mentions (`GrassmannianEquidistribution.OrientationLift`) and rejected alternative names (`OrientationCoverData`, `measureLift`, `orientationSheetLift`, `GrassmannianYangyang.Frozen.Measures.*`, `liouville_mem_admissible`).
  - FAIL: `measures-weak-disint-prepare.md` has 4 unresolved names: `TauCeti.MetricCInfty` (a scoped namespace), `GrassmannianEquidistribution.Surface` (a namespace), `integral_disintegrate` and `SmoothOnSphere`.
  - The Lean probe failed on an unrelated import (`TauCeti.Analysis.Calculus.TangentCon…`).
  - Finding F0 (non-blocking, evidence hygiene): none of these unresolved names appears in any reviewed node's Statement or Lean correspondence, or in any frozen candidate. The prepare reports should mark proposed-but-unused names as such.

## Shared conventions checked

These hold for all nodes.

- `SmoothMetric B M` carries the scoped all-orders chart topology. This is the smooth topology.
- `UnitSphere g` is the actual unit tangent bundle.
- `radial g r : UnitSphere g ≃ₜ UnitSphere r` is the positive rescaling onto the reference bundle `Y = S_r M`.
- `(radial g r).conjFlow (geodesicFlow g) t = radial g r ∘ φ^g_t ∘ radial r g`. I checked this against `RadialFlow.lean:31-36`. It is the paper's flow on `Y` after radial identification.
- The paper says "Projection and reversal are then fixed". The Lean statements accordingly use `baseProjection r` and `reversal r` on `Y`. Radial rescaling preserves the footpoint and commutes with `v ↦ -v`, so this is faithful.
- Weak convergence of `FiniteMeasure`/`ProbabilityMeasure` is Mathlib's topology of testing against bounded continuous functions. On a compact space this is the source's weak topology. It includes convergence of the total mass, so the paper's "bounded mass" assumption is automatic.
- `admissible g = P_g` and `liouville g = m_g` are accepted inputs, GE-D1-admissible and GE-D1-liouville. Both need `finrank ℝ B = 2` and `Nonempty M`.

## Per-node comparison

### GE-D2-cover (`orientationCover`, abbrev): PASS

- Source (`overleaf/…/02-preliminaries.tex:36-47`, `paper/…:26-31`): `p : M̂ → M` is the connected orientation double cover, `ĝ = p*g`, and `Π` is the induced covering of unit bundles. The equal-weight lift is `∫ψ dμ̂ = ∫ ½ Σ_{Πŵ=w} ψ(ŵ) dμ(w)`.
- Lean, type and body: a tuple `(p, τ, ⟨ĝ, Π, τ_S, μ ↦ μ̂⟩)`.
  - `p = OrientationLift.projection`, the bundle orientation-cover projection.
  - `ĝ = g.pullback p`, the pullback metric, so `ĝ = p*g` exactly.
  - `Π = UnitTangent.directionMap (projection_isometry g)`, which is `(x̂,v̂) ↦ (p x̂, dp v̂)` restricted to unit vectors.
  - `τ_S` is the direction map of the deck isometry.
  - `μ̂ = TwoSheeted.lift (sphereTwoSheeted g) μ = mixture μ conditional`. The conditional over `Π ŵ` is `midpoint(δ_ŵ, δ_{τ_S ŵ})`, and `integral_lift` gives `∫f dμ̂ = ∫ (f(s y) + f(τ_S(s y)))/2 dμ`. Since `sphereTwoSheeted` says the fibre of `Π` is exactly `{ŵ, τ_S ŵ}` with `τ_S ŵ ≠ ŵ`, this is precisely `½ Σ_{Πŵ=w}`.
- Differences, all acceptable:
  - (i) The definition does not assume nonorientability. For orientable `M` the bundle orientation cover is the trivial disconnected double cover. Connectedness for nonorientable connected `M` is the separate theorem `OrientationLift.connected`. The Statement only says to use the cover for nonorientable `M`, so a total definition is a sound encoding.
  - (ii) The lift is defined on all of `Prob(S_gM)`, not only on `P_g`. Membership `μ̂ ∈ P_ĝ` is the content of GE-L2.2, not of this definition.
  - (iii) The lift component is gated by `[CompactSpace M] [T2Space M]`, as the consumer-use block shows. This is natural, because "closed" is part of the paper's standing assumptions.
- Coercions: `ContinuousMap` coercions only. `ProbabilityMeasure` on `UnitSphere ĝ` uses the scoped Borel instances of `OrientationLift`.

### GE-S2-liouville (`liouvilleMemAdmissible`): PASS

- Source (`paper/…:11-13`, `lem:closed-graph`): `m_g ∈ P_g` for each smooth `g`. Nonorientable `M` is handled through the cover.
- Lean: `liouville g ∈ admissible g`. The hypotheses are `finrank ℝ B = 2`, compact, T2, second countable, Borel and connected, and there is no orientability hypothesis. `Nonempty M` comes from `ConnectedSpace`.
- This matches the source and the node Statement exactly. A closed connected surface is the paper's standing hypothesis. Connectedness is genuinely needed by the cited invariance (GE-X-liouville) on the connected cover.
- Conditionality on GE-X-liouville is recorded correctly in the node.

### GE-S2-cont (`weakContinuityMeasures`, variant project): PASS

- Source (`paper/…:6-7`): "The geodesic vector field `X_g` depends continuously on `g` in the smooth topology and `m_g` depends weakly continuously on `g`." Also `lem:closed-graph`: "`m_g` depends weakly continuously on `g`."
- Lean, five conjuncts, each continuous on `SmoothMetric B M` in its smooth topology:
  - (1) `g ↦ area g` in `FiniteMeasure M`. This is weak continuity of the area measure. It implies `A_{g_j} → A_g` and is slightly stronger than the node's total-area clause, but true.
  - (2) `g ↦ areaProbability g`.
  - (3) `g ↦ (liouville g).map (radial g r)` in `Prob(Y)`. This is `m_g` after radial identification, exactly the source claim.
  - (4) Joint continuity of `(g, t, z) ↦ radial g r (φ^g_t (radial r g z))` on `Met × ℝ × Y`.
  - (5) Joint continuity of `(g, v) ↦ (v, S_g(v)) ∈ T(TM)`, the geodesic spray.
- Project variant: `X_g`'s C^∞ dependence on `g` as a vector field on `Y` is replaced by (4) and (5). Upstream proves (4) already in every C^k chart topology with k ≥ 1 (`RadialFlow.lean:53`), which is coarser than the all-orders topology, so it is consistent.
- Special coordinator check: does every consumer need only spray and radial-flow continuity? Yes. I read each consumer's Statement and Proof sections.
  - GE-S2-weak: it uses uniform convergence of the radial flows at each fixed time on compact `Y`. Conjunct (4), joint continuity with `Y` compact, gives this by the tube lemma.
  - GE-S2-graph: it uses GE-S2-weak and continuity of normalized area, which is conjunct (2).
  - GE-L2.1: it uses conjunct (3) plus GE-S2-weak and GE-S2-graph.
  - GE-L4.1: it cites `eq:invariance-limit`, but its blueprint proof inputs route invariance through GE-S2-weak. Its other use, "`T_h(v)` varies continuously with `h` and `v`" for geodesics in a bounded time window, needs only continuity of geodesics jointly in metric, time and initial vector. That follows from (4) composed with the base projection, then lifted to the universal cover by path lifting. No derivative convergence of vector fields is used.
  - GE-S3-Gdelta: weak continuity of `m_g`, conjunct (3).
  - GE-S5-residual: "`m_h` vary continuously", conjunct (3).
  - GE-T1.4: weak continuity of `m_g`, conjunct (3).
  - No consumer needs a C^∞ topology on vector fields over `Y`. No consumer needs uniform convergence of `X_{g_j}φ`, which is the paper's `eq:invariance-limit` route.
- Observation O1, non-blocking: GE-S2-generator's limit clause takes uniform convergence `X_nφ → X_gφ` as a hypothesis. GE-S2-cont, being C^0 only, would not supply that hypothesis for `X_n = X_{g_n}` on `Y`, because that needs first-order dependence through the radial map. At present nobody uses the limit clause: GE-S2-low uses only the forward implication. If a later node routes through `eq:invariance-limit` with varying metrics, it must prove generator convergence separately, or add a C^1 clause in a new interface version.
- Conjunct (5), spray continuity, has no consumer among the seven. It is a harmless extra conclusion.

### GE-S2-weak (`weakLimitsInvariant`): PASS

- Source (`lem:closed-graph` first paragraph; `paper/…:14-17`): if `g_j → g` smoothly and finite `ν_j` on `S_{g_j}M` converge weakly to `ν`, then `π_*ν_j ⇀ π_*ν`, and flow invariance for the respective metrics and reversal invariance pass to the limit.
- Lean: `a j → g`, and `μ j → ν` in `FiniteMeasure Y`. The conclusions are:
  - (i) `(μ j).map (baseProjection r) → ν.map (baseProjection r)`, unconditionally.
  - (ii) If every `μ j` is invariant under the `a j`-conjugated flow for all `t`, then `ν` is invariant under the `g`-conjugated flow for all `t`.
  - (iii) If every `μ j` is `reversal r`-invariant, then `ν` is.
- Measures on `S_{g_j}M` transported to `Y` by `radial r (a j)` are invariant under `φ^{a_j}` iff the transported measure is invariant under the conjugated flow. So (ii) is the source's statement on `Y`.
- The two invariances pass separately, as the source says ("both pass"). The Lean statement does not assume dimension 2. It is true in every dimension, so this is a harmless generalisation.

### GE-S2-graph (`admissibleClosedGraph`): PASS

- Source (`lem:closed-graph` second paragraph; `paper/…:11-13`): each `P_g` is a compact subset of `Prob(Y)`, and `g ↦ P_g` has closed graph.
- Lean conjuncts:
  - (i) `IsClosed {(g, μ) ∈ Met × Prob(Y) | (radial r g)_* μ ∈ P_g}`. This is the reference graph.
  - (ii) Each reference fibre is compact.
  - (iii) Each intrinsic `admissible g ⊆ Prob(S_gM)` is compact.
- `IsClosed` is the topological form of "closed graph". It implies the node's sequential statement. It is equivalent to it if `Met^∞` is first countable, which the node's proof sketch asserts ("spaces are metrizable").
- (iii) is equivalent to (ii) through the homeomorphism `radial`. It is an exposed convenience, true.
- Hypotheses: dimension 2, compact, T2, second countable, `Nonempty`. Connectedness is not needed here.

### GE-S2-disint (`disintegrationAdmissible`): PASS

- Source (`overleaf/…:5-16`; `paper/…:106-109`): for `μ ∈ P_g`, `dμ = dA_g/A_g dμ_y` with `μ_y` a probability on `S_yM` for a.e. `y`, and `(−1)_*μ_y = μ_y` a.e.
- Lean: for `μ ∈ admissible g` there is a Markov kernel `κ : Kernel M (S_gM)` such that:
  - `areaProbability g >>= κ = μ`;
  - `∫ f dμ = ∫∫ f dκ_x d(areaProbability)` for every `μ`-integrable `f`;
  - for `area g`-a.e. `x`, `(reversal g)_* κ_x = κ_x`, and `κ_x`-a.e. `z` has footpoint `x` and lies in `supp μ`.
- Comparison:
  - Measurability is built into `Kernel`.
  - Probability conditionals: `IsMarkovKernel` gives this at every `x`, which is stronger but attainable by modifying the kernel on a null set.
  - Support on `S_xM`: given by the a.e. footpoint clause.
  - Integral identity: stated for integrable `f`, which contains the node's bounded Borel `F`.
  - Reversal symmetry holds a.e. `dA_g`. Since `areaProbability = area/A_g` with `A_g > 0`, the null sets are the same.
  - The extra `supp μ` clause is true: `μ((supp μ)^c) = 0` because `S_gM` is second countable, so `κ_x((supp μ)^c) = 0` a.e.
  - The source's angular coordinates (`a_k`) are left to GE-S2-low and GE-D2-mode, which is appropriate.

### GE-S2-generator (`generatorInvariance`): PASS

- Source (`paper/…:14-24`): `eq:invariance-limit` and "vanishing for every test is equivalent to flow invariance". Node Conventions at `59d0375b9`: fix `Y`, take finite `νₙ ⇀ ν` with `∫Xₙφ dνₙ = 0` and `Xₙφ → Xφ` uniformly for each smooth `φ`; then `ν` is invariant under the complete smooth flow of `X`.
- Clause 1 (equivalence): for finite `ν` on `S_gM`, invariance under `φ^g_t` for all `t` holds iff `∫ d/dt|₀ F(φ^g_t z) dν = 0` for every `C^∞` `F : TM → ℝ`.
  - Restrictions of `C^∞(TM)` to the closed embedded submanifold `S_gM` are exactly `C^∞(S_gM)`. So this is the source's equivalence with `φ ∈ C^∞(Y)`, stated on `S_gM`, which the Conventions identify with `Y`.
  - Both directions are true. In the backward direction the test class is stable under composition with `φ^g_s`, up to a smooth extension: the geodesic flow on `TM` preserves `S_gM`.
  - Lean's `deriv` returns 0 for non-differentiable functions, but here the integrand is smooth in `t`, so `deriv` has its intended meaning.
- Clause 2 (limit, against `59d0375b9`): `νₙ → ν₀` in `FiniteMeasure Y`. `Xₙ` are arbitrary operators. For every smooth `F`, `Xₙ(F|_Y)` is `νₙ`-integrable with integral 0, and `Xₙ(F|_Y) → X_g(F|_Y)` uniformly, where `X_g` is the generator of the radially conjugated `g`-flow. The conclusion is that `ν₀` is invariant under that flow for all `t`.
  - This matches the commit's limit clause, with `X` specialised to the conjugated geodesic generator. That is the source's use in `eq:invariance-limit`.
  - The `Integrable` hypothesis correctly prevents vacuity through `integral_undef`, as the commit intends.
  - The statement is true. The masses converge, and `|∫(Xₙφ − X_gφ) dνₙ| ≤ νₙ(Y)‖Xₙφ − X_gφ‖∞`. `X_gφ` is continuous, so weak convergence applies, and clause 1 then applies to the smooth conjugated flow on `Y`.
  - Allowing arbitrary operators `Xₙ` only weakens what callers must provide. It is harmless.
- See O1 about who would supply the uniform-convergence hypothesis.

### GE-L2.1 (`lemma21WeakLimitsClosedGraph`): PASS

- Source (`overleaf/…:23-33`): Lemma 2.1 in full.
- Lean conjuncts:
  - (1) The GE-S2-weak triple, quantified over `g`, `a`, `μ`, `ν`.
  - (2) Weak continuity of `g ↦ (radial g r)_* m_g`.
  - (3) For every `g`, the reference fibre `{μ ∈ Prob(Y) | (radial r g)_* μ ∈ P_g}` is compact and contains `(radial g r)_* m_g`.
  - (4) The reference graph is closed.
- Comparison with the source:
  - "Each `P_g` is a compact subset of `Prob(Y)` containing `m_g`" is exactly (3) under the identification.
  - "In particular, if `ν_j ∈ P_{g_j}` then `ν ∈ P_g`" follows immediately from (4) by `IsClosed.mem_of_tendsto`, so omitting it is acceptable.
  - The node Statement's explicit flow-invariance gloss (`∀ t`) matches (1).
- Hypotheses: dimension 2, closed, second countable, Borel, connected. Connectedness is needed for the Liouville membership in (3).
- Conditional on GE-X-liouville through GE-S2-liouville, as recorded in the node.

## Findings summary

| ID | Node | Severity | Finding |
| --- | --- | --- | --- |
| F0 | evidence | non-blocking | check-names: 14 unresolved names in `measures-orientation-cover-prepare.md` and 4 in `measures-weak-disint-prepare.md`. All are namespaces or proposed, unused names, and none is in a frozen candidate or a node body. |
| O1 | GE-S2-cont / GE-S2-generator | observation | GE-S2-cont, being C^0, cannot supply the generator limit clause's hypothesis `X_{g_n}φ → X_gφ` uniformly. No current consumer needs it. |
| O2 | GE-S2-cont | observation | The spray-continuity conjunct (5) has no consumer among the seven listed consumers. |
| O3 | lead evidence | observation | `logs/measures/batch1-review.log` is an argparse error, not a review receipt. The per-ID logs are valid. |

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-D2-cover | PASS |
| GE-S2-liouville | PASS |
| GE-S2-cont | PASS (consumer check: only spray and radial-flow continuity needed) |
| GE-S2-weak | PASS |
| GE-S2-graph | PASS |
| GE-S2-disint | PASS |
| GE-S2-generator | PASS (consistent with `59d0375b9`, `Integrable` hypothesis present) |
| GE-L2.1 | PASS |

## Not checked

- No proofs, axiom closures or builds. I ran no `lake build` and no `--lean` proof status.
- GE-X-liouville (`ExternalLiouville.lean`) is not a target. I did not compare it with Paternain–Salo–Uhlmann.
- I did not re-verify the upstream citations at the pinned `836d63c` revision, only in the current `formalization/` checkout.
- I did not rerun the GE-D2-cover consumer-use block.
- Whether `Met^∞` with the all-orders chart topology is first countable: assumed from the node sketch. It only affects the equivalence of the sequential and topological closed-graph forms. The Lean form is the stronger one.
