# Acceptance review: `GE-S1-directions` (`closing-directions-acceptance-v1`)

- Reviewer: `ctx_95a7b1ba96e6` (claude / claude-opus-5-5 / medium), task `task_303bb6028057`
- Scope: acceptance
- Node: `GE-S1-directions`, target `GrassmannianYangyang.denseDirections`, provider `GrassmannianYangyang.Provider.denseDirections`, package `closing`
- Candidate commit: `9e00ce92da6d498c39ad66d35e6133e5ab1aebc4` (branch `formalize-thm11`)
- Date: 2026-12-14

## Verdict

**PASS, unconditional.** `conditional_on = []`. There is no `sorryAx`. Both declarations depend only on `[propext, Classical.choice, Quot.sound]`.

## Receipt

Hashes computed with `campaign_ops.py receipt-hashes --commit 9e00ce92da6d498c39ad66d35e6133e5ab1aebc4`. Each one equals the hash in the brief:

- `6ea4604df7f4427f59c98f1f2eec215c4f8d11d1cdcfdd94be8cf57a3bd65a57`  `campaign/reviews/closing-directions-integration.json`
- `85c76a3f34946ccea2fcfaf698083d58bb99c5f94fdc32675f25db247d0c0b36`  `blueprint/nodes/GE-S1-directions.md`
- `380a7624ac98c295fd74df4b4ade19dddb3ad4fe23ff3ff5b6c0f4362351cd3b`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DenseDirections.lean`
- `611e9bd159b56a0a353a8a585fe710da09aade7b96abf8748fd6541b117413c8`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DenseDirections.lean`

The two Lean files and the node file are byte-identical between the candidate and the working tree: `git diff 9e00ce92d` on those paths is empty. HEAD (`aba4b13a1`) is one commit past the candidate, and that commit touches only the `GE-S1-jet` review.

## 1. Integration manifest

`campaign/reviews/closing-directions-integration.json` (manifest commit `a1d01ea99`, an ancestor of the candidate) has `verdict: PASS`, `failed: []` and `conditional_on: {}` (empty). It contains 17 checks: 14 PASS and 3 SKIP. The skipped checks are `integration-baseline` (no separately pinned library), `consumer-uses` (no definition or declared consumer use) and `importers` (no other frozen node imports these modules). All three skips are expected for a leaf step with no consumers yet.

The 14 PASS rows are `status`, `node-gates`, `lean` (proved), `fingerprints` (`n1:000000002e62cc64`, recorded value equals live value), `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes` (no hits) and `config-pins`.

The module hashes recorded in `file-hashes` equal the receipt hashes above.

## 2. Statement faithfulness

The frozen statement reads:

```
theorem denseDirections
    (h : Dense (lineProjection g '' {z : UnitSphere g | ∃ t : ℝ, 0 < t ∧ geodesicFlow g t z = z})) :
    Dense ({z : UnitSphere g | ∃ t : ℝ, 0 < t ∧ geodesicFlow g t z = z})
```

- `paper/sections/01-introduction.tex:83-91` concludes that "periodic directions are dense in $S_gM$" from Grassmannian equidistribution. The Lean statement is the step that turns density of periodic *lines* in $G_1(M)$ into density of periodic *vectors* in $S_gM$, and that is exactly how the paper's passage uses it.
- `audit/CLOSING_LEMMA.md:39-47` says: "The map $S_hM\to G_1(M)$ is an open double covering, and the two unit vectors above every such periodic line are periodic by time reversal. Thus periodic vectors are dense in $S_hM$." This matches the hypothesis (density of the projected periodic set) and the conclusion (density of the periodic set).
- The ambient context is a closed, connected, smooth 2-manifold with no orientability hypothesis (`Fact (finrank ℝ B = 2)`, `CompactSpace`, `T2Space`, `ConnectedSpace`). The metric `g` is fixed. A period is any positive return time. These conventions match the blueprint node.
- The blueprint's Lean-correspondence note says the hypothesis is density of the projected set of *all* periodic vectors, with no chosen sequence and no equidistribution hypothesis. The statement satisfies this.
- `campaign/reviews/closing-helpers-statement-v1.md` (statement reviewer `ctx_f507c956cec4`, PASS) reviewed this same statement at freeze commit `23716ac89`. Since the freeze, the frozen module changed in only two ways: it now imports `GrassmannianYangyang.Provider.Paper.DenseDirections`, and its body changed from `by sorry` to `Provider.denseDirections g h`. The signature is unchanged. I checked this with `git diff 23716ac89 9e00ce92d`, and it agrees with the manifest's `freeze-to-current` details.

