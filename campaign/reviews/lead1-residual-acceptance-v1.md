# lead1-residual-acceptance-v1: acceptance review of GE-S5-residual

## Verdict

**GE-S5-residual: PASS**, accepted as **conditional on exactly the external stubs GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn**. It is not complete, and it cannot be audited while any of these stubs remains. There are no blocking findings. Three non-blocking nits are listed below (N-1 stale wording, N-2 check-names scope, N-3 a provenance remark).

## Reviewer and provenance

- Reviewer identity: Dispatch `ctx_4909695318c2`, Task `task_a98df4dcb56f`, Orca session `orca_session_id:f44777c8-85e0-4004-a203-5cfa91a22104`. `$ORCA_TERMINAL_HANDLE` in this session is `structworker_86b31733-…`, not a `term_…` handle, so the Review log line uses the Dispatch id.
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in package selection and made no proof contribution. I ran no Lake build and no compiler experiment.
- Date: 2026-12-14.

## Reviewed candidate and bytes

Candidate commit `aa51dc0cfb04588dcc627ca74ff920c1f3db12a8` on `formalize-thm11`. The hashes below are pasted from `campaign_ops.py receipt-hashes --commit aa51dc0cfb04588dcc627ca74ff920c1f3db12a8 …`:

```
sha256 afb24339301dfa570f6c3c6c23f0d33384f6e3c3cd09bf5dbe11aca7daa60243  blueprint/nodes/GE-S5-residual.md
sha256 1e57df3035d00788fea5184e8844deddab8c24d621a28d1014c9c31806bd3539  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean
sha256 99898edf6fe58988c572c988ddced7ae565ab504ceb10837dbdffe8bbc62f526  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResidualApproximation.lean
sha256 ebe96b0fe79322eeabd2e0ca56e777800652246636b3304168f5e8424989926d  campaign/reviews/lead1-residual-integration.json
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 544b9c6f1a532d32bf4763deb50d9c34737f925cffa0ab428fe35fc13b16ce7a  campaign/reviews/selection-expansion-v1.md
```

The node hash matches the brief (`afb24339301dfa57…`).

## Mechanical evidence reused (not repeated)

- `campaign/reviews/lead1-residual-integration.json` (schema `campaign-integration-manifest/v2`, commit `4a46e793e…`, verdict PASS). Its checks report:
  - `lean`: `GE-S5-residual: proved`.
  - fingerprint: recorded = live = `n1:00000000f8b0a8de`.
  - `conditional_on`: exactly the five stubs named above.
  - importers GE-C1.2, GE-S6-O, GE-T1.1 and GE-T1.4 keep their fingerprints.
  - `freeze-to-current`: the only changes since the freeze are "imports its provider" and "body links the provider".
- Between `c54de1257` and the candidate, `git diff --stat` on the frozen and provider files is empty. So the manifest's commit `4a46e793e` and the candidate carry the same Lean bytes for this node.
- I checked separately that each of the five stub nodes carries `external: true` and `status: statement-frozen`. I did not re-judge the source fidelity of the stubs: they belong to other packages and were reviewed there.

## Freeze and proof chronology

From `git log` on the node, frozen and provider files:

| Commit | Time (−0500) | Event |
| --- | --- | --- |
| `f826ce280` | 12-13 18:43 | frozen module added (statement candidate, `by sorry`) |
| `9cb397126` | 18:47 | statement review published (`ctx_53f28653138d`, PASS) |
| `5764c9707` | 18:50 | freeze of GE-S5-residual |
| `442c296bf` | 19:14 | proof expansion |
| `32816a5d5` | 19:22 | expansion review v1 published (`ctx_390dd4e43afb`, PASS) |
| `c0992aafb` | 19:30 | provider file **added** (`--diff-filter=A`) |
| `c54de1257` | 12-14 07:30 | frozen body links the provider and imports it |
| `f91ac6882` | 07:46 | formalized (conditional) |
| `f9456432e` | — | GE-P5.3 accepted (ancestor of the candidate: checked with `git merge-base --is-ancestor`) |

