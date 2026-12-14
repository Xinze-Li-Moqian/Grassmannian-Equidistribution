# Acceptance review: GE-S4-pair (currents), v1

- Reviewer: ctx_5c7976616d56 (Dispatch), Task task_29e02314cfe1, Orca session 0cac0a5a-e3ad-4a23-9271-36151360343d; claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. I authored nothing in the currents package and made no proof contribution.
- Date: 2026-12-14
- Candidate: d91749767950728c69d61831eed776d6a2ef7ab5 (contained in main HEAD fbb299c3c78f1fca57078e8cc1d0e07666e580b2); the reviewed files are unchanged between bf5204bab and HEAD (`git diff bf5204bab HEAD --stat` on them is empty).

## Verdict

**GE-S4-pair: PASS, conditional on exactly the external stub GE-S4-Bonahon** (`GrassmannianYangyang.externalBonahon`, frozen `by sorry`). Not complete; not to be audited while that stub remains.

## Hashes

```
commit d91749767950728c69d61831eed776d6a2ef7ab5
sha256 5276e458d740dce2868474a2330e224e60190c7aa1c0df4d86c8e415bbf2302f  blueprint/nodes/GE-S4-pair.md
sha256 e9bdf6b33cc7f9dbf4785eec22d439ecb68c59dd7152f2c44a985d161bf02a29  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverIntersection.lean
sha256 de9f773448c18467be0b3e8ac5934aa1945c51d11de4cf2a1a499d7ba30bd606  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientationCoverIntersection.lean
sha256 258e1c261c7a403f2da230d1a33f3889785294851e65859bebb6882b5e92e1ac  formalization_Yangyang/GrassmannianYangyang/Library/Measures/KleinCover.lean
sha256 ce4bf09cebf3c4f1117849888c4f599e797266ef40959c89238ee20276bc962c  formalization_Yangyang/GrassmannianYangyang/Library/Measures/KleinCoverDisk.lean
sha256 f0aac951fc90ac73d98ebd8b64af63166684871aee51ec1d728c9e6b95e70307  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalBonahon.lean
sha256 e1ae0baa166f05de5dc8c525f06336f7abb0d49869f775ba3268c0ccb526ca7c  campaign/evidence/currents-pair-integration.json
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
(computed by: campaign_ops.py receipt-hashes --commit d91749767950728c69d61831eed776d6a2ef7ab5 <the eight paths above>)
```

The four module hashes and the node hash equal those in the integration manifest's `file-hashes` check.

## Executed commands (receipts)

