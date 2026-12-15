# Structural simplifications and source accounting

The reference snapshots are 3499e9c5, 0980bccf and efad5550. The first two ship their measured graphs in research/baseline and research/optimized. All counts refer to the Grassmannian library including Grassmannian.lean. Python, LaTeX, verification drivers and competing Lean experiments are separate. The scripts do not infer relevance from file length.

| Scope | Canonical | Previous | Structural |
|---|---:|---:|---:|
| Paper.Main import closure | 105,179 | 102,124 | 98,845 |
| Extra active modules | 1,638 | 4,740 | 979 |
| Entry file | 10 | 14 | 10 |
| All active Lean | 106,827 | 106,878 | 99,834 |

The core saves 3,279 lines compared with 0980bccf. The active library saves 7,044. This difference matters. The new core is below 100,000 even if all old experiments are retained elsewhere. No proof of a minimum follows from these counts.

## Where code disappeared

* Theorem 1.3, Lemma 3.1 directory saves 1,269 lines. Two global probes, cyclic determinants, a localized product rule and a finite Fourier inequality replace regular representatives, radial gap reconstruction and orbitwise positivity. The index and frame helpers have separate costs. The proof term of supportInclusion now reaches 257,376 fewer project theorem objects. Counting imports too, its reachable declaration count increases from 73,758 to 74,247.
* Proposition 4.4 no longer uses the supported-mark transfer or pre-approximation. A single smooth generic selection gives the orbit and the jets at the same metric. Only after persistence is established does the proof need analyticity. The compactness infrastructure still used to obtain weak limits and to prove generic rigidity is retained.
* Lemma 4.1 directory saves 976 lines. Directly construct a representative and specialize to the local index obstruction. A weighted cutoff on the line and the angular expansion avoid the previous multiplier path. The clear closure shrinks by 193,250 local proof objects. Its application still includes analytic transport and a wavefront exclusion.
* ArcMoments and ArcBridge save 18,407 module theorem objects. With Propagate, ZeroGerm, Recovery and ExtendTests the six-module total falls from 93,504 to 67,677. Crossings, SmoothBox and Continuation were already off the previous main route. Their retirement contributes no principal proof savings.
* Eight modules around Theorem 1.4 fall from 6,097 to 4,996 lines. One-point compactification replaces a reciprocal-parameter subspace. Continuous-function-valued differentiation removes a second layer of angular series estimates. Two applications of an absolutely convergent Fourier expansion share a proof for laws of unit complex variables. Endpoint action and diagonal arguments reuse existing compactness and invariance facts. The full 1.4 closure saves 190,020 theorem objects.

These are overlapping local views. Only the union provides an additive global count. The [second audit](second/README.md) separates changes in added, retired and retained declarations and reports actual module deltas. For instance 85,806 objects leave AnalyticRepresentative but 72,247 enter Lemma_4_1.Proof. A module disappearance alone is weak evidence.

## Extensions and historical versions

The active extensions include the torus example, stronger length-fraction statement, primitive mark with a persistence rectangle, an auxiliary Baire statement and a transport lemma. The historical inventory in [history.json](history.json) records 25 previous paths, hashes, imports, sizes and a recoverable revision. This includes independent affine moment and cap variance results, old analytic and continuation routes, obsolete support machinery and their supporting files. Retrieve a coherent historical library with

    git archive 0980bccf formalization | tar -x -C EMPTY_DIRECTORY

The historical files amount to 6,386 lines. Adding them all to the current active source as an inventory gives 106,220 lines. That sum includes competing implementations and two admissions absent from the active tree. It is not a proposed combined build. New or changed files in the active tree yield another 658 lines of net reduction relative to this inventory. Full source accounting and graph deltas distinguish these effects. Active code never imports archived modules. No user or collaborator file in the main checkout was removed.

## Evidence from graph structure

The graph uses directed prerequisite groups. Each nonempty type, proof or definition body, and inductive link family is one conjunctive hyperedge. Alternative proofs are compared across builds or as independent prototype endpoints. They are not edges representing optional premises. Body-only paths in the second audit establish that smooth support is actually used. The four-root intersection has 651 project declarations, 866,925 local theorem objects and no common admitted mathematical theorem. The shared base moved by only 429 proof objects. Gains are concentrated in the two branches above it.

The single-node cut at nearbyOrbitApproximation disconnects 2,663 local declarations and 6,632,991 theorem objects in the current analysis. Dense rigidity accounts for a different cut with 1,870 and 5,034,363. These are search indicators and overlap other cuts. The expensive local elliptic genericity proof uses 62,021 objects, orbitalCurrent 59,555. The critical chain through the auxiliary hyperbolic model survives. Of the local declarations classified as single-use, private definitions and generated artifacts make indiscriminate inlining unreliable. The terminal dimension 345 of maximum proof expression depth is unchanged.