- The provider postdates both the freeze and the expansion review.
- `git diff c0992aafb aa51dc0cf` on the provider is empty, so the provider is byte-identical to its first version.
- `git diff 5764c9707 aa51dc0cf` on the frozen module shows only two changes:
  - the added `import GrassmannianYangyang.Provider.Paper.ResidualApproximation`;
  - `by sorry` replaced by `Provider.residualApproximation r χ d hc hz hs ht`.
- The statement text is unchanged.
- An `--all -S` search also turned up two Orca checkpoint refs (`1f6719f80`, `5dfbbd2b3`). Neither is an ancestor of the candidate, and both postdate the freeze.

## Source fidelity of the frozen statement

The source is `paper/sections/05-selection.tex` lines 205–219, from `\begin{proof}[Proof of Theorem~\ref{thm:individual} when $\chi(M)<0$]` through "Their probabilities converge to $m_g$." I read these lines from the candidate bytes.

- **Definition of $E_k$** ("some closed $h$-geodesic $\gamma$ satisfies $d_w(\eta_\gamma,m_h)<1/k$", for $k\ge1$). The Lean is `E n = {h : ↥O | ∃ a : MarkedOrbit h.val, d (referenceOrbit r h.val a) ((liouville h.val).map (radial h.val r)) < 1/(n+1)}`.
  - The index shift $k=n+1$ is exact.
  - The closed geodesic becomes `MarkedOrbit`, which is audited GE-D1-orbit.
  - $\eta_\gamma$, the symmetrized normalized probability, becomes `referenceOrbit`: GE-D2-ref's frozen body `r.referenceOrbit g a : ProbabilityMeasure (UnitSphere r)`, documented as "Symmetrized probability transported to a fixed reference sphere".
  - $m_h$ becomes `liouville h.val`. This is a `ProbabilityMeasure (UnitSphere h)`, documented as "Normalized area mixed with uniform angular probability", so it is the Liouville probability. It is pushed to $S_rM$ by `radial`.
  - Comparing both measures on one reference sphere is a faithful reformulation, because `radial` identifies the bundles. This convention is shared with the accepted GE-D2-ref, GE-P5.3 and GE-S5-move.
- **The weak metric $d_w$.** It is abstracted to any `d` that is jointly continuous for the weak topology (`hc`), nonnegative and zero exactly on the diagonal (`hz`), symmetric (`hs`) and satisfies the triangle inequality (`ht`). Any metric for the weak topology satisfies these, so the statement covers the source's $d_w$ and slightly generalizes it. It does not strengthen any hypothesis.
- **"Each $E_k$ is open … dense"** becomes `∀ n, IsOpen (E n) ∧ Dense (E n)` on the subtype `↥O`, that is, relatively open and dense in $\mathcal O=\operatorname{int}N$. This matches "relatively open dense in O" in the node statement. The sentence "Hence $\bigcap_k E_k$ is residual" is a Baire consequence that the frozen statement does not include. That is a sound omission: the consumer side can derive it, and the node statement does not claim it.
- **"Choose one witnessing orbit for each $k$. Their probabilities converge to $m_g$"** becomes `∀ h ∈ ⋂ n, E n, ∃ a : ℕ → MarkedOrbit h.val, Tendsto (referenceOrbit r h.val ∘ a) atTop (𝓝 m(h))` in the weak topology of `ProbabilityMeasure (UnitSphere r)`. This is exact.
- **The rest of the paragraph** (lines 220–223: singularity of fixed images, distinct images, primitive representatives) is correctly left out of this node. It belongs to GE-S5-distinct.
- **Hypotheses.** χ<0 is `surfaceEuler B M < 0`. The surface conventions are the standard instance block: compact, T2, second countable, connected, finrank 2. These agree with the node's Conventions.

The statement and node prose agree with the source, and with the passing statement review and expansion review v1. No hypothesis is missing and none is extra.

## Frozen inputs cited by the proof: exact case used

