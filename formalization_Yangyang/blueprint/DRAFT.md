# Theorem 1.1 · blueprint draft for adoption

Prepared for the Math Verification coordinator by the mathematical orchestrator, Codex gpt-6.3-astra high, dispatch `ctx_f2436e50323e`. Candidate version 1 uses `formalize-thm11` at `3f0b690`. All paths in this packet are relative to the repository except local links. The campaign lives under `formalization_Yangyang/`. All statuses, packages, interfaces and edges are proposals. The follow-up draft by `ctx_621695412063` includes Lean interfaces and the source-review revisions. No declaration is frozen or independently accepted.

**Decision requested.** Adopt or amend the source interpretation and proposed constitutional surface before dual Lean statement review. The largest open part of Theorem 1.1 is the individual-orbit assertion. In particular, the available reduction assumes both persistence of individual orbits and selection at nearby metrics. A separate topological case split is needed because §5 assumes negative Euler characteristic.

## Coverage and editions

The [source inventory](inventory.json) has 536 rows, including 78 explicit exclusions. Multiple rows can point to the same result. Each of the 33 Overleaf result environments has one primary node, including Definition 1.1 with its own counter, Remark 6.2 and the unnumbered local lemma. The remaining entries describe definitions, substantive steps and literature dependencies. Display labels, individual citations, editorial placeholders and contextual material have separate inventory entries. The file records the edition hashes and leaves formal adoption pending.

| Overleaf grouping | Nodes | Constitutional | Specified | External | On path to 1.1 |
| --- | --- | --- | --- | --- | --- |
| §1 | 35 | 24 | 24 | 0 | 26 |
| §2 | 50 | 5 | 5 | 3 | 50 |
| §3 | 43 | 1 | 1 | 0 | 43 |
| §4 | 41 | 1 | 1 | 1 | 41 |
| §5 | 29 | 2 | 2 | 0 | 25 |
| §6 | 22 | 1 | 2 | 1 | 11 |
| Additional literature | 16 | 0 | 0 | 16 | 15 |
| Total | 236 | 34 | 35 | 21 | 211 |

Overleaf gives the current labels and numbering. Use the reference edition for proofs and preserve strict local distinctions. The reference statements at paper/sections/01-introduction.tex:142–170 are now Theorems 1.3 and 1.4. Corollary 1.2 has only the supplementary audit argument. The local elliptic-cycle lemma moves from §2 to §3. The two editions give different meanings to u and different content to the Herglotz display label. The issue register below identifies the corresponding intervals. The inventory locates all 34 editorial placeholders in §§1–6.

The audit `audit/G1_INDEPENDENT.md` was consulted and is superseded for these steps by the reference edition at §2 lines 140–247 and §3 lines 208–329. Its hash is pinned in the inventory.

## Proposed constitutional surface

The original 34 candidates remain flagged pending adoption. The narrowed proposal keeps all nine statements and 18 definitions. The table of 25 definitions below retains the original candidates and statement edges for review. The closing corollary is an additional public claim about exact vectors, outside the proof of 1.1. Distinct traces occur in 1.4 alone. No orientation is assumed for the main statements.

| Statement | Role | Proposed package |
| --- | --- | --- |
| [GE-T1.1](nodes/GE-T1.1.md) | Residual cumulative line equidistribution and density | `main` |
| [GE-T1.3](nodes/GE-T1.3.md) | Residual rigidity and cumulative upgrade on the complement | `main` |
| [GE-T1.4](nodes/GE-T1.4.md) | Individual weak convergence on the interior with distinct images | `main` |
| [GE-P3.5](nodes/GE-P3.5.md) | Dense uniqueness before passing to a residual set | `density` |
| [GE-P5.3](nodes/GE-P5.3.md) | Selection for χ < 0 on a common radial bundle | `selection` |
| [GE-S2-closed](nodes/GE-S2-closed.md) | Closedness for the residual decomposition | `jacobi` |
| [GE-S5-move](nodes/GE-S5-move.md) | Persistence premise for the individual-orbit reduction | `selection` |
| [GE-S6-empty](nodes/GE-S6-empty.md) | The remaining χ ≥ 0 case | `conclusion` |
| [GE-C1.2](nodes/GE-C1.2.md) | Downstream closing corollary with the initial vector fixed | `closing` |

### Draft declaration index

Names are in `GrassmannianYangyang`. Each file under `GrassmannianYangyang/Frozen/` contains a single declaration. The nine theorem bodies remain open. The abbreviations preserve the upstream definitions and scoped instances.

