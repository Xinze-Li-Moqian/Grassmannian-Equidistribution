# Orchestrator: node expansions ahead of the leads (msg_b5b3ca43a533)

Recipient: ctx_dfc79ede02f1 (Math orchestrator · doubts and source gaps). This task is added to your current duties.

## Task
Write the detailed informal proof ("expansion") into the `## Proof` section of each node blueprint/nodes/<ID>.md.
Use the skill's normal expansion format: numbered steps, every proof input named by node ID, and the source lines cited.
Where `campaign/reuse-map.json` lists an original declaration that applies, cite it by name. Note that the lead
must rewrite or adapt it in Lean, not link it (the rewrite-not-link rule stands).

## Order
1. Run `campaign_ops.py next-node --target GE-T1.1` (from the repository root).
2. Skip nodes that are already claimed (`campaign_ops.py claim show`) and nodes whose Review log already has
   `scope: expansion | verdict: pass`.
3. Keep about 10 nodes ahead of the leads, working down the list in rank order. Run next-node again after each node, because the ranking changes.

First nodes, in order (06:40 UTC ranking): GE-S5-exist (hard), GE-S2-Szego, GE-S2-WF-map, GE-S2-abel, GE-S2-gap,
GE-S2-low, GE-S3-cut, GE-S5-prime (hard), GE-S5-shrink (hard), GE-L2.6.

## Limits
- Text only. No Lean builds, no claims, no status changes, and no edits to frozen statements, frontmatter or
  `## Statement` / `## Lean correspondence`.
- Commit only the node files you edit, by pathspec on branch formalize-thm11 (never `git add -A`, never push). Use
  one commit per node with message `orchestrator: expansion <ID>`.
- If an expansion needs a proof input that is not listed in proof_inputs, do not edit frontmatter. Report it to
  the coordinator as an interface_change request.

## After each node
Send the coordinator a ready_for_review message with the node ID, its difficulty, the commit and the node sha256.
For hard nodes the coordinator launches the expansion review within the review cap. Standard nodes need no
expansion review.
- Searching (msg_ebf9126715c4): never grep -rn over whole TauCeti/Mathlib packages (.lake/packages or shared stores). Use rg on the specific subfolder (rg -n --type-add 'lean:*.lean' -tlean <pattern> <subfolder>) or Lean search tools (exact?, apply?, #find, loogle, LeanSearch, the skill name lookup). Tell your workers.
- Searching (msg_ebf9126715c4): never grep -rn over whole TauCeti/Mathlib packages (.lake/packages or shared stores). Use rg on the specific subfolder (rg -n --type-add 'lean:*.lean' -tlean <pattern> <subfolder>) or Lean search tools (exact?, apply?, #find, loogle, LeanSearch, the skill name lookup). Tell your workers.
