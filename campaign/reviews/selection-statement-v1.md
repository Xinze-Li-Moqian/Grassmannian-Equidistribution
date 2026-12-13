# selection statement review, interface version 1

## Identity and scope

- Reviewer: Dispatch `ctx_53f28653138d`, Task `task_0077987c0bf1`, Orca session `orca_session_id:56bf0cd3-5f6b-4cab-8638-cd9f5cca0220`, terminal handle `structworker_19d02cf7-cffa-4c0f-89ce-f34dd57d39a8`. Agent `antigravity`, model `gemini-4-neon-medium`, effort `default`, role `reviewer`, stage `statement`.
- Independence: I authored nothing in the `selection` package (recorded authors are `codex/gpt-6.3-astra`). I wrote no proof, proof scratch, or compiler proof experiment.
- Addresses: Task result to assigning lead (`orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`); independent report copy to intake (`dispatch:ctx_6b3063b291d6`) and coordinator (`run:run_cef001381d97`).
- Scope: statement review only for `GE-S5-distinct` and `GE-S5-residual`. No proof verdict is given.
- Reviewed candidate commit: `f826ce2801be191335a278c6ced442c8a26a2231` (`Prepare selection statement candidates for review`, contained in main HEAD `4cf7622c30a7b9a6f8a19f06db5d622c83343c61`). `git diff f826ce2801be191335a278c6ced442c8a26a2231` is empty for all four candidate files, so the working tree matches the candidate commit bytes.

## Candidate blobs

Computed by `campaign_ops.py receipt-hashes --commit f826ce2801be191335a278c6ced442c8a26a2231 blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean`:

```text
commit f826ce2801be191335a278c6ced442c8a26a2231
sha256 2a47a7d4d61cbd35b0932337ab0ed96ec459920fddb14729ddde730aebc1ede9  blueprint/nodes/GE-S5-distinct.md
sha256 496214468d5812c5c5b1c1b411985e5ae8929cbdce35deb08d9b7f2c18b5a1b0  blueprint/nodes/GE-S5-residual.md
sha256 50dd21b126b70a408fafeb005f63794da33d956d9819b951a13d8e52f7f824a9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean
sha256 0d46a4715d31965c092b7b7b080e6d482e36e601cbfe5343746e8e49801ab042  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean
```

## Mechanical receipts

Both commands were run sequentially (at most one Lean process at a time) from `formalization_Yangyang/`:

1. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S5-distinct`
   - Exit code: `0`, `[statement checked]`.
   - Complete unelided elaborated type printed: zero elisions (`⋯`), no printer failure or fallback marker, no Lean semantic warnings (`divByZero`, `natSub`, etc.).
   - All 10 `statement_inputs` recorded as `accepted`: `GE-D1-sym`, `GE-D1-liouville`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-reverse`, `GE-D1-sphere`, `GE-D1-region`, `GE-D4-chi`.
2. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S5-residual`
   - Exit code: `0`, `[statement checked]`.
   - Complete unelided elaborated type printed: zero elisions (`⋯`), no printer failure or fallback marker.
   - Checker warning `divByZero: x / 0 = 0`: occurs only at `1 / ((↑n : ℝ) + 1)` for `n : ℕ`. Since `(↑n : ℝ) + 1 ≥ 1 > 0`, the denominator is never zero; intended and safe.
   - All 8 `statement_inputs` recorded as `accepted`: `GE-D1-region`, `GE-D2-ref`, `GE-D1-liouville`, `GE-D4-chi`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-sphere`, `GE-D2-radial`.
   - Conditionality recorded: conditional on external stubs `GE-S4-Bonahon`, `GE-S6-GB`, `GE-X-greenLine`, `GE-X-liouville`, `GE-X-morseIndex`, `GE-X-morseTracking`, `GE-X-primeReturnPerturbation`, `GE-X-symplecticReturn`.
3. Cited evidence reports/packets: neither target node nor the Task cites an external report or packet file requiring `--check-names`.

## Per-node verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-S5-distinct` | `GrassmannianYangyang.distinctOrbitImages` | **PASS** |
| `GE-S5-residual` | `GrassmannianYangyang.residualApproximation` | **PASS** |

