# lead1-theorem14-acceptance-v1: acceptance review of GE-T1.4

- Reviewer: Dispatch `ctx_2ca4b1e092dd`, Task `task_1fe12c0e6910`, Orca session `orca_session_id:36958fd3-1ad2-4c60-9b73-8503489fcaa0`, terminal handle `structworker_8702bd01-1020-4a98-ad09-cd41dbde5d3d`. Agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance. I authored nothing in package `main`. I made no proof contribution, wrote no scratch and ran no compiler or Lake build.
- Assigning lead: Lead 1, through the Task. Independent copy target: intake `dispatch:ctx_6b3063b291d6`, with fallback to the paper coordinator Run `run:run_cef001381d97`.
- Date: 2026-12-14. Scope: acceptance. Constitutional node, interface version 1, eighth sole node in the chain ordered by msg_61646581086b.
- Candidate commit: `ae1d865c78e06618dab5022178c4e348499fc150` on `formalize-thm11`. Before I appended the Review log line, the working-tree copy of `blueprint/nodes/GE-T1.4.md` matched the candidate blob (`git status` reported it clean).

## Candidate hashes

Pasted from `campaign_ops.py receipt-hashes --commit ae1d865c78e06618dab5022178c4e348499fc150 ...`:

```
sha256 9501da94cd47c6b5dbbae42280d2c2b8acdda7a466511f8ac36b8cc928cc2b18  blueprint/nodes/GE-T1.4.md
sha256 72726d09bd823cf998786b9dac8d3473f737770de16b305e8fb34a281f82e287  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem14.lean
sha256 e39235e3dbfc9908251fdc4c6e277a036daa610de24355103a3fca431c4e5618  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Theorem14.lean
sha256 e89f58e732c29f78837c8f2fb99b651cf2f4c13a3da639277a7ee2d9fdefaf26  campaign/reviews/lead1-theorem14-integration.json
sha256 4ea79c9a8dda67953ec8719efb73da014475b87f2df80234e9053a4d22afafe6  campaign/reviews/main-T1.4-expansion-v1.md
sha256 ae828d99cdf6a239f121a070e66ffe509e9501a4f87cd026cd7590d2c77e0a88  campaign/reviews/constitutional-statement-A.md
sha256 066e5032b5e864e5bc58c024245bb1be61a9f7a533f7e3ee927d8a4099309656  campaign/reviews/constitutional-statement-B.md
sha256 f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex
sha256 87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
```

The node hash matches the brief's `9501da94cd47c6b5…`. At the freeze commit `4d31009c1`, the frozen module blob hashes to `27fd18600065f693c928e5d3c0c1e9c3096fe840cff3b884b8a8539f40095dcb` (`git show 4d31009c1:… | shasum -a 256`). This is the hash that constitutional statement review B records for `GE-T1.4`.

## Mechanical evidence reused (not repeated)

- Scoped integration `campaign/reviews/lead1-theorem14-integration.json` (schema `campaign-integration-manifest/v2`) was run at commit `040efa981e6c…`. Its verdict is PASS with `failed: []` and `build: false`, and it does not cover the other nodes of `main`. The candidate `ae1d865c7` differs from `040efa981` only in `campaign/checkpoints/lead-currents.md` and in that JSON (`git diff --stat`), so the evidence applies to the candidate.
- Checks I relied on: `status`, `node-gates`, `lean`, `fingerprints` (recorded = live = `n1:0000000035db2f95`), `importers` (GE-C1.2, GE-S6-O and GE-T1.1 keep their fingerprints), `freeze-to-current` (the frozen module changed only by "imports its provider" and "body links the provider"), `review-chronology` and `import-closure`.
- Saved log `formalization_Yangyang/.lake/logs/integration-main/20261214T194302Z/blueprint.err` reads: `OK   GE-T1.4: proved, conditional on external stub(s) GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); unused proof_inputs ['GE-S2-cont']`. The log also contains two WARN lines about constitutional launches `ctx_84c95408af2d` and `ctx_f584031e5540`. Neither of those is one of this node's statement reviewers (`ctx_9b788ceac6d7`, `ctx_848429e196ad`), and node-gates passed.
- I independently confirmed with `git diff 4d31009c1 ae1d865c7` on the frozen module that the only change since the freeze is `import GrassmannianYangyang.Provider.Paper.Theorem14` together with `by sorry` → `Provider.theorem14`. The statement text is byte-identical.

