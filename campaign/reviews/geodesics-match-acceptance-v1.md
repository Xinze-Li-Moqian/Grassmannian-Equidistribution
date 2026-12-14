# geodesics: GE-S5-match acceptance review v1

- Reviewer identity: `ctx_c3d91f33db87` (Dispatch); Orca session `orca_session_id:f864068c-cc68-4600-ba21-a8015abee5fd`, Task `task_9e3195a5a4fd`. Agent/model/effort: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the geodesics package and contributed no proof text, scratch or compiler experiments.
- Date: 2026-12-14.
- Candidate: `46523572dbf65a81b4af8a970fdbc285378f2354` (branch formalize-thm11; its own change is the integration manifest only). The manifest was generated at `bd78753b122581384caca0b7223398cfa440c88f`; the Lean and node files are identical at both commits (same sha256 below as in the manifest).

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S5-match | **PASS** (unconditional; no external stubs) |

## File hashes

Computed by `campaign_ops.py receipt-hashes --commit 46523572dbf65a81b4af8a970fdbc285378f2354 ...`:

| sha256 | path |
| --- | --- |
| 41aa57b87e22f22ad0c6e22150937251658ae4080abb755407888954399ace8b | blueprint/nodes/GE-S5-match.md |
| 6b57f0c64fbc8119186b321ac55d7d256d991b20f585c4e26f5bf1149373c92d | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MatchClass.lean |
| 0c4cf85426fc07b1572aae92e84e8fce0a336b52fda886ae535a48eda901736a | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MatchClass.lean |
| e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123 | paper/sections/05-selection.tex |
| c5e85ad38a2842e73b20ba4ba403ca64373547367290544983bb76ac5a0d03cd | campaign/evidence/geodesics-match-integration.json |
| 253cb7de3ce73e4a54d8452b66c67d24a47b38bc661507ee1a21ff82a655490c | formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean |

## Mechanical receipts (rerun, not repeated beyond this)

