# selection-uniform-statement-v2: independent statement re-review of GE-S5-uniform

- Reviewer: Dispatch ctx_4f2036011393, Task task_ad8f389f86b6, terminal structworker_1cd89a7c-ab81-4836-bdef-4ae508169c0d; claude / claude-opus-5-5 / medium, role reviewer, stage statement. I authored nothing in the selection package.
- Assigning lead: selection task_c70209ce6078 / ctx_b40b550fd859 (paper Run run_cef001381d97).
- Scope: statement, before the freeze. No proof verdict.
- Date: 2026-12-13.
- Reviewed candidate commit: 351ef5766e82913d545d4c89a29d3b5dcd0f3669. The two files are unchanged between that commit and main HEAD 67608912d642, and neither has uncommitted changes.

## Hashes

```
commit 351ef5766e82913d545d4c89a29d3b5dcd0f3669
sha256 9e4eeceb802661692288134682c18e709d67e01fda868a59506cadf9f6069ec2  blueprint/nodes/GE-S5-uniform.md
sha256 2d5a56fd8f3be24a80fe19c036fae484d25e30e88fddbacf1d8d950091d7807f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformLengthConvergence.lean
(computed by: campaign_ops.py receipt-hashes --commit 351ef5766e82913d545d4c89a29d3b5dcd0f3669 blueprint/nodes/GE-S5-uniform.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformLengthConvergence.lean)
```

These match the hashes in the Task.

## Mechanical receipt

I ran `(cd formalization_Yangyang && python3 …/blueprint/check_blueprint.py --root ../blueprint --review GE-S5-uniform --no-build)`. Output is in `formalization_Yangyang/.lake/logs/review-GE-S5-uniform-v2.log` (301 lines).
- Exit code 0. The header says `[statement checked]`.
- The print contains zero `⋯` and has no printer failure or fallback marker. The print is complete.
- It flags two caveats: divByZero and `Real.sqrt` (√x = 0 for x < 0). Both appear only in the shared hyperbolic-distance hypothesis, `2·arsinh(‖z−w‖/√((1−|z|²)(1−|w|²)))`. There z and w lie in the open unit disk, so the radicand is positive and the denominator is nonzero. Neither caveat changes the meaning.

## Comparison with the source (paper/sections/05-selection.tex:143-156)

Source: "Fix smooth real functions f_1,…,f_m with f_1=1. Choose a closed ball B_r of positive radius centered at zero in ℝ^m so small that (conformal-family) lies in O on an open neighborhood of B_r. Convergence in (length-limit) is uniform on this ball." The proof then uses eq:log-comparison, plus F_n(g)→A_g>0, to get uniform boundedness and equicontinuity.

How the Lean print matches each part:
- Fixed data: g is in `interior {k | NoConjugatePoints k}` (O). There is a finite family `f : Fin m → C^∞(M,ℝ)` with `h1 : ∃ i, f i ≡ 1`; this is the paper's f₁=1 up to reindexing. h1 is unused here but harmless.
- Ball: `(R : ℝ) (hR : 0 < R)` and `hBall : ∀ t ∈ closedBall (0 : EuclideanSpace ℝ (Fin m)) R, conformalFamily g f (fun i ↦ t i) ∈ O`.
  - O is open (an interior), the closed ball is compact, and t ↦ g_t is continuous. So hBall is equivalent to the paper's "lies in O on an open neighborhood of B_r".
  - Using the Euclidean ball matches the |t|² of the consumer GE-S5-penalty.
- Sequence data, the same as GE-S5-current/GE-S5-penalty:
  - w_n > 0;
  - c_n is the closed-curve current of a nontrivial δ_n;
  - w_n·c_n → C_g, where C_g is a Liouville current of g;
  - for every metric h with no conjugate points, w_n ℓ_h(c_n) → ℓ_h(C_g), which is eq:length-limit.
