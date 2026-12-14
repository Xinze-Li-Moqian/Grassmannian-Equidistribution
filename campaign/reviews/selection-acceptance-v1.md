# selection-acceptance-v1: independent acceptance review of GE-S5-distinct and GE-S5-normalize

- Reviewer identity: `ctx_805befdbf969` (Orca Dispatch; Task `task_2a6fb77f22ae`; session `orca_session_id:f3cbf99d-8968-48c6-9c58-1c4690acc702`; `$ORCA_TERMINAL_HANDLE` is `structworker_47e478d5-4e4a-419b-aae1-0e265f7e4865`, not a `term_` handle, so the Dispatch id is the identity used in the Review log).
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. I authored nothing in the selection package and wrote no proof, scratch or Lean.
- Date: 2026-12-13.
- Reviewed candidate: `c1692914c8d979347892ad5d3e2c66cd5e83fe07` (branch formalize-thm11; ancestor of main HEAD ce8139234c7f).

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S5-distinct | **PASS** (non-blocking finding D1) |
| GE-S5-normalize | **FAIL** (one blocking finding N1: an unresolved declaration name in the proof text; mathematics, statement and Lean all pass) |

## Hashes (pasted from command output)

`campaign_ops.py receipt-hashes --commit c1692914c8d979347892ad5d3e2c66cd5e83fe07 ...`:

```
sha256 38d7f5e0af0749a30d08db9f175b3d388fac7af370e6ac1e3a3efd13ce85d2ca  blueprint/nodes/GE-S5-distinct.md
sha256 588ccbdeb4f919d69d3c47131d5e67e445d31b52b19efd2d57f653d48630fa5b  blueprint/nodes/GE-S5-normalize.md
sha256 e842184f92f6f0ef9c8a04c885401951fb1304cfea8194d40877a956740b7fd9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean
sha256 ded5e8acda9d30042b8ab850a9f8bf4c45f608aa4871936bb5fdc0330e024d24  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DistinctOrbitImages.lean
sha256 f87c7f262771adbd7fccb27128a47cf1415f2e811f17aae7f24023a4232e414b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalizeWeightedOrbits.lean
sha256 d9772371e15ee8c82818245a728943c3bfd55d2b3bf5600cb0bcaac949f1d031  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NormalizeWeightedOrbits.lean
sha256 b6ad66bfafed6763ac04e19024b42130b243edf5caaa91a7fb3396a91e3e6761  campaign/reviews/selection-distinct-normalize-integration.json
```

All match the brief. The working-tree copies of these six module/node files are unmodified (`git status --short` empty for them).

## Mechanical receipts I ran