- `check_blueprint.py --root ../blueprint --lean GE-S5-match` run from the formalization_Yangyang directory: exit 0, `OK   GE-S5-match: proved` (log `formalization_Yangyang/.lake/logs/accept-match-lean.log`). No "conditional on external stub(s)" clause; the manifest's `conditional_on` is `{}`. (A first run from the repository root exited 1 with "module file(s) not found" because the lake project is the formalization_Yangyang directory; that was an invocation error of mine, not a package fault.)
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/geodesics-match-expansion-v1.md ../campaign/evidence/geodesics-match-integration.json`: `OK check-names: 2 file(s), 16 distinct name(s), 16 found in sources, 0 by Lean probe, 0 unresolved`.
- History (`git log` of the node, frozen and provider files): statement review published 87fb2a9fd, freeze be962b38c (2026-12-13 20:21:59), expansion 911ca5ace/cc323321c, provider first added bc92f3b31 (2026-12-14 03:31:47), link bd78753b1. The provider postdates the freeze; the frozen module's only changes since the freeze are the provider import and body link (manifest `freeze-to-current`).

## Source fidelity of the frozen statement

Source: `lem:nondegenerate`, paper/sections/05-selection.tex, first sentence: "For every $g\in\mathcal O$, each nontrivial free homotopy class has a unique closed geodesic up to reparametrization." The uniqueness argument is the paragraph "Two geodesic representatives have the same length ... equality of lengths fixes the traversal multiplicity." The nondegeneracy half belongs to other nodes (GE-S5-periodic etc.), so the inventory item I-S5-match covers only existence-plus-uniqueness.

Frozen `GrassmannianYangyang.matchClass`: for `hg : g ∈ interior {k | NoConjugatePoints k}` and `hd : δ ≠ 1`, there is `γ : MarkedOrbit g` with `g.represents δ γ` such that every `β` with `Represents g δ β` has `γ.period = β.period` and some `s` with `geodesicFlow g s β.point = γ.point ∨ geodesicFlow g s β.point = reversal g γ.point`.

1. `O = int N`: matches `interior {k | NoConjugatePoints k}` in the smooth topology of `SmoothMetric`. Agrees.
2. "nontrivial free homotopy class": `δ ≠ 1` in `FundamentalGroup M o`. `g.represents δ γ` is `HasMonodromy proj δ (traversal γ)`, i.e. some lift runs from x to δ·x with x arbitrary (Loop.lean:25, docstring "the oriented free homotopy class indexed by the conjugacy class of δ"), so it depends only on the conjugacy class; `Represents` adds δ⁻¹, giving the unoriented class required by the conventions ("Classes are unoriented"). Agrees. The witness is given with the oriented `g.represents δ γ`, which is stronger than needed and harmless.
3. "unique closed geodesic up to reparametrization", with multiplicity: `MarkedOrbit` is a periodic trajectory (point, marked period). Equal marked periods plus `β.point` lying on the flow orbit of `γ.point` or of its reversal determine β up to time shift and reversal, including the traversal multiplicity (iterates carry their marked period, "marked periods retain powers"). That is exactly "up to reparametrization" for unit-speed closed geodesics. Agrees.
4. Reversal direction: if β is γ reversed, `β.point = reversal(φ_t γ.point)`, so `φ_t β.point = reversal γ.point` because `φ_s ∘ reversal = reversal ∘ φ_{-s}`; the disjunct has the right form.
5. Existence is part of the statement (∃ γ). Agrees with the source.

No vacuity: `Represents` and `NoConjugatePoints` are the audited/accepted definitions used package-wide; the conclusion is not trivially satisfiable (it fixes the period and the orbit).

## Cited frozen inputs: exact cases used

- `GrassmannianYangyang.classMinimizer` (GE-S5-exist, accepted): used only for `∃ γ, g.represents δ γ ∧ _`; its minimality conjunct is discarded. Exact case: `hd`.
- `GrassmannianYangyang.sameTrace` (GE-S5-shrink, accepted): invoked as `sameTrace g δ hg hd γ β (Or.inl hγ) hβ`, giving `γ.period = β.period ∧ range (g.traversal γ) = range (g.traversal β)`. Exactly the case used in node Step 1.
- Properties attributed to frozen definitions follow from their bodies: `traversal γ s = base (flow (s * period) point)` (FreeClass.lean:34), so 1-periodicity follows from `β.apply_period` and `Flow.map_add`; `geodesic_unit` (Geodesic.lean:52) identifies `base (flow t z)` with the geodesic, which with `riemannianExp_smul` gives `exp_x(t v)`; `reversal = g.reverse` is fibre negation, so `Or.inr rfl` with `w = -v` is definitional.

## Mathematical route (node proof vs. provider)

| Node step | Provider | Judgment |
| --- | --- | --- |
| 1. γ from GE-S5-exist; period and range equality from GE-S5-shrink; reduce ranges to one period | `classMinimizer`, `sameTrace`, `exists_time_in_period` (uses `Int.fract` and 1-periodicity) | Correct; s lands in `Icc 0 β.period`. |
| 2. tⱼ → 0, tⱼ>0; sⱼ ∈ [0,T] with d(sⱼ)=c(tⱼ); compact subsequence sⱼ→s; d(s)=x | `a n = period/(n+2)`, `choose`, `isCompact_Icc.tendsto_subseq`, `tendsto_nhds_unique` | Correct. The node's remark that s=T is allowed is reflected in `Icc`; the flow is complete, so both sides of s exist. |
| 3. Both tⱼc′(0) and (sⱼ−s)d′(s) eventually in the injectivity domain at x; equal images give equal vectors; norms give w=±v | `eq_or_reversal_of_meet`: `isLocalDiffeomorphAt_riemannianExp_zero`, `localInverse_left_inv`, norm comparison, `smul_right_injective` with `a n ≠ 0` | Correct. Only aⱼ≠0 is needed (the node's "|sⱼ−s|=tⱼ>0" is a consequence, not a hypothesis). Works with multiple visits, since no branch is selected. |
| 4. Shift by s, possibly reverse; equal periods fix multiplicity | conclusion `q = p ∨ q = reversal p` with `q = φ_s β.point`; `hperiod` | Correct. Geodesic-equation uniqueness is implicit in the flow being a function of the unit vector. |

The route differs from the paper's (paper: transversality of self-intersections, then matching at a regular point; node/provider: accumulating meetings at one normal chart). It proves the same statement with fewer inputs and is recorded in the node's open-issues note. Acceptable; it is a simplification, not a gap.

## API and quality

- The provider is native (no `Paper.Section05.*` import), uses three short private helpers with tight `omit` lists, and the frozen module is a one-line forward. Reasonable.
- The node's "Lean correspondence" accurately describes the provider and cites the reference library lemmas as source-only.

## Findings

No blocking findings.

- [nit] The node's `## Statement` opens with proof-shaped prose ("If the traces agree, compare short meetings ... Equal length fixes multiplicity."); only the second paragraph is the claim. This passed statement review and does not change the frozen Lean; consider moving the first paragraph to the proof on a future revision.
- [nit] The manifest's import-closure note says the frozen and provider MatchClass modules are not imported by the root `GrassmannianYangyang`; coverage by the full build/axiom check depends on that check enumerating node modules, as the note says. Worth adding to the root when convenient.
- [nit] Node Step 3's claim "|sⱼ−s|=tⱼ>0" is stated as a consequence; the Lean argument needs only tⱼ≠0. Consistent; no change needed.

## Not checked

- I did not run `lake build`, the full build or the axiom audit (`remote_verify.py`); I relied on `check_blueprint.py --lean` (proved) and the integration manifest at bd78753b1.
- I did not re-review GE-S5-exist, GE-S5-shrink or the GE-D1/GE-D5 definitions beyond reading the frozen bodies used here; they are accepted/audited.
- I did not compare with the overleaf source copy (`overleaf/sections/05-selection.tex`); I read `paper/sections/05-selection.tex` at the hash above.
- Other geodesics nodes not assigned here (including the nondegeneracy half of `lem:nondegenerate`) were not reviewed.