- F and L: these are arbitrary functions on parameter space, pinned down only on the ball. For every Liouville current C_t of g_t (and one exists for each t in the ball), `L t = currentLength g_t … Cg Ct` and `F n t = w n * currentLength g_t … (c n) Ct`. That is, F_n(t) = F_n(g_t) = w_nℓ_{g_t}(c_n) and L(t) = ℓ_{g_t}(C_g), which matches the node's Conventions.
- Conclusion: `(∀ n, ContinuousOn (F n) (closedBall 0 R)) ∧ TendstoUniformlyOn F L atTop (closedBall 0 R)`. This is the source's "sup_{t∈B_r}|F_n(g_t)−ℓ_{g_t}(C_g)|→0" on the given ball, plus continuity of each F_n.

### Finding U1 (v1, blocking): resolved
The existential radius is gone. R, hR and hBall are now hypotheses, character for character the same as the `(R : ℝ) (hR : (0 : ℝ) < R) (hBall : …)` binders of `PenaltyMaximizers.lean` (lines 43-47) and `SimultaneousMoments.lean` (lines 47-51). The F hypotheses also coincide with GE-S5-penalty's on the same ball. The conclusion now speaks of exactly the ball that GE-S5-penalty needs. GE-S5-penalty has no L argument, but its proof can supply one: the L that GE-S5-uniform needs can be defined from the existence hypothesis by choice.

### Advisory P1 (v1): discharged
The conclusion now includes `∀ n, ContinuousOn (F n) (closedBall 0 R)`. With compactness of K, that is what GE-S5-penalty part (i) needs to obtain maximizers. GE-S5-penalty's `proof_inputs` no longer need GE-S5-log for this.

### Truth of the strengthened conclusion (statement-level sanity, not a proof verdict)
- eq:log-comparison: on the ball, |log F_n(t) − log F_n(a)| ≤ Σ|t_i−a_i|·‖f_i‖_∞. Here F_n > 0, because ℓ of a nontrivial class is positive and w_n > 0.
- So each F_n is continuous (indeed locally Lipschitz) on the ball, and the family {log F_n} is uniformly Lipschitz there.
- Pointwise convergence on the ball follows directly from the length-limit hypothesis, since each g_t ∈ O has no conjugate points.
- Uniform Lipschitz bounds for log F_n, together with convergent (hence bounded) F_n(0), give uniform boundedness and equicontinuity of F_n. Pointwise convergence on a compact set then upgrades to uniform convergence. This holds even if the limit at 0 were 0.
- Both conjuncts are therefore true under the stated hypotheses, given the intended meaning of currentLength. The proof remains conditional on the stubs the checker lists: GE-S4-Bonahon, GE-S6-GB, GE-X-liouville, GE-X-morseTracking.

### Unchanged parts
The shared hyperbolic-model frame is unchanged from v1:
- hAux, o, e, p, hp;
- the riemannianEDist = hyperbolic distance hypothesis;
- deck, boundary, action and their compatibilities;
- the fundamental domain D.

I checked that it matches the frame of the GE-S5-penalty and GE-S5-moments candidates. As in v1, nothing in that frame changes the meaning of the conclusion.

### Node text
The Statement section ("choose a closed ball having a neighborhood in O … uniform convergence on the ball", "there exists r>0 with sup … → 0") reads as the paper's "for a ball chosen small enough". The Lean statement proves the conclusion for every such ball, which implies the existential reading. The Lean correspondence section also describes the statement accurately as uniform convergence on a closed Euclidean ball `B_R ⊆ ℝ^m` inside O. Non-blocking editorial note: the coordinator may want to reword "there exists r>0" to "for every closed ball B_R whose image lies in O", to mirror the Lean statement. This is not a correspondence defect.

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S5-uniform (`GrassmannianYangyang.uniformLengthConvergence`) | PASS (statement). U1 is resolved and P1 is discharged. |

## Not checked

- No proof and no compilation beyond `--review --no-build`. No axiom closure, no fingerprint (the node is not frozen).
- I did not re-review the frozen or formalized input definitions (GE-D4-*, GE-D5-conformal, GE-D1-*). I read the conformalFamily body (`g.conformal (∑ i, t i • f i)`) only to interpret the print. Whether `conformal` carries the exp(2·) normalisation belongs to GE-D5-conformal's own frozen review.
- I did not check `overleaf/` against `paper/`.
- This report cites no other reports or packets, so there was nothing to pass to `--check-names` beyond this file.
