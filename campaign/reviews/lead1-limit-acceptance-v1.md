# lead1-limit-acceptance-v1: acceptance review of GE-S5-limit (v1)

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S5-limit | **PASS, conditional on external stubs GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn** (not complete; never audited while any stub remains) |

There are no blocking findings. There are three nits (N1–N3) and one note on the stub label (S1).

## Identity and provenance

- Reviewer: Dispatch `ctx_74049d18838d`, Task `task_1aa0ee2f0ce7`. Orca session `2f6d3760-e7f4-4230-b4e6-4ee4eb9804ab`. `$ORCA_TERMINAL_HANDLE` is `structworker_6c996c2f-1d10-456f-9659-723726703e56`, which is not a `term_…` handle, so the verdict line uses the Dispatch id.
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the selection package. The recorded authors are antigravity/gemini-4-neon-* and codex/gpt-6.3-astra / gpt-6.2-sol. Commit c54de1257, which links the frozen statement to the provider, carries a `Claude Opus 5.5` co-author trailer. That was a different session; this session wrote no part of it.
- Reviewed candidate: `9058367e633512c56aaa92713cc3c9471d819dac` (formalize-thm11). Between the integration commit `b22bf3447` and the candidate, `git diff --stat` shows no change under `formalization_Yangyang/` or `blueprint/nodes/`.

Hashes, from `campaign_ops.py receipt-hashes --commit 9058367e633512c56aaa92713cc3c9471d819dac …`:

```
sha256 8d90926bb282bd7de7f7b43fe705bed576737491b04956f4602643cbb737c208  blueprint/nodes/GE-S5-limit.md
sha256 1dd2c6348309f5c9b60c7484ef2225938c14427b35e662862761a72fd6a3d4f8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiagonalMeasureLimit.lean
sha256 2bc6f9dfae89f8eed028f6dc62fe5e667f51a7d6143e90add26efc618c327d05  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DiagonalMeasureLimit.lean
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 353c84a123af2722b06a17c60f3e5e988b81328a666fb024f891877b5798c247  campaign/reviews/selection-expansion-v5.md
sha256 b24cb0004b2ee514b20e732d8631ce8896822f4892438f1e04a10bda463ea89e  campaign/reviews/lead1-limit-integration.json
```

## Reused mechanical evidence (not repeated)

