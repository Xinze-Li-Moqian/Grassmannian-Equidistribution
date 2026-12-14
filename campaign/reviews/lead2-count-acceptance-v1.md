# Lead 2: GE-S4-count acceptance review (v1)

- Reviewer: Dispatch `ctx_aab93ff7210e`, Task `task_cfe50eaf7daf`, Orca session `orca_session_id:83756832-e202-4c13-b54d-913300af7f66`; claude / claude-opus-5-5 / medium; role reviewer, stage acceptance. Authored nothing in package currents.
- Date: 2026-12-14
- Candidate: `ce50c2380ddd91cbb7bd04cc5d436144aaa09410` (formalize-thm11). Checkout HEAD at review time `3e71bbf822f0`. `git diff ce50c2380` shows no change to the node, frozen, provider or helper files, or to `paper/sections/04-currents.tex`.
- Target: GE-S4-count, `GrassmannianYangyang.mixedIntersectionBound`. Provider: `GrassmannianYangyang.Provider.mixedIntersectionBound`, with helpers `...MixedIntersectionBound.DeckFreeness` and `...MixedIntersectionBound.ArcDensity`.

## Verdict

**GE-S4-count: PASS, conditional on external stubs GE-X-liouville and GE-X-morseTracking.** It is not complete and must not be audited while either stub remains.

## Hashes

Output of `campaign_ops.py receipt-hashes --commit ce50c2380ddd91cbb7bd04cc5d436144aaa09410 ...`:

```
sha256 46bcf3b49c655e631a7f7b4b54274673a1870d6d7870a90770dd64abb320a3f8  blueprint/nodes/GE-S4-count.md
sha256 b3eb4de6b249dee068ca3f3c98de00b37a6cb5377d118be54f05b609e89cfd0c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedIntersectionBound.lean
sha256 de9c979386126507e7305ffdac2bc8d35010ada3612a77d358d85e87385cfb28  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MixedIntersectionBound.lean
sha256 ed31ee6cf21ee2fee5ea03e7f1930eb1bb9a6946853d073ae8eca595c4ffce8d  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MixedIntersectionBound/DeckFreeness.lean
sha256 702f40b43fe2d4a4fcc25b22bd26a03100dda7b305f1aedb1cd6f07ae535c4f3  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MixedIntersectionBound/ArcDensity.lean
sha256 2a42722c91b320b55ef84bf08e47626e1f69014ad6375e8e047242ba255a80fa  campaign/reviews/lead2-count-integration-v1.json
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
```

The manifest hash equals the one in the brief.

## Mechanical receipts I ran (not repeated beyond these)

- From `formalization_Yangyang/`: `check_blueprint.py --root ../blueprint --lean GE-S4-count` exited 0. Log: `formalization_Yangyang/.lake/logs/lead2-count-acceptance/lean.log`. The relevant lines are:
  `OK   GE-S4-count: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete)`
  `WARN GE-S4-count: reviewer confirms intended Lean meaning of divByZero, Real.sqrt (see --review GE-S4-count)`
  A first run from the repository root failed with "module file(s) not found" because the lake directory is formalization_Yangyang. That was an invocation error, not a finding.
