# Constitutional statement review A (v2): 27 constitutional nodes

## Identity and provenance

- Reviewer identity: `ctx_848429e196ad` (Dispatch id; `$ORCA_TERMINAL_HANDLE` is `structworker_33827b6b-76ee-421b-a9ee-41068570d72c`, which is not a `term_` handle, so the Dispatch id is the registered identity used in the verdict lines).
- Agent/model/effort: claude / claude-opus-5-5 / medium; role reviewer, stage statement, constitutional reviewer index 0 of 2.
- Task `task_df5c75d96186`, Dispatch `ctx_848429e196ad`, Orca session `3f7f16cd-ab97-409e-a6b3-56e683c2ea84`; coordinator Run `run_cef001381d97`.
- Independence: I authored nothing in package main, made no proof contribution and wrote no proof-shaped scratch. I did not read reviewer B's report.
- Date: 2026-12-13.

## Reviewed versions

- Brief generated at bf5797977083. At review time the checkout HEAD was `68e8e0521d2f07622a1c8032c8394b60fa65aba5` ("Promote GE-S6-average to formalized (pilot)"). The node files and frozen Lean files hashed below are blobs of that commit. The working-tree node files differ from HEAD only by reviewer B's appended Review-log line (checked with `git diff`).
- Node sha256 values at HEAD equal the prefixes quoted in the brief, so the statements reviewed are the ones the brief names.

Hashes, from `campaign_ops.py receipt-hashes --commit 68e8e0521d2f07622a1c8032c8394b60fa65aba5 <paths>` (exit 0):

