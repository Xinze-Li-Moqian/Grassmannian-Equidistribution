# dynamics-wave4-statement-v1: independent statement review

## Identity and provenance

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage statement. Dispatch ctx_e16f155b6c8f, Task task_2f2701746428, Orca session 79263da3-afc3-4bb6-b09e-25d49c925140. The terminal handle variable reads `structworker_450be813-1e98-42bb-9b08-2d09a15e0621`. Its form is not `term_…`, so the Review log lines use the Dispatch id.
- Assigning lead: task_a6897fe1dc43 / ctx_dad8d2deef0d, lead child Run run_8534826cb7b3. Paper coordinator Run run_cef001381d97. Intake dispatch:ctx_6b3063b291d6.
- Independence: I authored nothing in the dynamics package. I wrote no proof, proof scratch or compiler experiment.
- Reviewed candidate commit: 25d924dfb7bfe86178f5f9c02aa4d744bdbc1546. Main HEAD when I wrote this was 3ad62aacd4e3. `git diff --quiet 25d924df HEAD` over the three target modules, the three node files and the input modules HasMultiplier, KupkaSmale, GenericJets and HomoclinicPoint reported no change.
- Candidate blob hashes. I computed them with `campaign_ops.py receipt-hashes --commit 25d924dfb7bfe86178f5f9c02aa4d744bdbc1546 …`, and they equal the Task receipt:
  - ee30f921853e98f016ed33760b500ff7c97f1c56f1ea749c49fb5869ed2f59a2  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SimpleSpectrum.lean
  - 526305934e6b881a1c29344c3881583cbc4e706ca44327c26d1a84ef50aed8fb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma212.lean
  - b5cdda7086f633037a15e407bede4ee5df090f8a92d596ae26838e6405e5d891  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HomoclinicTransversality.lean
  - e03a22ff6d54cf396291dafdf2876c74ec610d805423ff9bb2336b131594f1a2  blueprint/nodes/GE-S2-spectrum.md
  - 3f7c1ab2e4756dce8c6de29a349a47100c18d6d55990c430912ce88d34adf8fc  blueprint/nodes/GE-L2.12.md
  - a5342ad5bef7ac185c130ff8dba78c63a60a4a1559e64fd9346a18e1816c5938  blueprint/nodes/GE-S2-cross.md
- Source working-tree hashes (sha256sum): overleaf/sections/02-preliminaries.tex b211f56488fa9d6d…, paper/sections/02-preliminaries.tex d77e9a84b028787e…, paper/sections/03-conjugate-points.tex 01ec78c3af8d4fa5…

## Verdicts

- GE-S2-spectrum: PASS
- GE-L2.12: PASS
- GE-S2-cross: PASS

None of the three targets is frozen yet, so no fingerprint applies. Advisories B1 and B2 below are for consumers. They are not defects.

## Mechanical checks (rerun by me, serially, one Lean process)

From formalization_Yangyang, I ran `python3 …/check_blueprint.py --root ../blueprint --no-build --review <NODE>` once for each node. Every run exited 0 and printed `[statement checked]`. Each output is byte-identical (`cmp`) to the pre-verified `.lake/logs/<NODE>.review.log`. Each print contains zero `⋯` elisions and no printer fallback marker. `wave4.quality.json` reports `failing_files: 0`. Each module body is `:= by sorry` only. Every binder is explicit and typed, including universes `u v`. The imports are only the frozen input modules: MarkedOrbit, SmoothMetric and HasMultiplier / GenericJets / KupkaSmale. HomoclinicTransversality also imports the library's `Surface.Oriented` for `TauCeti.Manifold.Orientation`, the same import as the frozen GE-T2.14 module.

## GE-S2-spectrum: `GrassmannianYangyang.simpleReturns_spectrum`

