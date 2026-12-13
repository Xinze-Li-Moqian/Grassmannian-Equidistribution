# measures statement review, interface v1, batch 2 (GE-S2-sheet, GE-L2.2)

## Identity and provenance

- Reviewer: Dispatch `ctx_91f5356f21ee` (Task `task_d10cbf01ae86`); agent claude / model claude-opus-5-5 / effort medium; role reviewer, scope statement. Orca session `057e0cac-322d-4d50-aa7f-cf01743c50eb`; `$ORCA_TERMINAL_HANDLE` = `structworker_3a3a96c9-2690-4305-9342-64408a64aaf8`.
- Assigning lead: Task `task_4458ab425f65`, Dispatch `ctx_842d321192f9`, Run `run_31f10e353a83`.
- Independence: I authored nothing in the measures package, including the inputs reviewed here.
- Date: 2026-12-13.

## Reviewed versions

Candidate commit `504771b4cb0f7b0666c66f3cd1cdea07378344ae`. Main HEAD `a73938a6e907a32da99ab65832984eefc4098774`. The four target files do not differ between the candidate and HEAD (`git diff --quiet 504771b4c HEAD -- …`, exit 0), and none have uncommitted changes.

Hashes are from `campaign_ops.py receipt-hashes --commit 504771b4cb0f7b0666c66f3cd1cdea07378344ae …`:

```
sha256 b02db6b0bc925ba8b94126128327abaa1ecdf965758e13a7b91d29efe456403b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean
sha256 735b41f3c1a265c8cad92b70b14d5b05136439055aebc026b34ca385bbc0dae8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean
sha256 65c4db75308a25e52faaf7f2c9eb0fd33556fda8355e742958820ed72680ce56  blueprint/nodes/GE-S2-sheet.md
sha256 228c107d379bb8fbf3207e46710afb5636f8b0578eaa56d59e754e6b194bb5e8  blueprint/nodes/GE-L2.2.md
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 51faa953b035226cece86e2ec07caf65d8d1571330818ee5f4fd919f4211eb14  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean
```

All of these match the prefixes given in the Task.

## Commands executed

- `check_blueprint.py --root ../blueprint --no-build --review GE-S2-sheet` (run from the formalization_Yangyang directory), exit 0. The print is complete: `[statement checked]`, 0 occurrences of `⋯`, no printer-failure or fallback marker. The only operation flag is `divByZero: x / 0 = 0`.
- `check_blueprint.py --root ../blueprint --no-build --review GE-L2.2`, exit 0. The print is complete: `[statement checked]`, 0 `⋯`, no fallback, no operation flags.
- `campaign_ops.py receipt-hashes` as shown above.
- No `lake build` and no compilation. I relied on the author-reported individual compiles (exit 0) and the quality report; I did not re-run either.

## Source

overleaf/sections/02-preliminaries.tex:36-59 (`lem:orientation-lift`) says: M is nonorientable; p is the connected orientation double cover; ĝ = p*g; Π is the induced covering of unit bundles. For μ ∈ P_g, the equal-weight lift (∫ψ dμ̂ = ∫ ½ Σ_{Π(x̂,v̂)=(x,v)} ψ(x̂,v̂) dμ) lies in P_ĝ. Also π̂_*μ̂ = dA_ĝ/(2A_g) = dA_ĝ/A_ĝ, Π_*μ̂ = μ and Π_* m_ĝ = m_g. Uniqueness upstairs implies uniqueness downstairs.

paper/sections/02-preliminaries.tex:26-38 says the same. It adds that flow and reversal map each fibre of Π bijectively to the corresponding fibre, and that the base projection is dA_ĝ/(2A_g) "since both sheets have equal weight".

## Meaning of the cover data (GE-D2-cover, frozen, fingerprint n1:000000000a7ace4a:0000000044ffb96a)

In `c := orientationCover g`:
- `c.2.2.1` is ĝ, the pullback metric `OrientationLift.metric g` on `TauCeti.Manifold.OrientationCover 𝓘(ℝ,B) M`.
- `c.2.2.2.1` is Π, which is `sphereProjection g`.
- `c.2.2.2.2.1` is the sphere deck involution.
- `c.2.2.2.2.2` is the lift `(sphereTwoSheeted g).lift`.

