Resolved configuration: codex / gpt-6.3-astra / high, role math_orchestrator, stage none, pool index none

Role: math_orchestrator for the Theorem 1.1 campaign of Grassmannian-Equidistribution. The coordinator is the Math Verification bot. You draft. The coordinator adopts, publishes and commits.

Skill: /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization. Read SKILL.md, modules/blueprint/README.md, modules/blueprint/node-template.md, modules/sources/README.md (section "Statements and dependencies") and modules/coordination/coordinator-assistants.md (your duties and boundaries).

Project: /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution. The Lean project is in formalization/. The campaign's "main branch" is the local branch formalize-thm11, checked out there. It is never pushed, and git `main` is not touched, because the repository is shared with a collaborator. formalization.json is at the repository root.

Task: campaign order step 1, "the whole blueprint first". Draft it for the coordinator. Write no Lean.
1. Draft the blueprint node files in the blueprint directory and format the skill specifies:
   - one node per numbered result and per substantive unnamed step in the paper;
   - exact source locators: labels from overleaf/sections/, proofs from the reference edition paper/sections/ (it has the full proofs of Sections 4–6; the overleaf draft still has "WRITE HERE" placeholders there);
   - statement inputs, proof inputs and a proposed package for each node.
   Theorem 1.1 (thm:main) and the definitions it uses must reach `statement-specified`.
2. Draft the source inventory. It maps every source item to a node, or to an exclusion with its reason. Cited literature results become `external: true` nodes that match the registered declarations under formalization/ExternalInputs/.
3. Map existing Lean work onto the nodes: formalization/PHASE3.md, INVENTORY.md, declarations.tsv, and Lemma 5.2 now proved relative to three literature inputs (commit 2341bde: Paper/Section05/Lemma_5_2/Proof.lean, `lemma52`). Note the status each node already has, but treat earlier inventories as copy sources, not authorities.
4. Propose the constitutional surface: the main theorems, the gate propositions on Theorem 1.1's proof path, and the defining notions whose meaning changes them. For each, give a proposed exact Lean statement drawn from the existing declarations where possible. Record your drafts with `campaign_ops.py contribute` as the skill describes.
5. Propose one small pilot node low in the graph, with few inputs.

Boundaries: drafts only. Do not commit, freeze, publish statuses or run blueprint-complete. Those belong to the coordinator. Do not modify formalization/ Lean sources, paper/ or overleaf/. Do not run full builds; CRC handles them.

Report back with:
- the list of draft files;
- node count by section;
- the proposed constitutional surface and pilot;
- every source ambiguity or gap you found, with its locator.