```
sha256 7a6426909255327649559f08ac8f83cc45118ae53084abe49c4816ca89fd8785  formalization_Yangyang/blueprint/nodes/GE-D1-metric.md
sha256 6bbab75910dce00eb3423ff01ef66d7535abf5f47bd29aa4a4b3aad9856fa1bf  formalization_Yangyang/blueprint/nodes/GE-D1-lines.md
sha256 9d98e12218cd681e960099247baadc0e96cdb3d638c093404b68ed7aea1df2e6  formalization_Yangyang/blueprint/nodes/GE-D1-normal.md
sha256 91b95af2600fc42d11adf4c7b5ffb5bc46473cdea12acfa28134b8d4150a158a  formalization_Yangyang/blueprint/nodes/GE-D1-sphere.md
sha256 c9ca639283091d10668af0ccc51795a2e8e9a3331cda628b889ec5107bfa95db  formalization_Yangyang/blueprint/nodes/GE-D1-base.md
sha256 c1c35d157c3951b8aa54b33bdb1d53b7fa1a4cc739a4d584de289470d3475c71  formalization_Yangyang/blueprint/nodes/GE-D1-flow.md
sha256 4fce56f47780eaedcecf56164fec4e3d18d93c0f751c73ab75ebbbfbc5c3841a  formalization_Yangyang/blueprint/nodes/GE-D1-line.md
sha256 a1fd91e808ac333869c526124f97a50624bd70e955f1281ab70f5ea853936cb3  formalization_Yangyang/blueprint/nodes/GE-D1-liouville.md
sha256 5218410d8f964c35021151b9528d69deff7d5aa4ef8628f44bf02195631c62b6  formalization_Yangyang/blueprint/nodes/GE-D1-law.md
sha256 beaac1b21c0c974ec0546d2b549673406121a1ff6c8fc029f8780f2ed802dcc3  formalization_Yangyang/blueprint/nodes/GE-D1-orbit.md
sha256 dd0f0896096590e8e643071ca7338600ced5475b441cbc73cd69dadf4aab957b  formalization_Yangyang/blueprint/nodes/GE-D1-projected.md
sha256 1ebe4b8c2850dd25f4bc9ba9dadf8f5872a57b9201c9e516c585ddf193c953a1  formalization_Yangyang/blueprint/nodes/GE-D1-region.md
sha256 27e247c5f96e4cdecd6f5525b7f7c54fbb7e0c145da798748b2b9d5fa25749dc  formalization_Yangyang/blueprint/nodes/GE-D1-reverse.md
sha256 ec1b4127106a1d12bf82fd42593f261aa8a8ce9ed7185a765a78fab0dad9ec29  formalization_Yangyang/blueprint/nodes/GE-D1-admissible.md
sha256 a3954c33296d8c593b57e190a0f0f2a069f2934100fa08e76e6b9489b26910ea  formalization_Yangyang/blueprint/nodes/GE-D1-sym.md
sha256 a466e143dcc4dd8e506e63138b4f715178d21129dabd844919401953474a3874  formalization_Yangyang/blueprint/nodes/GE-D2-radial.md
sha256 7e6977b0b5f6c9e49d15543afa9c189bbc336c906c2bb2ea63146b5f5b872b84  formalization_Yangyang/blueprint/nodes/GE-D2-ref.md
sha256 83f65f80ce1eac99ac01dbe99dc22f9fd601598e78c935cf79a4c93aaeba7854  formalization_Yangyang/blueprint/nodes/GE-D4-chi.md
sha256 71cda3737a2f78b7dcd042328d0599613ef52ac4a74209c5ea722ce2171bc18e  formalization_Yangyang/blueprint/nodes/GE-P5.3.md
sha256 94999553852e828e6a03a12cf9b750ad45d91efc0e8ebd496170f246fcb9e4d0  formalization_Yangyang/blueprint/nodes/GE-S2-closed.md
sha256 304b6571da501e1e417d66305b1da0c68bb4d18dc529e46aa67bc4a9db03d6d2  formalization_Yangyang/blueprint/nodes/GE-P3.5.md
sha256 3efdd34f9e80a22580f7a5192b89ec91aa9a5f1946fd75b145aeb401f887833b  formalization_Yangyang/blueprint/nodes/GE-S6-empty.md
sha256 a2e9c65106773e4f900ec86bba53ebbde9ddde25097a0afa4ee0dd2b3d91b4fe  formalization_Yangyang/blueprint/nodes/GE-S5-move.md
sha256 71d81ab909a50039d60bd0ae260b6ee7f578011702030979f2428da5bfe821a3  formalization_Yangyang/blueprint/nodes/GE-T1.3.md
sha256 775e4057c4b8b3eab0015f7995a1892a1fdfaefbf4187a820af84c1ec73e6dc2  formalization_Yangyang/blueprint/nodes/GE-T1.4.md
sha256 2d5ecc51114bf79309ee304ba9a707fe6e132dad1d6d4ce55fec222645ffcf12  formalization_Yangyang/blueprint/nodes/GE-T1.1.md
sha256 c409bb44719635aa6088cb9d168a33dc614365b3f3080a861b31d3fa272a75b0  formalization_Yangyang/blueprint/nodes/GE-C1.2.md
sha256 f3404aff5ec896b3d853ca504f699da0cf451f7ca22a2d74f6142d93201c1b2a  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Admissible.lean
sha256 b730c13af271e6de39294548542b57c7cd64eb66dd6ddc368edb8fc158a53095  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AreaProbability.lean
sha256 cb07c9cd1e9240a79b93af874cb049f5f62a20a437d214cb9781d2ed3fa68dc8  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean
sha256 ed8191fbaad00099e80b1f9ed1125e4accdf1b15f68d51d4b6bc3ee46c396b27  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean
sha256 a19f9c0e7112bc62fa5caa4127eb359a262a355958efb698986db1c704f4ead0  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProbability.lean
sha256 d301f4bd571fc3b84dc6fe690b1a21757048e54c62eff38b10c629fcb45cb576  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProjection.lean
sha256 82c22d61ef532989977ea11ab3e117b48fe43f4be58e023782be0c611829f855  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean
sha256 2492badad7cf0c50acad23708768fc45d717d90bc2e91490f29a56a50b2b948f  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/MarkedOrbit.lean
sha256 b8c0bd79a58508b79bf2e9786cbc0688e812d0067d8f9e0b282cb8983d5b5f2f  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean
sha256 9cdcce36998747ef09139116c49e413dae52887a086edefb09691ff33abc5399  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ProjectedEquidistributed.lean
sha256 86af4798ed25cf3fa27401be9832ab880bb6d5e62679dfec93b770d56fca8f8f  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Radial.lean
sha256 7ed904e320f2ef03c128110116154ffcc2bf4499341127bdf6abd64120ebb220  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ReferenceOrbit.lean
sha256 be2f70210ebe70bc335d5f2c58b8d4cefc1a5b229a6821ada57423ef8078db07  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Reversal.lean
sha256 5abc75f76275e1716ffe7287aca9d9fdd9dd459c135133558647ae81ab2d5ec5  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean
sha256 72166e0b1ccac3fda79ec47f81f2dbc1e036c45d1b455114774ef053093502c2  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SurfaceEuler.lean
sha256 a7711aac2fe5fe52f93d4c24996b9c98ddbe124440adf9a09f601816abc35b18  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean
sha256 ba956ffdc16327d24d4fa940e3d6e9001aa29113ebeb8b415c715f330198f819  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/TangentLines.lean
sha256 f6cd0013ead4ade99fbc99d40e92ae7d9078cbfe4500c29fe06555e30b336363  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean
sha256 654ed8ffbbf2722be1d9b153b750ea2fc0a914a6546c85842a4f5332fe59ed34  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean
sha256 2ada294c7700da6c33f1182cfdcd1d1cc9a8ec227d1e62fcf87d4b9241cd089c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Corollary12.lean
sha256 c4f124f32b86766432cd09a0080dc123c5e2488f8f3b7f4302f0629e019b7823  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EmptyInteriorOfNonnegativeEuler.lean
sha256 69ab71120dd09bfefbb8d914fdfa8a14c776404cc71219e192ef774d83ae6323  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean
sha256 b1cbe3207d5756e7c18c5aaa97958af73e98f630d7fd0feab457eb0f117f6df7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition35.lean
sha256 87ac0aa8d4583b24ca738d767f06dac322b98caff42b8bbcc3f1525ff6e3175d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition53.lean
sha256 f2dc13bc1f0e7c06b226854c227a66125affaf4844d4e8aefe6f68a0a9318de9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem11.lean
sha256 64526062f7aa665704d0bb8f66d5ed8b41850a10d2919d656bed060342d8a276  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem13.lean
sha256 27fd18600065f693c928e5d3c0c1e9c3096fe840cff3b884b8a8539f40095dcb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem14.lean
```