No faithfulness defects were found.

## 3. Native proof and alignment with the expansion

`Provider/Paper/DenseDirections.lean` imports only frozen geometry modules: `Frozen.Geometry.{LineProjection, GeodesicFlow, Reversal, SmoothMetric, UnitSphere, TangentLines}`. It has no `Section*` imports and makes no call into `GrassmannianEquidistribution.Paper.Section*`.

- **Step 1 (`isOpenMap_lineProjection`, private).** The proof gets `CompactSpace (UnitSphere g)` from `g.sphere_compact`. It then argues that a continuous map from a compact space to a Hausdorff space is closed (`Continuous.isClosedMap`), so with `g.line_surjective` it is a quotient map (`IsClosedMap.isQuotientMap`). Next it computes the saturation `lineProjection g ⁻¹' (lineProjection g '' U) = U ∪ reversal g ⁻¹' U` using `g.line_eq_iff`, `g.reverse_involutive` and `g.line_reverse`. That set is open because reversal is continuous. This is node Step 1 line for line.
- **Step 2 (`periodic_reversal`, private, then `denseDirections`).** From `φ_t y = y` the proof gets `φ_{-t} y = y` using `Flow.map_add` and `Flow.map_zero`. It then gets `φ_t (R y) = R y` from `g.flow_reverse`. The main theorem applies `dense_iff_inter_open` to the open nonempty image `lineProjection g '' U` and obtains `u ∈ U` and a periodic `y` on the same line. It then splits `g.line_eq_iff y u` into its two cases, `u = y` and `u = R y`, and both use the same positive return time `t`. This is node Step 2.
- **No wrapping.** The library lemmas it uses (`line_eq_iff`, `line_surjective`, `line_reverse`, `reverse_involutive`, `sphere_compact`, `flow_reverse`) all come from the definitions layer, `GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean`. The frozen `GrassmannianYangyang.SmoothMetric` re-exports that layer, so these lemmas are interface API, not original-library theorems. The proof does not call the original `isOpenMap_of_two_directions` or `dense_periodic_of_dense_lines` (`Corollary_1_2/Directions.lean`). It re-proves the argument in place for the hypothesis without a sequence, which is the "Adapt" the blueprint asks for.
- **Chronology.** Freeze commit `23716ac89` (2026-12-14 09:58 -05:00) is an ancestor of provider commit `53b1d79a9` (2026-12-14 11:03 -05:00). `git log --diff-filter=A` shows that the provider was first added in `53b1d79a9`, and no commit up to the candidate changed it afterwards. The provider therefore postdates the statement freeze.

## 4. Independent Lean and axiom verification

- I ran `check_blueprint.py --root ../blueprint --no-build --lean GE-S1-directions` from `formalization_Yangyang/`. It printed `OK   GE-S1-directions: proved`. The only other output was WARN lines about unrelated launches and `GE-S1-jet` status history, none of them about this node.
- The axiom probe is `formalization_Yangyang/.lake/logs/closing-directions-acceptance/AxiomProbe.lean`, run with `lake env lean`. It exited 0, and its output is in `formalization_Yangyang/.lake/logs/closing-directions-acceptance/AxiomProbe.out`:
  - `'GrassmannianYangyang.denseDirections' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.denseDirections' depends on axioms: [propext, Classical.choice, Quot.sound]`

There is no `sorryAx`.

## Findings

Blocking: none.

Non-blocking:

1. **Instance-use lines in the provider.** The provider's `denseDirections` starts with four `have _ := ‹…›` lines that exist only to consume the instances `Fact (finrank ℝ B = 2)`, `SecondCountableTopology M`, `BorelSpace M` and `ConnectedSpace M`. They keep the provider's signature identical to the frozen one, and the proof does not need those instances mathematically. This is cosmetic.
2. **Long-line lint in the frozen module.** `quality` reports `linter.style.longLine` at `Frozen/Paper/DenseDirections.lean:3`. That module is frozen, so the finding is reported and not failed.
3. **Not imported from the project root.** `import-closure` notes that neither module is imported from the root `GrassmannianYangyang`. They will be covered once a consumer (`GE-C1.2`) imports them, or by the full `remote_verify.py` build.
