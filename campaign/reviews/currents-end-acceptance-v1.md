# currents: GE-S4-end acceptance review (v1)

## Reviewer and scope

- Reviewer: Dispatch `ctx_7778417329de` (Task `task_da09bdb0cd35`), agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance. Orca session `orca_session_id:e4179202-329c-49f8-847b-74159f9704b9`.
- Independence: I authored nothing in the currents package and no input of GE-S4-end.
- Target: GE-S4-end (`GrassmannianYangyang.jointEndpointContinuity`, fingerprint `n1:000000004da5250e`).
- Candidate commit: `41893a2e319cd4af5a188fc3ece7ed905d58d383`.
- Date: 2026-12-14.

## Hashes

Pasted from `campaign_ops.py receipt-hashes --commit 41893a2e319cd4af5a188fc3ece7ed905d58d383 ...`:

| File | sha256 |
| --- | --- |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/JointEndpointContinuity.lean` | `3e7951cc697d72e8f02c1803ecf4f6f6c3cd516cc74d8df37ff47a959a6266d3` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/JointEndpointContinuity.lean` | `358fc2a7a6a3b09880717380250976cf824ab124e61eb31b6b8419b8079b69f5` |
| `blueprint/nodes/GE-S4-end.md` | `22ae3956a9c06afb5a8532eb31276362bb75ae24dbc46d609fa9d277cef94b0f` |
| `campaign/reviews/currents-end-integration.json` | `d2e4c6ba2874cfd236203797c90196d6d584acc0491fdc9edb1afedb39d8867e` |
| `paper/sections/04-currents.tex` | `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` |

The provider and integration manifest hashes equal the ones in the Task.

## Mechanical evidence reused

- Integration manifest `campaign/reviews/currents-end-integration.json` (schema `campaign-integration-manifest/v2`, commit `0de4460e3a6d…`): verdict PASS, `failed: []`, with `conditional_on: {GE-S4-end: [GE-X-morseTracking]}`. The freeze-to-current row records freeze commit `8388d81d2dee7c7d1ee17e05868831e3c01ece78`, and the only module change since then is that the frozen module imports its provider. I confirmed this with `git diff a92dfb490 79b099e5f`: an added `import` line, and `by sorry` replaced by `Provider.jointEndpointContinuity x₀ h₀ r`.
- I reran `check_blueprint.py --root ../blueprint --lean GE-S4-end` from the formalization_Yangyang directory. Log: `formalization_Yangyang/.lake/logs/end-acceptance-lean.log`, exit 0: `OK   GE-S4-end: proved, conditional on external stub(s) GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete)`.
  - Running it from the project root with `--root blueprint` reports "module file(s) not found" instead. The checker resolves modules relative to the current directory and not through `verification.integration.lake_dir`. This is a usage note, not a finding against the package.