## Method

1. Ran `check_blueprint.py --review <ID>` for all 27 targets from the campaign checkout directory. All 27 exited 0, and each consumer-use block elaborated. Every print was complete: no `⋯` in a statement, no printer fallback. GE-S5-move and GE-T1.4 also print `WARN … 1 open doubt(s)`.
2. Read the upstream bodies each frozen abbreviation unfolds to, in `formalization/GrassmannianEquidistribution` (Paper/Definitions/Geometry/SmoothMetric.lean, Radial.lean, Measures/{Borel,Liouville,Orbital,Projected,ReferenceOrbit}.lean, Paper/Admissible.lean, Geometry/Manifold/Riemannian/UnitTangent.lean, UnitTangent/{Lines,AngularLaw}.lean, Jacobi/ConjugatePoints.lean, MeasureTheory/Measure/Mixture.lean). In Tau Ceti I read IsConjugateOn, PeriodicTrajectory, eulerChar (FiniteCWType.lean:172) and chartCkTopology/chartCInftyTopology (VectorBundle/Riemannian/Topology.lean).
3. Instance check: a metaprogram that lists the instance constants used in each frozen theorem type (log `formalization_Yangyang/.lake/logs/reviewA-v2/inst.log`, `lake env lean` exit 0). The only topology on metrics in all nine theorem statements is `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology`, with no C² or other metric topology. The measurable spaces on the sphere and line bundles are the scoped Borel instances `sphereMeasurable` and `linesMeasurable`. Probability measures carry `MeasureTheory.ProbabilityMeasure.instTopologicalSpace`, the weak topology. This only lists instances and elaborates no proofs.
4. Compared each statement with the Overleaf source (01-introduction.tex:1-120, 02-preliminaries.tex:1-30 and 60-97, 03-conjugate-points.tex:112-115, 05-selection.tex:1-30, 06-conclusion.tex) and the reference edition (paper/sections/05-selection.tex:95-225, 06-conclusion.tex:1-18), and with each node's Statement and Conventions.

