# GE-X-morseTracking v1 · source route for Lead 8

Preparation only, Codex gpt-6.3-astra medium, worker_hard, task_03dec57e2b32 / ctx_a733f3dd9ccf. No compilation, proof or independent review. Baseline 53a4048bfbecc7b49eecfa0ad70ece56db0ad4a8.

**Recommend triggering the size stop in campaign/briefs/lead-8.md line 26 now.** The frozen statement matches the source. The obstacle is the amount of new geometry and quantitative analysis, even with an alternative ambient extension. Leave the external interface intact pending coordinator adjudication.

## Source and reductions

[Gouëzel–Shchur, 28 September 2018](https://arxiv.org/pdf/1810.04579), pp. 1–2, Thm 1.1 and its Isabelle statement specify the compact interval inequalities and a given segment. No ambient geodesicity, properness, completeness, continuity, injectivity of f or closedness of its image. Use non-strict inequalities including L=1, C=0 and δ=0. The parametrized endpoints matter. The frozen theorem at formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean lines 13–23 is the provider contract, including unrestricted total maps with interval-local hypotheses. No inputs. GE-S4-track line 72 uses C=0 and obtains attainment separately. This specialization cannot discharge v1.

The paper p. 3 invokes Bonk–Schramm before smoothing. The auxiliary connector H (pp. 4, 9), segments on smaller intervals (p. 6), and interpolating segments need more than the single supplied c. The exact general result is in [AFP Bonk_Schramm_Extension.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L1300) lines 1300–1316, Morse_Gromov_theorem'. It transports both original images by the same isometry, retaining the original δ (1010–1266) and the particular segment. Pull back distances between image sets only. No retraction or global geodesics in X required. A multiplicative loss on δ jeopardizes 92. The underlying extension in lines 83–1009 uses an unfolded construction and quotient. Completeness is unnecessary in the consumer contract.

Lemma 2.1 p. 3 omits a necessary hypothesis in its prose, explicitly restored immediately below. The version with parameter Δ>1 requires endpoint distance ≥ΔC. For Δ=2 the paper gives uniform 8C, additive 17C, Lipschitz 2L. Do not substitute this into the optimized continuous estimate (17·11/2 already exceeds 92). The [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2324) snapshot lines 2324–3161 gives stronger constants under endpoint distance ≥2C. Its separate C=0 branch needs no smoothing. For endpoint distance ≤2C the short case of [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2471) lines 2471–2556 uses b−a≤3LC and the common first endpoint in both directions. Include a=b and coincident endpoints. The b<a branch is irrelevant here.

## Proposed contracts in dependency order

Use Hδ for the frozen four-point inequality, Q(L,C,f) for both frozen bounds on [a,b] with a≤b, L≥1, C≥0, S(c,x,y) for c on [0,d(x,y)] with the frozen endpoint and isometry clauses, F(f)=f([a,b]), G=c([0,d(f(a),f(b))]). All spaces metric, δ≥0. Names below are proposals, not existing Lean declarations.

1. sameDeltaExtension(X,Hδ) → ∃ metric Y, isometry i:X→Y, Hδ(Y) and ∀x y:Y, ∃c:ℝ→Y, S(c,x,y). Independent of the continuous core.
2. continuousReplacement in any such geodesic Y, Q(L,C,f), d(f(a),f(b))≥2C → ∃g:ℝ→Y continuous on [a,b], same endpoints, Q(L,4C,g), 2L-Lipschitz there, ∀t∈[a,b], d(f(t),g(t))≤4C, HD(F(f),F(g))≤2C. The Lipschitz and pointwise conclusions can stay internal.
3. continuousForward in geodesic Hδ(Y), Q(L,C,f), continuous on [a,b], S(c,f(a),f(b)), z∈[a,b], η>δ → infDist(f(z),G)≤L²(11C/2+91η). AFP Morse_Gromov_theorem_aux1 lines 1193–2344. Needs quasiconvex thickenings, projection contraction and small gaps (13–455), exponential contraction (488–1192), optimized Gromov-product induction (1209–1236, length step η/(4L), parameters 18η,55η,0.12). Paper pp. 2, 8–9 warns the worked argument gives 2460 and only outlines the optimizations. Do not use the older Shchur integral estimate flagged p. 1.
4. continuousHausdorff under the same hypotheses without z,η → HD(F(f),G)≤L²(11C/2+92δ). AFP Morse_Gromov_theorem_aux2 lines 2345–2470 includes the limiting step and reverse direction. Allow η↓δ including δ=0. Doubling a one-sided bound would exhaust the budget.
5. geodesicMorse under geodesic Hδ(Y), Q and S → HD(F(f),G)≤92L²(C+δ). AFP lines 2471–2556 combine 2 and 4 with short case, long-case intermediate L²(24C+92δ). Detached provider consumes 1 and 5 with isometry transport and exactly the frozen v1 binders.

Pinned Mathlib a7bad5ae42e320dcf36ebf887120108d5239c727, Lean v4.37.0-rc2 under formalization_Yangyang. Topology/MetricSpace/GromovProduct.lean lines 39–45 gives Metric.gromovProduct w x y = (dist w x + dist w y − dist x y)/2, base first, requiring distance symmetry. HausdorffDistance.lean lines 714–715 gives Metric.hausdorffDist_le_of_infDist for 0≤r, ∀x∈s, infDist x t≤r and ∀x∈t, infDist x s≤r, concluding hausdorffDist s t≤r. Line 728 gives the matching-point version. Keep both boundedness facts for triangle/transport and avoid relying on the infinite-edistance fallback. A folder-limited search in Topology/MetricSpace found product support but no same-δ extension or Morse implementation. This is not an exhaustive repository search.

## Cost and alternatives

Estimated Lean source lines for an AFP-style implementation, judgment only, excluding review and builds. The reference spans are Isabelle source including comments and whitespace, not Lean measurements.

| Work | AFP anchor | Estimated Lean lines |
|---|---|---:|
| Segment, triangle and projection infrastructure | Gromov_Hyperbolicity.thy through 525 plus selected Isometries APIs | 500–1000 |
| Ambient extension and transport | Bonk_Schramm_Extension 83–1316 | 1200–2500 |
| Continuous replacement | Isometries 2324–3161 | 400–900 |
| Quasiconvex projections and exponential estimates | Morse 13–1192 | 1100–2100 |
| Optimized induction and numerical bounds | Morse 1193–2344 | 1200–2400 |
| Reverse, limit, short case and assembly | Morse 2345–2556 | 250–500 |
| Total | | 4650–9400 |

[Lang, Injective hulls, Prop. 1.3](https://arxiv.org/pdf/1107.5971#page=4), proof pp. 31–32, offers another same-δ extension via the injective hull. Geodesicity of the original X concerns the additional density assertion only. This would still require a hull construction and metric transfer. Even a free extension leaves an estimated 3450–6900 lines and substantial new projection theory. AFP Morse_Gromov_theorem_BH_proof lines 2870–2874 gives 72L²(C+L+δ²) for a chosen segment, insufficient in general. A direct discrete product argument avoiding smoothing and geodesic extension would be new work with no checked constant identified. No verified short route located. The next decision is source-route adjudication and size authorization by the coordinator before implementation.

## SHA-256 evidence

Local source copies under .lake/logs/lead8-* from the linked arXiv PDF and AFP mirror master, retrieved for this report. AFP hashes identify the inspected snapshot, not a claim about the 2018 release.

- PDF fa8de4ca01ade563a350edb665f8f2c5edc6b34509593eb9326dd163f5428e35
- Bonk_Schramm_Extension 1a0baf6a0a30fd5436e24e2134634c6ca11375ef6a2e7fee4d839a04977c2ea0
- Morse_Gromov_Theorem 318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975
- Isometries f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952
- Gromov_Hyperbolicity a8474fd1d3b2cd82163203bccb252b5b623c20b6b9582f6c931a428602d9dbd2
- formalization.json 87570e910564963291f44d17d6f34cbe3601663d5dddc01c42dc8919beb25d04
- GE-X-morseTracking.md 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55
- ExternalMorseTracking.lean 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4
- GE-S4-track.md dde86bc9e27ec0b379e2877bb5dde66c865a47d357a0756df31e0f1035b43607
- lake-manifest.json 46d51ffe7cd25a57e5e8bd2329287202f7f3f5aec69a455ca5c41b7525ce1771
