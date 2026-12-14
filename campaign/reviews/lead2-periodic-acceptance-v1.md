# Acceptance review: GE-S5-periodic (geodesics), v1

## Identity and provenance

- Reviewer: Dispatch `ctx_98dc1007e351`, Task `task_06c668dc4f50`, Orca session `orca_session_id:b6ad88fd-9cbc-48b4-94b0-b19c8b2fe979`; agent claude / model claude-opus-5-5 / effort medium; role reviewer, stage acceptance.
- Independence: I authored nothing in the geodesics package and made no proof contribution. I wrote no Lean and ran no compiler experiments.
- Date: 2026-12-14.

## Reviewed objects

Candidate commit `0a591d3650fae4b6fe1b511bd5fb3effee5e4017` (formalize-thm11). Hashes come from `campaign_ops.py receipt-hashes --commit 0a591d3650fae4b6fe1b511bd5fb3effee5e4017 ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S5-periodic.md | 0753721c3ba55ecddd861bd0c13a7d3ac551148a44f93ec357fb6ea1fab41b3e |
| campaign/reviews/lead2-periodic-integration-v1.json | c5173962e3eaadd9978d660726146b31bd26a9e997be4cdb2d436a80ec49564c |
| paper/sections/05-selection.tex | e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicNondegenerate.lean | b9ce944e2125afdfc9e2520ea22d783b0bd23d30d32bc7e7848c89c36efd2edf |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PeriodicNondegenerate.lean | 29d4d29f2142f4cbea77b5e28735c73528ef8f11a0ac5d56f48a231ba662959e |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PeriodicJacobi/NormalSliceFixed.lean | 238f279dc9f0ff38f4a24f05e01ed74e38aa03aa445c39c0bcf600a019461976 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean | 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5 |
| blueprint/nodes/GE-X-symplecticReturn.md | 4a78139105828d8f756777bc59aafca85e9e6561c097b822947d8fe3718ba052 |

The module and node hashes are identical to the `file-hashes` row of the integration manifest.

## Command receipts

- `check_blueprint.py --root ../blueprint --lean GE-S5-periodic`, run from `formalization_Yangyang`. Exit 0. Log: `formalization_Yangyang/.lake/logs/review-periodic-acceptance-lean.log`. Relevant line: `OK   GE-S5-periodic: proved, conditional on external stub(s) GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete)`. When I first ran it from the repository root, it reported "module file(s) not found" because the lake directory is `formalization_Yangyang`. That was my invocation error, not a finding.
- `check_blueprint.py --root blueprint --check-names campaign/reviews/lead2-periodic-integration-v1.json`. Output: `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
- The integration manifest reports verdict PASS. Every row passes except `integration-baseline` and `consumer-uses`, which are SKIP with stated reasons. I reused those rows and did not repeat them.

## Conditional stub closure

- GE-S5-periodic is **conditional on exactly GE-X-symplecticReturn**. The checker and the manifest `conditional_on` both report this, and nothing else.
- Route: GE-S5-periodicJacobi (accepted) depends on the Floquet/return identification, which rests on the external stub `GrassmannianYangyang.externalSymplecticReturn`. The stub's frozen module contains exactly one `sorry`. The `holes` row reports no other sorry, admit or axiom in the package modules.
- Stub fidelity: the node quotes Contreras, Annals 172 (2010), §2 pp. 766–767, and its paraphrase matches the quote: the linearized Poincaré map on ker λ_θ is ω-symplectic, and (J(0),J̇(0)) maps to (J(a),J̇(a)) for normal Jacobi fields. It adds no prime-period or genericity hypothesis. The stub passed its own independent statement review (ctx_3541524a39d7, `dynamics-symplectic-return-statement-v3.md`). I did not reopen the Contreras PDF; see "Not checked".

## Source fidelity: statement against paper/sections/05-selection.tex