Elaborated statement (from the `--review` print): the ambient context is finite-dimensional inner-product `B` with `[Fact (finrank ℝ B = 2)]`, and `M` charted on `B`, `C^∞`, compact and T2. For `g : SmoothMetric B M`, the hypothesis is `∀ γ : g.flow.PeriodicTrajectory, ∃ a b : ℂ, HasMultiplier g γ.point γ.period a ∧ HasMultiplier … b ∧ a ≠ b`. The conclusion has two parts:
1. `∀ γ z, HasMultiplier … z → ∀ n : ℕ, 0 < n → z ^ n ≠ 1`.
2. `∀ γ`, (every multiplier has `‖z‖ ≠ 1`, or every multiplier has `z.im ≠ 0 ∧ ‖z‖ = 1 ∧ ∀ n > 0, z ^ n ≠ 1`) `∧ ¬ HasMultiplier … 1`.

Comparison:
- **Hypothesis vs "simple spectrum for every positive power".** `PeriodicTrajectory` counts every traversal (GE-D1-orbit: "counting all traversals and allowing repeats"). So quantifying over all trajectories covers the prime orbit and every positive multiple nT₀. That matches the node Conventions ("All positive multiples count") and the TeX "the multipliers are simple for every iterate" (paper 02:155). The hypothesis is literally the unfolding of `g.SimpleReturns`, which is `GenericJets.1`. No extra hypothesis appears.
- **Conclusions.** Part 1 is "no power has eigenvalue one" read on multipliers. It equals `g.Nonresonant` and "no root-of-unity multipliers" in the Conventions. The first disjunct of part 2 is definitionally `HyperbolicReturn` and the second is `IrrationalElliptic`; GE-D2-return's consumer block shows both by `Iff.rfl`. The conjunct `¬ HasMultiplier … 1` is `NondegenerateReturn`. It is the n = 1 case of part 1, so it is no stronger than the source.
- **Mathematical truth (my reasoning, not Lean-checked).** The return is area-preserving in dimension 2 (GE-X-symplecticReturn, a proof input). So the multipliers are λ and λ⁻¹, and simplicity forces λ ≠ ±1. If λⁿ = 1, then the n-th iterate has the repeated multiplier 1, which contradicts simplicity at that trajectory; this uses the multiplier-power transfer, a registered import. If some |λ| = 1, then λ⁻¹ = λ̄. λ real would force λ = ±1, which is excluded, so both multipliers are nonreal, unimodular and not roots of unity. The statement follows. It matches TeX 02:153–159.
- **Decomposition.** The node states an abstract plane-map lemma ("real symplectic plane map"), and the Lean statement is its metric-level instance. The Lean correspondence section discloses this, and it is the form GE-L2.12 consumes. Acceptable.
- **A1/A2.** `[Fact (finrank ℝ B = 2)]` is present. Every predicate is evaluated at `γ.point γ.period` of a genuine `PeriodicTrajectory`, which is definitionally `MarkedOrbit g` with a positive true period. Without a chart, the hypothesis would be false whenever trajectories exist, so the statement cannot be cheaply vacuous in the wrong direction.

## GE-L2.12: `GrassmannianYangyang.lemma212`

Elaborated statement: same ambient context with `[Fact (finrank ℝ B = 2)]`. It reads `GenericJets g → g.TransverseIntersections → KupkaSmale g ∧ ∀ γ : g.flow.PeriodicTrajectory, (HyperbolicReturn … ∨ IrrationalElliptic …) ∧ NondegenerateReturn …`.

