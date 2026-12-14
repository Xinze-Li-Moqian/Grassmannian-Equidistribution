# Acceptance review: GE-P4.3 (angular-p43-acceptance-v1)

## Provenance

- Reviewer: Dispatch `ctx_1913bffabea6` (Task `task_d87306eb054a`, Orca session `orca_session_id:b003f6dd-a48e-4a72-83e3-a7bf2f14e7a4`). Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the angular package. I made no proof contribution. My only scratch file is the read-only probe described below.
- Date: 2026-12-14.
- Candidate: `0c6176f24d9923145791d0828b83fd93c94e2f5e` on branch `formalize-thm11`. The main checkout HEAD at review time was `1c232fa38`. In the working tree all four files below have the same sha256 as the candidate blobs, and `git status` shows them clean.

## Verdict

**PASS, conditional on the external stubs `GE-X-liouville` and `GE-X-morseTracking` only.** The node is proved modulo cited results that are frozen as `by sorry`, so it is not complete.

## 1. Receipt and integration manifest

From `campaign_ops.py receipt-hashes --commit 0c6176f24d9923145791d0828b83fd93c94e2f5e ...`:

| Path | sha256 | Matches brief |
| --- | --- | --- |
| campaign/reviews/angular-p43-integration.json | 0b29600a33d511958dcd7e0c831783de499bd62800ae50fd91f7706223e1b450 | yes |
| blueprint/nodes/GE-P4.3.md | 16cdbddcc1636076b7976efa3c2026af1357ac33dc67dafdd2de73e89837a418 | yes |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean | 8e7cc33482b55cd919f56b696a41959e5863faac12341bb7312fc8f677a16980 | yes |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularRigidity.lean | b59b33b730d3e3a62f5bf1ef85d50767970d18025dad9bb70c870d4ae8171db1 | yes |

What the integration manifest (`campaign-integration-manifest/v2`, verdict PASS, `failed: []`) records:

