# CRC handover: remote milestone verification (GE campaign)

Written 2026-12-13 ~18:05 EST by the Math Verification setup agent. Not committed.
Skill: /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization
(`RV=<skill>/modules/verification/remote_verify.py`; run it from the repo root
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution). Do not edit skill files.

## Access rules
- SSH only via the owner's ControlMaster socket:
  `ssh -S ~/.ssh/crc-control.sock yli68@daccssfe.crc.nd.edu '<cmd>'` (never open a new login,
  never ask for passwords/keys, never start/stop the qrsh allocation).
- Compute-node shell (control path to herdr): Orca terminal
  `term_15d0f50b-f972-4b77-9c26-89915653a5ad` (zsh on d12chas203). Type with
  `orca terminal send --terminal <id> --text '<cmd>' --enter`, read with `orca terminal read --terminal <id> --screen`.
  Run `setopt nobanghist` first; avoid pagers.
- All files under /groups/yli68/AI4Math/, never ~.

## CRC paths
- base_dir (runs, runner, markers): /groups/yli68/AI4Math/crc-jobs/ge-campaign
  - pane_runner.sh, progress.sh (installed with `RV runner-command --install`)
  - pane-jobs/<label>.{sh,queued,claim,started,log,exit}, pane-jobs/runner.heartbeat, pane.busy (lock)
- packages_dir: /groups/yli68/AI4Math/lake-packages/ge-yangyang-v4.37.0-rc2-a7bad5ae42e3
  (10 symlinks: aesop, batteries, Cli, importGraph, LeanSearchClient, mathlib, plausible, proofwidgets, Qq
  -> /groups/yli68/AI4Math/Mathlib/a7bad5ae42e3/<pkg>; TauCeti -> /groups/yli68/AI4Math/Tau_Ceti/c7c4564a2d2b/TauCeti).
  All revs match formalization_Yangyang/lake-manifest.json exactly; Lean v4.37.0-rc2.
- Shared packages are used by the upstream formalization project too: never modify them while in use.

