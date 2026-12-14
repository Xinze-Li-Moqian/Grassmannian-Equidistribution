# GE-L3.3 acceptance review (Lead 2), v1

- Reviewer: Dispatch `ctx_ef3813143c30`, Task `task_bff83aa27e35`; Orca session `orca_session_id:27176443-9118-4c05-8bc5-a6865da84417`; terminal handle `$ORCA_TERMINAL_HANDLE` = `structworker_e2e5449e-50e9-4765-a423-6e81dc5ff02b` (not a `term_…` handle, so the verdict line uses the Dispatch id). Agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the analytic package or its stubs.
- Scope: acceptance of GE-L3.3 (package analytic).
- Candidate: `d8a8b6e8ec48d757ec4af9279a4ec6da5d1bb66a`. Integration PASS at `99432a0a798db72b00c3ecd4c46842073ecafb0a`. The main checkout HEAD was `bb5fb26b04efa169d281d5e739c93bf4318b536f` when I wrote this; the files I reviewed are unchanged from the candidate (hashes below).

## Hashes (computed with `git show d8a8b6e8ec48:<path> | shasum -a 256`)

| File | sha256 |
| --- | --- |
| `blueprint/nodes/GE-L3.3.md` | 5f511f709d63560816d4e21d36e6b954f1e307a6f6da20769d12eeac6f47bbe2 |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticBound.lean` | 05d07173b01119346c21b48087d1b75f01f23b9fcce01214b6984a1f4cab3bc8 |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticBound.lean` | 407919c0415820c1fe90dfa1d36da9c69d6a818d997e3523d0f851513f39e62f |
| `campaign/reviews/lead2-l33-integration-v1.json` | 2fa828e8285f74ae3d96a1b982073a8113162585bf0aae470ee736ed6d8a43ba |

These match the integration manifest's `file-hashes` entries and the brief.

## Commands run

- `check_blueprint.py --root ../blueprint --lean GE-L3.3`, run from `formalization_Yangyang`. Exit code 0. Log: `formalization_Yangyang/.lake/logs/l33-acceptance-check.log`. The output line was: `OK   GE-L3.3: proved, conditional on external stub(s) GE-X-swCriterion, GE-X-swOperator (proved modulo cited results frozen as `by sorry`; not complete)`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead2-l33-integration-v1.json` printed `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.

## Conditional stubs

GE-L3.3 is accepted only as conditional on **GE-X-swCriterion** and **GE-X-swOperator**. It is not complete, and it cannot be audited while either stub remains.

- **GE-X-swCriterion** (`externalWaveCriterion`, `external: true`). This is Strohmaier–Witten Prop. B.1/B.2, the bounded Fourier-sequence criterion. It is the "[SW, Proposition B.2]" that the source proof cites (paper/sections/03-conjugate-points.tex:142–145). The frozen Lean states B.1 ⇔ B.2 as follows:
  - for a functional of finite order on each compact set;
  - with an open positively conic Γ that excludes 0;
  - with uniformly bounded `v n` that agree with u on W;
  - with the bound |y|ⁿ‖v̂ₙ(y)‖ ≤ C(C(n+1))ⁿ, using the negative phase `exp(-i⟨x,y⟩)` and the factor (2π)^(-d/2).

  This matches the quoted proposition and its conventions.
- **GE-X-swOperator** (`externalWaveOperator`, `external: true`). This is the analytic operator rule WF_a(u) ⊆ WF_a(f) ∪ char(P) from SW App. C. The source proof uses it as "analytic elliptic regularity for X" (line 151). The Lean form writes P as a sum of a_i times words of constant directional derivatives with analytic a_i. Its conclusion is either membership in WF_A(w) or vanishing of the principal symbol ∑_{|v_i|=m} a_i(p)∏ i⟨ξ,d⟩. This is the cited statement.
- The checker run above finds no other `sorry` on the dependency path. The integration `holes` check also reports no sorry, admit or axiom outside frozen stubs.

## Findings, compared with the source

1. **Hypothesis (Xu=0 and positive modes with bounded coefficients).** The source is overleaf/sections/03-conjugate-points.tex:74–90 and paper/sections/03-conjugate-points.tex:88–103. `Expansion u none` gives the following:
   - `IsDistribution` via `(verticalModes g o u).1`;
   - `WeakFirstIntegral` (Xu=0);
   - in every analytic `AngularFrame`, measurable coefficients a_k with the frequency shifted by one (k+1 ≥ 1);
   - on each compact K ⊆ c.U, an a.e. bound uniform in k;
   - weak convergence of partial sums on smooth tests supported in the chart, paired against the Liouville measure.

   This is faithful. `none` imposes no common bound across patches, as in the source. **No finding.**
