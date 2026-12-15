# Acceptance review: GE-X-morse-TightRetraction v1

## Reviewer and scope

- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. Task task_3dc09e679579, Dispatch ctx_952fdeeef653, terminal structworker_ed31ef3f-5af8-4864-91c9-b25a3347dcef. I authored nothing in the literature package.
- Assigning lead: Lead 20, task_aa588855d3bf / ctx_f5bc6a82cb69, Run run_6628a0ae5ad8. The copy goes to the paper coordinator Run run:run_cef001381d97.
- Scope: unconditional acceptance of GE-X-morse-TightRetraction, interface version 1. The candidate is 6e66fabbb6555089eb32f8ba99c6c347a6278194 on formalize-thm11, and the scoped integration manifest is `campaign/reviews/literature-integration-GE-X-morse-TightRetraction.json` (commit 7bb5245f44e7e8415bb1b0444fc94e0d0e1afda2, verdict PASS). At review time HEAD was 146b08143. The one commit after the candidate (TightFourPoint, Lead 19) changes none of the files listed below.

## Verdict

**GE-X-morse-TightRetraction: PASS (unconditional).** The node depends on no external stubs (`conditional_on: {}`).

Proposed Review-log line (the coordinator writes it, as the Task directs):
`- 2026-12-14 | reviewer: ctx_952fdeeef653 | scope: acceptance | verdict: pass | campaign/reviews/lead-20-tight-retraction-acceptance.md`

## Reviewed bytes

```text
commit 6e66fabbb6555089eb32f8ba99c6c347a6278194
sha256 ed9ce43ba64ac4cf16c58d418432df109c93aec167ef01286823e503e5b9b18f  blueprint/nodes/GE-X-morse-TightRetraction.md
sha256 d4ef18ecec0d805da5d678301e8095ad0b352de2c073f2b521cc7b6106f32d17  blueprint/nodes/GE-X-morse-TightFunction.md
sha256 0da05ac098be6834f9711d15d652a5034456e8135e32c37fee055f65e42ddad8  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/TightRetraction.lean
sha256 bab5836af8b62b05375b731670dd34e59bd374b4f1538af0082f7d1a988c8619  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightRetraction.lean
sha256 72808953360cf52ad1dedf8f87d0478201fa53f594a18709faa84649ca2cb583  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightFunction.lean
sha256 8d333e1e438a8e42c3c3f0edef5d51dfa5b00bba0d8997ffb8a6fdf025d7ecdd  campaign/reviews/literature-integration-GE-X-morse-TightRetraction.json
(computed by: campaign_ops.py receipt-hashes --commit 6e66fabbb6555089eb32f8ba99c6c347a6278194 blueprint/nodes/GE-X-morse-TightRetraction.md blueprint/nodes/GE-X-morse-TightFunction.md formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/TightRetraction.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightRetraction.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightFunction.lean campaign/reviews/literature-integration-GE-X-morse-TightRetraction.json)
```

Uncommitted sources I read:
- Lang, arXiv:1107.5971v2, downloaded from arxiv.org into scratch. The PDF's sha256 is `16182eee9f66186ff3a71df1aef15211bdc349a44e7b41fa98986acc96a68663` (`shasum -a 256`). This host has no `pdftotext`, so I read §3, pp. 10–11, from a text extraction already in my session scratch. Its header (title, author, dates) matches the PDF I downloaded. I did not re-extract it from that PDF myself.
- AFP `.lake/logs/lead8-Bonk_Schramm_Extension.thy`, lines 1290–1320. The file's sha256 is `1a0baf6a0a30fd5436e24e2134634c6ca11375ef6a2e7fee4d839a04977c2ea0` (`shasum -a 256`). It sits at the repository root `.lake/logs/`, not under `formalization_Yangyang/.lake/logs/`.

## Mechanical evidence reused, not repeated

