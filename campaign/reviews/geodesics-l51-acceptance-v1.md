# Acceptance review: GE-L5.1 (geodesics), v1

## Verdict

- `GE-L5.1` (`GrassmannianYangyang.minimizingPeriod`, provider `GrassmannianYangyang.Provider.minimizingPeriod`): **PASS**. It is unconditional: the checker reports `proved` and the integration manifest has `conditional_on: {}`.

## Reviewer provenance

- Dispatch `ctx_bc42a19d58d0`, Task `task_36de0f4cfad5`, terminal `structworker_ecb1cfac-a644-4020-b6df-c31175330645` (`$ORCA_TERMINAL_HANDLE`), Orca session `b1d3c703-1439-4d97-a277-dffc12eb6ce2`.
- claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: this session authored nothing in the geodesics package. The authors listed in the brief's launches are codex/gpt-6.2-sol and codex/gpt-6.3-astra, with antigravity as contributor.
- I made no proof contribution, ran no proof experiments and wrote no Lean.

## Candidate receipt

```
commit 4d5cb2ac19c5cb13c28ce8018424d18f3b0aa601
sha256 54644eeeaaa0539042c80436b8c56521743336adaf1908252aae5e1e6e670fd4  campaign/reviews/geodesics-l51-integration.json
sha256 c0d91bbc000b4e674ba36097a65be33fe77e771570f04c4edfb49c5ac569ab9b  blueprint/nodes/GE-L5.1.md
sha256 6801e47d9fccb6686114af7a0e7dd9ae9c5e71eec692d8cdd716997582759f1d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MinimizingPeriod.lean
sha256 72d2d05d6d49f41197f6edf0961d2bbdb2e307d5630c0593b47e97fdb0be82c9  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MinimizingPeriod.lean
sha256 8b139b2e575c2f01d2b3c77bf0410b591b91da639c4aa4a7c89140aa152b022e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean
sha256 93ebeebc8cdaf54597bb170e91e03de14befed8559bef12de82b715d8dc91efe  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
(computed by: campaign_ops.py receipt-hashes --commit 4d5cb2ac19c5cb13c28ce8018424d18f3b0aa601 campaign/reviews/geodesics-l51-integration.json blueprint/nodes/GE-L5.1.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MinimizingPeriod.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MinimizingPeriod.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean paper/sections/05-selection.tex)
```

The four digests that the Task names match these values exactly.

The checkout HEAD at review time was `03fd701058288a4b0687ede29614d932a2d26293`. The candidate is an ancestor of HEAD. `git diff --stat 4d5cb2ac19c5 HEAD` is empty for the node, the frozen and provider modules, the manifest, `LiftedAxis.lean` and `Displacement.lean`. `git status` shows none of those files modified in the working tree.

## Checker re-run

Command, run from the formalization_Yangyang directory:

```
check_blueprint.py --root ../blueprint --lean GE-L5.1
```

It exited 0, and the log is at `formalization_Yangyang/.lake/logs/geodesics-l51-acceptance-lean.log`. The relevant line:

```
OK   GE-L5.1: proved
```

The other lines in the log are three unrelated WARN lines: two about the launch configurations of constitutional reviewers `ctx_84c95408af2d` and `ctx_f584031e5540`, and one about a `GE-S5-continue` status-history gap. None of them concerns GE-L5.1.

## Finding-by-finding review

### (1) Faithfulness of the frozen statement

**Source.** `paper/sections/05-selection.tex:9-25` (`lem:minimizing`) says: "For a metric without conjugate points, every closed geodesic minimizes length in its free homotopy class." The proof lifts a period-T geodesic to an axis of δ, lifts a competitor of length B from y to δy, and derives nT = d(x,δⁿx) ≤ 2d(x,y)+nB. It then takes n→∞, and it explicitly covers iterates and orientation-reversing δ.

**Frozen type** (`Frozen/Paper/MinimizingPeriod.lean`). The ambient objects are:
- a 2-dimensional real inner product space `B`;
- a compact, connected, T2, second-countable smooth manifold `M` modelled on `B`;
- a metric `g : SmoothMetric B M` and a basepoint `o`;
- an arbitrary `δ : FundamentalGroup M o`.