2. **Wavefront conclusion (eq:wavefront).** For every chart c, every chart reading v with `lawOn`, and every wavefront pair (c.chart z, ξ), `Pos` gives ⟪ξ, chart velocity of the flow⟫ = 0, which is ξ(X)=0. It also gives ⟪ξ, L(0,1)⟫ > 0, which is ξ(V)>0 with V=∂θ. Charts cover S_gM, so this is the invariant inclusion read chart by chart. The conventions note that the density and pushforward readings have the same WF_A. The third conjunct, positivity of the transported covector on V for all t and all charts d, is stronger than the source. It matches the source's own proof (j(t)=ξ_t(V)>0, lines 147–153), and the node's Lean correspondence records why it is kept. **No finding.**
   - Sign check: modes e^{ikθ} with k≥1, read with the negative phase, give frequencies near ξ_θ = k > 0. This is consistent with ξ(V)>0. GE-D2-wave's `chartAnalyticWaveFrontSet` and the SW stub both use the negative phase.
3. **"Moreover" clause.** The source reads "analytic near every direction with a negative compactly supported index variation". The Lean form takes smooth compactly supported b with `normalIndex g z b < 0` and returns an open V ∋ z and f such that f represents u on V (`RepresentsOn`, relative to Liouville) and f is analytic in every analytic angular chart. This is faithful. **No finding.**
4. **Extra hypotheses (observation, not blocking).** `ConnectedSpace M` and an analytic manifold structure (`IsManifold ω`) are added, along with `g.IsAnalytic` and the orientation `o`. Connectedness is not in the lemma's text, but it follows the project-wide surface convention, so the statement is weaker only by a global convention. The statement review accepted it, and the consumer GE-S3-realize (Prop. 3.4) assumes connectedness. Not a defect.
5. **Possible vacuity of `Pos` (checked).** `Pos` quantifies over chart readings v that satisfy `lawOn`. Because `Expansion` includes `IsDistribution o u`, such readings are the chart pushforwards of a genuine distribution, so the clause is not vacuous by construction. I did not re-prove existence of v inside Lean. The statement review and the GE-S3-positive acceptance cover it.
6. **Proof route and API.** The provider is one line: `fun H ↦ ⟨strictPositive g o ha u H, clear g o ha u H⟩`.
   - This is exactly the node's Steps 1–3: one `Expansion u none` hypothesis is shared by both children.
   - The declared proof inputs [GE-S3-positive, GE-S3-clear] are exactly the frozen modules the provider imports (`Frozen.Paper.StrictPositive`, `Frozen.Paper.Clear`).
   - The decomposition matches the source proof: lines 105–151 give the cone, positivity and transport, and lines 153–156 give the negative-variation clause.

   **No finding.** The mathematical content is in the children. GE-S3-positive has an acceptance PASS (`campaign/reviews/analytic-positive-acceptance-v1.md`). **GE-S3-clear is formalized but has no acceptance line yet.** GE-L3.3's correctness relies on GE-S3-clear's frozen statement, which passed its statement review. Its proof is machine-checked, and the checker reports only the two stubs on its path.
7. **Chronology.**
   - GE-L3.3 froze at `94ed65d5a` (2026-12-13 22:09), and the provider was first committed at `4229ef33c` (2026-12-14 04:46). The provider was therefore committed after the freeze.
   - The StrictPositive helper modules were added at `44eb44539`, after GE-S3-positive's freeze at `ae8700c2b`.
   - The frozen module changed after the freeze only by `661cb3ce2`, which added the provider import and body link. That commit came after a reverted attempt (`b3dbe3419`/`914d51f9f`) that left no net change.

   **No finding.**
8. **Quality.** The frozen module has one long-line linter note at line 53. The frozen file is reported, not failed. The GE-S3-positive helper `FlowInvariance.lean` is 1367 lines, more than the 1000-line advisory. Neither belongs to GE-L3.3's provider, which is short and documented. **Non-blocking.**

## Verdict

- **GE-L3.3: PASS**, conditional on external stubs GE-X-swCriterion and GE-X-swOperator.

## Not checked

- I did not re-run a Lean build or axiom check; I relied on the checker and the integration manifest.
- I did not review the proofs of GE-S3-positive or GE-S3-clear (GE-S3-clear's acceptance is outstanding).
- I did not review the internals of `IsDistribution` or `RepresentsOn`, or of the definitions of `AngularFrame` and `normalIndex`, beyond their prior statement and acceptance reviews.
- I did not compare the SW stubs against the PDF; I relied on the statement review `literature-seven-statement-v2.md`.
