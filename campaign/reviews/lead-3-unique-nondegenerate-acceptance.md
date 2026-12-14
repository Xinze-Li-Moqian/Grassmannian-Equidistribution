# Acceptance Review: GE-L5.2 (geodesics, v1)

## Provenance and Independence

- **Reviewer:** Antigravity / Gemini 4 Neon (Medium) / effort default; role reviewer, stage acceptance
- **Session / Task / Dispatch / Terminal:** orca_session_id:944b39ca-b468-456d-bd97-94784a5f690d / task_030be6979e3f / ctx_6c56a84d0760 / structworker_54c65caf-787e-444c-8aa0-4cee26a18f59
- **Source lead reference:** task_80c9e7134526 / ctx_f4d29d705b5e (Lead 3, run:run_6736d41a99ff)
- **Date:** 2026-12-14
- **Independence:** Fresh reviewer session; authored nothing in package geodesics and made no proof contribution. Package contributors recorded at launch were codex sessions only.

## Per-Node Verdict

- **GE-L5.2** (`GrassmannianYangyang.uniqueNondegenerate`, v1): **PASS** — accepted as **conditional on external stub GE-X-symplecticReturn** (proved modulo the cited result frozen as `by sorry`; not complete and not audited while this stub remains).

## Candidate Receipt (Committed Blobs)

All candidate blobs were verified at commit `4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d` via `campaign_ops.py receipt-hashes --commit 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d`:

| Path | Committed SHA256 at 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d |
| --- | --- |
| campaign/reviews/lead-3-unique-nondegenerate-integration.json | `fb448aeefb1347bad9a6c73dc87c1e56f56e4792c4386725ea36b0c0033fcbf4` |
| blueprint/nodes/GE-L5.2.md | `1e5ffacead007442229c9963795a4a070ed44be943a29176a6d89d6aa48f293a` |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean | `633c76319daae86d37b53638e3ec1471e361f9fdfb309d12761a6b66cec42734` |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueNondegenerate.lean | `884fb2d9c9eccebb19c444de79b81c0089e0ae0af1320f09423946bdb561273f` |

- `git diff 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d` on all four paths was empty prior to appending the acceptance verdict line to blueprint/nodes/GE-L5.2.md.
- The three node/Lean file hashes match the integration manifest (generated at commit `09a72ffae5c73c4b9518fc872a16b04a82c4d915`) byte-for-byte.
- Primary source paper/main.pdf matches the inventory hash (`f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`, reused from manifest row source-provenance).

## Reused Mechanical Evidence and Focused Checks

1. **Integration manifest (reused, not repeated):** campaign/reviews/lead-3-unique-nondegenerate-integration.json (schema campaign-integration-manifest/v2) reports overall verdict PASS. All active rows (status, node-gates, lean, fingerprints, importers, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes, config-pins) pass; integration-baseline and consumer-uses are SKIP with valid reasons. Live fingerprint of `GrassmannianYangyang.uniqueNondegenerate` is `n1:0000000042aea8c4` (matching recorded), and all three external importers (GE-S5-continue, GE-S5-move, GE-S5-variation) preserve their recorded fingerprints.
2. **Git chronology (verified directly via git log --stat):**
   - `df0cd0fa1`: statement candidate prepared
   - `35bbb86bc`: independent statement review published (ctx_859bf9102eea, PASS)
   - `e44349d96`: GE-L5.2 frozen
   - `9c8a27fa4` / `04a4b763a`: proof inputs switched to GE-S5-periodic and expansion written
   - `bb9c82fe7`: independent expansion review published (ctx_3878c0a90f0d, PASS)
   - `7d5e9e51f`: provider UniqueNondegenerate.lean first committed (strictly after freeze)
   - `bfc2bce16` / `09a72ffae`: sketched and linked to `GrassmannianYangyang.Provider.uniqueNondegenerate`
   - `4cad56eb5`: scoped integration manifest published
   Diff from freeze `e44349d96` to candidate `4cad56eb5` on Frozen/Paper/UniqueNondegenerate.lean adds only the private provider import and replaces `by sorry` with `Provider.uniqueNondegenerate g hg`.
3. **Focused single-process Lean probe (exit 0):** Log at formalization_Yangyang/.lake/logs/ge-l5-2-acceptance-probe.log verified the elaborated type of `GrassmannianYangyang.uniqueNondegenerate` and printed axioms:
   - `GrassmannianYangyang.matchClass`: `[propext, Classical.choice, Quot.sound]` (zero `sorryAx`)
   - `GrassmannianYangyang.periodicNondegenerate`: `[propext, sorryAx, Classical.choice, Quot.sound]`
   - `GrassmannianYangyang.uniqueNondegenerate`: `[propext, sorryAx, Classical.choice, Quot.sound]`
   - `GrassmannianYangyang.externalSymplecticReturn`: `[propext, sorryAx, Classical.choice, Quot.sound]`
4. **Blueprint name checks (from formalization_Yangyang with --root ../blueprint):**
   - blueprint/nodes/GE-L5.2.md: `OK ../blueprint/nodes/GE-L5.2.md: 4 name(s) resolved, 0 unresolved`
   - campaign/reviews/geodesics-periodic-expansion-v1.md: `OK ../campaign/reviews/geodesics-periodic-expansion-v1.md: 17 name(s) resolved, 0 unresolved`
   - campaign/reviews/geodesics-four-statement-v1.md: checker flagged 4 backticked non-declaration tokens (directory name, scoped namespace, Orca error code, and Orca message type); no unresolved Lean declaration names were found.

## Finding-by-Finding Review of GE-L5.2

### 1. Source Fidelity and Frozen Type