- **GE-S2-cont** `weakContinuityMeasures r`, third conjunct: `Continuous (fun g ↦ (liouville g).map (radial g r))` on `SmoothMetric B M`. It needs `[Nonempty M]`, which instance search supplies from `ConnectedSpace M`. The provider uses `.2.2.1.comp continuous_subtypeVal`, which is exactly Step 1.
- **GE-S5-move** `orbitPersistence r g a V hV`. For `g` in the interior subtype, it gives `∀ᶠ h in 𝓝 g, ∃ b : MarkedOrbit h.val, referenceOrbit r h.val b ∈ V`. This is the exact case used in Step 2, with the same subtype. `{g | P g}` and `Set.ofPred` coincide, as expansion review v1 verified, and the module compiles under the reused manifest.
- **GE-P5.3** `proposition53 χ r g` gives `h : ℕ → ↥O`, `a n : MarkedOrbit (h n).val`, `h → g` and `referenceOrbit r (h n).val (a n) → m(g)`. Step 3 uses exactly this. The limit is the *fixed* law $m(g)$. Step 3 combines it with continuity of $m$ at $g$ to get $m(h_j)\to m(g)$, so that $d(\mu(h_j,a_j),m(h_j))\to d(m(g),m(g))=0$. This matches the source's "since $m_{h_j}\rightharpoonup m_g$ along the approximating metrics there". The *same* nearby metrics and orbits produced by GE-P5.3 are used, together with the moving Liouville law. GE-P5.3 is accepted (`f9456432e`) with the same five conditional stubs.

## Mathematical route, step by step (provider bytes checked against node Steps 1–5)

1. **Continuity of transported Liouville on the metric subtype.** Correct (see above).
2. **Openness.**
   - Take `g ∈ E n` with witness `a`. The set $\{d<1/(n+1)\}$ is a neighbourhood of $(\mu(g,a),m(g))$ by `hc` and `gt_mem_nhds`.
   - `mem_nhds_prod_iff` gives product neighbourhoods `V ×ˢ W` inside that set.
   - `orbitPersistence` gives a neighbourhood of `g` on which an orbit lands in `V`, and `hm` pulls `W` back to a neighbourhood of `g`.
   - On the intersection (`filter_upwards`), `h' ∈ E n`, so `isOpen_iff_mem_nhds` closes the step.
   - Correct, and the same as the source's "the witnessing orbit continues, and both … vary continuously".
3. **Density.** As described above. `mem_closure_of_tendsto` uses `hh : h → g` and the eventual membership of `h j` in `E n`. Correct.
4. **Positive minimum on the compact complement of a weak neighbourhood.**
   - `X = ProbabilityMeasure (UnitSphere r)` is compact by the Mathlib Prokhorov instance. In Mathlib `a7bad5ae42e3` this is the anonymous root-namespace instance at `Mathlib/MeasureTheory/Measure/Prokhorov.lean:176`, `instance [CompactSpace E] : CompactSpace (ProbabilityMeasure E)`, and its auto-name `instCompactSpaceProbabilityMeasure` occurs in that build's `Prokhorov.ilean`. Compactness of `UnitSphere r` comes from the geometry library instance.
   - For an open `U ∋ v`, `Uᶜ` is compact. If `Uᶜ` is nonempty, `w ↦ d w v` attains its minimum at `w₀ ∈ Uᶜ`. Since `w₀ ≠ v`, `hz` gives `d w₀ v > 0`, and eventually `d (u n) v < d w₀ v ≤ d w v` for every `w ∈ Uᶜ`, which forces `u n ∈ U`.
   - The case `Uᶜ = ∅` is handled separately.
   - Correct. This step uses only `hc` (continuity in the first argument with the second fixed) and `hz`.
5. **Convergence on the intersection at a fixed metric.**
   - `choose a ha` picks one witness per index, using `mem_iInter`.
   - `squeeze_zero` with `0 ≤ d` (from `hz`), `d < 1/(n+1)` and `tendsto_one_div_add_atTop_nhds_zero_nat` gives `d(μ(h,a n), m h) → 0`.
   - Step 4 then gives weak convergence.
   - Correct. The metric `h` is fixed throughout, as required.