The hypotheses are `hg : NoConjugatePoints g` (GE-D1-region), `γ : MarkedOrbit g` (GE-D1-orbit) and `hγ : g.represents δ γ`, plus a competitor `c : ℝ → M` with `IsPiecewiseContMDiffOn 𝓘(ℝ,B) 1 c 0 1 ∧ HasMonodromy UniversalCover.proj δ (fun t ↦ c t.val)`. The conclusion is `ENNReal.ofReal γ.period ≤ g.loopLength c`.

**Definitions checked against their bodies.**
- `g.represents δ γ` is `HasMonodromy proj δ (fun t ↦ g.traversal γ t)` (`FreeClass.lean:43`).
- `traversal γ s = g.base (g.flow (s * γ.period) γ.point)` (`FreeClass.lean:34`). This is one full marked period on [0,1] without dividing by multiplicity, which matches GE-D5-class "Parametrize one entire marked period over [0,1]".
- `HasMonodromy q δ γ` is `∃ l, q ∘ l = γ ∧ l 1 = δ • l 0` (`Loop.lean:25`). That is an arbitrary initial lift ending at δ applied to it, which matches the node's Conventions.
- `loopLength c = pathELength c 0 1` (`FreeClass.lean:47`).

**Fixed monodromy δ versus the free homotopy class.** The frozen statement uses the oriented `g.represents δ` rather than GE-D5-class's unoriented `Represents` (δ or δ⁻¹). Since δ is universally quantified, this loses nothing:
- Changing the lift conjugates δ, which is absorbed by the arbitrary initial lift in `HasMonodromy`.
- Reversing a competitor turns δ into δ⁻¹ and keeps its length.

So the paper's "free homotopy class" form follows from the frozen form plus the alignment remark in the node's Open issues. The statement review `campaign/reviews/geodesics-four-statement-v1.md` (ctx_859bf9102eea, PASS) reached the same judgement. The restriction to piecewise C¹ competitors is declared in Open issues and is the paper's intended competitor class. The node, variant `project`, also drops χ(M)<0, which the lemma does not need, and the paper proof covers iterates and orientation reversal as the statement does.

No defects found.

### (2) The provider is a genuine native proof

**Imports** (`Provider/Paper/MinimizingPeriod.lean`):
- frozen GE-D1 and GE-D5 modules;
- `Frozen.Paper.Displacement` (GE-S5-displacement) and `Frozen.Paper.LiftedAxis` (GE-S5-axis);
- `GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift`;
- TauCeti covering and isometry modules.

`grep Section05` over the provider, `LengthLift.lean`, and the `LiftedAxis`, `Displacement` and `UniversalCoverMinimization` providers finds nothing (exit 1). `LengthLift.lean` imports only `Topology.Covering.Loop` and TauCeti modules. The provider therefore neither wraps nor imports `Section05/Lemma_5_1`.

**Route against GE-L5.1.md Steps 1-3.**
- **Step 1** is the private lemma `edist_eq_projected_iInf`, proved by `le_antisymm`.
  - (≤) For each admissible `p`, `lift_edist_le_length` is applied with `q = proj` and `l = p` after rewriting x, y as `p 0` and `p 1`. Here `lift_edist_le_length : edist (l a) (l b) ≤ pathELength (q∘l) a b` for a local Riemannian isometry, proved piece by piece in `LengthLift.lean:29`.
  - (≥) For each `r > edist x y`, `exists_lt_of_riemannianEDist_lt` gives a C¹ curve. It is extended by `projIcc`, and its projection is C¹ through the local diffeomorphism. The length is preserved by `pathELength_comp`, which gives an admissible competitor of length < r.
  - This is correct.
- **Step 2.** The case `loopLength c = ⊤` is closed by `le_top`. Otherwise `liftedAxis` supplies the axis lift α (from `hγ`), the competitor lift q with `q 1 = δ • q 0` (case `Or.inl rfl`), and the infimum law `⨅ … = ofReal (n*γ.period)`.
  - `dIso := hcov.deckIsometry hloc δ`, with `dIso z = δ • z` (`coe_deckIsometry`) and `dIso^[n] z = δ^n • z` by induction (`pow_succ'`, `mul_smul`).
  - Then `dist (α 0) (dIso^[n] (α 0)) = n*γ.period` follows from Step 1, `hInf n` and nonnegativity (`γ.period_pos`).
  - `dist (q 0) (dIso (q 0)) ≤ L` follows from `lift_edist_le_length` on `q` and `toReal_mono`.