- 17 checks in total. The 2 skipped checks are `integration-baseline` (no separately pinned library) and `consumer-uses`.
- All 15 non-skipped checks are PASS: `status`, `node-gates`, `lean`, `fingerprints`, `importers`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` (linters on), `joint-import`, `holes`, `config-pins`.
- `conditional_on = {"GE-P4.3": ["GE-X-liouville", "GE-X-morseTracking"]}`.
- The live fingerprint equals the recorded one, `n1:00000000e72ba411`. The 6 importers (GE-P5.3, GE-S5-limit, GE-S5-residual, GE-S6-O, GE-T1.1 and GE-T1.4) keep their recorded fingerprints.
- `freeze-to-current` lists only "imports its provider" and "body links the provider".
- The `file-hashes` entries for the node, frozen module and provider equal the receipt hashes above.

Running `campaign_ops.py check-receipt campaign/reviews/angular-p43-integration.json` gives 14 hash claims, 0 mismatches and 14 unchecked (bare hashes with no path, such as the paper PDF).

The manifest was generated at commit `2206fb22016459b64a6941476822558692a26275`, not at the candidate commit. Finding N1 covers this.

## 2. Statement faithfulness

I compared `GrassmannianYangyang.angularRigidity` (frozen) with `paper/sections/04-currents.tex:249-263`, with the node statement, and with `campaign/reviews/angular-statement-v4.md`.

**Hypotheses**

- The paper's "no conjugate points" hypothesis is `hg : NoConjugatePoints g`.
- The standing section assumption χ(M)<0 is `χ : surfaceEuler B M < 0`.
- M is a compact, connected, T2, second-countable smooth surface (`finrank ℝ B = 2`).
- The paper's "finite measure ν on S_gM" is `ν : FiniteMeasure (UnitSphere g)`.
- "Invariant under the flow and reversal" is the pair of map equalities for `geodesicFlow g t` (for every t) and for `reversal g`.
- π_*ν = dA_g is `(ν : Measure S).map pBase = A₀`.
- C_g(ν) is represented by `α` with `(endpointCurrent g p hp).2.2 ν α.val`.

**Disintegration**

- The paper's "Write dν = dA_g dν_x with ν_x probabilities" is handled by quantifying over every Markov kernel `κ` that satisfies three conditions: `A₀.bind κ = ν`, fibre concentration a.e., and `IsMarkovKernel κ`.
- Proving the bound for every such disintegration is at least as strong as the paper's claim. It also does not depend on choosing a particular ν_x.

**The integrand**

- On a common fibre, `sine z w = √(1 − ⟨z,w⟩²)`. For unit vectors this equals |sin(θ−φ)|.
- Domain safety:
  - `Real.sqrt`: the argument is never negative on unit vectors, since |dot| ≤ 1.
  - Pairs over different base points (where `dot = 0` by convention) are null under the fibre hypothesis.
  - Division: the only division is in the Poincaré distance. Its denominator is positive on the open disk.
- This agrees with the statement-v4 review and with the `divByZero, Real.sqrt` confirmation that `node-gates` requests.

**Conclusions**

- The first conjunct is `i(α,α) ≤ ofReal J ∧ J ≤ (2/π)·mass(area g)`. This is the two-line chain in `eq:angular-bound`, with i computed in `ℝ≥0∞` against an arbitrary Borel fundamental domain `D`. The source value does not depend on the domain.
- The second conjunct is `liouvilleCurrent g p hp α.val → ν = unnormalizedLiouville g`. This is "C_g(ν)=C_g ⇒ ν=L_g", where L_g is the unnormalized Liouville measure of mass A_g, as in the node Conventions.

**Non-vacuity**

- The auxiliary covering data `(h, e, p, hp, deck, boundary, action)` are quantified universally. For a hyperbolic `h`, such data exist (uniformization), so the hypotheses can be satisfied.
- Every ν hypothesis is satisfiable by `unnormalizedLiouville g` itself.

I find nothing that weakens the statement relative to the source.

## 3. Native proof and expansion alignment

The provider `GrassmannianYangyang.Provider.angularRigidity` follows the three steps of the node (expansion review `campaign/reviews/angular-expansion-v4.md`, PASS for GE-P4.3).

**Step 1 (in the main theorem, `hineq`)**

- For each Markov disintegration κ, `GrassmannianYangyang.angularLowerBound` (GE-S4-first) gives the lower bound.
- `(GrassmannianYangyang.angularMaximum ...).2.1` (GE-S4-max) gives `J ≤ 2/π · A₀.real univ`.
- `A₀.real univ` is rewritten to `((area g).mass : ℝ)` with `ENNReal.coe_toReal`.

**Step 2 (`exists_markov_disintegration`)**

- The proof sets `ρ := ν.map (pBase, id)` and `κ := ρ.condKernel`. This uses `MeasureTheory.Measure.disintegrate` from `Mathlib.Probability.Kernel.Disintegration.StandardBorel`.
- The `StandardBorelSpace` instance on the unit sphere comes from metrizability.
- `Nonempty` comes from a framed direction at `o`.
- `bind` is identified through `Measure.compProd_apply` on `univ ×ˢ E`.
- Fibre concentration follows from the closed graph and `lintegral_eq_zero_iff`.

**Step 3 (`angularRigidity_rigidity`)**

1. `(GrassmannianYangyang.crofton ...).1` (GE-S4-crofton) gives `i.toReal = (2/π)·mass`.
2. `area_mass_pos` (`SmoothMetric.area_ne_zero`) gives positivity, which rules out `⊤`.
3. Combined with Step 1 for the Step 2 kernel, this gives `J = 2/π · A₀.real univ`.
4. The equality clause `(angularMaximum ...).2.2.2.mp` gives the measure equality.
5. `FiniteMeasure.toMeasure_injective` turns it into `ν = unnormalizedLiouville g`.

**Imports and reuse**

- The provider imports only the frozen modules `AngularLowerBound`, `AngularMaximum` and `Crofton`, the frozen statement inputs, and Mathlib or TauCeti.
- It has no `Section*` imports.
- It does not import or wrap anything from the original `formalization/GrassmannianEquidistribution/Paper/Section04/...` library.
- The one `GrassmannianEquidistribution.*` import is the shared definitions module `Paper.Definitions.Measures.Borel`, which the frozen statement also uses.
- GE-S4-first, GE-S4-max and GE-S4-crofton are all in the node's `proof_inputs`.

**Chronology**

- Provider `7e71a3047` (2026-12-13 23:49:09 −0500, "Prove GE-P4.3 sketch") postdates the statement freeze `ae8dca9f0` (23:30:46, "Freeze GE-P4.3, GE-S4-short v2 and GE-S4-first v2").
- `git merge-base --is-ancestor ae8dca9f0 7e71a3047` succeeds.
- The statement review (ctx_014c138374af) and the expansion review (ctx_2b1739e0002f) precede the freeze or the provider, as the manifest's `review-chronology` check records.

## 4. Independent Lean, axiom and sorry verification

Each command below was run from `formalization_Yangyang/`, one Lean process at a time.

**Blueprint check**

- Command: `check_blueprint.py --root ../blueprint --no-build --lean GE-P4.3`. The brief's argument order, with `--lean` before `--no-build`, makes argparse reject `GE-P4.3`. I reordered the flags and changed nothing else.
- Result: exit 0. Log: `formalization_Yangyang/.lake/logs/angular-p43-acceptance-v1/lean.log`.
- Relevant output: `OK   GE-P4.3: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete)`.
- The remaining lines are WARN lines:
  - The `divByZero, Real.sqrt` confirmation request, answered in §2.
  - Two constitutional-launch configuration notices about other launches.

**Axiom and sorry probe**

- Probe file: `formalization_Yangyang/.lake/logs/angular-p43-acceptance-v1/Probe.lean`. Output: `probe.out` in the same folder. `lake env lean` exited 0.
- `#print axioms GrassmannianYangyang.angularRigidity` prints `[propext, sorryAx, Classical.choice, Quot.sound]`.
- Constant closure: I walked every constant `angularRigidity` uses, transitively, which gives 91617 constants. Exactly two of them reference `sorryAx` directly:
  - `GrassmannianYangyang.externalMorseTracking`, in `GrassmannianYangyang.Frozen.Paper.ExternalMorseTracking`. This is the `lean_target` of GE-X-morseTracking.
  - `GrassmannianYangyang.externalLiouville`, in `GrassmannianYangyang.Frozen.Paper.ExternalLiouville`. This is the `lean_target` of GE-X-liouville.