## Source correspondence (GE-T1.4): faithful

Source text (overleaf 113–120; paper 163–170 is identical except `m_g` for `\LiouvilleProb{g}`): "There is a residual subset of $\mathcal O$ such that for every metric $g$ in this subset there exists a sequence of geometrically distinct closed geodesics $\gamma_j$ with $\eta_{\gamma_j}\rightharpoonup m_g$."

Frozen conclusion: `∀ᶠ g : interior {g | NoConjugatePoints g} in residual (interior {g | NoConjugatePoints g}), ∃ γ : ℕ → MarkedOrbit g.val, Function.Injective (fun j ↦ baseProjection g.val '' (geodesicFlow g.val).orbit (γ j).point) ∧ Tendsto (fun j ↦ symmetrizedOrbit (reversal g.val) (γ j)) atTop (𝓝 (liouville g.val))`.

| Source element | Lean | Verdict |
| --- | --- | --- |
| $\mathcal O$, the smooth interior of metrics without conjugate points | `interior {g : SmoothMetric B M \| NoConjugatePoints g}` as a subtype | match |
| "residual subset of $\mathcal O$" | `∀ᶠ … in residual ↥O`. Residual in the subspace topology means the complement is meagre in O, as the Conventions require | match |
| closed geodesics $\gamma_j$ | `MarkedOrbit g = (geodesicFlow g).PeriodicTrajectory`: a nonstationary return with its full positive period. Iterates are allowed, and nothing requires primitivity | match. The source's "pass to primitive representatives" is optional, because η is invariant under iteration |
| geometrically distinct | the sets `baseProjection g '' orbit (γ j).point` are pairwise distinct. These are the images in M, which ignore orientation and iteration | match (Conventions: "distinct image sets in M") |
| $\eta_\gamma=\ell^{-1}\nu_\gamma$, symmetrized as in eq:orbital | `symmetrizedOrbit (reversal g) γ`: the equal mixture of the full-period probability and its reversal | match |
| $\rightharpoonup m_g$ | `Tendsto … (𝓝 (liouville g))` in the topology of `ProbabilityMeasure`. On a compact unit sphere this is weak convergence against continuous tests | match |
| surface hypotheses | `finrank ℝ B = 2`, smooth charted manifold, compact, T2, second countable, connected. There is no orientability binder, and `Nonempty M` follows from `ConnectedSpace` | match. No extra orientability or primitive-period assumption |

The source's Euler split matches the proof structure. paper/06-conclusion 3–16 handles χ ≥ 0, where O = ∅. paper/05-selection 205–225 handles χ < 0. The frozen statement is unconditional in χ, as the source theorem is.

## Proof route (provider `GrassmannianYangyang.Provider.theorem14`)