- `check_blueprint.py --check-names campaign/reviews/currents-end-integration.json`: `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
- `grep` finds no `sorry|axiom|admit|native_decide|implemented_by` in the provider.

## Conditional label

GE-S4-end is accepted as **conditional on exactly GE-X-morseTracking**, never as complete.

- The stub is `external: true`, status statement-frozen, and reaches GE-S4-end transitively through the accepted proof input GE-S4-track.
- Its frozen statement `GrassmannianYangyang.externalMorseTracking` is Gouëzel–Shchur Thm. 1.1: Hausdorff distance at most 92λ²(C+δ) for a (λ,C)-quasigeodesic on [a,b] and a geodesic segment between its endpoints, in a δ-hyperbolic metric space with the 4-point Gromov-product condition.
- I checked that the hypotheses match the node's verbatim quotation. They do: λ≥1, C≥0, δ≥0, a≤b, two-sided bounds on [a,b], and an isometric segment on [0, d(f a, f b)] with matching ends. This stub has its own statement-review PASS (`campaign/reviews/geodesics-tracking-statement-v1.md`).
- The checker reports no other `sorry` in the proof's dependency cone.

## Source fidelity (paper/sections/04-currents.tex:74–89)

The source claims: "The ordered endpoints (v_h^-, v_h^+) of the lifted h-geodesic through v depend jointly continuously on h and v for h∈N, using radial identification."

The frozen statement matches it as follows:

- **Parameter space.** `initial` is the subspace of triples (h, lifted footpoint z∈disk, v∈UnitSphere r) with `NoConjugatePoints h` and the incidence `p z = baseProjection r v`. This is h∈N together with a lifted initial vector, identified radially with the fixed reference sphere of r. The topology on h is the smooth (C^∞ chart) metric topology, which matches "h_j→h smoothly".
- **Output.** A single continuous map `endpoint : C(initial, {ab : circle × circle // ab.1 ≠ ab.2})` into ordered distinct pairs.
- **Values pinned to the source meaning.** For each triple there is a continuous c with c 0 = z, with p∘c equal to the h-geodesic of `radial r h v`, and with limits `(endpoint z).1` at −∞ and `(endpoint z).2` at +∞. By unique path lifting, c is the lifted h-geodesic through v. Since the disk is Hausdorff, the endpoint values are uniquely determined. So the statement is not satisfied by an arbitrary continuous choice: it is exactly the source's (v_h^-, v_h^+).
- **Auxiliary model.** The disk model enters through a fixed h₀ and a homeomorphism e that is an isometry for the h₀-lifted distance. This matches the node convention "same auxiliary disk for all metrics". If h₀ admits no such e, the statement is vacuous. That is a statement-level design point already passed at the statement review (ctx_db0dc52b99e9), and consumers supply a hyperbolic h₀.

The statement is faithful. No finding.

## Proof route and nativeness

The provider (515 lines, `layer: paper`) is a native proof, not a wrapper: the frozen file only delegates to it. It follows the node's four steps and the source argument.

1. **Lift (Step 1).** `liftRealPathFamily` builds the homotopy H(s,(t,a)) = F(st, a) and applies `IsCoveringMap.liftHomotopy` to the universal covering (`UniversalCover.isCoveringMap`). It evaluates at s=1 and fixes the start point by `eq_of_comp_eq` uniqueness. This yields one map L : C(ℝ × initial, disk), continuous jointly in time and data.
   - The base flow is continuous by `Library.Measures.continuous_geodesic_from_reference r ⊤ le_top`, a proved library theorem in `Library/Measures/RadialFlow.lean:75`.
   - The compatibility at t=0 is `Flow.map_zero_apply` together with `radial_base` and the incidence hypothesis.
   - This replaces the source's "by the geodesic equation" convergence on compact intervals. Pointwise convergence of `L(t, z_n) → L(t, z₀)` is all that is used, and it follows from joint continuity.
2. **Endpoints and reduction to sequences (Step 2).**
   - Endpoint values come from GE-S4-track applied to the constant sequence, chosen with `choose`.
   - `firstCountableMetrics` covers M by finitely many charts. It applies `chartCkTopology_eq_induced ⊤` and uses first countability of each compact-convergence space `C(chart target, multilinear maps)` through `UniformSpace.firstCountableTopology`, then pulls back along the inducing map.
   - The product with the disk and sphere, and the subtype, inherit first countability, so `SeqContinuous.continuous` applies.
3. **Uniform tracking and the limit (Step 3).**
   - GE-S4-track is applied once to the actual metric sequence h_n → h of the triples (g = the limit triple's metric; h₀ stays the auxiliary metric), giving one `scale` and one `D` for all members of `insert g (range gSeq)`. This is the source's "the comparison constants are uniform … common tracking bound".
   - In `endpoint_subseq_eq`, each auxiliary ray is identified with `line (c_n 0, u_n, ·)` using the uniqueness clause of GE-S4-diskGeometry. Its ideal end is `jBack (c_n 0) u_n`.
   - On a subsequence u_n → u, continuity of `jBack` (`continuousJBack`) gives limit end `jBack (c₀ 0) u = bLim`. This is the source's "hyperbolic rays converge locally to the ray toward the limiting endpoint".
   - The bounded-parameter bound t ≤ D + scale·s, from the triangle inequality and the tracking upper bound, lets `matched_limit` extract a convergent parameter in a compact interval. The bound D passes to the limit by continuity of `jDist`. This is the source's "points within bounded distance of a bounded segment have bounded parameters".
4. **Identification (Step 4).**
   - `matched_path_end` shows matched auxiliary parameters go to ∞, using the lower quasi-isometry bound |s|/scale.
   - `separation_bound` (Euclidean separation ≤ sinh(D/2)·√(1−|y|²)) and `ideal_limit_of_bounded_distance` move the ideal limit to the lifted ray.
   - Hausdorff uniqueness gives bLim = the limit's endpoint. `tendsto_circle_of_subseq` (compactness of the circle plus every subsequential limit being the value) concludes convergence.
   - The past endpoint uses ε = −1 in the frozen tracking statement, and the pair is reassembled with `tendsto_subtype_rng`.

Each frozen input cited states the exact case used:

- GE-S4-track: the same `e`, `he` and `insert g (range gSeq)` membership; ray clause with `ε`; the two-sided bounds `(h0.1 s 0)`.
- GE-S4-diskGeometry: the metric-space clause for the triangle inequality and symmetry; the `line` closed form, its limits `back a u`, and the `∃!` ray clause.

I see no gap in the mathematical route.

## History

- Freeze commit `8388d81d2` is dated 2026-12-13 22:17:35 −0500.
- The earliest commit touching the provider path on any ref is checkpoint `84c59f28d` at 2026-12-14 00:41:35 −0500. The package commit is `b793e1f77` at 00:50:35, and the link commit is `79b099e5f`.
- The provider does not predate the freeze. Pass.

## Findings

No blocking findings. Non-blocking quality nits:

- N1 (nit): `liftRealPathFamily` is a generic covering-lift lemma, independent of the paper. It could be promoted to a library layer for reuse (GE-S4-diverge and others lift similar families). It does not affect acceptance.
- N2 (nit): node Step 3 states a second parameter bound λ(D+t) (auxiliary→lifted) and Step 1 mentions uniform convergence on compact intervals. The provider needs neither: it uses one-directional matching and pointwise convergence. The node prose is a valid superset of what the Lean uses, so this is not an inconsistency, but a future node edit could note the simplification.
- N3 (nit): the direction encoding `if ε = 1 then … else …` in `hdir` is slightly opaque. A short comment would help readers.

## Verdict

- **GE-S4-end: PASS**, accepted as conditional on exactly the external stub **GE-X-morseTracking** (not complete; not to be audited while the stub remains).

## Not checked

- I did not rebuild the modules myself. I relied on the integration manifest's build/lint rows and on the `--lean` rerun above, which reported `proved` with its own build step. I did not run a full build or an axiom audit (remote_verify.py).
- I did not re-review GE-S4-track, GE-S4-diskGeometry or GE-X-morseTracking beyond the exact clauses used here and the stub's hypothesis match. Those carry their own accepted or statement-PASS reviews.
- I did not read the cited Morse/Constantine PDFs. The stub's quotation was taken as previously verified by its statement review.
