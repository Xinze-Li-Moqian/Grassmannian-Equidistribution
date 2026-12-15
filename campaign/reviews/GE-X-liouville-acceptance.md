# GE-X-liouville acceptance review (interface version 1)

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance. Dispatch `ctx_b57895ad923a`, Task `task_29a9836b9640`, Orca session `f9985104-4ff6-4e5a-9f6e-95b10ed10998`. I authored nothing in package literature and made no proof contribution.
- Assigning lead: Lead 9 (through the Task). Independent copy goes to the paper coordinator Run `run:run_cef001381d97`.
- Candidate: `3de565a954287a6c7e916acb14034b944ef6adc1` ("Prove GE-X-liouville via symplectic Cartan-Liouville disintegration") on `formalize-thm11`. It is contained in main HEAD `14134dda50e66a05c6c8007d0ff850e2f810e9a3`. `git diff 3de565a954 HEAD` is empty for all five files below, and the working tree has no changes to them.
- Date: 2026-12-14.

## Reviewed blobs

Pasted from `campaign_ops.py receipt-hashes --commit 3de565a954287a6c7e916acb14034b944ef6adc1 …`. Every value matches the Task's receipt.

| Path | sha256 |
| --- | --- |
| `blueprint/nodes/GE-X-liouville.md` | `e3507e70ad08310c83b92eb1867c1eba6774491d5ed4e04d45cd09cdb63072d1` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean` | `53f1feb1e4c25913915008d52fcaf6f76dd7fd9b54913c37059219e5a11ebb41` |
| `formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/CartanLiouvilleMeasure.lean` | `c31d9fba4e006c7c1b1c747230ef1b6079ffbd53085b1915871a0c209044ee65` |
| `formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/GeodesicLiouville.lean` | `c4b28272901fcd9811ba2f84d493ccc08e78b4926c7a9258457b4b5203a33a0b` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ExternalLiouville.lean` | `cf44335ef82dbf8bc645422fe1695f9aa0838cb34ec0e4656682e398bd1f6519` |

## Mechanical receipts (executed by me)

All commands ran in `formalization_Yangyang`, except quality_report, which ran from the repository root. Logs are under `formalization_Yangyang/.lake/logs/`.

1. `check_blueprint.py --root ../blueprint --lean GE-X-liouville`: exit 0, `OK   GE-X-liouville: proved` (log `review-liouville-check.log`). Its only other lines are two `WARN constitutional launch …` lines about unrelated launches. The result is `proved`, with no `conditional on external stub(s)` label. The check covers fingerprint immutability against `n1:0000000087dae9ec`: it reports a changed type or body as a problem, and it reported none.
2. `check_blueprint.py --root ../blueprint --lean GE-X-liouville --deep`: exit 0, `OK   GE-X-liouville: proved` (log `review-liouville-check-deep.log`). In deep mode the verdict uses Lean's full axiom set of the frozen declaration, including TauCeti and Mathlib. So it has no `sorryAx` and no non-standard axiom anywhere in its closure.
3. `quality_report.py --linters --lake-dir formalization_Yangyang <the four .lean files>`: exit 0, `4 file(s) checked, 0 failing`, `info private: 2` (log `review-liouville-quality.log`).
4. `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-X-liouville.md ../campaign/worker-reports/ge-x-liouville-flow-api.md ../campaign/worker-reports/ge-x-liouville-measure-bridge.md`: exit 1 (log `review-liouville-checknames.log`).
   - It resolved 173 of 183 names from sources. The Lean fallback probe failed to elaborate: `import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt'`. That is a probe import clash, not a defect of this package.
   - The node has 1 of 40 names unresolved: `ExternalInputs.liouville` (line 113). See Finding 6.
   - The worker reports have 9 unresolved names. They are listed under Finding 6.

## History and freeze order (`git log` at the candidate)

