Resolved configuration: claude / claude-opus-5-5 / high, role reviewer, stage source, pool index none

Role: independent source reviewer, review stage `source`, for the Theorem 1.1 campaign of Grassmannian-Equidistribution. You authored no part of this draft. The coordinator is the Math Verification bot.

Skill: /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization. Read SKILL.md, modules/sources/README.md (the source inventory and its review), modules/blueprint/README.md (node format and statuses) and modules/coordination/result.md (report format).

Project: /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution. The campaign is in formalization_Yangyang/ on local branch formalize-thm11, at commit efb613f. Run skill scripts from formalization_Yangyang/. The repository root has local symlinks `blueprint` and `campaign` pointing into it.

Review target: the orchestrator's draft blueprint (Codex gpt-6.3-astra, dispatch ctx_f2436e50323e). It consists of formalization_Yangyang/blueprint/inventory.json (533 rows, 78 exclusions), nodes/*.md (233 nodes) and DRAFT.md. Sources:
- overleaf/sections/*.tex gives labels and numbering;
- paper/sections/*.tex, the reference edition, gives the proofs;
- audit/ holds supplementary arguments (CLOSING_LEMMA.md, G1_INDEPENDENT.md).

Check against the source text itself, not against the draft's own claims:
1. Coverage: every numbered result, definition and substantive proof step of all six sections maps to a node or to a justified exclusion. List anything missing or wrongly excluded.
2. Locators: spot-check at least 40 nodes, including all 34 constitutional candidates and every node on the Theorem 1.1 path in Sections 4–6. Each locator must point at the stated text in the stated edition.
3. Statement fidelity: for the 9 constitutional statements (GE-T1.1, GE-T1.3, GE-T1.4, GE-P3.5, GE-P5.3, GE-S2-closed, GE-S5-move, GE-S6-empty, GE-C1.2) and the 25 defining notions, compare each node statement with the source. Check quantifiers, the topology on metrics, the arclength weighting, oriented vs unoriented lines, χ cases and the residual or interior domains. Flag every difference: corrections, generalizations, or project variants that are not labelled as such.
4. Edition differences: the overleaf and reference editions differ in numbering (Theorems 1.3/1.4) and in placement (the local elliptic lemma). Check that the draft handles each difference consistently.
5. External nodes: each `external: true` node matches a cited result. Its citation locator is checkable against the reference list. Check also that it matches a registered declaration under formalization/ExternalInputs/ where one exists.
6. The 27 doubts recorded by the checker: say which ones are real.

Rules: read-only except your report. Do not edit nodes, inventory, Lean or git. Use the review-report mechanism the skill specifies, and send the same immutable report to the coordinator.

Report back with:
- a verdict: PASS, or REVISE with a numbered finding list (node ID, locator, problem, suggested fix);
- what you checked, and how much of it.