- `check_blueprint.py --root blueprint --check-names campaign/reviews/lead2-count-integration-v1.json`: `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
- `grep sorry|axiom|admit|native_decide` over the provider and both helper files found nothing.

## Source fidelity (paper/sections/04-currents.tex:207-240, lem:length-bound and proof)

The source states, for g and h without conjugate points, `i(C_g,C_h) ≤ (2/π)∫_{S_gM}|v|_h dL_g(v)` (line 237). The node statement and the frozen theorem state this:

- **Hypotheses.** `hg : NoConjugatePoints g` and `hh : NoConjugatePoints h` match the source. M is a closed, connected, smooth surface (`finrank B = 2`, compact, T2, connected). The auxiliary metric `k`, the disk model `e`, the covering `p`, the Poincaré-distance identity and the compatible `deck`/`boundary`/`action` homomorphisms encode the node conventions (fixed auxiliary hyperbolic metric, one boundary circle, unordered endpoint pairs as `(a+b, ab)`, and the diagonal Γ-action). They do not strengthen the claim; χ(M)<0 is implicit in the hyperbolic disk hypothesis, as the convention requires.
- **Left side.** `(currentIntersection action).2 D C K` for any Borel transversal `D` of the diagonal action on linked pairs. This is GE-D4-intersection's `(α⊗β)(D)`, and the provider unfolds it as `(C.val.prod K.val) D.val`. `C` and `K` are constrained by `liouvilleCurrent g/h`, which is GE-D4-L's `C_g = 𝒞_g(L_g)` with no extra scalar.
- **Right side.** `ENNReal.ofReal ((2/π) * ∫ sqrt(h.inner v v) d(unnormalizedLiouville g))`. Here `|v|_h = sqrt(h_x(v,v))` on the g-unit sphere. `unnormalizedLiouville g = (area g).mass • liouville g` has mass A_g, which matches dL_g = dA_g dθ/(2π) in GE-D4-mass and the paper's normalization (the conformal corollary ∫ e^f dA_g needs exactly this). The integrand is continuous on a compact space, so the Bochner integral is the true value and `ofReal` loses nothing.
- **Checker WARN (divByZero, Real.sqrt).** `2/Real.pi` has a nonzero denominator. `Real.sqrt` is applied to `h.inner v v ≥ 0` and to `(1-|z|²)(1-|w|²) > 0` for disk points, so the truncations are never hit and the intended meaning holds.

Source fidelity: PASS. This agrees with the earlier statement review (`ctx_1fb1504e6d65`).

## Proof correspondence (node Steps 1-4 against source lines 218-235 and the provider)

The source argument has four parts. Almost every linked pair crosses transversally (tangencies are null). Crossings are counted modulo deck maps, keeping the crossing point. The fundamental domain moves from linked pairs to crossing points. Tonelli and the Crofton density give 2|v|_h/π per g-arclength. The provider follows the same route:

- **Steps 1-2 (measurable crossing, linked ⇒ meeting a.e.).** `closedMeet`/`measurableMeet` make the meeting set Borel. `GrassmannianYangyang.mixedTangenciesNull` (GE-S4-tangent, `.1`) gives that a.e. linked pair meets, and its `.2` gives the tangency null set used in the sectionwise bound. `transverseDisintegration` (GE-S4-lift) provides the deck-transport maps `T`, `U` that preserve measure and endpoints a.e.
- **Step 3 (change of transversal).** `deck_transport_bound` bounds `(C×K)(D)` by `(τ_g×τ_h){pairs meeting at a point of W}`. It uses `hsep`, which with `MixedIntersectionBound.action_free_on_linked` makes the diagonal action free on linked endpoint pairs via the unique Klein-model crossing (DeckFreeness.lean). It also uses `transportMeet`, a countable partition over Γ (`countable_deck_of_cover`). This is the paper's "first fix a fundamental domain on linked pairs ... then use the crossing point". Measuring the meeting set instead of the multiplicity count is a sound simplification: the count is at least the indicator, and the density statement counts all visits.
- **Step 4 (density).** `sourceSheet` builds `W = ⋃ U_i ∩ p⁻¹ S_i`, where `U_i` are open sheets and `S_i` disjoint Borel pieces covering M. This is a genuine Borel section, and `glueSheets` returns the lifted measure to `unnormalizedLiouville g`. `sectionwise_crossing_bound` uses the h-arclength reparametrization, local unit normal frames (ArcDensity.lean) and `liouvilleCrossingDensity` (GE-S4-densityAngle). It shows that the τ_h-mass of lines meeting a fixed g-line inside W is at most (2/π)∫ 1_W |c'(t)|_h dt. `angleFactor` supplies ∫_0^π |sin θ|/π dθ = 2/π. Tonelli and the sheet identity give the frozen bound.

Each cited frozen input is applied at its frozen type, which the compiler checks. The case each proof step uses is the one those inputs state.

## Conditional stub closure

- The checker reports exactly `GE-X-liouville, GE-X-morseTracking`. The provider and helpers contain no `sorry`.
- GE-X-liouville (`externalLiouville`, statement-frozen, `external: true`) is PSU §3.6: the geodesic flow preserves dA_g dθ. It reaches GE-S4-count through the Liouville-current inputs (flow/reversal invariance of `unnormalizedLiouville`). Its statement review passed (`ctx_9fbe9b5a20d1`, campaign/reviews/GE-X-liouville-statement.md).
- GE-X-morseTracking (`externalMorseTracking`, statement-frozen, `external: true`) is Gouëzel–Shchur Thm 1.1. Its frozen Lean (hyperbolicity via the four-point Gromov-product condition, (L,C)-quasi-geodesic on [a,b], isometric segment `c` between the endpoints, Hausdorff distance ≤ 92L²(C+δ)) matches the quoted theorem. It reaches GE-S4-count through the tracking chain under GE-S4-lift and GE-S4-tangent. Its statement review passed (`ctx_5a844ccc4a16`, campaign/reviews/geodesics-tracking-statement-v1.md).
- I did not re-read the full `GrassmannianEquidistribution.External.Liouville` predicate body. I rely on that stub's passed statement review.

## Chronology (git log)

- Frozen statement written at `1eb848406` (2026-12-13 22:17). Statement review published at `c15ae6dfb` (22:49). Freeze at `6f1a7c70d` (22:57). Expansion at `7b40b84d7` (23:08), with its review published at `ce307b233` (23:34).
- The provider was first committed at `4ce18f3d7` (2026-12-13 23:44) and completed at `8920b2988` (2026-12-14 04:30). The link commit `bbb9aad34` (04:34) only replaced `by sorry` with the provider call and added a private import. The statement text did not change.
- The provider and helper Lean do not predate the node's freeze. Chronology: PASS.

## Findings

1. **Nit (dependency hygiene).** `Provider/Paper/MixedIntersectionBound.lean:6` does `public import GrassmannianYangyang.Frozen.Paper.IntersectionFundamentalDomain` (GE-S4-domain's frozen module). Nothing from it is used: grep finds no `intersectionFundamentalDomain` reference. `bbb9aad34` also removed GE-S4-domain from `proof_inputs` as unused. The stray import should go, so the import graph matches the declared inputs. It does not affect correctness or the stub set.
2. **Nit (prose).** The Step 3 text still says "as in [GE-S4-domain](GE-S4-domain.md)" although GE-S4-domain is no longer a proof input. The provider builds `W` itself (`openSheets`/`sectionPieces`), so the link is a pointer to an analogous construction, not a dependency. A later edit could reword it.
3. **Observation (no action).** Node Step 1 describes a triple measure counting all transverse crossings. The Lean bounds the measure of pairs meeting in W instead, and uses the density law's full visit count only per source line. The "Lean correspondence" section describes this actual route accurately, and it is mathematically equivalent for the inequality.

Neither nit blocks acceptance.

## Not checked

- No full build, axiom audit or `remote_verify.py`. These are milestone work.
- I did not line-by-line re-verify the provider's private lemmas beyond their statements and the main assembly. The compiler and checker establish their correctness.
- I did not do an independent statement review of the internals of GE-D4-* / GE-S4-tangent / GE-S4-densityAngle / GE-S4-lift. They are audited or accepted, and I only checked how they are used here.
- I did not open `paper/main.pdf` page images. Source fidelity was judged against `paper/sections/04-currents.tex` at the candidate.
