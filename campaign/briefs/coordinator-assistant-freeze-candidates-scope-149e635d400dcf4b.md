Resolved configuration: codex / gpt-6.3-astra / medium, role coordinator_assistant, stage none, pool index 0

# Coordinator assistant (freeze candidates)

Role: coordinator_assistant for the paper coordinator Run run_cef001381d97 (Theorem 1.1 campaign, repository /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution, branch formalize-thm11). Read the skill /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization (SKILL.md, modules/blueprint/README.md sections Frozen statements and Lean correspondence, modules/coordination/coordinator-assistants.md) before starting.

## Task

Owner decision (relayed in msg_61ffe3d4a39d): turn the math orchestrator's Lean drafts (formalization_Yangyang/GrassmannianYangyang/Drafts/, index Drafts/INDEX.md) into statement-freeze candidates for packages without a lead, so the coordinator can launch batched statement reviews and freeze. You are the coordinator assistant (preparation); the coordinator decides and freezes.

Scope: drafted nodes at statement-specified in packages without a lead (not jacobi, measures, conclusion, dynamics) whose statement inputs are all frozen or later. Work in dependency order, package by package: currents, selection, angular first (owner order), then density, main, geodesics, support, closing, fourier, analytic, cycles. After each wave freezes, newly unblocked nodes join the next batch. Today's ready set (44): currents GE-D4-current, GE-D4-mass, GE-S4-hyp, GE-S4-min; selection GE-S5-distinct, GE-S5-residual; angular GE-S4-bigon, GE-S4-diff, GE-S4-frame, GE-S4-jac, GE-S4-sine; density 9; main 6; geodesics 5; support 5; closing 4; fourier 2; analytic 1; cycles 1. Recompute it yourself from the node front matter. Skip constitutional nodes and report them to me.

Pending fixes: nodes listed under "Adopted, with a fix requested" in campaign/reviews/orchestrator-drafts-adoption.md (fourth batch) get candidates only after the orchestrator's fix commit for them lands (watch git log); a candidate must match the node's current Statement and Conventions exactly. If a draft deviates from its node text, follow the node and say so in your report.

Per node: claim it first (campaign_ops.py claim take, per package batch). Write one frozen module formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/<Name>.lean (or Frozen/<Area>/ where the inputs already live) with exactly one public declaration: a theorem with body `by sorry`, or a complete definition. Import the frozen modules of its statement inputs and reuse their declarations; never redefine an accepted or frozen notion. Add lean_target and lean_module to the node front matter (no fingerprint, no status change). Check: compile that one module (lake build of that module only, one at a time; the iMac is saturated, keep to one Lean process), quality_report.py --json --linters on it, and check_blueprint.py --root ../blueprint --review <ID> must pass its statement check.

Per package batch: commit by pathspec (your frozen modules and those node files only; never amend), record authorship with campaign_ops.py contribute --dispatch <your Dispatch> --package <pkg> --evidence <one module> --summary "freeze candidates" --nodes <ids>, release the claims, and send me (run:run_cef001381d97, copy to intake dispatch:ctx_6b3063b291d6) the candidate commit, the node list, the receipt from campaign_ops.py receipt-hashes --commit <commit>, and any node you skipped with the reason. Then continue with the next package without waiting. I launch the statement reviews (at most two at once) and freeze on PASS.

Do not start, stop or restart the live map or the session watcher. Never run lake update, cache get or a full build, and never edit ../formalization.