## Compute node, allocation, herdr tabs
- Node d12chas203 (24 slots), qrsh job id 1946298 (owner's allocation).
- herdr workspace w1:
  - tab `GE-verify-runner`, pane `w1:pS`: `bash /groups/yli68/AI4Math/crc-jobs/ge-campaign/pane_runner.sh /groups/yli68/AI4Math/crc-jobs/ge-campaign` (runner pid 648826)
  - tab `GE-verify-progress`, pane `w1:pT`: `bash /groups/yli68/AI4Math/crc-jobs/ge-campaign/progress.sh /groups/yli68/AI4Math/crc-jobs/ge-campaign`
- Read a pane from the control shell: `herdr pane read w1:pS --lines 20`.

## Submitting via the queue (dispatch "queue")
Nothing is typed into panes; jobs are written to pane-jobs/ and the runner runs them one at a time.
- Runner state: `python3 $RV pane-status` (expects "runner on d12chas203 ... idle/running").
- Arbitrary/maintenance command:
  `python3 $RV pane-run --label <unique-label> --dir <remote dir> -- '<command>'`
  (labels: letters/digits/._- only, never reused; toolchain_setup from formalization.json is prepended;
  output in pane-jobs/<label>.log, result `exit=N` in pane-jobs/<label>.exit). While a maintenance record is
  open, add `--maintenance-step build|verify-full|preflight|other`. `--dry-run` prints the script only.
- Milestone run: `python3 $RV freeze` then `python3 $RV submit <ID> [--dry-run]`, later `python3 $RV fetch <ID>`;
  the watcher does `milestone` / `fetch-pending` automatically once setup is done.
- Check a job: `ssh ... 'J=/groups/yli68/AI4Math/crc-jobs/ge-campaign/pane-jobs/<label>; ls $J.*; cat $J.exit; tail $J.log'`.

## Jobs run so far
- `setup-depcheck-20261213` (pane-run): dependency preflight before the build: exit=3, 70 TauCeti modules
  missing/out of date in the shared TauCeti build (Mathlib fine).
- `tauceti-maint-build-20261213` (pane-run, owner-approved maintenance build in the shared TauCeti folder):
  started 2026-12-13T22:59:06Z, FINISHED exit=0 in 228 s, 189 modules built
  ("Build completed successfully (15786 jobs)"). Before it: no lake/lean processes and no writes in the
  TauCeti folder for >2 h. Command (in setup-depcheck-20261213/formalization_Yangyang):
  `lake build $(sed "s/^/+/" ../upstream.txt)` with LAKE_ARTIFACT_CACHE=false. The log prints
  `git status --porcelain --untracked-files=no` of TauCeti after the build; verify it is empty
  (tail pane-jobs/tauceti-maint-build-20261213.log).

## Depcheck (NOT yet re-run after the build: please run it)
Scratch workspace /groups/yli68/AI4Math/crc-jobs/ge-campaign/setup-depcheck-20261213 holds HEAD (513e139e21)
of formalization/ and formalization_Yangyang/ plus upstream.txt (325 Mathlib/TauCeti modules imported by
the combined closure); formalization_Yangyang/.lake/packages links to packages_dir. Command:

    python3 $RV pane-run --label setup-depcheck-20261213-r2 --dir /groups/yli68/AI4Math/crc-jobs/ge-campaign/setup-depcheck-20261213 -- 'export LAKE_ARTIFACT_CACHE=false; cd formalization_Yangyang && lake --no-build --no-cache build $(sed "s/^/+/" ../upstream.txt) && echo UPSTREAM-PREFLIGHT-OK'

Expected: exit=0, log ends with UPSTREAM-PREFLIGHT-OK, no "out-of-date" lines (0 missing).

## Blocker: nested layout (a separate agent is fixing the skill)
`remote_verify.py freeze`/`milestone` assume the Lake project is the repo root. Here it is
formalization_Yangyang/ with a path dependency on ../formalization, so freeze fails:
`No project module found for roots ['GrassmannianYangyang']`. The job script also needs: the snapshot in repo
layout (formalization_Yangyang + ../formalization closure), lake run in formalization_Yangyang, blueprint
check from the root, GrassmannianEquidistribution built by the job (not treated as a preflight upstream
target). Until the fix lands, no milestone run can be frozen. `scan --lake-dir formalization_Yangyang`
reports no holes outside frozen stubs.

## formalization.json state (uncommitted in the working tree)
verification.remote: dispatch "queue" (this agent), packages_dir = the lake-packages dir above and
SSL_CERT_FILE in toolchain_setup (coordinator); roles.reviewer.independence_scope "node" (another agent).
setup is still "pending". tmux_target still holds a placeholder (unused in queue mode).

## Remaining setup steps
1. Re-run the depcheck above; confirm 0 missing.
2. After the skill fix: `python3 $RV freeze` (from repo root), `python3 $RV submit <ID> --dry-run`.
3. One real run: `python3 $RV submit <ID>` (or `milestone`), wait for it (progress tab), `python3 $RV fetch <ID>`.
   A FAIL from real project holes is acceptable; a setup FAIL must be fixed.
4. Then set verification.setup "done" by load/modify/dump of only the verification block (re-read the file
   first; keep others' edits), run `<skill>/modules/config/check_formalization_config.py formalization.json`,
   and commit only formalization.json (message ending "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>").
   Never push, never touch main.
5. `campaign_ops.py watch status`: watcher (pid 36536) and map (127.0.0.1:8765) were running; do not
   start/stop them. Currently the watcher reports "milestone problem ... remote verification is not set up"
   each pass (expected until step 4).

## After the qrsh allocation ends
The runner dies with it; queued jobs wait. In the new allocation's compute-node shell:

    setopt nobanghist; B=/groups/yli68/AI4Math/crc-jobs/ge-campaign
    R=$(herdr tab create --workspace w1 --cwd $B --label GE-verify-runner --no-focus 2>&1 | grep -oE "w1:p[A-Za-z0-9]+" | head -1); herdr pane run $R "bash $B/pane_runner.sh $B"
    G=$(herdr tab create --workspace w1 --cwd $B --label GE-verify-progress --no-focus 2>&1 | grep -oE "w1:p[A-Za-z0-9]+" | head -1); herdr pane run $G "bash $B/progress.sh $B"

Stop the runner after its current job: `touch $B/pane-jobs/runner.stop`. Check: `python3 $RV pane-status`.

## Scratch to delete when done
- /groups/yli68/AI4Math/crc-jobs/ge-campaign/setup-depcheck-20261213 (after the depcheck re-run)
- /groups/yli68/AI4Math/crc-jobs/ge-campaign/proc-check.txt, herdr-tabs.txt
- Local: /private/tmp/claude-505/-Users-yli68--orca-bots-math-verification/da7274c6-2713-43de-abea-4ea77489fc69/scratchpad/depcheck
- The pane-run calls appended lifecycle lines to campaign/events.jsonl (not committed).