I checked the library definitions in `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean`:
- `TwoSheeted p d` requires that p is surjective, d is an involution, d has no fixed point, and `p x' = p x ↔ x' = x ∨ x' = d x`.
- `lift` is the mixture of the midpoint of Dirac masses at x and d x.

So, for any right inverse s of Π, the fibre of Π over z is exactly {s z, τ(s z)}, two distinct points. The expression (f(s z) + f(τ(s z)))/2 is therefore exactly ½ Σ_{Πŵ=z} f(ŵ), and it does not depend on which right inverse s is chosen (measurable or not). The integral formula in the Lean statement is the source's defining formula, stated for continuous tests, as in the source.

## GE-S2-sheet: `GrassmannianYangyang.orientationSheetLift`, verdict PASS

The statement has 8 conjuncts. I compared each with the node Statement and the source.

1. **Sheet-averaging integral formula.** For every probability μ and every f in C(S_ĝ, ℝ), with any right inverse s of Π: ∫ f dμ̂ = ∫ (f(s z) + f(τ s z))/2 dμ. This matches the source formula (see the section above). The `/ 2` is division by the literal `(2 : ℝ)`, so the divByZero flag is harmless. The integrals are Bochner integrals of bounded continuous functions on compact spaces against probability measures, so they are integrable and the junk value 0 never arises.
2. **Π_*μ̂ = μ for every downstairs probability μ.** This matches the node ("For every downstairs probability μ") and the source (Π_*μ̂ = μ). `ProbabilityMeasure.map` along a continuous map is the genuine pushforward.
3. **`(area ĝ).mass = 2 * (area g).mass` in NNReal.** This matches "the upstairs area has twice the mass" and the identity A_ĝ = 2A_g implicit in dA_ĝ/(2A_g) = dA_ĝ/A_ĝ.
4. **If μ projects to areaProbability g, then μ̂ projects to areaProbability ĝ.** This is the source's π̂_*μ̂ = dA_ĝ/A_ĝ. It is stated under the weaker hypothesis "base marginal is dA_g/A_g" rather than μ ∈ P_g, which is still correct: the base marginal of μ̂ is the equal-weight lift of the base marginal of μ. Together with conjunct 3 this also gives the dA_ĝ/(2A_g) form.
5. **Π ∘ φ^ĝ_t = φ^g_t ∘ Π for every t and z.** This matches "Flow and reversal intertwine" and the paper's "Flow and reversal map each fiber of Π bijectively".
6. **Π ∘ ι_ĝ = ι_g ∘ Π.** Same as conjunct 5, for reversal.
7. **μ ∈ admissible g → μ̂ ∈ admissible ĝ.** This matches "If μ∈P_g then μ̂∈P_ĝ".
8. **`(liouville ĝ).map Π = liouville g`.** This matches Π_* m_ĝ = m_g.

The print shows every coercion: `↑μ` to a Measure, `⇑Π` as a function, `ContinuousMap` coercions, and `Flow.toFun`. All are standard. Universe levels are consistent: the cover lives in `max u v`.

**Finding S1 (non-blocking, generalization).** The hypotheses include no nonorientability of M and no connectedness of M or of the cover. The node Statement for GE-S2-sheet does not ask for them either. `TauCeti.Manifold.OrientationCover` is always a two-sheeted cover; `TwoSheeted` is proved for it without orientability. Every conjunct is true for orientable M too, where the cover is two disjoint copies, so the statement is a true generalization. It is not a weakening. The `[Nonempty (OrientationCover …)]` hypothesis is harmless: it follows from `[Nonempty M]`, and it is needed only for `admissible`/`liouville` upstairs to typecheck.

**Finding S2 (non-blocking).** `[SecondCountableTopology M]`, `[T2Space M]`, `[CompactSpace M]`, `Fact (finrank ℝ B = 2)` and Borel structure encode "closed smooth surface", as for the accepted GE-D1 inputs. `ConnectedSpace M` is not required, which is again a harmless generalization.

The verdict is PASS: every assertion in the node Statement and in the source's lem:orientation-lift lift data is present and faithful. The added integral formula and base-marginal conjuncts are the source's own definitions and claims.

## GE-L2.2: `GrassmannianYangyang.orientationDoubleCover`, verdict PASS

The statement has 5 conjuncts.

