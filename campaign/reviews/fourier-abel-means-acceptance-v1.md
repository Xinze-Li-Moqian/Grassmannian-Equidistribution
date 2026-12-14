# fourier: GE-L2.7 acceptance review (v1)

Verdict: GE-L2.7 PASS (unconditional).

## Reviewer identity and provenance

- Reviewer: ctx_4cb5ad65324d (Dispatch); terminal handle structworker_9a75587f-ec20-4cc6-9de1-ceeaefe5422e
- Agent/model/effort: claude / claude-opus-5-5 / medium; role reviewer, stage acceptance
- Task: task_787139f6a435 (Lead 7). Authored nothing in the fourier package.
- Date: 2026-12-14

## Reviewed commit and file hashes

Candidate commit:
ea620e1b5d619c882115aebfdb238d6f58ec4ddd

```
commit ea620e1b5d619c882115aebfdb238d6f58ec4ddd
sha256 bf855e36c7d7a49a8e09752554f2122d6f98990d8506113ebd9133953abdfc86  blueprint/nodes/GE-L2.7.md
sha256 51c483adb1cc6523f4e7d3965396339a3a5b6e3d1aef435a892aaa5b58c5edea  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AbelMeans.lean
sha256 6566691421d0c6e258c85ccc5ae1c585298100a3c98d87049cc5956e80f0f463  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AbelMeans.lean
sha256 fd40e7307ad03b42180c2aa42641c9db92fcd06aa91860563b3d33719f1536f3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Abel.lean
sha256 c7ac9532f50d26825898eee8b38034886939d032bcfb3a14fd657564c5145906  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Gap.lean
sha256 e13775d7717f18c55c9ce0bf54d029f7296b552809a8500bcb60ad224ae07589  campaign/reviews/fourier-abel-means-integration.json
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
(computed by: campaign_ops.py receipt-hashes --commit ea620e1b5d619c882115aebfdb238d6f58ec4ddd <the eight paths above>)
```

The integration manifest sha256 matches the value named in the Task. Its mechanical checks (status, node-gates, lean = proved, fingerprints, chronology, import closure, holes, pins) were reused, not repeated; no lake build was run.

## Findings

### 1. Source fidelity (overleaf/sections/02-preliminaries.tex:222-237; paper/sections/03-conjugate-points.tex:22-39)

Read from the source bytes. The node Statement reproduces lem:herglotz verbatim except for the explicit F = 1 + 2 sum_{k>=1} u_k convention (from eq:positive-modes) and the reference-edition note; this matches the source.

Lean statement `GrassmannianYangyang.abelMeans` versus the source, clause by clause:

- Herglotz identity. Lean: for every probability measure nu on the angle circle, 0<r<1 and every theta, the integral of `radialHerglotz r (theta - phi)` against nu equals 1 + 2 sum_{k>=0} (r e^{i theta})^{k+1} `angularMoment nu (k+1)`. Definitions checked from the Lean bodies: `radialHerglotz_eq` gives (1 + r e^{it})/(1 - r e^{it}), and `angularMoment nu n` is the integral of e^{-in phi}, i.e. a_n with the negative phase of the Conventions. This is the source formula with nu = mu_y, stated for every fibre probability; it is stronger than "for almost every y" and specialises to it on the full-measure set where the chosen conditional kernel is a probability. Correct.
- Distributional Abel limit. Lean: for every smooth test f, the Liouville pairing of 1 + 2 sum r^{k+1} `modeDensity o mu (k+1)` against f tends to F f as r -> 1-. `modeDensity k z` is the integral of `angleCharacter o k (w,z)` against the fibre kernel at the base point of z, i.e. a_k(y) e^{ik theta}. The hypothesis `Series (pairing mu) F` makes F the distribution 1 + 2 sum_{k>=1} u_k with u = mu. This is "F_r -> F in D'(S_gM)". Correct.
- Gap clause. The source asserts uniform convergence of the kernel and all its theta-derivatives for theta in J' and phi not in J; the hypothesis mu_y(J) = 0 plays no role in that kernel statement. Lean quantifies over every open J, compact K within J and every order n, with `angularHerglotzDerivative n r t` = n-th derivative of `radialHerglotz r` along the angle, uniformly on K x J^c as r -> 1-. Since the kernel depends on theta - phi, its theta-derivative equals the derivative in t. This generalises arcs to open sets and is faithful. Correct.
- The reference passage paper/sections/03-conjugate-points.tex:22-39 uses exactly these three facts (identity, distributional limit, uniform kernel convergence off the gap); the node's Open issues note on lines 24-30 is accurate.