## Finding-by-finding comparison

### `GE-S5-distinct` (`GrassmannianYangyang.distinctOrbitImages`): PASS

- **Source checked:** `overleaf/sections/01-introduction.tex:113-120`, `paper/sections/05-selection.tex:3-7,205,218-224`; node `blueprint/nodes/GE-S5-distinct.md`; consumer `blueprint/nodes/GE-T1.4.md` and `Frozen/Paper/Theorem14.lean`.
- **Ambient hypotheses:** `{B : Type u_1}` with `NormedAddCommGroup`, `InnerProductSpace ℝ`, `FiniteDimensional ℝ`, `Fact (finrank ℝ B = 2)`; `{M : Type u_2}` smooth `C^∞` manifold modeled on `𝓘(ℝ, B)`, `CompactSpace`, `T2Space`, `SecondCountableTopology`, `MeasurableSpace`, `BorelSpace`, `ConnectedSpace`, with no orientability hypothesis. Matches the standing surface conventions ("M closed, connected and smooth of real dimension two"). `Nonempty M` is supplied by `ConnectedSpace M`.
- **Judgment on assistant's explicit change (`χ` and `hg`):**
  - The candidate adds `(χ : surfaceEuler B M < 0)` and `(hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})`.
  - Source correspondence: Section 5 opens with "Continue to assume $\chi(M)<0$" (`paper/sections/05-selection.tex:3`), the proof block is `\begin{proof}[Proof of Theorem~\ref{thm:individual} when $\chi(M)<0$]` (line 205), and line 218 fixes $g \in \bigcap_k E_k \subseteq \mathcal{O}$. The node's `Conventions` section explicitly states: "In the selection argument fix `g∈O=int N` and `χ(M)<0`" and "Section 5 assumes `χ(M)<0` ... `O` means smooth interior", with `variant: source`.
  - Consumer compatibility: the sole consumer `GE-T1.4` (`GE-T1.4.md` Steps 1 and 3) invokes `GE-S5-distinct` exclusively in the $\chi(M) < 0$ branch for $g \in \mathcal{O}$.
  - Mathematical note (non-blocking): the underlying Sard + Portmanteau proof does not use $\chi(M) < 0$ or $g \in \mathcal{O}$ (as in `formalization/.../Distinct.lean:68`), so omitting them would be a true generalization (`variant: generalized`). Including them is faithful to `variant: source`, matches the node `Conventions` and source context, and satisfies the consumer `GE-T1.4`.
- **Sequence hypothesis and conclusion:**
  - `a : ℕ → MarkedOrbit g` and `h : Tendsto (fun n ↦ symmetrizedOrbit (reversal g) (a n)) atTop (𝓝 (liouville g))` faithfully encode a sequence of closed $g$-geodesics whose symmetrized orbital probabilities $\eta_{\gamma_n}$ converge weakly to $m_g$ on $S_g M$.
  - Conclusion `∃ k : ℕ → ℕ, StrictMono k ∧ Function.Injective (fun n ↦ baseProjection g '' (geodesicFlow g).orbit (a (k n)).point)` gives a strictly increasing subsequence whose full-orbit base images in $M$ are pairwise distinct. Weak convergence of the subsequence follows immediately from `StrictMono k`, and the injectivity predicate matches `Frozen/Paper/Theorem14.lean:33-34` verbatim.
  - Omitting passage to primitive representatives is explicitly documented in `GE-S5-distinct.md` Open issues and `GE-T1.4.md` Step 3, and matches `Frozen/Paper/Theorem14.lean`.
- **Coercions and hidden conclusions:** Only `DFunLike.coe` on `baseProjection g`. No conclusion is hidden in any hypothesis.

### `GE-S5-residual` (`GrassmannianYangyang.residualApproximation`): PASS