Comparison:
- **"Metrics in the residual set of Theorem thm:generic-dynamics" (overleaf 02:331–335).** Theorem 2.11 (overleaf 02:~318–323, paper 02:140–146) lists the properties transversality (Γ = Δ included), simple multipliers for every iterate, order-4 nonresonance at elliptic returns and a nonzero Birkhoff coefficient. `GenericJets` (frozen GE-D2-jet) carries simple returns plus the elliptic twist and order-4 conditions. `TransverseIntersections` carries the ordered-pair and diagonal transversality. The hypotheses therefore say pointwise "g has the properties of the residual set". The node's Open-issues note records this, and it matches how the paper uses the lemma (residuality matters only at selection). The jet hypothesis is the strengthened Yangyang `GenericJets` (smooth slice and exact area pullback). That is the frozen form of the Theorem 2.11 property set, not an extra obligation. Only the `SimpleReturns` component is needed for the conclusion, so the stronger form costs nothing in truth. Whether the residual set of GE-T2.11 (`externalGenericJets`) actually supplies `GenericJets ∧ TransverseIntersections` is a bridge on the consumer side (GE-S3-*). It is outside this statement.
- **Conclusions.** "Kupka–Smale" is `KupkaSmale g` = `Nonresonant ∧ TransverseIntersections` (frozen GE-D2-KS). "Every periodic orbit is hyperbolic or irrationally elliptic" maps to the disjunction. "Every iterate is nondegenerate" maps to `NondegenerateReturn` at every `PeriodicTrajectory`, and trajectories include all iterates. Nothing is stronger than the source, and the conclusion is exactly the TeX 02:148–166 argument: GE-S2-spectrum plus the hypothesis `ht`.
- **A1/A2.** Both are satisfied, as in GE-S2-spectrum. `KupkaSmale` itself carries no dimension hypothesis, but the Fact here pins dimension 2, so the hyperbolic/elliptic conclusion is non-vacuous in the intended setting.

## GE-S2-cross: `GrassmannianYangyang.homoclinicTransversality`

Elaborated statement: same ambient context with `[Fact (finrank ℝ B = 2)]`, plus `[SecondCountableTopology M] [ConnectedSpace M]`, `(o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))`, `g`, `KupkaSmale g` and `γ : PeriodicTrajectory` with `HyperbolicReturn γ.point γ.period`. The conclusion is `g.HasTransverseHomoclinic γ.point`. By definition (Homoclinic.lean) that is `∃ q, q ∉ g.flow.orbit p ∧ Approaches p q atTop ∧ Approaches p q atBot ∧ g.transverse p p q`.

Comparison:
- **Source.** The source is overleaf 02:350–358: thm:homoclinic, followed by "The Kupka–Smale condition with Δ=Γ gives transversality". Also paper 02:161–166 and 03:261–265. The node Statement reads "a smooth Kupka–Smale metric on a closed oriented surface each hyperbolic periodic orbit has a transverse homoclinic point off the orbit". The Lean conclusion carries a point off the orbit, weak-stable and weak-unstable membership (the node's "belongs to both weak branches"), and transversality of the γ-stable and γ-unstable planes ("same orbit twice"). This matches.
- **Hypotheses.** Its binder set is identical to that of the frozen and reviewed GE-T2.14 `homoclinicPoint`: orientation datum, second countable and connected. So the step is exactly `homoclinicPoint` followed by `hk.2 γ γ hh hh q`, and it adds no hidden obligation. `ConnectedSpace` follows the surface convention ("closed, connected"). `SecondCountableTopology` is automatic for a compact finite-dimensional manifold. The `o` datum expresses "oriented".
- **A1/A2.** Both are satisfied.

## Advisory findings (not FAIL)

- **B1 (GE-S3-mark bridge).** The consumer `orientedMark` states orientability as Mathlib-style `Orientable IB M`, while GE-S2-cross takes the data `o : TauCeti.Manifold.Orientation …`. The consumer's proof must produce `o` from `Orientable`, presumably through the `Surface.Oriented` library. The instance context of `orientedMark` (Fact, SecondCountable, Connected) matches. This is a proof-time bridge, not a statement defect, and the frozen GE-T2.14 uses the same binder.
- **B2 (GE-L2.12 consumers).** Consumers that apply `lemma212` to residual metrics need a bridge from the raw `externalGenericJets` (GE-T2.11) conclusion to `GenericJets g ∧ g.TransverseIntersections`. That bridge is not part of this node.

## Not checked

- Proofs, axiom closure and the full build. I compiled nothing beyond the three `--no-build --review` runs.
- The cited literature itself: Contreras Theorem C and Contreras–Oliveira Theorem A. None of the three targets is external.
- Whether the bridges named in B1 and B2 are provable.
- The mathematical-truth arguments above are my reasoning, not Lean-checked.

## Report receipt check

`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/dynamics-wave4-statement-v1.md`, run from formalization_Yangyang. The first version of this report (commit cfd59582) failed it on one backticked directory name. I fixed that in this version. The receipt for this version is in the deliveries, computed after its commit.