1. **Empty smooth-metric type.** `by_cases hne : Nonempty (SmoothMetric B M)`. In the negative case each `g : ↥O` gives `⟨g.val⟩`, a contradiction, so the goal holds by `Eventually.of_forall`. Correct.
2. **Nonnegative Euler characteristic.** When `¬ surfaceEuler B M < 0` (GE-D4-chi), `emptyInteriorOfNonnegativeEuler (not_lt.mp hχ)` (GE-S6-empty, with the same binders) gives O = ∅, and `g.property` contradicts it. Correct. This is the exact case the frozen input states (`0 ≤ surfaceEuler B M`).
3. **One fixed reference.** `obtain ⟨r⟩ := hne` picks an arbitrary smooth metric. The proof never assumes or uses r ∈ O, and it needs no witness in O and no global section. This matches the node's Step 1 and the `[filled]` Open issue.
4. **Weak probability metric.** The private lemma `exists_weak_metric` builds d(u,v) = Σ 2^{-(j+1)} |∫g_j du − ∫g_j dv| from a dense sequence in `C(Y,ℝ)`, normalized so that ‖g_j‖ ≤ 1. It proves joint continuity in the weak topology (`continuous_tsum` and `ProbabilityMeasure.continuous_integral_boundedContinuousFunction`), definiteness (through density and `FiniteMeasure.ext_of_forall_integral_eq`), symmetry and the triangle inequality. These are exactly the hypotheses `hc hz hs ht` of the frozen GE-S5-residual. The lemma does not prove that d metrizes the weak topology, and GE-S5-residual does not require that. Its convergence conclusion is stated in the weak topology itself. (On the compact space `ProbabilityMeasure (UnitSphere r)`, a continuous injective metric induces that topology anyway.) The node's phrase "choose a metric d inducing weak convergence" is therefore slightly stronger than what is used, but harmless. Correct.
5. **Relative residuality.** `residualApproximation r hχ d …` (GE-S5-residual, `χ < 0`: the exact case) returns `IsOpen (E n) ∧ Dense (E n)` in `↥O` for every n. `residual_of_dense_open` and `countable_iInter_mem` put `⋂ E n` in `residual ↥O`. The provider's `hres` set agrees syntactically with the `let E` of the frozen statement. Correct. The countable family consists of open dense sets relative to O.
6. **Pushing back to the actual sphere at a fixed metric.** At g ∈ ⋂ E n, GE-S5-residual gives `a` with `referenceOrbit r g (a n) → (liouville g).map (radial g r)`. By the Lean bodies, `referenceOrbit r g γ := (symmetrizedOrbit g.reverse γ).map (g.radial r)` (GE-D2-ref, `GrassmannianPorted/…/ReferenceOrbit.lean:26`) and `radial g r : UnitSphere g ≃ₜ UnitSphere r` with `invFun := r.radialMap g` (GE-D2-radial, `…/Radial.lean:96`). The private lemma `tendsto_of_tendsto_map_homeomorph` pushes forward along the single continuous map `e.symm`, with `e = radial g r` at this fixed g, and cancels with `map_map` and `map_id`. The result is `symmetrizedOrbit (reversal g) (a n) → liouville g` on `UnitSphere g`. Correct. This is the inverse-radial transport the node describes, and only one fixed metric is involved.
7. **Distinct images with convergence retained.** `distinctOrbitImages g.val hχ g.property a hlim` (GE-S5-distinct: `χ < 0`, `g ∈ O` and weak convergence to `liouville g` on the actual sphere, which are the exact hypotheses supplied) yields a `StrictMono k` with injective base images. The witness `γ j := a (k j)` keeps the limit through `hlim.comp hk_mono.tendsto_atTop`. Correct. This matches paper/05-selection 218–224 without passing to primitives.

### Role of each frozen input

| Input | Role in Lean | Status/remark |
| --- | --- | --- |
| GE-S6-empty | χ ≥ 0 ⇒ O = ∅ (step 2) | accepted. Exact case |
| GE-S5-residual | open dense E n and per-point convergence on the r-sphere (step 5–6) | accepted at `95a6203ce`, conditional on the same five stubs. Exact case χ < 0 |
| GE-S5-distinct | strictly increasing extraction with injective images (step 7) | audited. Exact case |
| GE-D4-chi | `surfaceEuler`: the case split | used |
| GE-D2-radial | `radial g r` as a homeomorphism (step 6) | used. The inverse property comes from the Lean body |
| GE-D2-ref | `referenceOrbit` unfolds definitionally to the pushforward (step 6) | used |
| GE-S2-cont | not used directly. The checker reports `unused proof_inputs ['GE-S2-cont']`. It enters only inside GE-S5-residual, whose provider uses `weakContinuityMeasures r` (`Provider/Paper/ResidualApproximation.lean:59`) and whose `proof_inputs` list GE-S2-cont | redundant entry, finding F-1 |

## Chronology