- `campaign/reviews/lead1-limit-integration.json`: schema v2, verdict PASS at commit b22bf3447. It contains `OK GE-S5-limit: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn …; unused proof_inputs ['GE-S5-diagonal']` (from its blueprint.err log). The live fingerprint `n1:00000000022134dd` equals the recorded one, and the importers check passes.
- No Lake build was run.
- Check-names rerun, from `formalization_Yangyang/`: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/selection-expansion-v5.md ../campaign/reviews/lead1-limit-integration.json` exited 0 and printed `OK check-names: 2 file(s), 63 distinct name(s), 63 found in sources, 0 by Lean probe, 0 unresolved`.
  - Run from the project root without `--root`, the same command reports 62 unresolved names. That comes from the working directory, not from the evidence.

## Source fidelity

The source is `paper/sections/05-selection.tex:195-200`, read from the bytes at the candidate. In the paper, Y is the reference bundle, and \eqref{eq:diagonal} supplies π_*ν_m ⇀ dA_g and C_{h_m}(ν_m) → C_g:

> The bounded masses give weak subsequential compactness on $Y$. / Any limit $\nu$ is invariant for $g$ by \eqref{eq:invariance-limit}, / is reversal symmetric and projects to $dA_g$. / Lemma~\ref{lem:current-continuity} and \eqref{eq:diagonal} give / $\mathcal C_g(\nu)=C_g$. Proposition~\ref{prop:angular} now forces / $\nu=L_g$. Thus the whole sequence converges to $L_g$.

The frozen `diagonalMeasureLimit` states this faithfully.

| Paper element | Frozen Lean |
| --- | --- |
| h_m → g smoothly | `ht : Tendsto h atTop (𝓝 g)` in the frozen `SmoothMetric` topology |
| g ∈ O | `hg : g ∈ interior {k \| NoConjugatePoints k}` |
| h_m in the ball ⊂ O | `hh` |
| ν_m are h_m-invariant and reversal-symmetric, with currents α_m = C_{h_m}(ν_m) | `(endpointCurrent (h n) p hp).2.2 (ν n) (α n)`. The body of this relation contains reversal and flow invariance, which the provider reads off as `(hEnd n).2.1` and `(hEnd n).2.2.1` |
| π_*ν_m ⇀ dA_g | `Tendsto (… map (baseProjection (h n))) (𝓝 (area g))` |
| C_{h_m}(ν_m) → C_g | `liouvilleCurrent g p hp C` and `Tendsto α atTop (𝓝 C)` |
| Conclusion: radial identification ν_m ⇀ L_g on Y = S_rM | `Tendsto (fun n ↦ (ν n).map (radial (h n) r)) atTop (𝓝 ((unnormalizedLiouville g).map (radial g r)))`, matching the node's Conventions: pushforward without Jacobian, limit read by the same rule |

Further points on the statement:

- χ(M)<0 is not a hypothesis. It is derived from `hg`, so the Lean statement is at least as strong as the source.
- The topology of the hypothesis `Tendsto α atTop (𝓝 C)` is `(geodesicCurrents action).2`. Its frozen body is `TopologicalSpace.induced (fun μ (f : _ →C_c ℝ) ↦ ∫ x, f x ∂μ) inferInstance`, which does not depend on `action`. A generic `Γ`/`action` therefore loses nothing.
- The Poincaré-distance formula in `hdist` divides by `Real.sqrt ((1-‖z‖²)(1-‖w‖²))`. For z and w in the open disk this quantity is strictly positive. So the `divByZero`/`Real.sqrt` warning from `--review` is harmless: the intended meaning holds.
- Normalization to η_γ → m_g (paper lines 201–202) is not in scope for this node, and correctly so.

The statement review (`selection-final8-statement-v1.md`, PASS) stands. The statement is unchanged since that review: `git diff aed4cd06b c54de1257` on the frozen file shows only the provider import and the replacement of `by sorry` by the provider term.

## Freeze and provider chronology

- GE-S5-limit statement:
  - Introduced in aed4cd06b (2026-12-13 21:57).
  - Frozen in ea3e3bf05 (2026-12-13 22:30).
  - Revised expansion passed in a504003b9 (selection-expansion-v5, 23:41).
- Provider: introduced in b2560a86e (2026-12-14 00:03). This is the only commit touching `Provider/Paper/DiagonalMeasureLimit.lean`.
  - `git merge-base --is-ancestor` confirms that both ea3e3bf05 and a504003b9 are ancestors of b2560a86e.
  - So the provider does not predate the node's freeze or its passing expansion.
- Later frozen-file change: c54de1257 only adds `import GrassmannianYangyang.Provider.Paper.DiagonalMeasureLimit` and replaces `by sorry` by `Provider.diagonalMeasureLimit r g hAux o hg h hh ht`. This is import- and link-only.
- Upstream frozen inputs: every change after b2560a86e is import- or link-only. I read each diff:
  - `AngularRigidity`: 25297d554 and 349e67026, port-root import renames.
  - `EndpointCurrentRadon`: 24a78d3bb, link.
  - `EndpointCurrentContinuity`: c17ba4df8, link.
  - `IntersectionFundamentalDomain`: 748b3cf7d, link.
  - `Lemma21`, `EmptyInteriorOfNonnegativeEuler` and `PoincareDiskBoundary` have no commits after b2560a86e.

## Proof route and Lean correspondence (finding by finding)

I checked each step of the brief against the actual provider (591 lines, no `sorry`).

1. **Bounded positive measures on the compact reference bundle.**
   - `hmass_eq`: radial and base pushforwards have equal mass, via `Measure.map_apply … univ`.
   - `hmass`: mass converges to `(area g).mass`, via `FiniteMeasure.continuous_mass`.
   - `hLne`: that limit mass is nonzero, from `g.area_ne_zero`.
   - `finiteMeasure_subseq_compact`: normalizes to `ProbabilityMeasure (UnitSphere r)`, which is compact because `r.sphereMetrizable` holds and the sphere is compact. It extracts a convergent subsequence and rescales by `mass → L`.
   - This differs from the node text, which uses a mass-bounded ball K_{M0} with Prokhorov. The route is equivalent and is described in the Lean correspondence section ("`FiniteMeasure.normalize`"). Correct.
2. **Radial pullback of each weak cluster, inherited invariance and exact base area** (`cluster_invariance`).
   - It applies `(lemma21WeakLimitsClosedGraph r).1 g h (…map (radial (h n) r)) μs ht hμ` to the radially transported sequence.
   - Reversal and flow hypotheses are transported by the intertwinings `radial_reverse` and `conjFlow`.
   - The base limit is identified by `tendsto_nhds_unique`, so the base area is exact.
   - The result is pushed to S_gM by `radial r g` using `radial_trans` (cocycle) and `radialMap_inverse`.
   - This matches node Step 2 and the paper's "invariant … reversal symmetric … projects to dA_g". Correct.
3. **Recovery of χ<0 and of disk, deck and fundamental-domain data.**
   - χ<0 by contraposition of `emptyInteriorOfNonnegativeEuler`: its hypothesis is `0 ≤ surfaceEuler B M` and its conclusion is `interior … = ∅`, which is exactly the case used.
   - `recover_deck_boundary_domain`:
     - deck isometries come from `IsQuotientCoveringMap.deckIsometry` with `isLocalRiemannianIsometry_universalCoverProj`;
     - `hdist` transports them to Poincaré-distance-preserving permutations;
     - `poincareDiskBoundary.2` gives `deck` and `boundary`;
     - `limitInducedAction` gives `action₀`;
     - `intersectionFundamentalDomain` gives `D`.
   - The disk/deck identities have exactly the form `endpointCurrentRadon` and `angularRigidity` consume, which the build confirms. Correct.
4. **Endpoint-current uniqueness.**
   - `endpointCurrentRadon … .2` gives β with `endpointCurrent g … νs β` and membership in `(geodesicCurrents action₀).1`, hence `β.Regular`. Applied to `unnormalizedLiouville g`, with invariance read off `hC`, it gives `C.Regular`.
   - `endpointCurrentContinuity … .1 … .2.2 α β hEnd hβ_end` gives `α → β` in `(geodesicCurrents action).2`.
   - `vague_unique_of_regular`:
     - evaluation at each `f : E →C_c ℝ` is continuous for the induced topology;
     - `tendsto_nhds_unique` in ℝ equates the integrals;
     - `Measure.ext_of_integral_eq_on_compactlySupported` concludes β = C.
   - That lemma needs E to be locally compact; this is proved by `limit_locallyCompactSpace_endpoint` (E is homeomorphic to an open subset of a compact set).
   - The uniqueness argument does not rely on a T2 assumption on `Measure E`, and the action-independent topology is used exactly as described. Correct.
5. **Angular rigidity.** `angularRigidity … D νs hνs_rev hνs_flow hνs_base ⟨C, hC_mem⟩ (hβ_eq_C ▸ hβ_end) |>.2 hC` gives `νs = unnormalizedLiouville g`. Pushing back by `radial g r`, with `radialMap_inverse`, gives the cluster value. This matches paper line 199. Correct.
6. **Subsequence argument for the full sequence.** `tendsto_of_subseq_tendsto`: every subsequence has a further subsequence converging to the single value, so the whole sequence converges. This is equivalent to node Step 4. Correct.

The expansion-v5 re-check note asked for a re-check of Step 3 if the statements of GE-P4.3 or GE-S4-diskBoundary changed before freezing. Both are now frozen (accepted and audited, respectively), the provider compiles against them (integration `lean` PASS), and their post-provider changes are import- or link-only. The note is discharged.

## GE-S5-diagonal: paper-level role versus the Lean statement

- **Paper.** GE-S5-diagonal (`diagonalSelection`) is the source of the input sequences: it constructs h_m and ν_m = w_{n(m)}ν_{γ_m} and establishes \eqref{eq:diagonal}. Lines 195–200 then use exactly those sequences.
- **Lean.** The frozen statement abstracts this away. It quantifies over any `h`, `ν`, `α` and `C` that satisfy the two simultaneous limits. The provider therefore never invokes `diagonalSelection`, and the checker reports it as `unused proof_inputs`.
- **Consequence.** This distinction is legitimate: the diagonal step is composed with this node by the consumer, GE-P5.3. Keeping GE-S5-diagonal as a blueprint proof input records the paper dependency but is not a Lean dependency.
- **Input status.** All direct proof inputs, including GE-S5-diagonal and GE-P4.3, have status accepted, audited, or are checked definitions (table in the brief).

## External stub closure

The label is conditional on exactly GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking and GE-X-symplecticReturn. All four are `external: true` and among the node's transitive blueprint inputs, and each has a statement-review PASS recorded:

| Stub | Statement review |
| --- | --- |
| GE-X-liouville | ctx_9fbe9b5a20d1 |
| GE-X-morseIndex | ctx_3014a426f9a7 |
| GE-X-morseTracking | ctx_5a844ccc4a16 |
| GE-X-symplecticReturn | ctx_3541524a39d7, after two FAILs |

I also traced the Lean import closure of the frozen modules (a Python BFS over `import GrassmannianYangyang…` lines):

| Frozen module | Stubs reached |
| --- | --- |
| `EmptyInteriorOfNonnegativeEuler` | ExternalLiouville, MorseIndex |
| `AngularRigidity` | ExternalLiouville, ExternalMorseTracking |
| `Lemma21` | ExternalLiouville |
| `EndpointCurrentContinuity` | ExternalMorseTracking |
| `EndpointCurrentRadon` | ExternalMorseTracking |
| `IntersectionFundamentalDomain` | none |
| `PoincareDiskBoundary` | none |
| `DiagonalMeasureLimit` (overall) | {liouville, morseIndex, morseTracking} |
| `DiagonalSelection` | ExternalLiouville, ExternalMorseTracking, ExternalSymplecticReturn |

- **Morse index stub.** It enters only through GE-S6-empty: emptiness of the interior when χ ≥ 0, whose provider `ConjugateDirectionIffNegativeIndex` imports `Frozen.Paper.MorseIndex`. I read the frozen `External.MorseIndex` definition. For a two-dimensional M, a unit-speed geodesic, a parallel orthonormal frame and bounded continuous C_ij equal to the curvature on [a,b], it states: a time t∈(a,b) is conjugate to a if and only if some V ∈ W^{1,2}_0((a,b))² has a negative index form. This matches the node statement and the cited PSU Thm. 3.7.18.
- **Other `sorry`.** The provider contains no `sorry` (grep), and the checker reports `proved` with exactly these stubs.

**S1 (note, not a finding against PASS).** GE-X-symplecticReturn reaches GE-S5-limit only through the blueprint edge to the unused GE-S5-diagonal. The Lean proof's own import closure needs only {liouville, morseIndex, morseTracking}. The four-stub label is therefore a conservative superset and is correct by the checker's definition. If the coordinator records GE-S5-diagonal as a paper cross-reference instead of a `proof_input`, the label would shrink to three stubs. That decision is the coordinator's.

## Nits

- **N1.** The node's Open issues `[note]` is stale. It says GE-S4-diskBoundary still needs a statement review and that GE-P4.3 is under statement review; both are now frozen (audited and accepted, respectively).
- **N2.** The provider duplicates `inducedEndpointAction` and the local-compactness argument for E as private `limitInducedAction` and `limit_locallyCompactSpace_endpoint`, instead of sharing them with the Proposition53 provider. This is API duplication only.
- **N3.** The Lean correspondence section says "conditional on the frozen upstream theorem inputs" but does not name the external stubs.

## Not checked

- I did not run a Lake build, a compile or an axiom audit. I relied on integration-manifest `lean: proved` at b22bf3447, plus the absence of any Lean or node change through the candidate.
- I did not re-review the statement fidelity of the four external stubs against their cited sources beyond reading `External.MorseIndex` and the `externalLiouville` signature. I relied on their recorded statement PASS reviews.
- I did not re-review the statements of the upstream input nodes (GE-L2.1, GE-L4.1, GE-P4.3, GE-S4-*, GE-S6-empty). They are accepted or audited. Their use here is checked by the build and by my reading of the clauses cited above.
- I did not read the full bodies of `lemma21WeakLimitsClosedGraph`, `endpointCurrentRadon` or `angularRigidity` beyond what their use in the provider requires.