- `check_blueprint.py --root ../blueprint --lean GE-S4-pair` from formalization_Yangyang: exit 0, `OK   GE-S4-pair: proved, conditional on external stub(s) GE-S4-Bonahon (proved modulo cited results frozen as `by sorry`; not complete)`, plus `WARN GE-S4-pair: reviewer confirms intended Lean meaning of divByZero, Real.sqrt`. Log formalization_Yangyang/.lake/logs/pair-acc/lean.out. (Run from the repository root it fails with "module file(s) not found"; the run from formalization_Yangyang is the valid one.)
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S4-pair.md ../campaign/reviews/currents-orientation-cover-expansion-v3.md` from formalization_Yangyang: `OK ../blueprint/nodes/GE-S4-pair.md: 42 name(s) resolved, 0 unresolved`; `FAIL ../campaign/reviews/currents-orientation-cover-expansion-v3.md: 3 of 11 name(s) unresolved: formalization_Yangyang (line 29); Upstairs-Domain binder (line 66); axisMeasure (line 82)` (binder name hyphenated here) (see finding F1). The Lean probe itself failed on an unrelated import (TauCeti.Analysis.Calculus.TangentCon).
- `campaign_ops.py check-receipt campaign/evidence/currents-pair-integration.json`: `17 hash claims, 0 mismatches, 17 unchecked` (JSON-keyed hashes carry no path on the line; I checked the module and node hashes directly with receipt-hashes above, all equal).
- Chronology: `git merge-base --is-ancestor 3108e0dd0 X` holds for X = eb0e0a162 (provider added), 86cb2a2b6 (Library export, a276), bf5204bab (link), d91749767; and expansion v3 publication 0b1c7ae0b precedes eb0e0a162. The node's Proof section is unchanged between 0b1c7ae0b and bf5204bab (diff touches only status, provider front matter and the Lean correspondence list).

## Source fidelity

Source (`paper/sections/04-currents.tex:52-57`): "Also $i_{\widehat M}(J\alpha,J\beta)=2i_M(\alpha,\beta)$ by taking two translates of a fundamental domain. This gives the assertions about the pairing downstairs." The assertions meant are those of Bonahon's Proposition 4.5 (continuous, symmetric, bilinear) transported to the possibly non-orientable M.

Frozen `orientationCoverIntersection`: for a fixed upstairs base point x, the hyperbolic disk chart `e` with the arsinh distance formula, compatible `deck`/`boundary`/`action`, a coset representative `b ∉ range j` with `Γ = range j ∪ b·range j` (index two; only consistent when the orientation cover is connected, i.e. M non-orientable), and arbitrary downstairs/upstairs Borel fundamental domains `D`, `Dhat` of the linked locus, it gives
1. `i_up(Dhat)(Jα,Jβ) = 2 * pairing α β`, with `J` the identity on the underlying measure (matches "J retaining the same measure on E");
2. finiteness and symmetry of `pairing`;
3. joint continuity of `pairing` on `Downstairs × Downstairs` for the frozen vague topology;
4. additivity and ℝ≥0-homogeneity in each argument, stated on underlying product measures evaluated at `D`.

This is the source claim, made precise. Finiteness is an addition the source implies (Bonahon's pairing is ℝ₊-valued). The divByZero and Real.sqrt warning does not apply: for z, w in the open disk, `(1-‖z‖²)(1-‖w‖²) > 0`. The statement review (ctx_cbc90a4da3ad) already passed it; I agree.

## Steps 1–5 against the provider

- Step 1 (connected cover, countability, Klein conjugacy, orientation, properness, core = disk): `connectedSpace_cover h x b hb`, `countable_fundamentalGroup_cover`, `fundamentalGroup_map_injective`, `upstairs_bonahon_hypotheses` (coshSq, area positivity, freeness, properness, line incidence), `upstairs_fundamental_domain`, `limitSet_eq_circle` and `disk_subset_convexHull_circle` give `core = univ`. Matches the Step 1 text.
- Step 2 (crossing equivariance and freeness on linked pairs): `meetsChord_transport`, `linked_equivariant_and_free`. Freeness upstairs comes from injectivity of `j`, as the text says.
- Step 3 (transversal independence, Ψ = `lineEquiv`, Bonahon application): `transversal_measure_eq` (countable partition argument), `continuous_map_lineEquiv`, `upstairs_transversal_eq_bonahon` identifies `Iup μ ν` with `(μ.map Ψ).prod (ν.map Ψ)` of Bonahon's crossing set X; `upstairs_pairing_properties` applies **only the second clause** of `externalBonahon` for `Γ := FundamentalGroup Cover x`, with the hypotheses discharged as in Step 1 and membership in C from regularity, invariance and `core = univ`. Symmetry and `ContinuousOn` on C×C are composed with the continuous pushforward pair. Correct, and the oriented hypothesis (area positivity) is used only upstairs, which is why the paper passes through the cover.
- Step 4 (index-two doubling): `indexTwo_double_transversal` proves `D ∪ T_b D` is a disjoint Borel upstairs transversal using the coset hypotheses and freeness; `indexTwo_pairing_double` gives `Iup(Dhat)(Jα,Jβ) = 2 · pairing(D) α β` via full invariance under `b`. Finiteness downstairs is taken from `intersectionFundamentalDomain` (GE-S4-domain), `.2 α β D D).1`, which states exactly `pairing ≠ ⊤` for any Domain; this is the exact case used.
- Step 5 (descent): symmetry by multiplying the doubled upstairs symmetry by 2⁻¹ (valid in ℝ≥0∞ since 2 ≠ 0, ⊤); continuity as `(2⁻¹ * ·) ∘ Iup ∘ (J × J)`, with `J` continuous because both current topologies are the same induced test topology on `Measure E` (accepted by Lean as `continuous_subtypeVal.subtype_mk`); bilinearity via `pairing_bilinearity action D`, from product-measure identities, independent of Bonahon. Matches the text.

The mathematical route is the paper's: two translates of a downstairs domain form an upstairs domain, and the oriented-cover Bonahon pairing descends. No gap found.

## Reuse rule and imports

The provider's imports are Frozen modules (`CurrentIntersection`, `OrientationCover`, `SmoothMetric`, `ExternalBonahon`, `IntersectionFundamentalDomain`), the shared `Library.Measures.KleinCover`/`KleinCoverDisk`, Mathlib and TauCeti. No direct `Provider.*` import of another node and no `GrassmannianEquidistribution` `Paper.*` import (grep over the three package files, no hits for `GrassmannianEquidistribution`, `import .*Provider`, `sorry`, `axiom`, `admit`). GrassmannianYangyang.Provider.Paper.IntersectionFundamentalDomain is reached only transitively through the frozen GE-S4-domain module, as the frozen-to-provider link requires. The Library modules import only Frozen, Mathlib and TauCeti modules.

## Conditional stubs

`check_blueprint.py --lean` reports exactly GE-S4-Bonahon. It is a direct proof input with `external: true`, frozen `by sorry` at `ExternalBonahon.lean:59`; the provider calls it once (line 855). GE-S4-domain is accepted and introduces no further stub in the report. The stub's statement (Bonahon Props. 4.4–4.5 in the Irmer–Przytycki–Tapie translation, closed hyperbolic oriented case in the Klein disk) is faithful for the clause used here: the hypotheses require orientation-preserving (area-positive), free, properly discontinuous isometric actions with a compact core, matching the oriented upstairs surface. Its own statement review is outside this assignment.

## Findings

- F1 (minor, non-blocking): check-names reports 3 unresolved names in the cited expansion review v3: formalization_Yangyang (a directory), Upstairs-Domain (the UpstairsDomain let binder of the frozen statement, not a declaration) and axisMeasure (a binder/notion of GE-S4-density's proof text, not a GE-S4-pair name). None is a cited Lean declaration of this package's proof; the node file itself resolves all 42 names.
- F2 (quality, non-blocking): the provider (1170 lines) and `KleinCoverDisk.lean` (1396 lines) exceed the 1000-line warning in the integration quality check. Not a correctness issue.
- F3 (operational note): `check_blueprint.py --lean` must be run from formalization_Yangyang; from the repository root it reports missing module files.

No blocking findings.

## Not checked

I did not rebuild modules or run an axiom audit (relying on the checker's `proved` and the integration manifest's `holes` PASS). I did not read every helper proof in the Library modules line by line; I read the provider's top-level structure, the Bonahon application and the final assembly. I did not review GE-S4-Bonahon's or GE-S4-domain's own source fidelity beyond the exact clauses used here. Remote verification was not run.