## Shared definitions (judged once, used by all)

- **Metric space and topology.** `SmoothMetric B M` is `ContMDiffRiemannianMetric 𝓘(ℝ,B) ∞ B (TangentSpace)`, i.e. smooth positive-definite metrics. Its topology is the chart C^∞ compact-open topology: uniform convergence on compacta of all coordinate derivatives in every chart. On compact M this is the usual C^∞ topology of Met^∞(M).
- **Standing hypotheses.** The theorem statements assume `finrank ℝ B = 2`, the boundaryless model `modelWithCornersSelf`, Compact, T2, SecondCountable and Connected. Together this is a closed connected smooth surface, and no orientation is assumed. The extra `[MeasurableSpace M] [BorelSpace M]` hypotheses are always satisfiable, so they lose nothing. `Nonempty M` comes from `ConnectedSpace`.
- **Unit bundle and maps.** The unit bundle is `{z : TM // ‖z.snd‖_g = 1}` with the subspace topology. `base`, `reverse` and `line` (z ↦ (x, ℝv)) are the paper's π, R and (x,v)↦(x,[v]). `line_eq_iff` shows that `line` identifies exactly v and −v. `Lines` is the projectivised tangent bundle, i.e. G₁(M). Its type is indexed by g only through the model; mathematically it is the same G₁(M).
- **Geodesic flow.** The flow is the complete geodesic-spray flow restricted to the invariant unit set, with time equal to arclength (`velocity_lift`, `geodesic`). This is φ^g_t.
- **No conjugate points.** `noConjugatePoints` says no z has times a ≠ b on ℝ with a Jacobi field that vanishes at both and is nonzero somewhere, along t ↦ π(φ_t z). This matches §2.2: neither time is fixed at zero, and the whole parameter line is used.
- **Measures.** `areaProbability` is the Riemannian volume (a density, so valid when M is nonorientable) divided by its nonzero mass, i.e. dA_g/A_g. `angularLaw x` is Haar measure on ℝ/2πℤ pushed through an orthonormal frame, i.e. dθ/2π, and it is O(2)-invariant (`framedLaw_eq`). `liouville` is the mixture ∫ angularLaw x d(areaProbability), which is eq:liouville. `grassmannianProbability` is liouville mapped by `line`, i.e. Λ_g. `admissible` is exactly the three conditions (1.1a–c) of Def. 1.1.
- **Orbits and orbital measures.** `PeriodicTrajectory` is a marked point, a positive period with φ_T p = p, and non-stationarity. The period may be any positive multiple, so traversals count with multiplicity. `symmetrizedOrbit R γ` is the midpoint of Haar measure on the period circle and its R-image. `integral_symmetrizedOrbit` gives (∫₀^ℓ H(φ_t p) + ∫₀^ℓ H(Rφ_t p))/(2ℓ), which is η_γ of eq:orbital.
- **Projected equidistribution.** `ProjectedEquidistributed γ q m` says that for every H ∈ C(Z,ℝ), Σ_{j≤n}∫₀^{T_j}H(q(φ_t p_j))dt / Σ_{j≤n}T_j → ∫H dm. Starting the index at 0 instead of 1 is only a reindexing.
- **Radial identification and reference orbit.** `radial g r` is z ↦ (x, v/|v|_r), a homeomorphism whose inverse swaps g and r. This is the identification in §2.1 (02-preliminaries.tex:18-21). `referenceOrbit r g γ` is η_γ transported to S_rM.
- **Euler characteristic.** `surfaceEuler` is the Euler characteristic of a finite CW model, with the FiniteCWType instance derived from the manifold (`FiniteCWType.of_isManifold`). No triangulation is taken as a premise. Tau Ceti shows it is model-independent and equals the alternating sum of Betti numbers.