The source is `lem:nondegenerate` (lines 27–31): "Every closed geodesic and every iterate is nondegenerate modulo reparametrization", for g ∈ 𝒪. The proof is at lines 78–95. The frozen statement is:

```
theorem periodicNondegenerate
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (γ : MarkedOrbit g) :
    g.NondegenerateReturn γ.point γ.period
```

Here `NondegenerateReturn p T := ¬ g.HasMultiplier p T 1`. Finding by finding:

1. **Nondegenerate modulo reparametrization**: the transverse return at the marked period has no multiplier 1. This matches the paper's reading at lines 79–83: fixed vectors of the linearized return correspond to periodic normal Jacobi fields, and tangential fields are only reparametrization. Faithful.
2. **Every iterate**: `MarkedOrbit` carries an arbitrary positive marked period, so powers are included. Faithful.
3. **𝒪 = smooth interior**: the statement uses `interior` in the topology of `SmoothMetric`, with the `TauCeti.MetricCInfty` scope open, so this is the C^∞ topology. Faithful.
4. **χ(M)<0 is dropped**: the statement only requires M to be a closed connected smooth surface. This is a strengthening. The argument uses only NoConjugatePoints through GE-S5-periodicIndex and GE-L5.1, so it is sound. It is declared in the node's Statement and Conventions and was passed by the statement review (ctx_f5ace7c946d1). Acceptable.
5. **One-sided orbits**: the paper's antiperiodic remark at lines 83–85 is covered by σ = ±1 in periodicJacobi, periodicIndex and bumpIndex. Faithful.
6. **Uniqueness part of `lem:nondegenerate`**: this node does not claim it. It belongs to other nodes (GE-S5-exist, GE-S5-match). That scoping is correct.

Verdict on the statement: faithful to the source.

## Proof correspondence (Steps 1–4 against the provider)

I read the provider in full (425 lines).

- **Step 1.** `periodicJacobi g γ h1` is called at the full marked period `γ.period`. It returns σ ∈ {±1}, a smooth g-parallel unit normal N with holonomy σ, and a smooth y with σ-twisted periodicity of y and y′. It also gives nonzero initial data and y″ + (scal/2)·y = 0, where scal/2 = K is the Gauss curvature. This is the exact case Step 1 cites, and it matches paper lines 79–86.
- **Step 2.** The primitive orbit is γ₀, with period `minimalPeriod γ.point`. Positivity comes from `minimalPeriod_pos_iff`, using nonstationarity and the given period, and T₀ ≤ T comes from `minimalPeriod_le`. `selfPairs g γ₀ rfl` gives finitely many self-pairs, and `exists_periodic_bump_of_finite` chooses I ⊆ (0,T₀) that avoids the first coordinates of those pairs. The bump χ is a smooth, nonnegative, T₀-periodic `ContDiffBump` composed with `toIcoMod`; its support in [0,T₀) lies inside I, and χ(t₀) > 0. `hisol` derives the isolation hypothesis that fermiControls needs.
  - The node's "T = nT₀ by division with remainder" is not used in Lean. The recurrence on every traversal comes instead from fermiControls holding for all real t with χ T₀-periodic, so only T₀ ≤ T is needed, to place t₀ in (0,T). This is a harmless simplification, not a gap.
  - Paper line 62 ("Fermi box meeting the primitive trace in a single embedded arc") corresponds to this step.
- **Step 3.** `fermiControls g γ₀ I ... (m = 1)` is applied to the primitive orbit. Because γ₀.point = γ.point, its curve is c = π∘φ_t(γ.point). It yields u(c t) = 0, du(c t) = 0 and K_h(c t) = K_g(c t) + εχ(t) at every real t, which is exactly the property used.
  - ε comes from continuity of the conformal ray (`continuous_conformal_ray`) and openness of the interior; I/ε are chosen in that order, so the order of choices is correct.
  - `conformal_preserves_orbit_and_normal` checks the following. The Levi-Civita difference tensor vanishes where u has zero 1-jet, via `leviCivitaConnection_rescale_apply` and `conformalConnectionTensor_exp_two_mul_apply` with zero gradient. Hence c remains an h-geodesic of h-unit speed, and N remains h-parallel, h-normal and h-unit. `exists_trajectory_of_closed` then gives β : MarkedOrbit h of period γ.period with the same base curve.
  - This matches the paper's "arclength and connection on the curve are unchanged" (lines 69–70) and "the curve is still a geodesic" (line 92).