- Manifest checks: `lean` reports `"GE-X-morse-TightRetraction": "proved"`. Fingerprint recorded = live = `n1:00000000da319b4f`. Holes, quality (with linters), joint-import, import-closure, freeze-to-current, review-chronology, provider-chronology, file-hashes and config-pins all PASS.
- `formalization_Yangyang/.lake/logs/integration-literature/20261215T034215Z/blueprint.err` ends with `OK   GE-X-morse-TightRetraction: proved`.
- `formalization_Yangyang/.lake/logs/lead-20-link-preview.log`: `'GrassmannianYangyang.Hyperbolic.existsTightRetraction' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- I ran no Lean.

## Findings

### 1. Source fidelity against Lang, Proposition 3.1: pass

Lang (p. 10) defines ∆(X) = {f : f(x)+f(y) ≥ d(x,y)} on a non-empty metric space. E(X) is the set of minimal elements, characterised by (3.1), f(x) = sup_y (d(x,y) − f(y)). Proposition 3.1 gives p : ∆(X) → E(X) with (1) p(f) ≤ f, hence p(f) = f on E(X), and (2) ‖p(f) − p(g)‖∞ ≤ ‖f − g‖∞.

The frozen statement compares to Lang as follows:
- **Domain.** The local `A` is ∆(X) exactly. `[Nonempty X]` is Lang's standing assumption. `P` is total on `X → ℝ`, but the theorem only asserts properties on admissible inputs. This matches the Conventions ("single choice on the whole admissible cone").
- **Image in E(X).** `IsTightFunction` is the conjunction of ∆ and (3.1), which is Lang's characterisation of E(X). That frozen definition was statement-reviewed separately.
- **Fixed points.** `IsTightFunction f → P f = f` is the "hence" clause of (1).
- **Nonexpansiveness.** Lang's (2) allows ∞ on the right. The Lean statement quantifies over every finite real `r` with a pointwise bound. When the sup norm is finite this is equivalent to (2). When it is infinite, Lang's (2) is vacuous. Every quantifier is universal at the correct position, and there is a single `P` for all `f, g, r`.
- **Omission (note, not blocking).** The inequality `P f ≤ f` from (1) is not exported. The statement is a sub-conjunction of Lang's proposition, so it is faithful but weaker. The statement review accepted it, and the node has no consumers. If a later consumer needs `P f ≤ f`, it needs a new interface version. The private lemmas already prove `retract f ≤ averagedIterate f 0 = f`, so adding it would be cheap.

### 2. Construction follows Dress's average as given by Lang: pass

| Lang | Provider (private) |
| --- | --- |
| f*(x) = sup_z (d(x,z) − f(z)) | `dual f x := ⨆ y, dist x y - f y`. This is definitionally the supremum in `IsTightFunction`, so `change` closes the gap. |
| q(f) = ½(f + f*) | `averageDual f x := (f x + dual f x) / 2` |
| qⁿ(f), decreasing | `averagedIterate`, `averagedIterate_antitone` (via `antitone_nat_of_succ_le`) |
| p(f) = pointwise limit | `retract f x := ⨅ n, averagedIterate f n x` |

For a decreasing sequence bounded below by 0 (`retract_le_iterate` uses the diagonal d(x,x) = 0 ≤ 2fₙ(x)), the infimum equals Lang's pointwise limit. The node records this in its `[filled]` open issue.

### 3. Dual lemmas and finiteness of the real `⨆`: pass

`dual_term_le` proves `BddAbove` with bound `f x`, so `le_ciSup` is used legitimately and the junk value of `⨆` on unbounded families never enters. `ciSup_le` in `dual_le_self` and `dual_le_add` needs `Nonempty X`, which those lemmas assume. `dual_le_add` (g y − f y ≤ r ⇒ f* ≤ g* + r) is Lang's inequality g*(x) ≤ f*(x) + ‖f − g‖∞, with the roles named the other way round. Taking r = 0 gives order reversal.

### 4. Averaging (Lang's q): pass

- `averageDual_admissible` combines f*(x) + f(y) ≥ d and f(x) + f*(y) ≥ d (the latter through `dist_comm`), as Lang does.
- `averageDual_le_self` is f* ≤ f.
- `averageDual_nonexpansive` derives both one-sided bounds from `dual_le_add`, which is Lang's ½‖f − g‖ + ½‖f* − g*‖.

### 5. The two-infimum argument for admissibility of the limit: pass

Lang says only "Clearly p(f) ∈ ∆(X)". `retract_admissible` proves d(x,y) ≤ fₙ(x) + fₘ(y) at the index max(n,m) and uses antitonicity. It then takes `le_ciInf` first over n with m fixed, and then over m. Each `le_ciInf` needs only `Nonempty ℕ`. The `ciInf_le` steps go through `retract_le_iterate`, which supplies the lower bound 0. This argument is correct.

### 6. Dual fixed point: pass

Lang bounds 0 ≤ p − p* ≤ qⁿ − qⁿ* = 2(qⁿ − qⁿ⁺¹) → 0. The provider avoids limits:
- P ≤ fₙ, so fₙ* ≤ P* (`dual_le_add` with r = 0 and `retract_admissible` for the bounded supremum).
- P ≤ fₙ₊₁ = (fₙ + fₙ*)/2, which gives 2P − P* ≤ fₙ for every n.
- `le_ciInf` gives 2P − P* ≤ P, that is, P ≤ P*.
- With `dual_le_self`, P* ≤ P, and `le_antisymm` gives the equation in (3.1).

This is the same estimate as Lang's, with the limit replaced by an infimum. It is correct.

### 7. Fixing tight functions: pass

For tight f, `averageDual f = f` and so every iterate is f. The infimum of a constant sequence is f (`simp` with `ciInf_const`). This route differs from Lang's minimality argument, but both are valid. It needs no `Nonempty`.

### 8. Preservation of finite uniform bounds: pass

`retract_nonexpansive` carries |fₙ − gₙ| ≤ r through every n by induction, with admissibility of both iterates at each step. Then P f(x) − r ≤ gₙ(x) for every n, so `le_ciInf` gives P f(x) − r ≤ P g(x). Applying this symmetrically gives the absolute-value bound. The bound holds for every real r: a negative r makes the hypothesis unsatisfiable.

### 9. Distinction from the AFP extension transfer: pass, with a wording note

The AFP's `Morse_Gromov_theorem'` (lines 1300–1316 of the local `.thy`) transfers the Morse bound through `to_Bonk_Schramm_extension`. That map is an isometric embedding into the Bonk–Schramm extension, interpreted as `Gromov_hyperbolic_space_geodesic` with the same `deltaG`. The AFP never forms a tight span. (names-exception: Isabelle identifiers, not Lean names.)