## Finding-by-finding comparison

| Node | Elaborated statement vs source | Verdict |
| --- | --- | --- |
| GE-D1-metric | Met^∞(M) with the C^∞ topology. The chart C^∞ instance is confirmed in every consumer theorem. | PASS |
| GE-D1-lines | G₁(M) is the projective bundle of unoriented lines. | PASS |
| GE-D1-normal | dA_g/A_g as a probability on M. | PASS |
| GE-D1-sphere | S_gM ⊂ TM with \|v\|_g = 1 and the Borel structure. | PASS |
| GE-D1-base | π(x,v) = x, continuous. | PASS |
| GE-D1-flow | The unit-speed geodesic flow on S_gM, complete in ℝ. | PASS |
| GE-D1-line | (x,v) ↦ (x,[v]), continuous; identifies exactly ±v. | PASS |
| GE-D1-liouville | The mixture of dθ/2π over dA_g/A_g, i.e. eq:liouville. | PASS |
| GE-D1-law | Λ_g = (line)_* m_g. The conditional law is dθ/π on angles mod π. | PASS |
| GE-D1-orbit | A marked nonconstant closed geodesic with positive period, iterates allowed, in arclength. | PASS |
| GE-D1-projected | The cumulative ratio of eq:grassmannian, for a general q and target. | PASS |
| GE-D1-region | N is defined via conjugate points on ℝ. C = complement of N and O = interior of N are formed in consumers with the subspace topology. | PASS |
| GE-D1-reverse | R(x,v) = (x,−v). | PASS |
| GE-D1-admissible | P_g is exactly (1.1a)–(1.1c), with no extra absolute-continuity condition. | PASS |
| GE-D1-sym | η_γ of eq:orbital. ν_γ = ℓη_γ is a remark only. | PASS |
| GE-D2-radial | The §2.1 radial identification as a homeomorphism. | PASS |
| GE-D2-ref | η_γ transported to a fixed reference S_rM. | PASS |
| GE-D4-chi | χ(M) ∈ ℤ via a finite CW model derived from M. | PASS |
| GE-P5.3 | Assumes χ(M) < 0, the §5 standing assumption ("Continue to assume χ(M)<0", 05-selection.tex:3) recorded in Conventions. For all r and g ∈ O there exist h_n ∈ O and marked h_n-orbits a_n with h_n → g, and referenceOrbit r h_n a_n → (m_g) mapped by radial g r. This renders η_{γ_j} ⇀ m_g across varying unit bundles on the fixed reference of §2.1. Since radial maps depend continuously on the metric, the rendering does not depend on r. Faithful. | PASS |
| GE-S2-closed | N is closed, equivalent to the last sentence of lem:index-criterion: "C is open". | PASS |
| GE-P3.5 | {g ∈ C : P_g = {m_g}} is dense in C (subspace topology). This is prop:density verbatim. | PASS |
| GE-S6-empty | χ ≥ 0 implies interior(N) = ∅. This matches the paper's completion argument in §6 (Hopf with Gauss–Bonnet, and flat metrics have empty interior). | PASS |
| GE-S5-move | A generalized variant of openness of E_k in the proof of Thm 1.4 (paper 05-selection.tex:205-214): for all r, g ∈ O, marked orbit a and neighbourhood U of referenceOrbit r g a, every h ∈ O near g has a marked orbit b with referenceOrbit r h b ∈ U. No χ hypothesis is needed because O = ∅ when χ ≥ 0 (GE-S6-empty), and the Conventions state this. For χ < 0 it is exactly the paper's continuation claim; Lemma 5.2 also covers iterates, so non-primitive markings are covered. The open doubt concerns the proof route (marking, continuity of normalized integration), not the statement. | PASS |
| GE-T1.3 | Residual in C (subspace): P_g = {m_g}, and every sequence γ: ℕ → MarkedOrbit g that is base-equidistributed (ProjectedEquidistributed with q = base, target dA_g/A_g) is also line-equidistributed with target Λ_g. "Base-equidistributed" means eq:grassmannian for tests H = h∘π, whose right-hand side is ∫h dA_g/A_g, so this is the equivalent form. | PASS |
| GE-T1.4 | Residual in O (subspace): there is γ: ℕ → MarkedOrbit g with pairwise distinct base images π(orbit γ_j) ("geometrically distinct") and η_{γ_j} ⇀ m_g weakly. Faithful. The open doubt is about the proof route (the χ ≥ 0 split), not the statement. | PASS |
| GE-T1.1 | Residual in Met^∞(M): there is γ: ℕ → MarkedOrbit g that is ProjectedEquidistributed with q = line and target Λ_g, i.e. eq:grassmannian in arclength with traversals counted, and ⋃_j line(orbit γ_j) is dense in G₁(M). The density conjunct is the paper's "in particular" consequence; Λ_g has full support (`grassmannian_open_pos`), so it follows from the first conjunct and the statement is no stronger than the source. | PASS |
| GE-C1.2 | For all g and z ∈ S_gM there exist k_j → g and T_j > 0 with (k_j)_x(v,v) = 1 and a point u ∈ S_{k_j}M with the same underlying tangent vector as z and φ^{k_j}_{T_j}u = u. This is cor:smooth-closing verbatim. | PASS |