Observation (non-blocking): the Lean form separates the fibre identity (for arbitrary nu) from the distributional statement (through `modeDensity`) rather than packaging "for a.e. y, F_r(y,.) equals the integral against mu_y". The identification is by the definition of `modeDensity` through the fibre kernel, as Step 1 explains; this design was already passed in the statement review (campaign/reviews/fourier-rules-statement-v1.md) and I agree with it.

### 2. Provider route and API

`Provider/Paper/AbelMeans.lean` proves `Provider.abelMeans` by the term
`fun hF => ⟨GrassmannianYangyang.abel g o mu h F hF, GrassmannianYangyang.gap⟩`.
Its imports are the frozen statement-input modules, three reference definition modules (ModeDensity, Angular.Boundary, Measures.Borel), `GrassmannianYangyang.Frozen.Paper.Abel` and `GrassmannianYangyang.Frozen.Paper.Gap`. No `Paper.Section02.Lemma_2_7.*` module is imported; the only occurrence of the string Lemma_2_7 in the file is the docstring stating it is not used. The two inputs are the accepted project theorems GE-S2-abel (status accepted; acceptance ctx_bc5a13626bbc, campaign/reviews/fourier-abel-acceptance-v1.md) and GE-S2-gap (status accepted; acceptance ctx_05b5118bf2fd, campaign/reviews/lead-3-gap-acceptance.md). Their frozen statements state exactly the two conjuncts used: GE-S2-abel's conclusion `Abel mu F` is syntactically the first conjunct (same Series/Abel lets), and GE-S2-gap's statement is the second conjunct verbatim. Direct imports of Provider/Paper/Abel.lean and Provider/Paper/Gap.lean contain no Lemma_2_7 module either. The proof Steps 1-3 in the node match this route. Requirement of msg_54c1f3f45341 met.

### 3. Axioms

Single-file check, `lake env lean .lake/logs/acc-fourier-l27/Axioms.lean` in formalization_Yangyang (exit 0; log formalization_Yangyang/.lake/logs/acc-fourier-l27/axioms.log):

```
'GrassmannianYangyang.abelMeans' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrassmannianYangyang.Provider.abelMeans' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Unconditional; no external stubs (manifest `conditional_on` is empty).

### 4. Chronology

- GE-L2.7 frozen by commit
9c9944406 (2026-12-13 21:58:24 -0500)
- Provider/Paper/AbelMeans.lean first and only commit
c07cf86f7 (2026-12-14 02:53:34 -0500), after the freeze.
- Frozen/Paper/AbelMeans.lean changed after freeze only by
18b8a222f
  which adds the provider import and replaces `by sorry` with `Provider.abelMeans g o mu h F`; the statement is unchanged. The node's Statement and Conventions are unchanged since the freeze (diff of the node file from the freeze commit to the candidate touches only front matter, Proof and Lean correspondence).

### 5. Names

From inside formalization_Yangyang: `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-L2.7.md`:

```
OK ../blueprint/nodes/GE-L2.7.md: 11 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved
```

The same command on this report: `OK check-names: 1 file(s), 8 distinct name(s), 8 found in sources, 0 by Lean probe, 0 unresolved`.

(The bare `--check-names` with no argument is rejected by argparse; it needs at least one file.)

## Per-node verdict

- GE-L2.7: PASS (unconditional; axioms [propext, Classical.choice, Quot.sound]).

## Not checked

- No lake build or full rebuild (per Task); mechanical checks of the integration manifest reused.
- The proofs of GE-S2-abel and GE-S2-gap themselves (accepted separately) and the bodies of `fiberKernel` / `angleCharacter` beyond what is cited above.
- Transitive imports beyond the direct imports of the three provider files (import closure was mechanically checked by the manifest).
- The other fourier nodes (not in scope).