1. **For μ ∈ admissible g: μ̂ ∈ admissible ĝ, π̂_*μ̂ = areaProbability ĝ, and Π_*μ̂ = μ.** This matches "belongs to P_ĝ", "π̂_*μ̂ = dA_ĝ/A_ĝ" and "Π_*μ̂ = μ". The lift μ̂ is `c.2.2.2.2.2 μ`, which is the source's equal-weight lift by the TwoSheeted analysis above. The defining formula itself is carried by GE-D2-cover and by conjunct 1 of GE-S2-sheet.
2. **`(area ĝ).mass = 2 * (area g).mass`.** This gives the source's equality dA_ĝ/(2A_g) = dA_ĝ/A_ĝ. With conjunct 1 it yields π̂_*μ̂ = dA_ĝ/(2A_g).
3. **Labelled project addition `map_admissible`: ν ∈ admissible ĝ → Π_*ν ∈ admissible g.** I checked this against the node Conventions' labelled addition ("pushforward along the local isometry Π sends every ν ∈ P_ĝ to Π_*ν ∈ P_g"). It is mathematically true:
   - Π intertwines flow and reversal (GE-S2-sheet conjuncts 5 and 6), so Π_*ν is flow- and reversal-invariant.
   - π_g ∘ Π = p ∘ π̂, so the base marginal of Π_*ν is p_*(dA_ĝ/A_ĝ). This equals dA_g/A_g because p is a 2-to-1 local isometry with A_ĝ = 2A_g.
   - It is a probability.

   It is correctly labelled and is needed by GE-S2-liouville.
4. **`(liouville ĝ).map Π = liouville g`.** This matches Π_* m_ĝ = m_g.
5. **`admissible ĝ = {liouville ĝ} → admissible g = {liouville g}`.** This is "uniqueness of the admissible probability upstairs implies uniqueness downstairs". Formalizing uniqueness as "equals the singleton of Liouville" is equivalent to "is a singleton", because m_g ∈ P_g (GE-D1-liouville, and the source's lem:closed-graph says "containing m_g"). The implication is true by conjuncts 1 and 4: μ̂ = m_ĝ, so μ = Π_*μ̂ = Π_*m_ĝ = m_g.

**Finding L1 (non-blocking, generalization).** The source hypothesis "M is nonorientable" and the connectedness of the cover are absent from the Lean statement. As with S1, all five conjuncts remain true for orientable M, using the same two-sheeted cover. For example, conjunct 5's argument uses only conjuncts 1 and 4. So the Lean statement is a true strengthening of the source lemma and is safe for consumers. Consumers that need connectedness of M̂ (for example, uniqueness results upstairs) must still supply nonorientability themselves. This should be recorded so that a consumer does not assume the frozen lemma provides it.

**Finding L2 (non-blocking).** The equal-weight lift formula is not restated in GE-L2.2. It is fixed definitionally by GE-D2-cover (`TwoSheeted.lift`) and stated in GE-S2-sheet conjunct 1, which is GE-L2.2's proof input. That decomposition is sensible.

No operation flags. Coercions are as in GE-S2-sheet.

The verdict is PASS.

## Summary of verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| GE-S2-sheet | `GrassmannianYangyang.orientationSheetLift` | PASS |
| GE-L2.2 | `GrassmannianYangyang.orientationDoubleCover` | PASS |

There are no blocking findings. S1 and L1 note that the Lean statements drop the nonorientability and connectedness hypotheses; this is a true generalization.

## What I did not check

- Proofs and provability. I gave no proof verdict and wrote no proof scratch. The generalization claims above rest on the mathematical arguments sketched, not on Lean.
- The definitions of the accepted GE-D1 inputs (admissible, area, areaProbability, liouville, geodesicFlow, reversal, baseProjection). I took them as accepted at their recorded fingerprints; I only skimmed the `admissible`, `area`, `areaProbability` and `liouville` wrappers.
- Compilation and `quality_report.py`. I relied on the author-reported results; I re-ran only the `--review` prints.
- `paper/main.pdf`. I compared against the two TeX sources named in the Task.
- Commits. The Task asked me to commit three files, but this role's brief says "commit nothing: the coordinator integrates" and "no canonical Git commit … is authorized by this review". I followed the brief: the report and the two Review-log lines are left uncommitted for the coordinator to integrate.