- **Source checked:** `overleaf/sections/01-introduction.tex:113-120`, `paper/sections/02-preliminaries.tex:4-9`, `paper/sections/05-selection.tex:205-219`; node `blueprint/nodes/GE-S5-residual.md`; consumer `blueprint/nodes/GE-T1.4.md` and `Frozen/Paper/Theorem14.lean`.
- **Ambient hypotheses and reference metric:** Same standing closed connected smooth 2-manifold hypotheses, plus arbitrary reference metric `r : SmoothMetric B M` (matching `paper/sections/02-preliminaries.tex:4-5` and `GE-T1.4.md` Step 1: `r` need not lie in `O`) and `(χ : surfaceEuler B M < 0)` (matching `paper/sections/05-selection.tex:205` and the node Statement).
- **Judgment on assistant's explicit change (`hs` and `ht` for `d`):**
  - The candidate quantifies over `d : ProbabilityMeasure (UnitSphere r) → ProbabilityMeasure (UnitSphere r) → ℝ` satisfying joint continuity `hc`, nonnegativity and point separation `hz`, symmetry `hs`, and triangle inequality `ht`.
  - Source correspondence: `paper/sections/02-preliminaries.tex:8-9` states "Fix a metric $d_w$ inducing weak convergence on $\mathrm{Prob}(Y)$", and `paper/sections/05-selection.tex:208-209` defines $E_k$ using $d_w(\eta_\gamma, m_h) < 1/k$.
  - Mathematical equivalence: since `UnitSphere r` is compact Hausdorff, `ProbabilityMeasure (UnitSphere r)` is compact Hausdorff in the weak topology. Every metric inducing the weak topology satisfies `hc`, `hz`, `hs`, and `ht`; conversely, any function satisfying `hc`, `hz`, `hs`, and `ht` defines a metric topology on `ProbabilityMeasure (UnitSphere r)` for which the identity map from the compact weak topology to the Hausdorff `d`-metric topology is a continuous bijection, hence a homeomorphism. Thus `(hc, hz, hs, ht)` is *exact*: it characterizes precisely the metrics $d_w$ inducing weak convergence on $\mathrm{Prob}(Y)$.
  - Consumer compatibility: `GE-T1.4` can instantiate `d` with the metric from `metrizableSpaceMetric (ProbabilityMeasure (UnitSphere r))`, which satisfies all four hypotheses directly.
- **Loci `E n` and conclusions:**
  - `O` is `interior (Set.ofPred (fun k : SmoothMetric B M ↦ NoConjugatePoints k))`, and `h : ↥O` carries the relative (subspace) smooth topology on $\mathcal{O}$.
  - `E n` for `n : ℕ` uses threshold `1 / ((n : ℝ) + 1)`, matching $E_k$ for $k = n + 1 \ge 1$ with $1/k$. Both measures are transported to `UnitSphere r`: `referenceOrbit r h.val a` for $\eta_\gamma$ and `(liouville h.val).map (radial h.val r)` for $m_h$.
  - First conjunct `∀ n : ℕ, IsOpen (E n) ∧ Dense (E n)` states relative openness and density of each $E_k$ in $\mathcal{O}$ (`paper/sections/05-selection.tex:211-216`).
  - Second conjunct `∀ h : ↥O, h ∈ ⋂ n, E n → ∃ a : ℕ → MarkedOrbit h.val, Tendsto (fun n ↦ referenceOrbit r h.val (a n)) atTop (𝓝 ((liouville h.val).map (radial h.val r)))` states individual weak convergence on $S_r M$ for every $h \in \bigcap_k E_k$ (`paper/sections/05-selection.tex:218-219`), which `GE-T1.4` transports back to $S_h M$ via `radial r h.val`.
- **Coercions and hidden conclusions:** Only subtype coercions `↑h`, `DFunLike.coe` on `radial h.val r`, and `Nat.cast` in `(↑n : ℝ) + 1`. No conclusion is hidden in any hypothesis.

## What was not checked

- No proofs were written or checked; both declarations are statement stubs (`by sorry`), and no proof verdict is given.
- No `lake build` (full or parallel) or `--lean` / `--deep` axiom audit was run; only `check_blueprint.py --review` on each target node.
- Upstream strict-library citations in the `Lean correspondence` sections were inspected in the current `formalization/` working tree (`Distinct.lean`, `Residual.lean`, `Proof.lean`), not checked out separately at commit `836d63c`.