**No hidden metric use.** The provider binds the symmetry and triangle hypotheses as `_hs` and `_ht` and never uses them. I confirmed this by reading the provider. No equivalence between the topology of `d` and the weak topology is assumed beyond `hc` and `hz` with compactness: Step 4 *derives* the only direction needed. Nothing unrecorded is used.

**API.** The provider imports only the frozen modules `Proposition53`, `OrbitPersistence` and `WeakContinuity`, plus two Mathlib modules. Its signature is identical to the frozen statement except for the underscore binders. The decomposition (move / P5.3 / cont → residual) is sensible and follows the source.

## Findings

- **N-1 (nit, stale wording).** The Lean correspondence in the node (line 88) still says "Frozen stub remains `by sorry` until `GE-P5.3` and `GE-S5-move` are formalized." It is stale: since `c54de1257` the frozen body is `Provider.residualApproximation …`, and GE-P5.3 is accepted. Suggested replacement: "Frozen body links the provider; proved conditional on the five external stubs." Non-blocking.
- **N-2 (nit, check-names scope).** I ran `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-residual.md --no-build` from `formalization_Yangyang`, logging to `formalization_Yangyang/.lake/logs/lead1-residual-acc-names.log`. It exited 1 with `FAIL check-names: 1 file(s), 19 distinct name(s), 16 found in sources, 0 by Lean probe, 3 unresolved`. The Lean probe failed on a `TauCeti` import because no build output was available, so the 3 names were not probed. I resolved all three by hand; none is invented:
  - `instCompactSpaceProbabilityMeasure`: Mathlib `a7bad5ae42e3`, `Prokhorov.lean:176` (anonymous root instance), and the name is present in `Prokhorov.ilean`.
  - `GrassmannianEquidistribution.residual_individual_of_selection`: `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Residual.lean:40`.
  - `GrassmannianEquidistribution.theorem14_of_selection`: `formalization/…/Theorem_1_4/Proof.lean:31`.

  Optional fix: cite the first as "the Prokhorov `CompactSpace (ProbabilityMeasure E)` instance" instead of its auto-generated name.
- **N-3 (remark).** The proof inputs include GE-D1-area, GE-D1-flow and GE-D1-normal, but the provider does not reference them directly. They enter only through the statement of `weakContinuityMeasures`. This is harmless, and the Lean correspondence already says that only the three frozen theorems are used.

## Conditional closure

The candidate's integration manifest reports `proved, conditional on external stub(s) GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn`, and its `conditional_on` lists exactly those five. That is consistent with the conditions of accepted GE-P5.3. GE-S5-move and GE-S2-cont are accepted. All five stubs carry `external: true`. **GE-S5-residual: PASS, conditional on exactly these five stubs; not complete, not auditable while any remains.**

## check-names on this report

I ran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead1-residual-acceptance-v1.md --no-build` from `formalization_Yangyang` on the pre-note version of this file, logging to `.lake/logs/lead1-residual-acc-report-names.log`. It exited 1 with `FAIL check-names: 1 file(s), 20 distinct name(s), 14 found in sources, 0 by Lean probe, 6 unresolved`. The unresolved names are the three of N-2, resolved by hand above, plus three others:

- `gt_mem_nhds`: a Mathlib lemma used verbatim in the compiled provider.
- `filter_upwards`: a tactic, not a declaration.
- `formalization_Yangyang`: a directory name.

None of these is an invented declaration.

## Not checked

- No Lake build, no `--lean` rerun and no axiom audit: I relied on the integration manifest. I did not reproduce the manifest's own checks.
- I did not review the source fidelity of the five external stubs, or the proofs of GE-P5.3, GE-S5-move or GE-S2-cont: they belong to other reviews.
- I did not probe the 3 names of N-2 in Lean; I resolved them from the source and `.ilean` bytes.
- I did not separately recompute the instance search for `Nonempty M` or `CompactSpace (UnitSphere r)`: the compiled module in the manifest implies both.