- Import closure: I also scanned every constant in the import closure whose module root is `GrassmannianYangyang`, `GrassmannianEquidistribution` or `TauCeti`. The same two constants, and no others, reference `sorryAx`.
- So `sorryAx` comes only from the two frozen external stubs.

## 5. Name check

`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/angular-p43-acceptance-v1.md`, run from the formalization_Yangyang folder. The first run reported 2 unresolved names: a folder name and a local hypothesis name. Neither is a declaration, so I removed their backticks. The final run reports `OK` with every name resolved in sources. On the first run the checker's optional Lean probe failed on an unrelated TauCeti import, but no name depended on it.

## Findings

No blocking findings.

- **N1 (non-blocking, provenance).** The manifest's `commit` is `2206fb22016…`, but the candidate is `0c6176f24d…`. `2206fb22016` is an ancestor of the candidate.
  - Between the two commits, `git diff --stat` over formalization_Yangyang, `blueprint/nodes/GE-P4.3.md` and `formalization.json` touches only two files:
    - `formalization.json`, which adds `non_authoring_evidence` to the reviewer roles.
    - An unrelated `GaussBonnet/OrientedSurfaceCurvature.lean`.
  - The four receipt files are byte-identical at both commits, so the manifest's results carry over to the candidate.
- **N2 (nit, style).** The provider computes the hreal_univ identity twice, once in the main theorem and once in `angularRigidity_rigidity`. It also restates the integrand of `J` inline three times in `angularRigidity_rigidity`. This has no effect on correctness. The `quality` check passed.
- **N3 (nit, brief).** The brief's command form `--lean --no-build GE-P4.3` does not parse. `--no-build --lean GE-P4.3` does.