- Node: specified 2026-12-13 16:35 (960032917). Lean names registered at a9ec5bb8b. Statement review PASS at 3fe66a1a9. Frozen as an external stub at 5edd975dd (2026-12-13 17:15). Proved at 3de565a95 (2026-12-14 22:07).
- Frozen file: stub prepared at 7f021187a (2026-12-13 17:07). Migration renames followed at 25297d554 and 349e67026. The only change at the candidate is `by sorry` → `Provider.externalLiouville B M` plus the provider import. The binders and the type are untouched, which agrees with receipt 1.
- Provider, CartanLiouvilleMeasure and GeodesicLiouville: all created at 3de565a95, after the freeze. **No provider or helper Lean predates the freeze.**
- At the candidate the node changed `status: statement-frozen → formalized`, removed `external: true`, and added `provider_target`/`provider_module`/`layer`. Its Statement and Conventions sections are unchanged.

## Findings

1. **Statement preservation (PASS).** The frozen type is unchanged, and receipt 1 matches fingerprint `n1:0000000087dae9ec`. The predicate `GrassmannianEquidistribution.External.Liouville` is in `GrassmannianPorted/Paper/External/Liouville.lean`, which the candidate did not touch. I re-read its body: `Nonempty (Orientation IB M (Fin 2)) → ∀ g t F, liouvilleIntegral g (F ∘ g.flow t) = liouvilleIntegral g F`. Here `liouvilleIntegral` is ∫ over `g.area` of ∫₀^{2π} along `framedDirection (frameAtPoint x)`.
   - I agree with the source analysis of the statement review (`campaign/reviews/GE-X-liouville-statement.md`): this is PSU §3.6.2's dΣ³ = dV² ∧ dS_x, specialized to closed connected surfaces, and its invariance under φ_t.
   - I did not re-open the PSU PDF. It is not in the checkout. For the quotation I rely on that review, which recorded PDF sha256 `58a266e9…` matching the node.
2. **Proof completeness (PASS).** Deep mode gives standard axioms only (receipt 2). `Provider.externalLiouville` is `fun _ g t F ↦ Library.Dynamics.liouvilleIntegral_comp_flow g t F`: it discards the orientation hypothesis and applies the library theorem to the same `g t F`. The library theorem's binders (`[MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]` plus the section variables) are exactly the frozen ones. There are no hypotheses, hooks, structure fields or `sorry`.
3. **Mathematical route (PASS).** I read both library files in full at the main points. The argument is correct.
   - **Step 1.** By TauCeti, the Cartan 2-form of the hyperregular kinetic Lagrangian ½|v|² is symplectic. Its Hamiltonian field for the energy is `geodesicSpray`, which is complete. So `globalFlowDiffeomorph` preserves `liouvilleMeasure 2`, and `heq` identifies it with `UnitTangent.sprayFlow`.
   - **Steps 2–3.** The Legendre map pushes μ_L to the canonical Liouville measure on T*M. On a Darboux cotangent chart that measure is Lebesgue. The fibre change of variables w ↦ T_x w has |det T_x| = √det(Gram) = `chartVolumeDensity`, and gluing over a finite chart cover gives ∫ h dμ_L = ∫_M ∫_ℂ h(x, frame_x w) dw d vol_g. The overall constant is irrelevant to invariance, and Lean fixes it anyway.
   - **Step 4.** `sprayFlow t (x, r u) = (r-scaled) unit flow at time r t`, by `maximalGeodesic_smul` and the chain rule. Geodesic completeness comes from compactness.
   - **Step 5.** Integrate the radially constant lift of F ≥ 0 over the annulus 1<|v|<b. By polar coordinates and Step 4 this gives ∫_{1}^{b} r I(rt) dr. Flow invariance from Step 1 makes it equal to ∫_{1}^{b} r I(0) dr for every b ≥ 1. I is continuous (joint continuity of the flow, compact SM), so the one-sided FTC at b = 1 gives I(t) = I(0). The split F = F⁺ − F⁻ and linearity extend this to all real F.
   - The identification of `riemannianVolume` (with the `RiemannianBundle` set from `g`) with `g.area` is closed by `rfl`, which is consistent with GE-D1-area.
   - The orientation hypothesis really is unused. The theorem proved is slightly stronger than the frozen predicate, which is harmless.