| Node | Declaration | File and line | Provenance |
| --- | --- | --- | --- |
| [GE-D1-metric](nodes/GE-D1-metric.md) | `SmoothMetric` | [Geometry/SmoothMetric.lean:16](../GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean#L16) | Reused |
| [GE-D1-sphere](nodes/GE-D1-sphere.md) | `UnitSphere` | [Geometry/UnitSphere.lean:17](../GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean#L17) | Reused |
| [GE-D1-flow](nodes/GE-D1-flow.md) | `geodesicFlow` | [Geometry/GeodesicFlow.lean:17](../GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean#L17) | Reused |
| [GE-D1-orbit](nodes/GE-D1-orbit.md) | `MarkedOrbit` | [Geometry/MarkedOrbit.lean:17](../GrassmannianYangyang/Frozen/Geometry/MarkedOrbit.lean#L17) | Reused |
| [GE-D1-lines](nodes/GE-D1-lines.md) | `TangentLines` | [Geometry/TangentLines.lean:17](../GrassmannianYangyang/Frozen/Geometry/TangentLines.lean#L17) | Reused |
| [GE-D1-line](nodes/GE-D1-line.md) | `lineProjection` | [Geometry/LineProjection.lean:18](../GrassmannianYangyang/Frozen/Geometry/LineProjection.lean#L18) | Reused |
| [GE-D1-base](nodes/GE-D1-base.md) | `baseProjection` | [Geometry/BaseProjection.lean:17](../GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean#L17) | Reused |
| [GE-D1-reverse](nodes/GE-D1-reverse.md) | `reversal` | [Geometry/Reversal.lean:17](../GrassmannianYangyang/Frozen/Geometry/Reversal.lean#L17) | Reused |
| [GE-D1-region](nodes/GE-D1-region.md) | `NoConjugatePoints` | [Geometry/NoConjugatePoints.lean:18](../GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean#L18) | Reused |
| [GE-D1-normal](nodes/GE-D1-normal.md) | `areaProbability` | [Geometry/AreaProbability.lean:17](../GrassmannianYangyang/Frozen/Geometry/AreaProbability.lean#L17) | Reused |
| [GE-D1-liouville](nodes/GE-D1-liouville.md) | `liouville` | [Geometry/Liouville.lean:19](../GrassmannianYangyang/Frozen/Geometry/Liouville.lean#L19) | Reused |
| [GE-D1-law](nodes/GE-D1-law.md) | `lineProbability` | [Geometry/LineProbability.lean:20](../GrassmannianYangyang/Frozen/Geometry/LineProbability.lean#L20) | Reused |
| [GE-D1-admissible](nodes/GE-D1-admissible.md) | `admissible` | [Geometry/Admissible.lean:22](../GrassmannianYangyang/Frozen/Geometry/Admissible.lean#L22) | Reused |
| [GE-D1-projected](nodes/GE-D1-projected.md) | `ProjectedEquidistributed` | [Geometry/ProjectedEquidistributed.lean:17](../GrassmannianYangyang/Frozen/Geometry/ProjectedEquidistributed.lean#L17) | Reused |
| [GE-D1-sym](nodes/GE-D1-sym.md) | `symmetrizedOrbit` | [Geometry/SymmetrizedOrbit.lean:18](../GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean#L18) | Reused |
| [GE-D2-radial](nodes/GE-D2-radial.md) | `radial` | [Geometry/Radial.lean:17](../GrassmannianYangyang/Frozen/Geometry/Radial.lean#L17) | Reused |
| [GE-D2-ref](nodes/GE-D2-ref.md) | `referenceOrbit` | [Geometry/ReferenceOrbit.lean:20](../GrassmannianYangyang/Frozen/Geometry/ReferenceOrbit.lean#L20) | Reused |
| [GE-D4-chi](nodes/GE-D4-chi.md) | `surfaceEuler` | [Geometry/SurfaceEuler.lean:16](../GrassmannianYangyang/Frozen/Geometry/SurfaceEuler.lean#L16) | New |
| [GE-T1.1](nodes/GE-T1.1.md) | `theorem11` | [Paper/Theorem11.lean:24](../GrassmannianYangyang/Frozen/Paper/Theorem11.lean#L24) | Adapted |
| [GE-T1.3](nodes/GE-T1.3.md) | `theorem13` | [Paper/Theorem13.lean:27](../GrassmannianYangyang/Frozen/Paper/Theorem13.lean#L27) | Adapted |
| [GE-T1.4](nodes/GE-T1.4.md) | `theorem14` | [Paper/Theorem14.lean:24](../GrassmannianYangyang/Frozen/Paper/Theorem14.lean#L24) | Adapted |
| [GE-P3.5](nodes/GE-P3.5.md) | `proposition35` | [Paper/Proposition35.lean:20](../GrassmannianYangyang/Frozen/Paper/Proposition35.lean#L20) | Adapted |
| [GE-P5.3](nodes/GE-P5.3.md) | `proposition53` | [Paper/Proposition53.lean:24](../GrassmannianYangyang/Frozen/Paper/Proposition53.lean#L24) | Adapted |
| [GE-S2-closed](nodes/GE-S2-closed.md) | `closedNoConjugate` | [Paper/ClosedNoConjugate.lean:17](../GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean#L17) | Adapted |
| [GE-S5-move](nodes/GE-S5-move.md) | `orbitPersistence` | [Paper/OrbitPersistence.lean:21](../GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean#L21) | Adapted |
| [GE-S6-empty](nodes/GE-S6-empty.md) | `emptyInteriorOfNonnegativeEuler` | [Paper/EmptyInteriorOfNonnegativeEuler.lean:17](../GrassmannianYangyang/Frozen/Paper/EmptyInteriorOfNonnegativeEuler.lean#L17) | New |
| [GE-C1.2](nodes/GE-C1.2.md) | `corollary12` | [Paper/Corollary12.lean:18](../GrassmannianYangyang/Frozen/Paper/Corollary12.lean#L18) | Adapted |

### Definitions proposed for deferral

These are upstream implementation details or proof bridges. Before freezing, the coordinator should align the candidate statement edges with the imported interfaces. An unchanged edge still requires its input to freeze first.

| Candidate | Reason |
| --- | --- |
| GE-D1-angle | The imported Liouville law already fixes uniform angular probability. |
| GE-D1-area | The statements use normalized area and the upstream normalization fixes its underlying volume. |
| GE-D1-curve | The unit-speed trajectory conversion belongs to GE-S1-curves. |
| GE-D1-jacobi | The no-conjugate-points predicate already fixes the full-time Jacobi convention. |
| GE-D1-orbitLaw | The symmetrized probability already fixes full-period Haar weighting. |
| GE-D2-normalize | Normalization on the entire tangent bundle is an implementation detail of radial transport. |
| GE-D2-map | The radial homeomorphism already specifies the map on the unit sphere. |

### Original candidate definitions

| Definition | Meaning | Direct statement inputs |
| --- | --- | --- |
| [GE-D1-admissible](nodes/GE-D1-admissible.md) | Definition 1.1 · Admissible probabilities | [GE-D1-flow](nodes/GE-D1-flow.md), [GE-D1-reverse](nodes/GE-D1-reverse.md), [GE-D1-base](nodes/GE-D1-base.md), [GE-D1-normal](nodes/GE-D1-normal.md), [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D1-angle](nodes/GE-D1-angle.md) | Uniform conditional direction | [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D1-area](nodes/GE-D1-area.md) | Riemannian area | [GE-D1-metric](nodes/GE-D1-metric.md) |
| [GE-D1-base](nodes/GE-D1-base.md) | Footpoint projection | [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D1-curve](nodes/GE-D1-curve.md) | Closed unit-speed geodesic | [GE-D1-metric](nodes/GE-D1-metric.md) |
| [GE-D1-flow](nodes/GE-D1-flow.md) | Geodesic flow | [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D1-jacobi](nodes/GE-D1-jacobi.md) | Conjugacy along a complete geodesic | [GE-D1-metric](nodes/GE-D1-metric.md) |
| [GE-D1-law](nodes/GE-D1-law.md) | Grassmannian probability | [GE-D1-liouville](nodes/GE-D1-liouville.md), [GE-D1-line](nodes/GE-D1-line.md), [GE-D1-lines](nodes/GE-D1-lines.md) |
| [GE-D1-line](nodes/GE-D1-line.md) | Tangent-line map | [GE-D1-sphere](nodes/GE-D1-sphere.md), [GE-D1-lines](nodes/GE-D1-lines.md) |
| [GE-D1-lines](nodes/GE-D1-lines.md) | Unoriented line bundle | [GE-D1-metric](nodes/GE-D1-metric.md) |
| [GE-D1-liouville](nodes/GE-D1-liouville.md) | Liouville probability | [GE-D1-angle](nodes/GE-D1-angle.md), [GE-D1-normal](nodes/GE-D1-normal.md), [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D1-metric](nodes/GE-D1-metric.md) | Smooth metrics and smooth topology | — |
| [GE-D1-normal](nodes/GE-D1-normal.md) | Normalized area | [GE-D1-area](nodes/GE-D1-area.md) |
| [GE-D1-orbit](nodes/GE-D1-orbit.md) | Marked periodic trajectory | [GE-D1-flow](nodes/GE-D1-flow.md), [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D1-orbitLaw](nodes/GE-D1-orbitLaw.md) | Oriented orbital probability | [GE-D1-orbit](nodes/GE-D1-orbit.md) |
| [GE-D1-projected](nodes/GE-D1-projected.md) | Cumulative projected equidistribution | [GE-D1-orbit](nodes/GE-D1-orbit.md) |
| [GE-D1-region](nodes/GE-D1-region.md) | No conjugate points and metric regions | [GE-D1-flow](nodes/GE-D1-flow.md), [GE-D1-base](nodes/GE-D1-base.md), [GE-D1-jacobi](nodes/GE-D1-jacobi.md) |
| [GE-D1-reverse](nodes/GE-D1-reverse.md) | Velocity reversal | [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D1-sphere](nodes/GE-D1-sphere.md) | Unit tangent bundle | [GE-D1-metric](nodes/GE-D1-metric.md) |
| [GE-D1-sym](nodes/GE-D1-sym.md) | Symmetrized orbital probability | [GE-D1-orbitLaw](nodes/GE-D1-orbitLaw.md), [GE-D1-reverse](nodes/GE-D1-reverse.md), [GE-D1-orbit](nodes/GE-D1-orbit.md) |
| [GE-D2-map](nodes/GE-D2-map.md) | Radial rescaling on spheres | [GE-D2-normalize](nodes/GE-D2-normalize.md), [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D2-normalize](nodes/GE-D2-normalize.md) | Radial vector normalization | [GE-D1-metric](nodes/GE-D1-metric.md) |
| [GE-D2-radial](nodes/GE-D2-radial.md) | Reference identification | [GE-D2-map](nodes/GE-D2-map.md), [GE-D1-sphere](nodes/GE-D1-sphere.md) |
| [GE-D2-ref](nodes/GE-D2-ref.md) | Orbital law on a fixed unit bundle | [GE-D2-radial](nodes/GE-D2-radial.md), [GE-D1-sym](nodes/GE-D1-sym.md), [GE-D1-orbit](nodes/GE-D1-orbit.md) |
| [GE-D4-chi](nodes/GE-D4-chi.md) | Euler characteristic of the surface | — |

## Proof route and pilot

On the open complement, use density of rigidity, the closed graph and Li–Staffa. On the interior, combine [GE-S5-move](nodes/GE-S5-move.md), [GE-P5.3](nodes/GE-P5.3.md) with the relative residual argument when χ < 0. If χ ≥ 0 use [GE-S6-empty](nodes/GE-S6-empty.md). When choosing the radial reference metric, treat an empty interior first. Average individual limits using the divergent period sum. Glue the two residual conclusions across the nowhere dense frontier and deduce density from full support for the same sequence.

**Pilot.** [GE-S6-average](nodes/GE-S6-average.md) in `conclusion` has no project inputs. It is exactly the positive-weight limit used at paper/sections/06-conclusion.tex:29–34 by [GE-S6-O](nodes/GE-S6-O.md). Reuse `GrassmannianEquidistribution.tendsto_weighted_averages` at `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:27` from `836d63c`. Check strict positivity and the range n versus range (n+1) convention. The campaign source-support function reports this node eligible as its own source goal.

## Evidence and external boundary

The correspondence entries use `formalization/PHASE3.md`, `formalization/INVENTORY.md`, `formalization/declarations.tsv` as finding aids. The manifest below gives each node’s assessment. Each reused declaration points to its source line, commit and proposed import or adaptation. Matching the text establishes provenance only. The counts below describe the available implementation for the indicated scope. A strict specialization may still leave a stronger source assertion open.

| Code | Count | Reading |
| --- | --- | --- |
| O | 61 | Open. No complete provider identified for this scope. |
| N | 1 | Proposed definition using pinned Tau Ceti declarations. |
| X | 21 | External obligation, including five newly identified inputs. |
| U | 1 | Upstream trajectory type specialized to the metric flow. |
| D | 33 | Definition available in the existing library. |
| C | 42 | Relative to registered literature inputs. |
| V | 53 | Strict library implementation for the indicated claim or its stated specialization. |
| P | 18 | Partial. The cited declarations cover ingredients only. |
| R | 6 | Reduction. The remaining manuscript premises are open. |

Theorem 1.1 reaches **20 of 21** external obligations. Fifteen are inherited from the strict reduction registry and five are new to the campaign. The optional Szegő identity stays outside the route. The full source version of Lemma 2.9 brings two general SW inputs into the graph even though the strict transport specialization has its own proof. Lemma 5.2 at `2341bde` depends on three inputs, namely `greenLine`, `primeReturnPerturbation` and `symplecticReturn`. Its existence and trace matching are independent of those three.

**Source choices after review.** The owner chose existing proofs where available and external stubs otherwise. A citation to an external node records an open obligation. The linked PDF pages give the original wording. The nodes record short quotations, mathematical statements, normalizations, and PDF hashes. Longer statements are restated in mathematical notation.

| Node or group | Choice | Evidence and scope |
| --- | --- | --- |
| GE-S6-Hopf | Direct proof | Audit III.H lines 234–238, segment index with cutoffs and variation at a constant. |
| GE-S4-diverge | Direct proof | Audit III.G lines 198–199, Wronskian and Fatou in polar coordinates. |
| GE-S4-hyp | Upstream proof of existence | Tau Ceti `Hyperbolic/ClosedSurface.lean:247` after GE-S6-GB. The cover and ideal boundary identifications remain project work. |
| GE-S6-GB | New external | Burrin, Theorem 6, p. 11 substitutes for the unnumbered invocation at paper 6:7–9. No bibliography entry or global CW formula was located in the pinned libraries. |
| GE-S4-Bonahon | New external | Bonahon translation, Propositions 4.4–4.5. The covering step stays separate. |
| GE-X-morseTracking | New external | Gouëzel–Shchur, Theorem 1.1, segments only. GE-S4-track proves the ray and line applications. |
| GE-X-swCriterion, GE-X-swOperator | New externals | SW B.2 and App. C identify the source criterion and cover general analytic differential operators in GE-L2.9. |
| GE-S2-WF-local, GE-S2-WF-map, GE-S2-WF-X | Reuse chart proofs | Strict cutoff and regularity, local analytic diffeomorphism and transport theorems are listed in each node. |
| GE-X-greenLine, GE-X-primeReturnPerturbation | Owner-approved non-paper inputs | The project proof replaces paper 5:62–95. The fixed-orbit smooth perturbation is a project specialization of the proof of Contreras–Paternain 4.1. GE-S5-Fermi and GE-S5-periodic with GE-L5.1 record the alternative. GE-L5.1 is used elsewhere for smooth competitors. |
| GE-X-blpSzego | Optional substitute | GE-S2-Fourier now proves the needed invariance through separation of positive and negative modes. |
| GE-X-liouville, GE-X-morseIndex | Substitute sources | PSU supplies standard facts invoked without a citation in the manuscript. |

The original sixteen registered witnesses are listed below. The five new inputs above have no entry in the older project's registry.

| External node | Registered name | Source |
| --- | --- | --- |
| [GE-T2.10](nodes/GE-T2.10.md) | `ExternalInputs.strohmaierWitten` | Theorem 2.10 · Strohmaier–Witten Prop. D.2, v2 p. 36 |
| [GE-T2.11](nodes/GE-T2.11.md) | `ExternalInputs.contreras` | Theorem 2.11 · Contreras C(i) p. 764 and pp. 763, 766–770 |
| [GE-T2.8](nodes/GE-T2.8.md) | `ExternalInputs.blpSingularSupport` | Theorem 2.8 · BLP Cor. 4.2, arXiv 2301.07391v3 p. 17 |
| [GE-X-abbondandoloMajer](nodes/GE-X-abbondandoloMajer.md) | `ExternalInputs.abbondandoloMajer` | Abbondandolo–Majer Thm. 3.1, arXiv math/0506292v2 pp. 9–10 |
| [GE-X-blpExpansion](nodes/GE-X-blpExpansion.md) | `ExternalInputs.blpExpansion` | BLP §2.1.2 after (2.5), arXiv 2301.07391v3 p. 8 |
| [GE-X-blpSmoothProjection](nodes/GE-X-blpSmoothProjection.md) | `ExternalInputs.blpSmoothProjection` | BLP §2.1.2 (2.4), arXiv 2301.07391v3 p. 8 |
| [GE-X-blpSzego](nodes/GE-X-blpSzego.md) | `ExternalInputs.blpSzego` | BLP Def. 2.3, (2.8), (4.1), arXiv 2301.07391v3 pp. 9, 16 |
| [GE-X-contrerasOliveira](nodes/GE-X-contrerasOliveira.md) | `ExternalInputs.contrerasOliveira` | Contreras–Oliveira Thm. A, arXiv 2205.14848v2 p. 2 |
| [GE-X-greenLine](nodes/GE-X-greenLine.md) | `ExternalInputs.greenLine` | Contreras–Mazzucchelli App. A.1 pp. 15–16 before Thm. A.2 |
| [GE-X-liStaffa](nodes/GE-X-liStaffa.md) | `ExternalInputs.liStaffa` | Li–Staffa Thm. 1.1, arXiv 2205.13694v3 pp. 1–2 |
| [GE-X-liouville](nodes/GE-X-liouville.md) | `ExternalInputs.liouville` | PSU §3.6 pp. 85–87 before Lemma 3.6.4 |
| [GE-X-morseIndex](nodes/GE-X-morseIndex.md) | `ExternalInputs.morseIndex` | PSU Def. 3.7.14 and Thm. 3.7.18 pp. 97–100 |
| [GE-X-primeReturnPerturbation](nodes/GE-X-primeReturnPerturbation.md) | `ExternalInputs.primeReturnPerturbation` | Contreras-Barandiarán–Paternain §4 Cor. 4.2, proof of Thm. 4.1 pp. 14–25 (24)–(26),(31) |
| [GE-X-symplecticReturn](nodes/GE-X-symplecticReturn.md) | `ExternalInputs.symplecticReturn` | Contreras §2 pp. 766–767 |
| [GE-X-whitneyApproximation](nodes/GE-X-whitneyApproximation.md) | `ExternalInputs.whitneyApproximation` | Whitney §8 Thm. 2(a),(d) p. 654 |
| [GE-X-whitneyEmbedding](nodes/GE-X-whitneyEmbedding.md) | `ExternalInputs.whitneyEmbedding` | Whitney §8 Thm. 1 p. 654 |

## Source ambiguities and gaps

P and O with a section number stand for the matching reference and Overleaf section files. All row locators below are repository-relative. Doubts require resolution on the affected route. Notes identify differences in scope, alternate arguments or precautions. The last table lists every remaining open or partial implementation, including those without a textual ambiguity.

### Section 1

| Node | Flag | Source intervals | Question or interpretation |
| --- | --- | --- | --- |
| [GE-D1-orbit](nodes/GE-D1-orbit.md) | Note | overleaf/sections/01-introduction.tex:25-43 · overleaf/sections/02-preliminaries.tex:64-69 · paper/sections/01-introduction.tex:47-49 | Tau Ceti supplies the general trajectory structure. Its concrete unit-flow specialization retains the positive marked period and excludes stationary points. |
| [GE-T1.1](nodes/GE-T1.1.md) | Note | overleaf/sections/01-introduction.tex:28-43 · paper/sections/01-introduction.tex:30-45 · paper/sections/06-conclusion.tex:18-46 | The existing reduction still assumes individual convergence on O. Its witness gives the displayed arclength statement via the trajectory bridge. |
| [GE-C1.2](nodes/GE-C1.2.md) | Note | overleaf/sections/01-introduction.tex:48-58 · audit/CLOSING_LEMMA.md:39-87 | No reference-edition proof. Overleaf line 59 is an editorial placeholder. The audit gives the correction and the library normalizes by constant rescaling before taking closure. |
| [GE-T1.4](nodes/GE-T1.4.md) | Doubt | overleaf/sections/01-introduction.tex:113-120 · paper/sections/01-introduction.tex:163-170 · paper/sections/05-selection.tex:205-225 · paper/sections/06-conclusion.tex:3-16 | Selection in §5 has χ<0. Discharge the remaining case by emptiness of O. The reduction needs a reference metric and orbit motion. Split off the empty metric space before choosing a reference. |
| [GE-S1-nonpositive](nodes/GE-S1-nonpositive.md) | Doubt | paper/sections/01-introduction.tex:102-113 | The two introductory literature inputs Han and RHW are unregistered. This route addresses only the stated curvature case. |

### Section 2

| Node | Flag | Source intervals | Question or interpretation |
| --- | --- | --- | --- |
| [GE-S2-generator](nodes/GE-S2-generator.md) | Doubt | paper/sections/02-preliminaries.tex:14-24 · overleaf/sections/02-preliminaries.tex:141-144 | The strict closed-graph route instead passes finite time maps to the limit. The full converse in this formulation remains separate. |
| [GE-L2.1](nodes/GE-L2.1.md) | Note | overleaf/sections/02-preliminaries.tex:23-33 · paper/sections/02-preliminaries.tex:4-24 | The membership clause needs PSU invariance, even though compactness and closed graph are strict. |
| [GE-S2-Fourier](nodes/GE-S2-Fourier.md) | Doubt | overleaf/sections/02-preliminaries.tex:146-165 · paper/sections/02-preliminaries.tex:89-100 | The general mode recurrence needs its own interface. The positive-mode proof uses the registered Szegő specialization. |
| [GE-S2-gap](nodes/GE-S2-gap.md) | Doubt | overleaf/sections/02-preliminaries.tex:233-237 · paper/sections/03-conjugate-points.tex:32-39 | Check the full all-derivatives assertion separately from the first derivative needed in §3. |
| [GE-L2.6](nodes/GE-L2.6.md) | Note | overleaf/sections/02-preliminaries.tex:167-176 · overleaf/sections/02-preliminaries.tex:178-220 · paper/sections/02-preliminaries.tex:106-137 | Overleaf uses u for the original real distribution. The reference uses u for the strictly positive part and F=1+2u. The strict theorem also takes PSU invariance. |
| [GE-L2.7](nodes/GE-L2.7.md) | Doubt | overleaf/sections/02-preliminaries.tex:222-237 · paper/sections/03-conjugate-points.tex:22-39 | Reference eq:herglotz labels F=1+2u at P2:131–133. The actual kernel is at P3:24–30. Check all angular derivatives. |
| [GE-L2.9](nodes/GE-L2.9.md) | Doubt | overleaf/sections/02-preliminaries.tex:260-284 · paper/sections/02-preliminaries.tex:249-258 | Verify the general analytic operator and wavefront convention against GE-X-swOperator and GE-X-swCriterion. The strict vector-field proof suffices for transport alone. |
| [GE-L2.12](nodes/GE-L2.12.md) | Note | overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:148-166 | Apply pointwise to the properties of the set in Theorem 2.11. Its residuality is used at metric selection. |
| [GE-T2.14](nodes/GE-T2.14.md) | Note | overleaf/sections/02-preliminaries.tex:349-354 · paper/sections/02-preliminaries.tex:161-166 | The registered strong-phase assertion implies the stated weak homoclinic existence. Transversality follows separately from the diagonal condition. |

### Section 3

| Node | Flag | Source intervals | Question or interpretation |
| --- | --- | --- | --- |
| [GE-S3-gap](nodes/GE-S3-gap.md) | Note | overleaf/sections/03-conjugate-points.tex:24-44 · paper/sections/03-conjugate-points.tex:22-48 | Use test-pairing convergence and the first derivative directly. The all-orders formulation of Lemma 2.7 is a separate target. |
| [GE-S3-cover](nodes/GE-S3-cover.md) | Note | paper/sections/03-conjugate-points.tex:63-66 | The geometric transfer and measure push are available. The support consequence is used inside the proof of Lemma 3.1. |
| [GE-L3.1](nodes/GE-L3.1.md) | Note | overleaf/sections/03-conjugate-points.tex:3-9 · paper/sections/03-conjugate-points.tex:3-12 · paper/sections/03-conjugate-points.tex:14-66 | The Overleaf proof stops at line 63. Use the reference gap inequality and orientation descent. |
| [GE-L3.3](nodes/GE-L3.3.md) | Note | overleaf/sections/03-conjugate-points.tex:74-90 · paper/sections/03-conjugate-points.tex:84-103 · paper/sections/03-conjugate-points.tex:105-157 | The proof uses the transport specialization of Lemma 2.9 and the strict square identity. It does not require a general analytic PDE theorem. |
| [GE-S3-scale](nodes/GE-S3-scale.md) | Doubt | paper/sections/02-preliminaries.tex:183-197 | The library uses a flat third jet and rescaled tangent error. The explicit fourth-order rate belongs to the smooth paper formulation. |
| [GE-S3-iterate](nodes/GE-S3-iterate.md) | Doubt | paper/sections/02-preliminaries.tex:199-213 | The library proves sufficient uniform convergence via tangent steps, without requiring this particular rate. |
| [GE-L3-local](nodes/GE-L3-local.md) | Doubt | overleaf/sections/03-conjugate-points.tex:101-109 · paper/sections/02-preliminaries.tex:168-171 · paper/sections/02-preliminaries.tex:173-247 | The local lemma moves from reference §2 to Overleaf §3. The normal-form proof uses a limiting phase and a signed primitive minimum. Confirm the chosen definition of first Birkhoff coefficient supplies these coordinates. |
| [GE-S3-disk](nodes/GE-S3-disk.md) | Note | paper/sections/03-conjugate-points.tex:229-240 · overleaf/sections/02-preliminaries.tex:299-305 | Registered linear symplecticity alone is insufficient for a nonlinear area germ. The generic twist data contain the disk. |
| [GE-S3-open](nodes/GE-S3-open.md) | Note | paper/sections/03-conjugate-points.tex:267-304 | Smooth openness suffices for Proposition 3.5. See GE-S3-C2 for the stronger assertion in the reference proof. |
| [GE-P3.5](nodes/GE-P3.5.md) | Note | overleaf/sections/03-conjugate-points.tex:112-115 · paper/sections/03-conjugate-points.tex:203-206 · paper/sections/03-conjugate-points.tex:208-329 | Use the smooth generic stage before analytic approximation. No genericity upstairs or preservation of genericity after approximation is available. |
| [GE-S3-C2](nodes/GE-S3-C2.md) | Doubt | paper/sections/03-conjugate-points.tex:267-304 | The reference asserts C² persistence. The smooth-family argument establishes smooth openness only. C¹ dependence of the return maps in a C² metric neighborhood and persistence of the index witness in that topology require separate verification. |

### Section 4

| Node | Flag | Source intervals | Question or interpretation |
| --- | --- | --- | --- |
| [GE-D4-chi](nodes/GE-D4-chi.md) | Note | overleaf/sections/04-currents.tex:3-4 · overleaf/sections/05-selection.tex:3-4 · paper/sections/06-conclusion.tex:3-15 · paper/sections/04-currents.tex:3-7 | Use the compact boundaryless manifold theorem to derive finite CW type. Do not add this instance to the source-facing hypotheses. The upstream definition is at TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean:172. |
| [GE-S4-hyp](nodes/GE-S4-hyp.md) | Doubt | overleaf/sections/04-currents.tex:3-6 · paper/sections/04-currents.tex:9-13 | The paper takes the model for granted. Tau Ceti has existence from negative total scalar curvature. The universal-cover and boundary identifications still need to be supplied. |
| [GE-S4-Bonahon](nodes/GE-S4-Bonahon.md) | Doubt | paper/sections/04-currents.tex:24-29 | Bonahon 1986, translation of IV–VI, Props. 4.4–4.5. No registered ExternalInputs declaration. Prove or register these inputs before use. |
| [GE-S4-track](nodes/GE-S4-track.md) | Doubt | paper/sections/04-currents.tex:65-71 · paper/sections/04-currents.tex:78-85 | Gouëzel–Shchur Thm. 1.1 is cited for segments. Derive rays by exhaustion. Constantine Cor. 2.5 and Prop. 2.6 are comparison references, not an unrestricted no-conjugate-points interface. GE-X-morseTracking covers only compact segments. |
| [GE-S4-diverge](nodes/GE-S4-diverge.md) | Note | paper/sections/04-currents.tex:91-99 | The direct polar-coordinate proof replaces Green and Mamani–Ruggiero. |
| [GE-S4-count](nodes/GE-S4-count.md) | Doubt | paper/sections/04-currents.tex:227-238 | Mixed lines may meet more than once. Formalize measurability and the multiplicity count before changing domains. |
| [GE-P4.3](nodes/GE-P4.3.md) | Doubt | overleaf/sections/04-currents.tex:67-81 · paper/sections/04-currents.tex:249-263 · paper/sections/04-currents.tex:265-371 | The sharp second inequality and its equality case are available. The first inequality and Crofton input are open. Reconcile the same conditional kernel via almost-everywhere uniqueness. |

### Section 5

| Node | Flag | Source intervals | Question or interpretation |
| --- | --- | --- | --- |
| [GE-S5-exist](nodes/GE-S5-exist.md) | Note | paper/sections/05-selection.tex:33-39 | The paper uses compactness of loops. The library realizes a shortest displacement instead. |
| [GE-S5-match](nodes/GE-S5-match.md) | Note | paper/sections/05-selection.tex:56-60 | The proof by accumulating meetings bypasses the separate self-crossing lemma. |
| [GE-S5-Fermi](nodes/GE-S5-Fermi.md) | Note | paper/sections/05-selection.tex:62-76 | Alternative manuscript route only. Check the sign with Δ=div grad. |
| [GE-S5-periodic](nodes/GE-S5-periodic.md) | Note | paper/sections/05-selection.tex:78-95 | Alternative manuscript proof, not an additional dependency of the return-perturbation proof. |
| [GE-S5-prime](nodes/GE-S5-prime.md) | Note | paper/sections/05-selection.tex:62-95 | Project proof of the nondegeneracy clause replaces the Fermi argument. It requires perturbations in every smooth neighborhood. |
| [GE-L5.1](nodes/GE-L5.1.md) | Doubt | overleaf/sections/05-selection.tex:6-9 · paper/sections/05-selection.tex:9-25 | Lean uses piecewise C¹ competitors with a common monodromy, with no χ bound. If all rectifiable loops are intended, add the approximation bridge. |
| [GE-L5.2](nodes/GE-L5.2.md) | Note | overleaf/sections/05-selection.tex:12-16 · paper/sections/05-selection.tex:27-95 | At 2341bde the full conclusion holds relative to three registered results. The proof needs no χ bound. Source lines 62–95 give the separate Fermi route. |
| [GE-S5-continue](nodes/GE-S5-continue.md) | Doubt | overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:97-104 | Proposed for all surfaces using the library generalization of Lemma 5.2. The earlier one-parameter saddle work does not establish this full smooth marked-class assertion. Specialize to §5 without choosing a global phase. |
| [GE-S5-move](nodes/GE-S5-move.md) | Doubt | paper/sections/05-selection.tex:97-104 · paper/sections/05-selection.tex:211-214 | This is hmove of theorem14_of_selection, generalized beyond the negative-χ standing convention of §5 by emptiness in GE-S6-empty. Marking and continuity of normalized integration remain open. |
| [GE-S5-variation](nodes/GE-S5-variation.md) | Doubt | overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-116 | The fixed-curve formula is insufficient on its own. No common continuation neighborhood over infinitely many classes is asserted. |
| [GE-S5-distinct](nodes/GE-S5-distinct.md) | Note | paper/sections/05-selection.tex:218-224 | Taking primitive representatives is optional for the stated conclusion. The paper also mentions singularity, stronger than the open-complement argument. |
| [GE-P5.3](nodes/GE-P5.3.md) | Note | overleaf/sections/05-selection.tex:21-28 · paper/sections/05-selection.tex:3-7 · paper/sections/05-selection.tex:118-203 | The χ<0 convention is inherited from §5. The hsel premise in the existing reduction ranges over all surfaces. Use the nonnegative case separately. |
| [GE-S5-primitive](nodes/GE-S5-primitive.md) | Note | paper/sections/05-selection.tex:218-224 | Independent of the sufficient Portmanteau argument for distinct traces. |

### Section 6

| Node | Flag | Source intervals | Question or interpretation |
| --- | --- | --- | --- |
| [GE-S6-Hopf](nodes/GE-S6-Hopf.md) | Note | paper/sections/06-conclusion.tex:3-7 | The audit proof replaces the citation to Hopf p. 47. |
| [GE-S6-GB](nodes/GE-S6-GB.md) | Doubt | paper/sections/06-conclusion.tex:7-9 | Review the identification of the ordinary Euler characteristic with the chosen integer CW model and K with half the scalar curvature. The source invokes the theorem without a bibliography entry. |
| [GE-S6-dense](nodes/GE-S6-dense.md) | Note | paper/sections/06-conclusion.tex:42-45 | The full-support proof itself only needs the uniform frame law and surjectivity, not the displayed half-circle integral. |
| [GE-S6-quotient](nodes/GE-S6-quotient.md) | Doubt | paper/sections/06-conclusion.tex:48-61 | GR arXiv 1703.07455v2, Thm. A, 5.1(i),(iv),(vii), 3.2, Lemmas 3.4–3.5 and Def. 4.1 are unregistered. |
| [GE-S6-null](nodes/GE-S6-null.md) | Doubt | paper/sections/06-conclusion.tex:73-77 | GR Lemma 3.7 and Cor. 3.8 are unregistered. |
| [GE-S6-spec](nodes/GE-S6-spec.md) | Doubt | paper/sections/06-conclusion.tex:79-98 | GR §6.1 Cor. 6.4 is unregistered. Check the closing interval and period errors uniformly in the number of blocks. |
| [GE-S6-inject](nodes/GE-S6-inject.md) | Doubt | paper/sections/06-conclusion.tex:115-123 | BLP Lemmas 2.2 and 5.2 are cited for an argument without a curvature assumption. This is distinct from all four registered BLP inputs. |
| [GE-S6-parallel](nodes/GE-S6-parallel.md) | Note | paper/sections/06-conclusion.tex:130-134 | The flat-plane analytic regression is not the torus example. |

### Implementation gaps

| Node | Scope | Code | Locator |
| --- | --- | --- | --- |
| [GE-D4-chi](nodes/GE-D4-chi.md) | Euler characteristic of the surface | N | overleaf/sections/04-currents.tex:3-4 · overleaf/sections/05-selection.tex:3-4 · paper/sections/06-conclusion.tex:3-15 · paper/sections/04-currents.tex:3-7 |
| [GE-T1.1](nodes/GE-T1.1.md) | Theorem 1.1 · Grassmannian equidistribution | R | overleaf/sections/01-introduction.tex:28-43 · paper/sections/01-introduction.tex:30-45 · paper/sections/06-conclusion.tex:18-46 |
| [GE-C1.2](nodes/GE-C1.2.md) | Corollary 1.2 · Smooth closing at the exact vector | R | overleaf/sections/01-introduction.tex:48-58 · audit/CLOSING_LEMMA.md:39-87 |
| [GE-T1.4](nodes/GE-T1.4.md) | Theorem 1.4 · Individual orbits on O | R | overleaf/sections/01-introduction.tex:113-120 · paper/sections/01-introduction.tex:163-170 · paper/sections/05-selection.tex:205-225 · paper/sections/06-conclusion.tex:3-16 |
| [GE-S1-frame](nodes/GE-S1-frame.md) | Frame independence and the half-circle formula | P | overleaf/sections/01-introduction.tex:15-23 · paper/sections/01-introduction.tex:19-28 |
| [GE-S1-disk](nodes/GE-S1-disk.md) | Disk and angle continuity sets | O | paper/sections/01-introduction.tex:47-53 |
| [GE-S1-even](nodes/GE-S1-even.md) | Equidistribution of both orientations | P | paper/sections/01-introduction.tex:83-91 |
| [GE-S1-approx](nodes/GE-S1-approx.md) | Approximation by periodic marks | P | audit/CLOSING_LEMMA.md:48-54 |
| [GE-S2-generator](nodes/GE-S2-generator.md) | Infinitesimal invariance criterion | P | paper/sections/02-preliminaries.tex:14-24 · overleaf/sections/02-preliminaries.tex:141-144 |
| [GE-S2-Fourier](nodes/GE-S2-Fourier.md) | Raising and lowering transport | P | overleaf/sections/02-preliminaries.tex:146-165 · paper/sections/02-preliminaries.tex:89-100 |
| [GE-S2-gap](nodes/GE-S2-gap.md) | Kernel convergence away from the pole | P | overleaf/sections/02-preliminaries.tex:233-237 · paper/sections/03-conjugate-points.tex:32-39 |
| [GE-L2.7](nodes/GE-L2.7.md) | Lemma 2.7 · Radial Herglotz formula | P | overleaf/sections/02-preliminaries.tex:222-237 · paper/sections/03-conjugate-points.tex:22-39 |
| [GE-L2.9](nodes/GE-L2.9.md) | Lemma 2.9 · Analytic wavefront set | P | overleaf/sections/02-preliminaries.tex:260-284 · paper/sections/02-preliminaries.tex:249-258 |
| [GE-S3-cover](nodes/GE-S3-cover.md) | Support descent | P | paper/sections/03-conjugate-points.tex:63-66 |
| [GE-S3-scale](nodes/GE-S3-scale.md) | Cubic normal form and rescaling | P | paper/sections/02-preliminaries.tex:183-197 |
| [GE-S3-iterate](nodes/GE-S3-iterate.md) | Uniform control of all prefixes | P | paper/sections/02-preliminaries.tex:199-213 |
| [GE-D4-current](nodes/GE-D4-current.md) | Current and vague topology | O | overleaf/sections/04-currents.tex:3-8 · paper/sections/04-currents.tex:9-13 |
| [GE-D4-intersection](nodes/GE-D4-intersection.md) | Linked-pair intersection | O | overleaf/sections/04-currents.tex:10-14 · paper/sections/04-currents.tex:13-22 |
| [GE-D4-curve](nodes/GE-D4-curve.md) | Closed-curve current | O | overleaf/sections/04-currents.tex:16-16 · paper/sections/04-currents.tex:24-29 |
| [GE-D4-push](nodes/GE-D4-push.md) | Endpoint current of an invariant measure | O | overleaf/sections/04-currents.tex:20-27 · paper/sections/04-currents.tex:104-117 |
| [GE-D4-L](nodes/GE-D4-L.md) | Liouville current | O | overleaf/sections/04-currents.tex:31-35 · paper/sections/04-currents.tex:130-134 |
| [GE-D4-length](nodes/GE-D4-length.md) | Length of a current | O | overleaf/sections/04-currents.tex:39-42 · paper/sections/04-currents.tex:156-160 |
| [GE-S4-hyp](nodes/GE-S4-hyp.md) | Auxiliary hyperbolic model | O | overleaf/sections/04-currents.tex:3-6 · paper/sections/04-currents.tex:9-13 |
| [GE-S4-domain](nodes/GE-S4-domain.md) | Fundamental domains on linked pairs | O | paper/sections/04-currents.tex:13-22 |
| [GE-S4-axes](nodes/GE-S4-axes.md) | Index-two axis counting | O | paper/sections/04-currents.tex:31-51 |
| [GE-S4-density](nodes/GE-S4-density.md) | Single-curve density downstairs | O | paper/sections/04-currents.tex:31-52 |
| [GE-S4-pair](nodes/GE-S4-pair.md) | Intersection descends | O | paper/sections/04-currents.tex:52-57 |
| [GE-S4-track](nodes/GE-S4-track.md) | Uniform tracking and ideal endpoints | O | paper/sections/04-currents.tex:65-71 · paper/sections/04-currents.tex:78-85 |
| [GE-S4-end](nodes/GE-S4-end.md) | Joint endpoint continuity | O | paper/sections/04-currents.tex:74-89 |
| [GE-S4-diverge](nodes/GE-S4-diverge.md) | Intersecting lifts have disjoint endpoints | O | paper/sections/04-currents.tex:91-99 |
| [GE-S4-linked](nodes/GE-S4-linked.md) | Linked endpoints characterize crossings | O | paper/sections/04-currents.tex:91-102 |
| [GE-S4-lift](nodes/GE-S4-lift.md) | Local lift and transverse disintegration | O | paper/sections/04-currents.tex:104-113 |
| [GE-S4-radon](nodes/GE-S4-radon.md) | Radon property of the endpoint push | O | paper/sections/04-currents.tex:110-117 · paper/sections/04-currents.tex:174-189 |
| [GE-S4-actual](nodes/GE-S4-actual.md) | Pairing via actual crossing domains | O | paper/sections/04-currents.tex:119-125 |
| [GE-S4-orbit](nodes/GE-S4-orbit.md) | Orbital current identification | O | paper/sections/04-currents.tex:125-128 |
| [GE-S4-densityAngle](nodes/GE-S4-densityAngle.md) | Crofton density | O | paper/sections/04-currents.tex:135-143 |
| [GE-S4-crofton](nodes/GE-S4-crofton.md) | Marked length and self-intersection | O | paper/sections/04-currents.tex:143-160 |
| [GE-S4-test](nodes/GE-S4-test.md) | Common cutoff representation | O | paper/sections/04-currents.tex:174-201 |
| [GE-S4-local](nodes/GE-S4-local.md) | Weak convergence after local lifting | O | paper/sections/04-currents.tex:202-204 |
| [GE-S4-tangent](nodes/GE-S4-tangent.md) | Mixed-metric tangencies are null | O | paper/sections/04-currents.tex:219-225 |
| [GE-S4-count](nodes/GE-S4-count.md) | Mixed intersection bound | O | paper/sections/04-currents.tex:227-238 |
| [GE-L4.1](nodes/GE-L4.1.md) | Lemma 4.1 · Continuity of the endpoint current | O | overleaf/sections/04-currents.tex:44-52 · paper/sections/04-currents.tex:162-170 · paper/sections/04-currents.tex:172-205 |
| [GE-L4.2](nodes/GE-L4.2.md) | Lemma 4.2 · Length comparison | O | overleaf/sections/04-currents.tex:55-64 · paper/sections/04-currents.tex:207-216 · paper/sections/04-currents.tex:218-241 |
| [GE-S4-bigon](nodes/GE-S4-bigon.md) | Uniqueness of a short crossing | O | paper/sections/04-currents.tex:266-272 |
| [GE-S4-short](nodes/GE-S4-short.md) | Short-crossing mass | O | paper/sections/04-currents.tex:274-286 |
| [GE-S4-jac](nodes/GE-S4-jac.md) | Crossing Jacobian estimate | O | paper/sections/04-currents.tex:288-315 |
| [GE-S4-fatou](nodes/GE-S4-fatou.md) | Fatou and independent time shifts | O | paper/sections/04-currents.tex:316-323 |
| [GE-S4-frame](nodes/GE-S4-frame.md) | Remove short parallel transport | O | paper/sections/04-currents.tex:325-340 |
| [GE-S4-diff](nodes/GE-S4-diff.md) | Limit for singular fibre laws | O | paper/sections/04-currents.tex:347-357 |
| [GE-S4-first](nodes/GE-S4-first.md) | Intersection bounded by angular energy | O | paper/sections/04-currents.tex:354-357 |
| [GE-P4.3](nodes/GE-P4.3.md) | Proposition 4.3 · Angular bound and rigidity | P | overleaf/sections/04-currents.tex:67-81 · paper/sections/04-currents.tex:249-263 · paper/sections/04-currents.tex:265-371 |
| [GE-S5-self](nodes/GE-S5-self.md) | Finitely many transverse self-crossings of a prime orbit | O | paper/sections/05-selection.tex:50-56 |
| [GE-S5-Fermi](nodes/GE-S5-Fermi.md) | Curvature bump along one embedded arc | O | paper/sections/05-selection.tex:62-76 |
| [GE-S5-periodic](nodes/GE-S5-periodic.md) | Periodic normal-field contradiction | O | paper/sections/05-selection.tex:78-95 |
| [GE-S5-continue](nodes/GE-S5-continue.md) | Continuation at a prescribed period | P | overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:97-104 |
| [GE-S5-move](nodes/GE-S5-move.md) | Persistence in weak orbital neighborhoods | O | paper/sections/05-selection.tex:97-104 · paper/sections/05-selection.tex:211-214 |
| [GE-S5-variation](nodes/GE-S5-variation.md) | Conformal first variation of marked length | P | overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-116 |
| [GE-S5-current](nodes/GE-S5-current.md) | Fixed single-curve approximation and length limit | O | paper/sections/05-selection.tex:127-141 |
| [GE-S5-log](nodes/GE-S5-log.md) | Log comparison in a fixed conformal family | P | paper/sections/05-selection.tex:143-154 |
| [GE-S5-uniform](nodes/GE-S5-uniform.md) | Uniform convergence on compact parameter balls | O | paper/sections/05-selection.tex:143-156 |
| [GE-S5-penalty](nodes/GE-S5-penalty.md) | Interior maximizing parameters tend to zero | O | paper/sections/05-selection.tex:158-170 |
| [GE-S5-moments](nodes/GE-S5-moments.md) | Simultaneous weighted moments | O | paper/sections/05-selection.tex:171-177 |
| [GE-S5-diagonal](nodes/GE-S5-diagonal.md) | Diagonal selection of metrics and orbits | O | paper/sections/05-selection.tex:179-193 |
| [GE-S5-limit](nodes/GE-S5-limit.md) | Every cluster equals unnormalized Liouville | O | paper/sections/05-selection.tex:195-200 |
| [GE-S5-normalize](nodes/GE-S5-normalize.md) | Remove the positive weights | O | paper/sections/05-selection.tex:200-202 |
| [GE-S5-residual](nodes/GE-S5-residual.md) | Open dense weak approximation sets for χ<0 | R | paper/sections/05-selection.tex:205-219 |
| [GE-P5.3](nodes/GE-P5.3.md) | Proposition 5.3 · Nearby metric selection | O | overleaf/sections/05-selection.tex:21-28 · paper/sections/05-selection.tex:3-7 · paper/sections/05-selection.tex:118-203 |
| [GE-S6-Hopf](nodes/GE-S6-Hopf.md) | Hopf inequality and equality case | O | paper/sections/06-conclusion.tex:3-7 |
| [GE-S6-flat](nodes/GE-S6-flat.md) | Flat metrics have empty smooth interior | P | paper/sections/06-conclusion.tex:8-13 |
| [GE-S6-empty](nodes/GE-S6-empty.md) | No interior in nonnegative Euler characteristic | O | overleaf/sections/06-conclusion.tex:3-3 · paper/sections/06-conclusion.tex:3-16 |
| [GE-S6-C](nodes/GE-S6-C.md) | Residual line equidistribution on C | R | paper/sections/06-conclusion.tex:19-23 |
| [GE-S6-O](nodes/GE-S6-O.md) | Residual line equidistribution on O | R | paper/sections/06-conclusion.tex:25-34 |
| [GE-S6-quotient](nodes/GE-S6-quotient.md) | No-focal-points quotient | O | paper/sections/06-conclusion.tex:48-61 |
| [GE-S6-lift](nodes/GE-S6-lift.md) | Lift quotient periods | O | paper/sections/06-conclusion.tex:62-71 |
| [GE-S6-null](nodes/GE-S6-null.md) | Singleton fibres almost everywhere | O | paper/sections/06-conclusion.tex:73-77 |
| [GE-S6-spec](nodes/GE-S6-spec.md) | Periodic specification approximates the quotient law | O | paper/sections/06-conclusion.tex:79-98 |
| [GE-S6-nofocal](nodes/GE-S6-nofocal.md) | Single-orbit approximation without focal points | O | overleaf/sections/06-conclusion.tex:7-7 · paper/sections/01-introduction.tex:119-123 · paper/sections/06-conclusion.tex:100-106 |
| [GE-S6-inject](nodes/GE-S6-inject.md) | Injectivity of lowering on the sphere | O | paper/sections/06-conclusion.tex:115-123 |
| [GE-S6-sphere](nodes/GE-S6-sphere.md) | Uniqueness on sphere and projective plane | O | paper/sections/06-conclusion.tex:115-126 · paper/sections/01-introduction.tex:97-100 |
| [GE-S6-parallel](nodes/GE-S6-parallel.md) | Parallel two-direction measure | O | paper/sections/06-conclusion.tex:130-134 |
| [GE-C6.1](nodes/GE-C6.1.md) | Corollary 6.1 · Sphere and projective plane | O | overleaf/sections/06-conclusion.tex:9-13 · paper/sections/06-conclusion.tex:108-128 |
| [GE-R6.2](nodes/GE-R6.2.md) | Remark 6.2 · Flat torus | O | overleaf/sections/06-conclusion.tex:16-19 · paper/sections/06-conclusion.tex:130-140 |
| [GE-S1-nonpositive](nodes/GE-S1-nonpositive.md) | Base rigidity from ergodicity in nonpositive curvature | O | paper/sections/01-introduction.tex:102-113 |
| [GE-S5-primitive](nodes/GE-S5-primitive.md) | Symmetrization and primitive representatives | P | paper/sections/05-selection.tex:218-224 |
| [GE-S6-convex](nodes/GE-S6-convex.md) | Equally weighted orbit blocks | O | paper/sections/06-conclusion.tex:79-88 |
| [GE-S3-C2](nodes/GE-S3-C2.md) | Persistence in the C² topology | P | paper/sections/03-conjugate-points.tex:267-304 |

## Checks and file list

The structural checker `check_blueprint.py --root blueprint --lean` exits successfully. Its warnings flag pending mathematical doubts. The prior source review covered the earlier draft. These edits and the Lean statements still require independent review.

The inventory SHA-256 is `9a316af73d8573ffa4bef13c2d75a0ef7ae41641254aae2cc0220a17ecc05f1b`. The manifest records this revision's node bytes. The package names are proposals for attribution and planning only.

| File | Package | Code | SHA-256 |
| --- | --- | --- | --- |
| [nodes/GE-C1.2.md](nodes/GE-C1.2.md) | closing | R | `42bcf12a81054b059a52059f2dc8f24fd95c0b9a6b2dc6eb4f9bcba13238a7f3` |
| [nodes/GE-C3.2.md](nodes/GE-C3.2.md) | support | C | `ed932937e31adbe3b2bbedb8077590c2af6aaae7b85bf1b55fac835ae0053663` |
| [nodes/GE-C6.1.md](nodes/GE-C6.1.md) | special | O | `afdd616b72bcadc98234156ba785e3f84eb008d220f7ae4a3203aeb2e5bc1d9a` |
| [nodes/GE-D1-admissible.md](nodes/GE-D1-admissible.md) | geometry | D | `46096906fd7562d581920d1bb70ef6153d0ddcf58b9e09a851511315c34d0f88` |
| [nodes/GE-D1-angle.md](nodes/GE-D1-angle.md) | geometry | D | `79546c1aa4ec2b891d073ace9b4504c55529fe51622760186731ecf3a4edd6fb` |
| [nodes/GE-D1-area.md](nodes/GE-D1-area.md) | geometry | D | `3d79be9a01175a08c1fdcae504821b49cc3b96893c3df92eee6066aac1f30a1d` |
| [nodes/GE-D1-base.md](nodes/GE-D1-base.md) | geometry | D | `605988f011f0c30c6c6315a6803580da97466d9eecde02a244c0033b4957ad93` |
| [nodes/GE-D1-curve.md](nodes/GE-D1-curve.md) | geometry | D | `f9d8177a9d8eb63b52e837b46b6c146064bb9106637f301c0a205303aa88d3e2` |
| [nodes/GE-D1-flow.md](nodes/GE-D1-flow.md) | geometry | D | `c24386fb759ecb9f86439f87dd212152b55c1a33ef4b4d41bb63a3e4ecfc93eb` |
| [nodes/GE-D1-jacobi.md](nodes/GE-D1-jacobi.md) | geometry | D | `83d8e6e1ec8e466811e789d8a812133d3d5e78f8b4636b4b602ee970b1f6c8c7` |
| [nodes/GE-D1-law.md](nodes/GE-D1-law.md) | geometry | D | `1abf436117c9e9e9e78f48b248fe446cf2fcafa7433a89fe1dad6dadf611b6c7` |
| [nodes/GE-D1-line.md](nodes/GE-D1-line.md) | geometry | D | `df12459766d06879cb01aeb4f842a11779d9221b44728d0a1297cb42a05cad5c` |
| [nodes/GE-D1-lines.md](nodes/GE-D1-lines.md) | geometry | D | `ad8b830ce22f02de9a05c13baed5e773aa29af231a9c2134ea0e386c70243570` |
| [nodes/GE-D1-liouville.md](nodes/GE-D1-liouville.md) | geometry | D | `44d2cc00fce76dd082c625e1badf5ca08bfdd485a23aa6ada36d4ce4f16a9123` |
| [nodes/GE-D1-metric.md](nodes/GE-D1-metric.md) | geometry | D | `c6f13ea587c026d0f655a2a1caec8a3e4acedd62ea38ac61ea6c99b4dcaa6638` |
| [nodes/GE-D1-normal.md](nodes/GE-D1-normal.md) | geometry | D | `b92cb6261add5afd36e2c7aca13d97355d50750e527cce22ee91a04d7ef26c9b` |
| [nodes/GE-D1-orbit.md](nodes/GE-D1-orbit.md) | geometry | U | `e4e6fa4a8cb496d237ec710d2353949f4b31bf37076847310db84b6e8bac8837` |
| [nodes/GE-D1-orbitLaw.md](nodes/GE-D1-orbitLaw.md) | geometry | D | `c18cfa6fa9b6d9d43a05338986ad7025905229bb682ded8caad00f0c39476aa8` |
| [nodes/GE-D1-projected.md](nodes/GE-D1-projected.md) | geometry | D | `ba7102b71499e04ebecf8e768ea6a678c2740f066a96cd08ef52a282397525bf` |
| [nodes/GE-D1-region.md](nodes/GE-D1-region.md) | geometry | D | `c9d0f20fb6d63379a427e68870c410133a5579a25b863bb13c35d26ada1328f3` |
| [nodes/GE-D1-reverse.md](nodes/GE-D1-reverse.md) | geometry | D | `343b5664528acd83a55ab1cdfda3f1e7afb314cf49218c9960c6dcf02c5a44eb` |
| [nodes/GE-D1-sphere.md](nodes/GE-D1-sphere.md) | geometry | D | `a55184172fa0b2c30e3f31bedcf617b5b7e388b3f912a5697b9bab2c56b6616a` |
| [nodes/GE-D1-sym.md](nodes/GE-D1-sym.md) | geometry | D | `b44137b0624c2f501e6e2bf3c3180176dd2b2585fe8925fb07ce74acc43e0e38` |
| [nodes/GE-D2-KS.md](nodes/GE-D2-KS.md) | dynamics | D | `f6588fc2bd00688f48afc6999aa260057dc5ea12bef64aa61d0c17bf0536c0fc` |
| [nodes/GE-D2-cover.md](nodes/GE-D2-cover.md) | measures | D | `f88eb432475e8b857c9d791cb71cacd7de29e113edf07da339f5b7cab0205c11` |
| [nodes/GE-D2-index.md](nodes/GE-D2-index.md) | jacobi | D | `2ef2e7b4b350bbbe4f3df1f2c34e96c44c005bcf343bd1d683087635e563e772` |
| [nodes/GE-D2-jet.md](nodes/GE-D2-jet.md) | dynamics | D | `395d546a4f5bcbd4b343861032ff828707e004c5157d8ac280dc4c34ba7d26c3` |
| [nodes/GE-D2-map.md](nodes/GE-D2-map.md) | geometry | D | `149ce73fa0031a60a619bdf51aa97643f33a9b96a7a75007c89d6ca7295cc25a` |
| [nodes/GE-D2-mode.md](nodes/GE-D2-mode.md) | fourier | D | `af469c813e36e5c5d047c7cbeb6cb679e21a6404b6a1f3ee75a251f2a196a102` |
| [nodes/GE-D2-normalize.md](nodes/GE-D2-normalize.md) | geometry | D | `be3725b17d5da4f10d775f7e730f1460ca670eab41a50a61df6c57712b5c961a` |
| [nodes/GE-D2-radial.md](nodes/GE-D2-radial.md) | geometry | D | `0502a0dd1bb57f5c7d6b547d5ed3f7af23a6b6ec52fede78f56140673ee03bd0` |
| [nodes/GE-D2-ref.md](nodes/GE-D2-ref.md) | geometry | D | `a518bd610205b349a19c10fcea13968eb6fea4128bd8ce0ad4a4c2d338f8e915` |
| [nodes/GE-D2-return.md](nodes/GE-D2-return.md) | dynamics | D | `9e55e614b996d0eefe63c7df3fc8473e83a8dc77d4253a33bbf9f63103518cdc` |
| [nodes/GE-D2-wave.md](nodes/GE-D2-wave.md) | fourier | D | `e481213e0a2e460c9c87b9a0b4424435ac30c8aa061394aaf3b8e54af038834a` |
| [nodes/GE-D4-L.md](nodes/GE-D4-L.md) | currents | O | `c470e1067869421ce54f553285549232c854449e7e7c41421035f269b4ee44f6` |
| [nodes/GE-D4-chi.md](nodes/GE-D4-chi.md) | geometry | N | `14b9a4ee4872bb45adf1b532d4c3cbb03265d7229bd97d265e2f03a83a7d7f01` |
| [nodes/GE-D4-current.md](nodes/GE-D4-current.md) | currents | O | `a0bac729f4074ed78201f071436603dd522396f9db5de13d7f9982b1cb8b19d9` |
| [nodes/GE-D4-curve.md](nodes/GE-D4-curve.md) | currents | O | `8894ed4da21f07b8e630d74e39df630611caa12b53aef78d4a93a2af864da2b1` |
| [nodes/GE-D4-intersection.md](nodes/GE-D4-intersection.md) | currents | O | `4a6e3a12bb635c49ae631c5392d30288932d2c1418c596f1601f5b7e261c7f1c` |
| [nodes/GE-D4-length.md](nodes/GE-D4-length.md) | currents | O | `4075955c33580b0beebe1289af1dc0f8c7fbc2ed9bbf436b3399e421083b0a28` |
| [nodes/GE-D4-mass.md](nodes/GE-D4-mass.md) | currents | D | `b03b06355e1c21b5b5618db3b1bcda61053c62219698a481131f9f39631d290a` |
| [nodes/GE-D4-push.md](nodes/GE-D4-push.md) | currents | O | `620240f84a4e907d5e907fbe34e39e31ea1f1add2971644904a1c94342f21d14` |
| [nodes/GE-D5-class.md](nodes/GE-D5-class.md) | geodesics | D | `0545ff155a5f5b5fbe656fc402c27353853afc11787ef75851f0433c54f4a675` |
| [nodes/GE-D5-conformal.md](nodes/GE-D5-conformal.md) | geodesics | D | `2a6964af15574fc9d1eca67e3cfbcff2b720a630e50db59c5a91189933d8ed16` |
| [nodes/GE-L2.1.md](nodes/GE-L2.1.md) | measures | C | `da075b87ab8ea5e3b53cf704fe8c8fc16888094489181099e7724a6e41d76847` |
| [nodes/GE-L2.12.md](nodes/GE-L2.12.md) | dynamics | C | `eb31c30580ece8f5559196182d7742499455203c0ebfb547574532aa9d7e7727` |
| [nodes/GE-L2.13.md](nodes/GE-L2.13.md) | dynamics | C | `afcc0798c57a63d08ccc3f0c8ea8032253cc61550571cfac580e5e7096575f05` |
| [nodes/GE-L2.2.md](nodes/GE-L2.2.md) | measures | V | `d83319b28c62b751a6db1b88d1aff77c7dce9f0a97c5fb9b536d65bf82ffb549` |
| [nodes/GE-L2.3.md](nodes/GE-L2.3.md) | jacobi | C | `b10b3895650a5858e94539cdb6a7445b0c8c1c7197b66c9376275f186027e86c` |
| [nodes/GE-L2.4.md](nodes/GE-L2.4.md) | jacobi | C | `282d25dc6f7ee8b6e4ff222f089b1ebd85655402d9efab79d9009bcf920d7373` |
| [nodes/GE-L2.5.md](nodes/GE-L2.5.md) | jacobi | V | `c5db2b5d8138d7392db28781c5466eb43cc8bec150097b21964c96fe52025d0c` |
| [nodes/GE-L2.6.md](nodes/GE-L2.6.md) | fourier | C | `cf444193d62efb76750a7161ff50dfbe10932899c5c5518ec35424a54651778f` |
| [nodes/GE-L2.7.md](nodes/GE-L2.7.md) | fourier | P | `7b636eca5d36157429edf381d451cce69d477d445fe8ff28cf34657e4d712020` |
| [nodes/GE-L2.9.md](nodes/GE-L2.9.md) | fourier | P | `5113bc88365adf4d782f5e970c4ce3fa34bcaf5a829ef631226ff5c91b0b9adb` |
| [nodes/GE-L3-local.md](nodes/GE-L3-local.md) | cycles | V | `ef923465a8fd2eeaed01a94408b037417305314bd257674e05835afc4d7bcf5d` |
| [nodes/GE-L3.1.md](nodes/GE-L3.1.md) | support | C | `2cf82d85b57403361f7785be5a52592a0b670af71996859dbacb8cdfa06de99b` |
| [nodes/GE-L3.3.md](nodes/GE-L3.3.md) | analytic | V | `efe34587e548ffe47c369014fc50be3e708b3c84fd5b1a4cf794188ffe45be89` |
| [nodes/GE-L4.1.md](nodes/GE-L4.1.md) | currents | O | `9d0a1b5f1ad4c02d0b0b672ee90b6f1213480953996745e2a4024a4dbf1ebc15` |
| [nodes/GE-L4.2.md](nodes/GE-L4.2.md) | currents | O | `164e0befc34e09c26d54bbe14c5f245bb25fad5aa8d0c9f08c809337fb0d49d8` |
| [nodes/GE-L5.1.md](nodes/GE-L5.1.md) | geodesics | V | `e439640b775729768f8db17710833861db2396c41d09ba1005f4fc1f19040db1` |
| [nodes/GE-L5.2.md](nodes/GE-L5.2.md) | geodesics | C | `c375a744ba7924fbe916469017687f93517225e752ac5733eb1afc5f743c8b48` |
| [nodes/GE-P3.4.md](nodes/GE-P3.4.md) | analytic | C | `faef2c191c3051722740ec18ef90d9b5b56f7851b45aa85308a30b8a39f324ee` |
| [nodes/GE-P3.5.md](nodes/GE-P3.5.md) | density | C | `47e6b12ec85dafb45ca651b56d8b431d0afc9061cf8bb38a688dd94826121d4f` |
| [nodes/GE-P4.3.md](nodes/GE-P4.3.md) | angular | P | `aaff554361d31758b9b818b1f444ef6b4ac4f38f38fc5247e1e72362c13707a2` |
| [nodes/GE-P5.3.md](nodes/GE-P5.3.md) | selection | O | `7438f49eabd2f996baef674cd169bfce3c92052c4bb756ed6fb99531968373bb` |
| [nodes/GE-R6.2.md](nodes/GE-R6.2.md) | special | O | `91a70ae7e1154f40fe74bcda690f4e29fcf83da61c31345fe59b3ba6c392c788` |
| [nodes/GE-S1-approx.md](nodes/GE-S1-approx.md) | closing | P | `779229958e834eacc9bd56349bc5cd2df6ca9d47ee211e77e894a61687c3b34f` |
| [nodes/GE-S1-curves.md](nodes/GE-S1-curves.md) | main | V | `7ac1d830c8811703586d340cc878b32c68744f298d4eafd90a23364ba1cd6646` |
| [nodes/GE-S1-directions.md](nodes/GE-S1-directions.md) | closing | V | `407425bb17b1c91287bc2d58d19f47801817a7439bf46c2223379cc3ad9dc7a2` |
| [nodes/GE-S1-disk.md](nodes/GE-S1-disk.md) | main | O | `412a685188ad33828246688a7717cac03e61f4cdb40c58f676683774bbe09496` |
| [nodes/GE-S1-even.md](nodes/GE-S1-even.md) | main | P | `0c198378255a38c76bdc74f74f148ca17889896ee73159b2efa27e9c3a045a89` |
| [nodes/GE-S1-frame.md](nodes/GE-S1-frame.md) | main | P | `aabd80879a5a4d0391e62eeb40d1491eb0628d86f4186d6d7408afe3ee2d4eb0` |
| [nodes/GE-S1-generic.md](nodes/GE-S1-generic.md) | main | C | `09c556674510dfbd2027aa31bbb884b3ebd0122012d2ba38e1fb6ee67e4cc915` |
| [nodes/GE-S1-jet.md](nodes/GE-S1-jet.md) | closing | V | `372ce7485bbc43c4bce04ecfa095c467f32d1b0915d587c4b4556bdbec0d50ab` |
| [nodes/GE-S1-nonpositive.md](nodes/GE-S1-nonpositive.md) | special | O | `aac493bdd8f1fba115eae8bba690e0a2e96a55baa33e7b8831cd4ea080f4409c` |
| [nodes/GE-S1-pullback.md](nodes/GE-S1-pullback.md) | closing | V | `a8a875aa0b87b8f6ebfc45349abd32288a13ecb17a6598c9bb62fcc407b440ed` |
| [nodes/GE-S1-smooth.md](nodes/GE-S1-smooth.md) | main | V | `f73195bc2dfcce336d0e12e1d98bf35fa76942b3d23796a9ee03f9469be246d1` |
| [nodes/GE-S2-Fourier.md](nodes/GE-S2-Fourier.md) | fourier | P | `703b7446fad962df370b4b0358e09169c32639bb2d27bfc33e4e6b34520a1725` |
| [nodes/GE-S2-Szego.md](nodes/GE-S2-Szego.md) | fourier | C | `cb43f14f4d52a06130294e784118620a6ee43ffd898ef09c93846f605d32e666` |
| [nodes/GE-S2-WF-X.md](nodes/GE-S2-WF-X.md) | fourier | V | `9e60d6ec2c6669f1c77c867f3a8c435b2a71d591f572958066696812653ecaa6` |
| [nodes/GE-S2-WF-local.md](nodes/GE-S2-WF-local.md) | fourier | V | `b8d8e9d1365dec1160c0a03d0340737a4a7647e9b64ed445649cc8edebdd9050` |
| [nodes/GE-S2-WF-map.md](nodes/GE-S2-WF-map.md) | fourier | V | `31cdbcd5cdb1bbd5e525f6f4a6fd401a295e63fb3f5c4930b2ee3e0fc7dbd691` |
| [nodes/GE-S2-abel.md](nodes/GE-S2-abel.md) | fourier | V | `1d1df81394080fdd2c55003e17419eb4ad8b98d80bcf2a8ead3b429ae9ac9c8c` |
| [nodes/GE-S2-closed.md](nodes/GE-S2-closed.md) | jacobi | C | `86228023f53aa30c1ada442b06f93737c5ede3cc8ddbb86aa3d2239639fee73e` |
| [nodes/GE-S2-cont.md](nodes/GE-S2-cont.md) | measures | V | `08768ffa0ee232a6e0c6f44fdacced6ebcca8f7c19e670e010ede88e2e31272e` |
| [nodes/GE-S2-covector.md](nodes/GE-S2-covector.md) | jacobi | V | `973d845bb595cc258d97d604b1c3714d78bbeda179ebbcdee7dea2f1e93c1563` |
| [nodes/GE-S2-cross.md](nodes/GE-S2-cross.md) | dynamics | C | `36bd9acdd7c814d72c6636c7a433743945855e9a61d230bb541c6f304c8c5148` |
| [nodes/GE-S2-disint.md](nodes/GE-S2-disint.md) | measures | V | `f7cfc4e015192b4048a7ce3a185de89982136c53e474363839d37154be5cd6e1` |
| [nodes/GE-S2-frame.md](nodes/GE-S2-frame.md) | jacobi | V | `d514d07c59ee819f3e5829386b696e7aaae2e95905028fbdc9d9d0c9932bbae2` |
| [nodes/GE-S2-gap.md](nodes/GE-S2-gap.md) | fourier | P | `c7b5c7323493b0505c8ff9ba7c5d838eeeeb7f26b6e2cc4f72f057995096c9aa` |
| [nodes/GE-S2-generator.md](nodes/GE-S2-generator.md) | measures | P | `987a3b48fb4ace9eec14be6cd2c5ee9e47b1c783f61a3063fbf23c91aa3b5f31` |
| [nodes/GE-S2-graph.md](nodes/GE-S2-graph.md) | measures | V | `f6d6e48492f6c87fe31800f39adef14e444aad7b9148fc167c13b19a1c2a09d6` |
| [nodes/GE-S2-lift.md](nodes/GE-S2-lift.md) | dynamics | C | `8dd0bcae43dd7ba8a3a57c0e97d796814ed7fc47349078d32eb1363e8e80524c` |
| [nodes/GE-S2-liouville.md](nodes/GE-S2-liouville.md) | measures | C | `aa8480f60bbebbe09ec03f6559a10d0533a39f719866055d4438ee19ee3a4aa9` |
| [nodes/GE-S2-low.md](nodes/GE-S2-low.md) | fourier | C | `5d59c4303b8d9bc9398da4747a08fad961027a5b2a68d4785b5a07bd2609d26b` |
| [nodes/GE-S2-period.md](nodes/GE-S2-period.md) | dynamics | V | `420a0209292c8bc488b72b404877b09273358ad7a0affcbb5336cb5747a3c900` |
| [nodes/GE-S2-persist.md](nodes/GE-S2-persist.md) | jacobi | V | `26c817595f9c28fb803f21b33c38a2d4614ab695ac89997438b774eee1b1a467` |
| [nodes/GE-S2-segment.md](nodes/GE-S2-segment.md) | jacobi | C | `1dd7a91931d629b82431cae68e624edbbac85c6a0ffe9bfd3e2ccfa8ffe918e1` |
| [nodes/GE-S2-sheet.md](nodes/GE-S2-sheet.md) | measures | V | `7c1fe24a5907de3327e8cc743e9d98fc32c1c03f90181f52358dc8ac0e70db97` |
| [nodes/GE-S2-spectrum.md](nodes/GE-S2-spectrum.md) | dynamics | C | `ab087e16c469e4de8b2a8e76e60eec32f5e4d6d66adfa73fb5ed6577a91afefc` |
| [nodes/GE-S2-square.md](nodes/GE-S2-square.md) | jacobi | V | `2f315531148cc38c64731d3279a17057cd36749f30bed2bd005c4a94a74cf012` |
| [nodes/GE-S2-weak.md](nodes/GE-S2-weak.md) | measures | V | `791e721f002c0abafe993e8ce530562fb98fdf84ca9d4024568f1cc751f0df0d` |
| [nodes/GE-S3-C2.md](nodes/GE-S3-C2.md) | density | P | `000b5c14f1c1273191ab8a75e319c4a46925ebc5b9c51c0da767b8ab3a32b043` |
| [nodes/GE-S3-Gdelta.md](nodes/GE-S3-Gdelta.md) | density | V | `6a8bb26e3988ee986768edc2576f3db96e3d12edc59f042788f1031dc57f4141` |
| [nodes/GE-S3-J.md](nodes/GE-S3-J.md) | support | C | `8ffa6617f59bbc33099a8822bd10ef0f9c3677c59ef8cdac182891ccefedd42d` |
| [nodes/GE-S3-action.md](nodes/GE-S3-action.md) | cycles | V | `1954334cc204c1635d6a8a3cd479469f1586e88fcb78df66a9e6f8f44833d7c0` |
| [nodes/GE-S3-approx.md](nodes/GE-S3-approx.md) | density | C | `b734fc6d07cd8af891248d817b28fc76453133fc9b33ab6699d242f705bc632d` |
| [nodes/GE-S3-baire.md](nodes/GE-S3-baire.md) | density | V | `1a3b89f5adc03e0e3b553ee399cbc05657b3ad28443494adf646ec586a141042` |
| [nodes/GE-S3-clear.md](nodes/GE-S3-clear.md) | analytic | V | `bb241195c283da951f2c7ad7a01e5ca4c0bb7ecd09088b3876fd09d6c15f852f` |
| [nodes/GE-S3-cluster.md](nodes/GE-S3-cluster.md) | support | V | `ef01f7927a389b1883bd1d1b3f7c5c5d20237cf2b4dc54f06c8e5e0b0095717c` |
| [nodes/GE-S3-cone.md](nodes/GE-S3-cone.md) | analytic | V | `1fd42d45f52bce9a945d7af216bf26e97706513aa34e907b88b89af1f148e706` |
| [nodes/GE-S3-continue.md](nodes/GE-S3-continue.md) | analytic | C | `c2e8901b201a6d5334e5f1b6b8ce48e3b6b7152fe775d60146d8fbba34fe9343` |
| [nodes/GE-S3-cover.md](nodes/GE-S3-cover.md) | support | P | `10a10f6bd56f5306d1bc30d5c79fe0666c7d1d822b8f5479a22c4ede6c7e1a40` |
| [nodes/GE-S3-cross.md](nodes/GE-S3-cross.md) | density | C | `ae92ece85831d2d560f81538d0830ea5699e553b81268fd7c516e742aa251909` |
| [nodes/GE-S3-cut.md](nodes/GE-S3-cut.md) | analytic | V | `6a1dd0517f2a4f7e67d9c9f48cb97fb4708a272fe35e327747d5789d51af0acf` |
| [nodes/GE-S3-descend.md](nodes/GE-S3-descend.md) | density | C | `1ed54faaf4ec650363bc541010df4a50d609c1bdd408306e24971c30fcd04a58` |
| [nodes/GE-S3-disk.md](nodes/GE-S3-disk.md) | density | C | `e3f8fe41f494db1bc563577f843da2c2ff1444ea80b0c807a4de283aadb91d8b` |
| [nodes/GE-S3-factor.md](nodes/GE-S3-factor.md) | analytic | V | `05200662f5f2f0abdd88d0c728813a0ecad0d1c3c4375c1397437755347730e6` |
| [nodes/GE-S3-family.md](nodes/GE-S3-family.md) | density | C | `df687d2a2a5e4930d562e968a9a33cd15c19cb14387f49eade4d29abaa3dba03` |
| [nodes/GE-S3-gap.md](nodes/GE-S3-gap.md) | support | V | `e3edfa77e8e53d6de44e8a7e3d7715b106a79f458dfcc0fbb6ebd2ddd4ea4711` |
| [nodes/GE-S3-hit.md](nodes/GE-S3-hit.md) | support | C | `266bbc4a74eb4e9b6b2399795f1cee15ed477fb716e46817d6525273ed9bf639` |
| [nodes/GE-S3-hyper.md](nodes/GE-S3-hyper.md) | density | C | `0c91c7ff07d629211e472e2415d561031baceced6ac81c33dae42c22858ec233` |
| [nodes/GE-S3-iterate.md](nodes/GE-S3-iterate.md) | cycles | P | `77cb715e3c05a3c118355df8648814641a8890d8e681949240b97d2291acbf4c` |
| [nodes/GE-S3-mark.md](nodes/GE-S3-mark.md) | density | C | `9664f6afe07dc11a093bd992b4d39dbd5de7d0728471ff56079c85ffdba778ee` |
| [nodes/GE-S3-model.md](nodes/GE-S3-model.md) | density | C | `d52886a21f317007d87b2e265730b7827d2af344c41f03d4e6811999b26e51f5` |
| [nodes/GE-S3-open.md](nodes/GE-S3-open.md) | density | C | `7776b79b390e32cdfe736106868492548c506d1ce7cd1d84b8cd20da0742168a` |
| [nodes/GE-S3-positive.md](nodes/GE-S3-positive.md) | analytic | V | `a860cf9c0e14c5235badf58e9e2ecad54527c59fda10d84370fa3eed28ffb37d` |
| [nodes/GE-S3-project.md](nodes/GE-S3-project.md) | density | V | `07285a4f1bd8a95f06e50e65b10878a91b1e133fd351d72af021e4026996747e` |
| [nodes/GE-S3-realize.md](nodes/GE-S3-realize.md) | analytic | C | `a7fb7245c7383c0c3286a262b30fd9aac52ea81b0319344d251abf6536236fcc` |
| [nodes/GE-S3-regular.md](nodes/GE-S3-regular.md) | support | C | `17e6c47d8ac133571963a5d2669847aa3fd710bb901732ebcb51ddae35a01c4a` |
| [nodes/GE-S3-resonance.md](nodes/GE-S3-resonance.md) | cycles | V | `e3cbd33adfbc451ceeb6317e899a43f75623c8b1e419af7c2304884d76dcfb42` |
| [nodes/GE-S3-saturate.md](nodes/GE-S3-saturate.md) | analytic | C | `93696bd6a36d1f6f59905b7e3e438d30eae61542076a873c43d5c8d1df938c29` |
| [nodes/GE-S3-scale.md](nodes/GE-S3-scale.md) | cycles | P | `5dbfc9b1d376d523f1c81b37b223f91d14635e9fac30070cfb8056bb39027cee` |
| [nodes/GE-S3-select.md](nodes/GE-S3-select.md) | density | C | `63bffa9a9fa7eee4b948bd3f7d5f537095b3d14ab93b55325221d9aa00f733c2` |
| [nodes/GE-S3-sequences.md](nodes/GE-S3-sequences.md) | density | V | `3e64411acecbc2f858a80de34e8bc183733e2f538410ac63740c1475708ca59e` |
| [nodes/GE-S3-sign.md](nodes/GE-S3-sign.md) | support | V | `529c2d21d5b251b5c895d1ef4d4909dd7d77b67955e57b882132c7547153aa4e` |
| [nodes/GE-S3-stable.md](nodes/GE-S3-stable.md) | analytic | C | `58918efaf16073990f17a1c526a9b171eaa72d2a425ea7f8e24f6d3bc50b1e21` |
| [nodes/GE-S3-trace.md](nodes/GE-S3-trace.md) | cycles | V | `96a45a95a457c0de654d59199ad71c4fb5e6f359826b8decdd18eaf0bb01c389` |
| [nodes/GE-S3-transverse.md](nodes/GE-S3-transverse.md) | analytic | C | `17e846cde202a3681f53c1a9fcd41105784ba85ca60a453f5530e9abde4c5c37` |
| [nodes/GE-S4-Bonahon.md](nodes/GE-S4-Bonahon.md) | currents | X | `427e2e6b6a9408b554eaf1d4f6ad8d3f9d124d8dcf3a1ec2f0306ec7351290e8` |
| [nodes/GE-S4-actual.md](nodes/GE-S4-actual.md) | currents | O | `d971815d88ef49ce11f5c203bc6c6aa5a859fce4657239a99b1dff6fc3a751f5` |
| [nodes/GE-S4-axes.md](nodes/GE-S4-axes.md) | currents | O | `5312b5c62aa1880e98c2e52e31c8e6e3d207f557dbd8027181b6c6409589dbd6` |
| [nodes/GE-S4-bigon.md](nodes/GE-S4-bigon.md) | angular | O | `f381f9a7fd024fa11e790aa35f6437464c3b306a6b0b98b529c9745454cf75d6` |
| [nodes/GE-S4-count.md](nodes/GE-S4-count.md) | currents | O | `fa726850338a7b64c240a43a2ac95b8b136911af220abf424c8a15c3bec4d8b3` |
| [nodes/GE-S4-crofton.md](nodes/GE-S4-crofton.md) | currents | O | `489005ef8cfe76f28248942c96636499aa21db8deff30bfd781687ffa11eee18` |
| [nodes/GE-S4-density.md](nodes/GE-S4-density.md) | currents | O | `e0e0dcf1e7507d3d8dad236695ade8023d29d1a9032daa5dc618836f51473136` |
| [nodes/GE-S4-densityAngle.md](nodes/GE-S4-densityAngle.md) | currents | O | `1c7b5c530728d3498a07086cf53e2be380cd426df4b1743a4c39f8720be58d56` |
| [nodes/GE-S4-diff.md](nodes/GE-S4-diff.md) | angular | O | `c461c31b832f421e9d14003e08f299eebdd4d23bf59f6d54c984a776a282d9d4` |
| [nodes/GE-S4-diverge.md](nodes/GE-S4-diverge.md) | currents | O | `3b1822ff5637756619a6d5865fef094b1029e2cf390b97f8d39ca6e59642c762` |
| [nodes/GE-S4-domain.md](nodes/GE-S4-domain.md) | currents | O | `63b199f93fc0baf4c293bd039f31fc64d5d9edf756a5a2c2f2e7aeb9bb732f7c` |
| [nodes/GE-S4-end.md](nodes/GE-S4-end.md) | currents | O | `22bf373d1dc9ffb27345c60a376adebaff9e42fb60557576998f33c587da1e89` |
| [nodes/GE-S4-fatou.md](nodes/GE-S4-fatou.md) | angular | O | `5e7d6b61b6be58f05ef38735f821f2679beb6fbb83dccf02e5329aa5e651849e` |
| [nodes/GE-S4-first.md](nodes/GE-S4-first.md) | angular | O | `03223db01c8dc35d45b10a2138e168829eefdb4c62773634b7341ef77fc9ace8` |
| [nodes/GE-S4-frame.md](nodes/GE-S4-frame.md) | angular | O | `a4587245261687c759994a0b756a844a2f661f5af32e7f94a6c17954cf7a877e` |
| [nodes/GE-S4-hyp.md](nodes/GE-S4-hyp.md) | currents | O | `3a90efdbab2c405b8e471fdeb68bf060e758b3e92691f0175127954acd57921d` |
| [nodes/GE-S4-jac.md](nodes/GE-S4-jac.md) | angular | O | `ba2fd631c2b231c140e070a6d82b8218bceeef3dd0115ddea55708956a9d7fbd` |
| [nodes/GE-S4-lift.md](nodes/GE-S4-lift.md) | currents | O | `09c24daf6d213a18665bc89a6f483039ed3033576e09777cd5f18599f025af5a` |
| [nodes/GE-S4-linked.md](nodes/GE-S4-linked.md) | currents | O | `770827e6949227b37dae7b4d8eddd451f2691bd2815c83ec24d3d751ad57e2ac` |
| [nodes/GE-S4-local.md](nodes/GE-S4-local.md) | currents | O | `aed9d4480844bc78e40b8d772adf8ab2526237926e04110e982bfd1c56205cd7` |
| [nodes/GE-S4-max.md](nodes/GE-S4-max.md) | angular | V | `f4a76bea8d01fe4ab8a4c40b57ac485cd1bbfc1c5564df8acb2a2fae79aa693b` |
| [nodes/GE-S4-min.md](nodes/GE-S4-min.md) | currents | V | `bf75df65daef7b0415fa145f2fd145d8bdd0efda5452ccd94cd2ba644e4cd3ce` |
| [nodes/GE-S4-orbit.md](nodes/GE-S4-orbit.md) | currents | O | `d26a8149d6a1e60604ab605cf073c278a20fa54ee2987a4f6a37796c5eb222fb` |
| [nodes/GE-S4-pair.md](nodes/GE-S4-pair.md) | currents | O | `24e4d0f659427d1eaa88e6b4c9d037a7a149cf4380bef9abde0b03df0306a4a0` |
| [nodes/GE-S4-radon.md](nodes/GE-S4-radon.md) | currents | O | `2f05f11a8e832d85afadab0068b2d6d81ba025ff76cb2cb36ca2f36bf9f89cbc` |
| [nodes/GE-S4-short.md](nodes/GE-S4-short.md) | angular | O | `5b79a46e3100c4460f013edab5e540e33fd7e169b5c2b1c5256a1d2f8bc5b04a` |
| [nodes/GE-S4-sine.md](nodes/GE-S4-sine.md) | angular | V | `8350d4c964f0ebcff0493ff38f6486272857c72685d401dc238ce59224841624` |
| [nodes/GE-S4-tangent.md](nodes/GE-S4-tangent.md) | currents | O | `46836dbd23adcbba105b345efff506b9343635582376296633127f0c26106756` |
| [nodes/GE-S4-test.md](nodes/GE-S4-test.md) | currents | O | `3c0297a869c91d33d91a8308dfa786a2c51b32a9b810881c5bf9b364786b5fdc` |
| [nodes/GE-S4-track.md](nodes/GE-S4-track.md) | currents | O | `1f61cee9f667193e378c04aae9bdfa6242380f438d0bfdace22a2b10c4c7ab15` |
| [nodes/GE-S5-Fermi.md](nodes/GE-S5-Fermi.md) | geodesics | O | `f0aa8f97fde660206fe606c564d84a0993caeecea7e93be66180c2743884894b` |
| [nodes/GE-S5-axis.md](nodes/GE-S5-axis.md) | geodesics | V | `4fbbd1a7dab8b2e5b42e4688e1e71269fa26f01956858f9771e63411963e2680` |
| [nodes/GE-S5-continue.md](nodes/GE-S5-continue.md) | selection | P | `089770a5559f91a75fcbde1dbc70dbb44ad2e7a3a301dda68e3185a7551b095c` |
| [nodes/GE-S5-current.md](nodes/GE-S5-current.md) | selection | O | `b6c6da231175427c878012525110deedf6f95f6104af736e14722451cb5ba3a3` |
| [nodes/GE-S5-diagonal.md](nodes/GE-S5-diagonal.md) | selection | O | `5a5b5894cafbc8ecbe511d0587cb9f25af6aa23ed9a7d51231674774cf21a56b` |
| [nodes/GE-S5-displacement.md](nodes/GE-S5-displacement.md) | geodesics | V | `dba1f92e51e9a5be36ee83b49be8ab465c8aca31d90ebc5857807969447f453a` |
| [nodes/GE-S5-distinct.md](nodes/GE-S5-distinct.md) | selection | V | `5e457a741be5c6b7ee70d4f01d4d653ac9a1dadccfb18e0135e48b51a28ec788` |
| [nodes/GE-S5-exist.md](nodes/GE-S5-exist.md) | geodesics | V | `06af4aabe8500eb041ee05eaf7cd18d1fcd893ad2d72a32e844297f270db3c93` |
| [nodes/GE-S5-iterate.md](nodes/GE-S5-iterate.md) | geodesics | C | `0a657470d0e9759ed954dccef4466356be912e987bcc419dc132ce72fac3b134` |
| [nodes/GE-S5-limit.md](nodes/GE-S5-limit.md) | selection | O | `03165e791d301e607009bb93f4ef77341f9e1665bb6bb18a911ea6c3f61897b0` |
| [nodes/GE-S5-log.md](nodes/GE-S5-log.md) | selection | P | `1af1666f45634a8e82e9391ca8dfd5f682340160ed6ff24e06f4ddcf945e330d` |
| [nodes/GE-S5-match.md](nodes/GE-S5-match.md) | geodesics | V | `3e1f65725a681b283c98eedaa3c42b1cc488944f2e26f20a851d79cda4d5ca28` |
| [nodes/GE-S5-moments.md](nodes/GE-S5-moments.md) | selection | O | `423d9ec5ae1d7196887f899680907598e374a2ea5b797689e7d99bccf78496c9` |
| [nodes/GE-S5-move.md](nodes/GE-S5-move.md) | selection | O | `785b6c43a7b81413b92c727fced0c37be44f96ba0cbafbf260e96ba70d5bca32` |
| [nodes/GE-S5-normalize.md](nodes/GE-S5-normalize.md) | selection | O | `05f39babd1a43e40ca2de91e7fda59936f8c9055943fb2aee55242fda6410720` |
| [nodes/GE-S5-penalty.md](nodes/GE-S5-penalty.md) | selection | O | `e9a7ae1bd7522d77f6f86f5de9d5f66fb435450cd6cfe1e13a629aa96ef026f1` |
| [nodes/GE-S5-periodic.md](nodes/GE-S5-periodic.md) | geodesics | O | `947aa9b371a722095e68b1af3eb97b59ae0a3b0b1025b55a4f9c0baf44afb0a3` |
| [nodes/GE-S5-prime.md](nodes/GE-S5-prime.md) | geodesics | C | `6fbced7b2bf02ff5b95cf21c9fd4fa87939c682acd8b8b331ae165c2c82d432d` |
| [nodes/GE-S5-primitive.md](nodes/GE-S5-primitive.md) | special | P | `630fa3ddc804c8088b51b867baa6adf0c45d4ab0eecd93581f2d6f0a363e5a45` |
| [nodes/GE-S5-residual.md](nodes/GE-S5-residual.md) | selection | R | `9e35f43327e5971e1b2641d5eefe04fb750ceff36ac01c4d2b786870a72b8b5d` |
| [nodes/GE-S5-self.md](nodes/GE-S5-self.md) | geodesics | O | `4b3e1cf0287ddd92948afd79a06a5b22476682e92b92d28c76c5ec19ba15c8ef` |
| [nodes/GE-S5-shrink.md](nodes/GE-S5-shrink.md) | geodesics | V | `cef501bf31087f4da7f664dc3ea7aa84d58a0dd014615630e735f17207d38d6b` |
| [nodes/GE-S5-uniform.md](nodes/GE-S5-uniform.md) | selection | O | `6ebd6939632e5c450f784270c7c4dbf110398c1a1dc9a440c723e6a8b9848e1b` |
| [nodes/GE-S5-variation.md](nodes/GE-S5-variation.md) | selection | P | `3785fe74374cbd4a9e7c142734547b9c2302fc2937990d8b5073aa817fb7980d` |
| [nodes/GE-S6-C.md](nodes/GE-S6-C.md) | conclusion | R | `a0d67c80cbcb22bec21fea02d4f242a4f01bb975ece774a405bb7e627827a3ec` |
| [nodes/GE-S6-GB.md](nodes/GE-S6-GB.md) | conclusion | X | `7544e91e4335e50a6f36a6d8f66c185cb1fa10b139f073336c0a7237517ce154` |
| [nodes/GE-S6-Hopf.md](nodes/GE-S6-Hopf.md) | conclusion | O | `34154e3dc38998cc65d17f04d055ab6f2708b9dfb40f020f870c92ba0a2cfdac` |
| [nodes/GE-S6-O.md](nodes/GE-S6-O.md) | conclusion | R | `46032b1180c809fe9447f961d6cd9183b7d1a3fd8399fa0b0d66beefdd092649` |
| [nodes/GE-S6-average.md](nodes/GE-S6-average.md) | conclusion | V | `6901723c0d132270f59e133f0fa9a03758067e7701ce4669a40f62e64a1a1d00` |
| [nodes/GE-S6-convex.md](nodes/GE-S6-convex.md) | special | O | `aea5bd7980d6f699c3ba1c2387ed199de28456d06d1a424e72d739bdf487c1bf` |
| [nodes/GE-S6-dense.md](nodes/GE-S6-dense.md) | conclusion | V | `e64c8f0657d7f1005004f5e6372fbdd10d2be5b5229359cb5c143ad3bcd855a9` |
| [nodes/GE-S6-empty.md](nodes/GE-S6-empty.md) | conclusion | O | `9d0b8633e352161902735ef13a91fe337a7663aa38742a4c529b670b0a748cee` |
| [nodes/GE-S6-flat.md](nodes/GE-S6-flat.md) | conclusion | P | `21e1f14f3804c889e057d70e75eed4f038dff230e6d9616199efe5eee5e7c4cc` |
| [nodes/GE-S6-glue.md](nodes/GE-S6-glue.md) | conclusion | V | `0193864ddba2c61785e35d40a4ff9cae8fafdc95952e7aeb286b1aca030d046e` |
| [nodes/GE-S6-inject.md](nodes/GE-S6-inject.md) | special | O | `84b49e378c17bde03421c2c97b5984c066b62ad91b264abdbd2201778b594d9d` |
| [nodes/GE-S6-lift.md](nodes/GE-S6-lift.md) | special | O | `7c227be18eaf7ffb1fc37910b389d947bcbde2733796208703ea92cbf80210f4` |
| [nodes/GE-S6-lower.md](nodes/GE-S6-lower.md) | conclusion | V | `e75f6621b3f3a1c6766e0f25c30760efa66e1bbfd34936614ada4a95ed329068` |
| [nodes/GE-S6-nofocal.md](nodes/GE-S6-nofocal.md) | special | O | `75c604dd6ad91978898628568fcc5bce4f2788463da010ef4e14ed04ffc2e876` |
| [nodes/GE-S6-null.md](nodes/GE-S6-null.md) | special | O | `c3e115c5b530d7122fe01072febab77a296d02c1e4cbe787c6530edc7c54dcce` |
| [nodes/GE-S6-parallel.md](nodes/GE-S6-parallel.md) | special | O | `3034323fe7cbf2d863815fd342a2d6b11423c195cea9955611760afae1286b16` |
| [nodes/GE-S6-quotient.md](nodes/GE-S6-quotient.md) | special | O | `a5cb2f7ee22d3379ea10e7d3f684c2375202047b3de5399b36599e4bf7ce2fe0` |
| [nodes/GE-S6-spec.md](nodes/GE-S6-spec.md) | special | O | `704e8014765839a01123b0eb0fce965c34c254a06cbb2a3023d70d34456b22c4` |
| [nodes/GE-S6-sphere.md](nodes/GE-S6-sphere.md) | special | O | `b918b309af58d856ed0134445f42b2536d89040b1656f19afbaba0e822ec0209` |
| [nodes/GE-S6-sum.md](nodes/GE-S6-sum.md) | conclusion | V | `5972bf5f3f9dedc257b3533f06289c45ce5e53fabd51755ae440144fc4675792` |
| [nodes/GE-T1.1.md](nodes/GE-T1.1.md) | main | R | `14404b1b3a8d4e8ae3c81b7a0e23f2a5ad50f3c7986b020cc40264d71ad7b331` |
| [nodes/GE-T1.3.md](nodes/GE-T1.3.md) | main | C | `bc90721909ae42682d1ea819c5f79f84da83b0cdcb6d8567cd7d62775c3c78a1` |
| [nodes/GE-T1.4.md](nodes/GE-T1.4.md) | main | R | `aa16daf8b204cc609a633f25599a31652c37a5d68452fbd5fb01c214eb313a16` |
| [nodes/GE-T2.10.md](nodes/GE-T2.10.md) | literature | X | `78a59e79cc4bbe06404c3201f1c40d7b3c9a16e12cd68ae83eddbbe38f129cdc` |
| [nodes/GE-T2.11.md](nodes/GE-T2.11.md) | literature | X | `d702282c85a4d4cab2d6ec3e0801a12958f7cda94faa8cc09a6b695ed09ba530` |
| [nodes/GE-T2.14.md](nodes/GE-T2.14.md) | dynamics | C | `d64b046ecf2b31373b2153bb0063195c785d64cfc264127c3e6dc8d94a1ea602` |
| [nodes/GE-T2.8.md](nodes/GE-T2.8.md) | literature | X | `0922a9c980c2a24d3b1547ffd8aa2ccea505a5cda25259da85d0f69a34d7d202` |
| [nodes/GE-X-abbondandoloMajer.md](nodes/GE-X-abbondandoloMajer.md) | literature | X | `d3bc6173701e7a3a40571089439cbb33b5806a07ed5f1396912d02a917ae60bd` |
| [nodes/GE-X-blpExpansion.md](nodes/GE-X-blpExpansion.md) | literature | X | `039817a74d1cae1765698d09fcb1360ca55c66c0c70617b63a0b4e1e99539666` |
| [nodes/GE-X-blpSmoothProjection.md](nodes/GE-X-blpSmoothProjection.md) | literature | X | `f0ded52f03e06312992b2e9888aeac83f24f7eb4d70c0ad6b5a3ca905f2032a7` |
| [nodes/GE-X-blpSzego.md](nodes/GE-X-blpSzego.md) | literature | X | `360a914453194b1c0fd67d8a112a72d1b2de593979222b20dadca8abf4d945c4` |
| [nodes/GE-X-contrerasOliveira.md](nodes/GE-X-contrerasOliveira.md) | literature | X | `cf4070f46d84ec84ff4a78c91c7550d2791a2a0f2fd5947d9f9c4b51f8c73e21` |
| [nodes/GE-X-greenLine.md](nodes/GE-X-greenLine.md) | literature | X | `57c9e01b9419db5282da4942a84cac88fe6093bcf27b92f4b77829fc25100570` |
| [nodes/GE-X-liStaffa.md](nodes/GE-X-liStaffa.md) | literature | X | `24877e2880d310f8025401581288470328dac2e153bf46d735743ab66f6fdb1e` |
| [nodes/GE-X-liouville.md](nodes/GE-X-liouville.md) | literature | X | `466c932da306a8da06bb4feedbcecea0dd47668a7af6f343dea85a93d68b3c5f` |
| [nodes/GE-X-morseIndex.md](nodes/GE-X-morseIndex.md) | literature | X | `ea4312fadccf4cf6e725ba19d29c68def09855b8c08472020bef85fe33327d21` |
| [nodes/GE-X-morseTracking.md](nodes/GE-X-morseTracking.md) | literature | X | `ccb8ea5f6469d61d965fdf9f2ccac31e42a9faa3b704ff66ab15a37540b8ac08` |
| [nodes/GE-X-primeReturnPerturbation.md](nodes/GE-X-primeReturnPerturbation.md) | literature | X | `9725c8ef81b724cc798951517ed5838546d5edb8e95d32e92904f0e7172be2e4` |
| [nodes/GE-X-swCriterion.md](nodes/GE-X-swCriterion.md) | literature | X | `2bb559d2128c59984868f44a202ca4f625fdffced0e1bacded56f70f408a254f` |
| [nodes/GE-X-swOperator.md](nodes/GE-X-swOperator.md) | literature | X | `fbff1316fa98bfece5b531b57cc3740280fd6fba67a8fa5d1ca1345b9fd1a115` |
| [nodes/GE-X-symplecticReturn.md](nodes/GE-X-symplecticReturn.md) | literature | X | `7b5deba5fc4e27ea337558e8332c89043fea855daf05d15933bf7d0fa7d48f3b` |
| [nodes/GE-X-whitneyApproximation.md](nodes/GE-X-whitneyApproximation.md) | literature | X | `ff4547749914d5b72200b9b16c3238346837b6f4b42d7b6b47cb8c9d8745e1d5` |
| [nodes/GE-X-whitneyEmbedding.md](nodes/GE-X-whitneyEmbedding.md) | literature | X | `0a6001b443701c7ac53c1d27c9f170effb44b335c2a22a040ceb4ea7651486a5` |
