Resolved configuration: codex / gpt-6.3-astra / medium, role math_orchestrator, stage none, pool index none

Role: math_orchestrator (Codex gpt-6.3-astra, medium) for the Theorem 1.1 campaign of Grassmannian-Equidistribution. You report to the coordinator, the Math Verification bot.

Owner's instruction (2026-12-13, their words): "同时开始formalization" ("start the formalization at the same time"). Formalization starts now, in parallel with the independent source review of your draft blueprint, which is still running (dispatch ctx_3a175dae2004, Claude Opus high). Its findings may require revisions to what you draft here; you will get them as a follow-up.

Skill: /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization. Read:
- modules/blueprint/README.md: the constitutional surface, freeze rules and the Lean correspondence section;
- modules/proof/lean-api.md;
- modules/quality/README.md;
- modules/coordination/coordinator-assistants.md: your role and `contribute`.
Run skill scripts from formalization_Yangyang/.

Project: /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution, on local branch formalize-thm11. Work in this main checkout. The campaign Lake project is formalization_Yangyang/ (lib GrassmannianYangyang). It depends on ../formalization (lib GrassmannianEquidistribution) by path, and on Mathlib a7bad5ae42e3 and TauCeti c7c4564a2d2b through shared-store symlinks in .lake/packages. Do not run `lake update` or `lake exe cache get`, and do not touch .lake/packages.

Task: draft the exact Lean declarations of the constitutional surface.
1. The blueprint marks 34 constitutional candidates:
   - 9 statements: GE-T1.1, GE-T1.3, GE-T1.4, GE-P3.5, GE-P5.3, GE-S2-closed, GE-S5-move, GE-S6-empty, GE-C1.2;
   - 25 definitions.
   First propose a narrowed surface: the main theorems, the gate propositions their proofs pass through, and only the definitions whose meaning changes them. Give a one-line reason for each candidate you drop.
2. For each node on your proposed surface, write the exact Lean statement:
   - theorems and propositions with body `by sorry`;
   - definitions complete, never with sorry.
   Put them in frozen-style modules under formalization_Yangyang/GrassmannianYangyang/, following the skill's module layout conventions. Do not import them from the GrassmannianYangyang root yet; the coordinator does that when it freezes them.
3. Reuse before rebuilding. formalization/ already has many of these notions and a reduction-form statement of Theorem 1.1, Theorem 1.4 and Corollary 1.2. Read their exact types and definitions. Then either reuse them by import, or copy or adapt them into GrassmannianYangyang with attribution in a docstring, and record which you did. Do not edit anything under formalization/. Where you deviate from an existing declaration, say why: for example the source says otherwise, or a hypothesis is missing.
4. Fidelity: preserve the paper's quantifiers, the topology on metrics, the arclength weighting, oriented versus unoriented lines, the χ cases and the residual and interior domains. Label every correction, generalization or project variant in the node's Lean correspondence section. Do not weaken a statement to make it easier to state.
5. Check that each module compiles: `lake env lean <file>`, or `lake build GrassmannianYangyang.<Module>` from formalization_Yangyang. Run `quality_report.py` on your files, and `check_blueprint.py --root blueprint --lean` if it applies to unfrozen drafts.
6. Update the Lean correspondence section of each node you draft to name the declaration. Do not change node statuses, do not freeze, and do not mark anything constitutional or not: the coordinator adopts and freezes after the dual statement review.
7. Record your draft with `campaign_ops.py contribute` against every affected package, so that you are excluded from reviewing them.
8. Commit your files only (the Lean modules and the node files you edit) on formalize-thm11, in small commits. Do not push. Do not touch main, paper/, overleaf/ or campaign/briefs.

Report back with:
- the proposed surface, with drop reasons;
- for each drafted node: the declaration name, file:line, and whether it was reused, copied, adapted or new;
- compile and quality results;
- open fidelity doubts;
- commits.