4. **Inputs (PASS).** `proof_inputs: []`. The proof uses the statement inputs GE-D1-flow (`g.flow`, `UnitTangent.flow`/`sprayFlow`), GE-D1-area (`g.area`) and GE-D1-angle (`angularLaw`, `integral_framedLaw`) only through their Lean bodies, and the properties used follow from those bodies (Lean-checked). No frozen input is cited for a case it does not state.
5. **API and quality (PASS).**
   - Public API: `cartanLiouvilleMeasure`, `sprayFlow_measurePreserving_cartanLiouville`, `lintegral_cartanLiouville_eq_riemannianVolume` and `liouvilleIntegral_comp_flow` in `GrassmannianYangyang.Library.Dynamics`. All are docstringed and general: an arbitrary smooth `RiemannianBundle` on a closed surface, with no paper-specific notation.
   - The helpers are `private`, and the provider is a thin one-liner.
   - Files are 821 and 655 lines, under the 1000-line warn threshold, with no heartbeat options or `native_decide` (receipt 3).
6. **Blueprint correspondence (PASS, with non-blocking findings).**
   - The Proof section's Steps 1–5 match the Lean declarations one to one (Step 1 ↔ `sprayFlow_measurePreserving_cartanLiouville`, Step 2 ↔ `map_symm_volume_darbouxCotangentChart`, Step 3 ↔ `lintegral_cartanLiouville_eq_riemannianVolume`, Step 4 ↔ `sprayFlow_smul`, Step 5 ↔ `lintegral_cartanLiouville_annulusLift` / `liouvilleIntegral_comp_flow_of_nonneg` / `liouvilleIntegral_comp_flow`). The `## Lean correspondence` list names the actual provider and library declarations.
   - (a) **Unresolved name in the node (non-blocking).** check-names cannot resolve `ExternalInputs.liouville` (node line 113). It is a provenance pointer to the sibling Lake project. I verified that it exists as `theorem liouville : External.Liouville B M := by sorry` in `git show 836d63c:formalization/ExternalInputs/Liouville.lean` (namespace `ExternalInputs`, line 29). It predates the freeze and was in the statement-reviewed text. Suggested fix: qualify it as a path-only reference, or exempt the sibling project in report_names, so that check-names passes.
   - (b) **Signature block (nit).** The "Registered signature" block shows the ported origin's `ExternalInputs.liouville` signature, not the frozen `GrassmannianYangyang.externalLiouville` signature with explicit `(B : Type u) … (M : Type v)`. The two are equivalent in content.
   - (c) **Step 3 integrates over `g.area` (nit).** The node's Step 3 writes `∂(g.area : Measure M)`, but the Lean theorem states `riemannianVolume IB M` for a general bundle. They agree definitionally when the bundle comes from `g`.
   - (d) **Worker reports (non-blocking).** They are not acceptance evidence, but they contain 9 unresolved names: `TauCeti.exists_contMDiffAt_localFlow`, `dα_g`, `b_prod`, `Basis.addHaar_map`, `Complex.polarCoord.target`, `cartanLiouville_integral_eq_fibre_integral`, `GrassmannianPorted`, `Mathlib.MeasureTheory.Integral.IntervalIntegral`, `tangentLiouvilleIntegral`. Some are math notation or module names, and some are planning names that do not exist. The Lean probe failure means the Mathlib-only ones were not re-checked. None of them is cited by the node.

## Verdict

**GE-X-liouville: PASS** (acceptance). It is proved unconditionally: no external stub, and Lean's full axiom set is standard. Findings 6(a)–(d) are non-blocking documentation items for the lead.

## Not checked

- No full build or global axiom audit. Receipts 1–2 elaborated what the checker needs.
- I did not re-read the PSU PDF (it is not in the checkout); I relied on the statement review's quotation check.
- I did not read every private lemma line by line in `CartanLiouvilleMeasure.lean` lines 190–770 (chart source/target, Gram determinant). Lean checks them, and I judged only their statements and role in the route.
- I did not inspect TauCeti's symplectic Liouville or Legendre theorems beyond their use; the deep axiom check covers their soundness.
- check-names could not run its Lean probe because of the import clash noted above.