- **Step 3.** `(displacement dIso (α 0) (q 0) γ.period L hx hy).2 : γ.period ≤ L`, then `ofReal_le_ofReal` and `ofReal_toReal`.

**Cited frozen inputs state the exact cases used.** The `liftedAxis` frozen type has three parts:
- (i) `g.represents δ γ → ∃ c, lifts c`;
- (ii) a competitor lift for `a = δ ∨ a = δ⁻¹`, given `IsPiecewiseContMDiffOn … b 0 1` and `HasMonodromy proj a b`;
- (iii) for each lift, the infimum over projected piecewise C¹ paths from `c 0` to `δ^n • c 0` equals `ofReal (n*γ.period)`.

The proof uses (i), (ii) with `a = δ`, and (iii) at `c := α`, which are exactly the instances used. `displacement` takes any isometry `d : Y ≃ᵢ Y` with `∀ n, dist x (d^[n] x) = n*T` and `dist y (d y) ≤ L`, and concludes `… ∧ T ≤ L`. That is exactly the paper's inequality nT ≤ 2d(x,y)+nL followed by the limit.

**Mathematical route.** This is the paper's own argument: axis, competitor lift, n-fold deck translate and the displacement bound. The infimum identity of Step 1 is the bridge that the paper leaves implicit ("Global minimization on the cover"), because GE-S5-axis states the axis length as a projected-length infimum rather than as a Riemannian distance. This is a sensible API split.

**Chronology** (`git log` on the node, frozen and provider files):
- freeze `9f2d1017967d` (2026-12-13 20:16 -0500);
- provider first added in `070bd800e5ba` (2026-12-14 01:05 -0500);
- the frozen body linked to the provider in `7b9538c40bbc`.

The provider postdates the freeze. The only change to the frozen module after the freeze is the provider import and body link, as `freeze-to-current` also records.

No defects found.

### (3) Integration manifest `geodesics-l51-integration.json`

The manifest declares schema `campaign-integration-manifest/v2` and `verdict: PASS` with an empty `failed` list and `conditional_on: {}`. It was generated at commit `7b9538c40bbc`. The candidate `4d5cb2ac19c5` adds only this manifest on top of that commit (`git diff --stat` shows 1 file).

Rows:
- **Skipped (expected):** `integration-baseline` (no separately pinned library) and `consumer-uses` (no definitions and no declared consumer uses among the checked nodes).
- **PASS, with no findings:** status, node-gates (exit 0), lean (`proved`), fingerprints (`n1:000000002768ee5a` recorded and live), importers (GE-S5-log fingerprint unchanged), freeze-to-current, review-chronology, provider-chronology, file-hashes, source-provenance, quality (linters, exit 0), joint-import, holes (0 hits) and config-pins.

The module and node sha256 values in the file-hashes row equal the candidate digests above. The import-closure note says these modules are not yet reached from the `GrassmannianYangyang` root, which defers them to the full build and axiom check. That is informational, not a failure.

No defects found.

### (4) Checker re-run

The re-run reports `OK GE-L5.1: proved` (see above).

## Minor observations (non-blocking)

- The frozen signature takes the oriented `g.represents δ γ` while listing GE-D5-class (unoriented `Represents`) as a statement input. As argued in (1), this loses no generality. Consumers who start from `Represents g δ γ` with the `δ⁻¹` branch must reverse the competitor, or apply the lemma at δ⁻¹, themselves.

## Not checked

- I did not compile the modules or run `#print axioms` myself. "Unconditional, standard axioms only" rests on:
  - the checker's `proved` (not `conditional`);
  - the manifest's `holes` row (no sorry, admit or axiom);
  - `conditional_on: {}`.
  
  The global axiom audit (`remote_verify.py`) was not run.
- I did not re-review the proofs of GE-S5-axis or GE-S5-displacement: both are accepted. Nor did I review `lift_edist_le_length` or the TauCeti lemmas beyond reading their statements.
- I did not compare against `formalization/.../Section05/Lemma_5_1/Proof.lean` beyond confirming that it is not imported.
- I ran `check_blueprint.py --root ../blueprint --check-names` on this report from the formalization_Yangyang directory (log `formalization_Yangyang/.lake/logs/geodesics-l51-acceptance-names.log`). It reports `OK check-names: 1 file(s), 25 distinct name(s), 25 found in sources, 0 by Lean probe, 0 unresolved`. The Lean probe itself failed to import because there is no TauCeti build output.