- `check_blueprint.py --root ../blueprint --lean GE-S5-distinct GE-S5-normalize` (run inside `formalization_Yangyang`): exit 0, `OK   GE-S5-distinct: proved`, `OK   GE-S5-normalize: proved`. Both are unconditional; there are no external stubs.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-distinct.md ../blueprint/nodes/GE-S5-normalize.md` (run inside `formalization_Yangyang`; exit code not captured) printed
  `OK ../blueprint/nodes/GE-S5-distinct.md: 25 name(s) resolved, 0 unresolved`
  `FAIL ../blueprint/nodes/GE-S5-normalize.md: 1 of 15 name(s) unresolved: IsProbabilityMeasure.nonempty (line 65)`
  `FAIL check-names: 2 file(s), 40 distinct name(s), 39 found in sources, 0 by Lean probe, 1 unresolved`

## Integration manifest

`campaign/reviews/selection-distinct-normalize-integration.json` (schema campaign-integration-manifest/v2): verdict FAIL with `failed: ["config-pins"]` only. Every other row is PASS or SKIP: integration-baseline SKIP (no separately pinned library), status, node-gates, lean (both `proved`), fingerprints (live = recorded: n1:00000000078457ea, n1:000000006c90add4), consumer-uses SKIP, importers (GE-P5.3 keeps n1:00000000fa227152), freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes: PASS.

The config-pins finding is `GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages`; `formalization_Yangyang/lakefile.toml` declares it as `[[require]] name = "GrassmannianEquidistribution", path = "../formalization"`, i.e. exactly the Lake path package covered by the standing disposition. Under that disposition the manifest counts as an integration PASS.

Observations (non-blocking): (a) the disposition id `msg_8e2e74e86380` named in the brief does not occur in `campaign/events.jsonl` (grep finds it only in `campaign/checkpoints/lead-selection.md` and the brief); the same disposition is recorded there as the `skill_issue` event at 2026-12-13T21:32:01 and the coordinator `decision` at 21:33:34. (b) The manifest's top-level `commit` is 578f7507e while its file-hashes row ran at 259df0cd8; both are ancestors of the candidate, and `git diff 259df0cd8 c1692914c` is empty for all six node/module files, so the recorded hashes are those of the candidate.

## Chronology (independently checked with git log)

- GE-S5-distinct: frozen statement first committed f826ce280 (statement candidate), statement review 9cb397126, freeze 5764c9707, expansion review 32816a5d5, provider first added b12beb7dd (after the freeze, verified `git merge-base --is-ancestor`), provider revised 1c405f646 ("remove original Section import"). `git diff 5764c9707 c1692914c` of the frozen module: only the provider import and the body `sorry` → `Provider.distinctOrbitImages g χ hg a h`. Statement unchanged.
- GE-S5-normalize: frozen candidate c0992aafb, statement review f5d3a9f8a, freeze 3b61a669a, expansion review 811bae995, provider first added 68c087920 (after the freeze, verified). `git diff 3b61a669a c1692914c` of the frozen module: only the provider import and the body link. Statement unchanged.

No provider or helper predates its node's freeze.

## GE-S5-distinct

**Source.** `paper/sections/05-selection.tex:218-224` (proof of thm:individual): at a fixed residual metric g, the witnessing probabilities converge to m_g; a fixed geometric image determines one symmetrized probability, singular w.r.t. m_g, so no image occurs infinitely often; pass to a subsequence with distinct images.

**Frozen statement.** For g with `χ : surfaceEuler B M < 0`, `hg : g ∈ interior {k | NoConjugatePoints k}`, marked orbits `a : ℕ → MarkedOrbit g` with `symmetrizedOrbit (reversal g) (a n) → liouville g`, there is `k` strictly monotone with `n ↦ baseProjection g '' (geodesicFlow g).orbit (a (k n)).point` injective.

**Fidelity.** Faithful. Inputs are the frozen abbreviations (`MarkedOrbit g = (geodesicFlow g).PeriodicTrajectory`, `baseProjection g = g.base`, `geodesicFlow g = g.flow`, `symmetrizedOrbit` = the library mixture), so η_γ ⇀ m_g is exactly the hypothesis. "Geometric image" is formalized as the base trace in M; distinct base traces imply distinct geometric images (the same unoriented closed geodesic, including powers, has one trace), so the Lean conclusion is at least the source's. Passage to primitive representatives is left to the consumer GE-T1.4, as the node's Open-issues note records. The standing hypotheses χ<0 and g∈O are kept to match the source context and are unused, which is harmless.

**Route.** The proof replaces the source's "singular with respect to m_g" by the weaker, sufficient open-complement argument: push forward along the continuous footpoint map (Liouville base marginal = area probability), each trace is compact and is not all of M by the Sard rank bound for a smooth curve in a surface, the complement has positive area probability but zero mass for every orbit with that trace, Portmanteau's open-set bound makes each trace eventually avoided, and a diagonal recursion extracts the subsequence. Each step is correct, and the provider follows it step by step (`trace_ne_univ_aux`, `base_orbit_zero_aux`, `injective_subsequence_of_escape_aux`, `liouville_base`, `areaProbability_open_pos`, `le_liminf_measure_open_of_tendsto`). Properties attributed to frozen definitions (continuity of `g.base`, `base_reverse`, `range_circleMap`, `continuous_circleMap`, `liouville_base`) are library lemmas the compiled provider uses on those definitions.

**Finding D1 (non-blocking, documentation/API).** The node's Lean correspondence says the provider "Reuses `trace_ne_univ`, `base_orbit_zero`, and `injective_subsequence_of_escape` from `GrassmannianEquidistribution.Paper.Section01.Theorem_1_4.Distinct`" and lists three "Import" bullets from `Distinct.lean` at `836d63c`. Since 1c405f646 the provider imports none of these: it carries private copies (`*_aux`, near-verbatim adaptations of `Distinct.lean:38-90`), and the proof steps cite the external names. The names all resolve and the mathematics is identical, but the sentence should be corrected to say the provider adapts (copies) these lemmas rather than reusing them. The duplication itself is a small, documented choice (commit 1c405f646) and I do not fail it.

**Verdict: PASS.**

## GE-S5-normalize

**Source.** `paper/sections/05-selection.tex:200-202`: "Dividing by total mass cancels the weights and yields η_{γ_m} ⇀ L_g/A_g = m_g", after ν_m = w_{n(m)} ν_{γ_m} ⇀ L_g on the fixed reference bundle Y.

**Frozen statement.** For reference metric r, limit metric g, metrics h n, marked orbits `a n : MarkedOrbit (h n)` and weights w n > 0, if `(toNNReal (w n * (a n).period) • (symmetrizedOrbit (reversal (h n)) (a n)).toFiniteMeasure).map (radial (h n) r)` → `(unnormalizedLiouville g).map (radial g r)` as finite measures on `UnitSphere r`, then `referenceOrbit r (h n) (a n)` → `(liouville g).map (radial g r)`.

**Fidelity.** Faithful. ν_γ is symmetrized time of mass period(γ) (marked periods retain powers), so w·period·η_γ = w·ν_γ = ν_m; the transport by `radial` to `UnitSphere r` is the fixed reference bundle Y (GE-D2-ref, `referenceOrbit r g a = r.referenceOrbit g a`); `unnormalizedLiouville g = (area g).mass • (liouville g).toFiniteMeasure` is L_g with A_g = area mass (GE-D4-mass body). The conclusion is η_{γ_m} ⇀ m_g read on Y. The statement is more general than the source (any r, no O/χ hypotheses), which only strengthens it.

**Route.** Correct and matched by the provider: rewrite ν_n = c_n • η-transported and L = A_g • m_g-transported (`FiniteMeasure.map_smul` and a pushforward/`toFiniteMeasure` lemma), A_g ≠ 0 from `area_ne_zero`, so L ≠ 0; `FiniteMeasure.tendsto_normalize_of_tendsto`; and normalize(c • μ) = μ for c ≠ 0.

**Finding N1 (blocking, invented name in cited evidence).** Step 3 of the Proof (node line 65) justifies `Nonempty (UnitSphere r)` with "`IsProbabilityMeasure.nonempty` (or `(liouville r).nonempty`)". `check_blueprint.py --check-names` reports `IsProbabilityMeasure.nonempty` unresolved (textual scan and Lean probe). The provider actually uses `MeasureTheory.nonempty_of_isProbabilityMeasure`. Required fix: cite that name (and drop the unchecked alternative or verify it), then rerun `--check-names` to an `OK` line. This is a one-token correction; every other part of this review of GE-S5-normalize passed, so a correction review can be limited to the changed node bytes and the check-names line.

**Verdict: FAIL** (N1 only).

## Not checked

- I did not compile any module or run the full build and axiom check (`remote_verify.py`); I rely on `--lean` and on the manifest's rows.
- I did not re-run `integration_check.py`; I read the committed manifest.
- I did not re-read the input definition nodes beyond the frozen Lean bodies of MarkedOrbit, SymmetrizedOrbit, ReferenceOrbit, UnnormalizedLiouville, BaseProjection, GeodesicFlow and Radial; their statements carry their own audited/accepted reviews.
- I did not verify the existence of `(liouville r).nonempty` (skipped by the name checker as a span with spaces).