The provider's docstring separates the two correctly: "The tight span supplies the ambient extension for the variant of the quantitative Morse lemma …". The link request also does: "the tight-span substitute for the Bonk–Schramm extension". The node's Statement prose ("This is the tight-span construction used to supply the ambient extension for the AFP's Morse_Gromov_theorem'") and its Proof outline are looser. They could be read as saying the AFP uses the tight span. This is non-blocking because it is explanatory prose and not part of the statement. A future edit could read "used by this project in place of the AFP's Bonk–Schramm extension".

### 10. Module API: pass

- The frozen module keeps the frozen type byte for byte (the diff from freeze ab267020d is the added import and the term `:= GrassmannianYangyang.Library.Hyperbolic.existsTightRetraction`).
- The provider exports only `existsTightRetraction`. All helpers are `private`, so nothing leaks under the Library.Hyperbolic namespace.
- Imports are minimal: the frozen `TightFunction` plus `Mathlib.Tactic.Linarith`.
- Not imported by the root `GrassmannianYangyang` (manifest note), as with the other nodes not yet consumed. Integration is left to the coordinator.

### 11. Provider-after-freeze chronology: pass

From `git log` on the node, frozen and provider files:
- freeze `ab267020d` (2026-12-14 21:55:49 −0500)
- expansion review `1b127b0c8` (22:03)
- provider added `52538df2a` (22:32)
- universe-binder fix `225a577fb` (22:34)
- link `7bb5245f4` (22:42)

`git merge-base --is-ancestor ab267020d 52538df2a` succeeded. The statement review (ede21867f) precedes the freeze.

## Not checked

- I did not rebuild or recompute axioms, and relied on the manifest and the link-preview log.
- I did not run a full build or a full-project axiom audit (remote_verify.py).
- I did not check whether a future consumer of this node needs `P f ≤ f` or a 1-Lipschitz form on ∆₁(X).
- I did not re-extract Lang's text from the downloaded PDF (see Reviewed bytes).
- I did not review Dress's original [12, §1.9].