- The frozen module was last changed before the freeze at `58be8bcaa` (2026-12-13T15:20-05:00).
- The constitutional statement reviews B (`ctx_9b788ceac6d7`, launched 20:56:23Z) and A (`ctx_848429e196ad`, launched 20:56:14Z) were both recorded at `cb92b1094` (16:14:01-05:00). Both PASS GE-T1.4 (A line 123, B item 25).
- The freeze is `4d31009c1` (2026-12-13T16:21:44-05:00 = 21:21:44Z).
- The proof sketch (Steps 1–3 and the Open issue marked filled) was written at `a5c488030` (2026-12-13T17:14:43-05:00), after the freeze.
- Expansion review `ctx_432b17b6bead` launched at 2026-12-14T10:34:46Z on candidate `a5c48803…`. **Its verdict was returned** (final_result event in campaign/events.jsonl) at **10:39:16Z**, report sha256 `4ea79c9a…afe6`, and accepted at 10:39:35Z.
- The provider was introduced at `b88c2962a` (07:12:43-05:00 = 12:12:43Z). This was after the freeze and about 93 minutes after the expansion verdict was returned. **The same commit also appended the expansion Review log line** to the node, which is why the integration's `review-chronology` reports `verdict_commit: b88c2962a`.
- **Publication** of the expansion report file, the `sketched` status, the proof_inputs addition and the link from the frozen body to the provider happened at `7463a3764` (07:14:27-05:00 = 12:14:27Z). The published bytes hash to `4ea79c9a8dda…afe6`, identical to the hash in the returned verdict.
- GE-S5-residual was accepted at `95a6203ce` (14:42:27-05:00). The scoped integration ran at `040efa981` (19:46:34Z), and the candidate is `ae1d865c7`.

Conclusion: no provider or helper Lean predates the freeze, and the expansion verdict was returned before any provider Lean existed. The publication commit came after the provider commit, so for 104 seconds of history (`b88c2962a`) the node's expansion log line cited a report file not yet in the tree, while the status was still `statement-frozen` with a provider present. This is a record-keeping order issue, not a substantive one (finding F-2).

## Conditional stubs

GE-T1.4 is accepted as **conditional on exactly GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking and GE-X-symplecticReturn**, not as complete. Each of these nodes carries `external: true` in its frontmatter (checked by grep). The checker (saved log above) reports this exact list and no other `sorry`. The GE-T1.4 provider itself contains no `sorry`. All five stubs enter through GE-S5-residual, which was accepted with the same list. In this review I did not re-audit the source fidelity of the five stubs' frozen statements. I rely on the GE-S5-residual acceptance that covered them.

## Findings

- **F-1 (non-blocking, API/metadata).** `GE-S2-cont` stays in `proof_inputs`, but the Lean proof never uses it directly (the checker reports it as unused; expansion nit N-2 made the same point). The narrative in node Step 2 correctly attributes the continuity of mʳ to GE-S2-cont, but that argument lives inside GE-S5-residual. Suggestion: drop it from `proof_inputs` or mark the use as transitive. This does not affect correctness.
- **F-2 (non-blocking, provenance).** The expansion Review log line entered the node at `b88c2962a`, the provider commit, before the report it cites was published at `7463a3764`. The verdict itself predates the provider by about 93 minutes, as the event log shows, so the order of review before proof holds in substance.
- **F-3 (nit, wording).** Node Step 2 says "choose a metric d inducing weak convergence". The provider only constructs a continuous metric and never proves that it induces the topology. The frozen GE-S5-residual needs only continuity, so the proof is sound. The wording could say "a continuous metric".

No blocking finding.

## Verdict

- **GE-T1.4: PASS**, conditional on external stubs GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking and GE-X-symplecticReturn. Not complete.

## Not checked

- No Lean compilation, Lake build or axiom audit (I reused the scoped integration with `build: false`; the full build and axiom check remain with remote_verify).
- The internal proofs of GE-S5-residual, GE-S5-distinct and GE-S6-empty, and the source fidelity of the five external stubs, which other reviews accepted or audited.
- `paper/main.pdf` was not compared visually; only the `.tex` sources were compared.
- The other nodes of `main` (GE-S1-*, GE-T1.1, GE-T1.3), which the integration does not cover.