- **Step 4.** `periodicIndex` is applied to (h, β), transported to (c, T) by `periodicIndex_of_eq` (two `subst`s), and gives ∫₀ᵀ (y′² − (K_g + εχ) y²) ≥ 0. `bumpIndex` is applied with K = K_g∘c, which is continuous. Its endpoint hypotheses come from the twisted periodicity at t = 0, the ODE from Step 1, and t₀ ∈ (0,T). It shows the same integral equals −ε∫χy² < 0, and `linarith` closes the contradiction.
  - This is eq:periodic-index (line 86) together with the paper's minimality argument (lines 92–95). Strict negativity, which the paper gets from "a nonzero Jacobi field cannot vanish on an interval", is delegated to bumpIndex through `hinit`.

Every frozen input states the exact case the provider uses. The only properties attributed to frozen definitions are `NondegenerateReturn` (unfolded by `intro`) and `MarkedOrbit` = `PeriodicTrajectory` (the γ₀ record fields). Both follow from their bodies. Verdict on the proof route: correct and faithful to the source.

## Chronology

- The node was frozen at `7a89b85f3` (2026-12-14 02:42:53), after the statement-review publication at `02927eb85` (02:42:10).
- The expansion review was published at `2f1ae658b` (02:53:33).
- The provider was first committed at `834ba31c5` (03:50:44). `git merge-base --is-ancestor 7a89b85f3 834ba31c5` holds.
- The helper `NormalSliceFixed.lean` was first committed at `c04fbfb48` (03:28:19), also after the freeze.
- Changes to the node between freeze and candidate (`git diff 7a89b85f3 0a591d365`): status, proof_inputs (+GE-D1-base/line/lines), provider/layer fields, the Lean correspondence text, and the expansion log line. The Statement and Conventions are unchanged. The frozen module changed only by importing its provider and replacing `by sorry` with the provider call.
- No provider or helper predates the freeze.

## API and quality notes (non-blocking)

- N1. GE-D5-conformal (and GE-D1-flow) are listed as statement inputs and imported by the frozen module, but the frozen statement does not mention `conformalFamily`. The dependency is a statement-input over-declaration with no effect on correctness. Optional cleanup.
- N2. The node's Step 2 narrative ("division with remainder gives T = nT₀") describes more than the formal route needs. The formal route needs only T₀ ≤ T (see Step 2). Optional wording alignment.
- N3. The node says the provider "assembles ... from the five frozen inputs". It also uses the project library lemmas `Library.Jacobi.trajectory_isClosedGeodesic` and `exists_trajectory_of_closed`, which are disclosed in the Step 3 bullet. Fine.

## Verdict

- **GE-S5-periodic: PASS**, accepted as **conditional on external stub GE-X-symplecticReturn** only. It is not complete and must not be audited while that stub remains.

## Not checked

- I did not run a full `lake build` or axiom audit; I reused the manifest's lean, quality, holes and joint-import rows and my own `--lean` receipt above.
- I did not reopen the Contreras PDF to re-verify the GE-X-symplecticReturn quotation. I relied on its passing statement review v3 and on comparing the node's quote with its paraphrase.
- I did not re-review the accepted inputs' providers (GE-S5-self, -Fermi, -periodicJacobi, -periodicIndex, -bumpIndex) or GE-L5.1. They were accepted separately; I checked only that their frozen statements state the cases used here.
- I did not open `paper/main.pdf`; I compared against `paper/sections/05-selection.tex` at the hash above. The manifest's source-provenance row covers the PDF hash.
