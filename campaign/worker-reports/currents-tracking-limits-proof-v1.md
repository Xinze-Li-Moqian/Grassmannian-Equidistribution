# GE-S4-trackLimits v1 proof

Worker codex / gpt-6.3-astra / medium, worker_hard, proof, pool index 0. Task `task_8026b9a857f8`, dispatch `ctx_90a9455a1afc`, session `orca_session_id:0be4223f-7189-4315-84e0-f226db853cc7`, lead run `run_9f77944b8d22`. The worktree is `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution` on `formalize-thm11`.

## Result and receipt

`GrassmannianYangyang.Provider.trackLimits` in `GrassmannianYangyang.Provider.Paper.TrackLimits` proves the entire frozen v1 statement conditional on the authorized `GrassmannianYangyang.diskGeometry` v1. The other declarations are private. The only changed files are the provider below and this report at `campaign/worker-reports/currents-tracking-limits-proof-v1.md`.

```text
commit c71d6810886ba4cc026e4172a18f0ee9c5610a66
sha256 904482aae17081ba6cb090f756a2e7a48aa0d08300507db9eacf3c954d6e9ad6  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean
(computed by: campaign_ops.py receipt-hashes --commit c71d6810886ba4cc026e4172a18f0ee9c5610a66 formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean)
```

## Expansion for the lead

Steps 1–3 use an equivalent compactness argument. Fix an ultrafilter refining the natural-number tail filter. Recenter each full comparison chord at a match to c(0), and use the based chords and reversed terminal chords for the two half-paths. Each resulting signed line has unit speed and its value at t lies in the compact ball about c(0) of radius D + |t|. Take all pointwise limits along the same ultrafilter. Continuity of distance gives unit speed, hence continuity, and unit speed makes convergence valid also at moving times converging to t. This avoids any need to classify recentered lines by antipodal directions.

For a fixed path parameter s, matching times eventually have absolute value at most 2D + K|s|. For a fixed line time t the comparison intervals eventually contain t by the lower path bound, and matching path times have absolute value at most K(2D + |t|). Intersect these compact intervals with the closed parameter domain. Take limits of the selected matches along the common ultrafilter and use continuity and closedness of the inequality to retain D in both directions. The Lean helpers are `compactLimit`, `projectTime`, `moving`, `passMatches`, `half`, `reverseChord`, `whole` and `exhaust`.

Step 4 uses `closeBound` and `transfer` to pass ideal limits across bounded distances. The disk ray clause gives `endExists` and `rayUnique`. Each based matching time tends to infinity, giving `pathEnd`. Equal ends would identify both based rays. At time D + K(2DK) + 1 the two reverse matches would have parameter sum at most 2DK, contradicting the upper bound from the common start, as shown in `distinct`. To orient the full line, match each half-path at natural times to the line. The absolute matching times diverge and the ultrafilter selects a sign. Thus each path end equals one of the two line ends. Distinctness forces a bijection, so `ordered` can reverse time if needed. The exact original matching bounds persist.

## Checks and next step

- From `formalization_Yangyang`, `lake env lean GrassmannianYangyang/Provider/Paper/TrackLimits.lean > .lake/logs/currents-tracking-limits-proof-v1.log 2>&1` exited 0 with empty log.
- From the project root, `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/quality/quality_report.py "$PWD/formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean" --json --linters --lake-dir formalization_Yangyang` exited 0. The log `formalization_Yangyang/.lake/logs/currents-tracking-limits-proof-v1.quality.json` has zero failing files.
- A diff of the statement from the theorem keyword through the final assignment delimiter against the frozen module exited 0. No Lean subgoals remain in this provider.
- Lead integration remains pending. The assignment prohibits Lake builds, writes to shared caches, frozen edits and canonical metadata changes. The unlinked frozen module still contains its stub. The lead must link this provider and run `check_blueprint.py --lean GE-S4-trackLimits` in the integration environment. Closure still depends on GE-S4-diskGeometry.