### Non-blocking remarks (no verdict impact)

- R1 (GE-S5-move, GE-T1.4): each has one open `[doubt]`. Both concern the proof route only. A statement-pass leaves them for the coordinator to resolve as required by the freeze gate.
- R2 (GE-D1-lines, GE-D1-law): the type `TangentLines g` is indexed by g, through the RiemannianBundle used to build the projective bundle, although the set of lines does not depend on g. This does not affect any of the 27 statements, because every use fixes one g. A future cross-metric statement about lines would need an identification.
- R3 (GE-P5.3): χ<0 appears in Conventions and as the Lean hypothesis `hχ`, but not in the quoted Statement text. The quoted text is the source's own wording, and the source's standing assumption supplies χ<0, so this is faithful.

## Not checked

- No proof verdict. I did not check the truth or provability of any statement beyond the source-correspondence remarks above, and I did not check axiom closure.
- I did not independently verify the internal correctness of upstream library lemmas (e.g. that `FiniteCWType.of_isManifold` or `riemannianVolume` are correctly constructed) beyond reading their statements and docstrings.
- I did not compare against the cited `../paper/main.pdf`; the brief records it as not found. I used the Overleaf and paper `.tex` sources.
- External stubs listed in "Conditional" lines are outside this review.
- The Lean fingerprints are not recorded yet (pre-freeze), so none are quoted.

## Per-node verdicts

All 27 PASS: GE-D1-metric, GE-D1-lines, GE-D1-normal, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-line, GE-D1-liouville, GE-D1-law, GE-D1-orbit, GE-D1-projected, GE-D1-region, GE-D1-reverse, GE-D1-admissible, GE-D1-sym, GE-D2-radial, GE-D2-ref, GE-D4-chi, GE-P5.3, GE-S2-closed, GE-P3.5, GE-S6-empty, GE-S5-move, GE-T1.3, GE-T1.4, GE-T1.1, GE-C1.2.