Inspected source passages paper/sections/05-selection.tex:27-95 (lem:nondegenerate) and overleaf/sections/05-selection.tex:3-4, 12-16, together with the elaborated type of `GrassmannianYangyang.uniqueNondegenerate` and input definitions `GrassmannianYangyang.Represents`, `GrassmannianYangyang.HasMultiplier`, `GrassmannianYangyang.MarkedOrbit`, and `GrassmannianYangyang.reversal`.

- **Interior metric domain and variant:** Hypothesis `hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` uses the smooth metric topology on `SmoothMetric B M` (scoped via MetricCInfty), matching the interior of the set of metrics without conjugate points. Dropping the standing assumption of negative Euler characteristic is explicitly declared as variant generalized in the node metadata, Statement, and Conventions, and is a sound strengthening of Lemma 5.2 because both proof inputs hold on any closed connected smooth surface.
- **Class uniqueness including inversion and marked periods:** The first conjunct quantifies over every basepoint `x : M` and every nontrivial `a : FundamentalGroup M x` (`a ≠ 1`), producing a `γ : MarkedOrbit g` with oriented `g.represents a γ` (which immediately implies unoriented `Represents g a γ`), and asserting that for every `β : MarkedOrbit g` with unoriented `Represents g a β` (`g.represents a β ∨ g.represents a⁻¹ β`), both `γ.period = β.period` (preserving marked traversal multiplicity, including powers) and `∃ s : ℝ, geodesicFlow g s β.point = γ.point ∨ geodesicFlow g s β.point = reversal g γ.point` (uniqueness up to time-shift reparametrization and orientation reversal). Matches paper/sections/05-selection.tex:28-29 and overleaf/sections/05-selection.tex:3-4, 13-14.
- **Nondegeneracy of every closed geodesic and every positive iterate:** The second conjunct quantifies over every `γ : MarkedOrbit g` and asserts both `g.NondegenerateReturn γ.point γ.period` and `∀ n : ℕ+, g.NondegenerateReturn (γ.iterate n).point (γ.iterate n).period`. Since `NondegenerateReturn p T` is `¬ g.HasMultiplier p T 1` and `γ.iterate n` is the `n`-fold iterate of `γ` for every positive integer `n : ℕ+`, this faithfully captures nondegeneracy modulo reparametrization for every closed geodesic and every positive iterate (paper/sections/05-selection.tex:29-30, overleaf/sections/05-selection.tex:14-15).
- **Consumer compatibility:** Directly supplies the nondegeneracy and uniqueness interface consumed by GE-S5-continue (`GrassmannianYangyang.orbitContinuation`), which also drops the Euler characteristic restriction.

### 2. Provider Assembly and Proof Route

Inspected formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueNondegenerate.lean (lines 1-37):

- Imports only the two accepted frozen proof inputs `GrassmannianYangyang.Frozen.Paper.MatchClass` (GE-S5-match) and `GrassmannianYangyang.Frozen.Paper.PeriodicNondegenerate` (GE-S5-periodic).
- First conjunct: `intro x a ha; exact matchClass g a hg ha` matches the frozen type of `GrassmannianYangyang.matchClass` verbatim, supplying existence, unoriented uniqueness up to shift and reversal, and equality of marked periods.
- Second conjunct: `intro γ; exact ⟨periodicNondegenerate g hg γ, fun n ↦ periodicNondegenerate g hg (γ.iterate n)⟩` applies `GrassmannianYangyang.periodicNondegenerate` directly to `γ` and directly to each positive iterate `γ.iterate n : MarkedOrbit g` (`n : ℕ+`), matching Steps 2-3 of blueprint/nodes/GE-L5.2.md without attempting any invalid implication from prime-period nondegeneracy.
- No extra axioms, no `sorry`, no unnamed instances, and clean API alignment.

### 3. Conditional External Stub Closure

- **Sole external stub:** **GE-X-symplecticReturn** (`GrassmannianYangyang.externalSymplecticReturn`, marked `external: true`, status statement-frozen, in package literature).
- **Path:** `GrassmannianYangyang.matchClass` is unconditional (depends only on `propext`, `Classical.choice`, `Quot.sound`). The sole `sorryAx` enters through `GrassmannianYangyang.periodicNondegenerate` (accepted conditional on GE-X-symplecticReturn alone in campaign/reviews/lead2-periodic-acceptance-v1.md, via GE-S5-periodicJacobi). Both the integration manifest (conditional_on and holes rows) and the focused axiom probe confirm no other stub or `sorry` is reached.
- **Stub fidelity:** Inspected blueprint/nodes/GE-X-symplecticReturn.md and formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean. The frozen stub states the cited Contreras, Annals 172 (2010), §2, pp. 766-767 construction faithfully (local transverse hypersurface with tangent space `ker λ_θ`, local return diffeomorphism `(P, Q)` with differentiable hitting time `δ`, preservation of `ω = dλ` by `D_0 P`, and the normal Jacobi-field identity `D_0 P(J(0), D_t J(0)) = (J(a), D_t J(a))`), without prime-period or genericity hypotheses and without bundling flow-box coordinates. It passed independent statement review v3 (ctx_3541524a39d7).

## What Was Not Checked

- Did not run a full Lake build, remote verification, or repeat the integration manifest's mechanical rows (`integration_check.py`, `quality_report.py`, importer checks).
- Did not re-audit the internal proof bodies of the already accepted upstream inputs GE-S5-match and GE-S5-periodic (relying on their accepted status, prior acceptance reviews, and the focused axiom probe).
- Did not reopen the external Contreras (2010) PDF file directly (relying on the verbatim quotation, SHA256 record, and passed v3 statement review in blueprint/nodes/GE-X-symplecticReturn.md).
- Left this report and the appended Review log line in blueprint/nodes/GE-L5.2.md uncommitted in the working tree for coordinator/intake integration.
