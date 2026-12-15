# Acceptance review: GE-X-morse-FourPoint (Lead 12)

## Reviewer identity and provenance

- Reviewer: ctx_81d8358ef113 (Dispatch). Terminal handle: structworker_5e6c5380-96e4-46d2-9728-699b0dc86d7c. Orca task: task_31e78210a18e.
- Agent/model/effort: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the literature package. The authors recorded in launches are Codex and Antigravity sessions only.
- Scope: acceptance of GE-X-morse-FourPoint only.

## Reviewed candidate and hashes

Candidate commit 267bb60aca5c77b8417030cd0ca9aa584b6b0977 (Integration check PASS for GE-X-morse-FourPoint). It is an ancestor of HEAD 3de565a954. `git diff 267bb60aca5c HEAD` over the node file, the frozen modules and the provider module is empty.

Computed by `campaign_ops.py receipt-hashes --commit 267bb60aca5c77b8417030cd0ca9aa584b6b0977 ...`:

```
sha256 401031854b689b260b8f3eec0897e13cc46619f1e123c91949110c61d62ef8a2  blueprint/nodes/GE-X-morse-FourPoint.md
sha256 b5094623b2b56d82f044aa2e61f7553d2bd0b5d704d0f596fb416d15117ed647  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FourPoint.lean
sha256 f7356508ab8b5b7677f6a2408b37c874af54c2ded6229905ef0522c374e4f76b  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/FourPoint.lean
sha256 558265c8ba9623eb513b272a11d73aede63a91385aa9cc4fde16b45806191743  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Hyperbolic.lean
sha256 6777bcd46b34d81ab07be432692aea90ebd789847ccf7106426a306898e6e48d  blueprint/nodes/GE-X-morse-Hyperbolic.md
sha256 a0e8740f0a6a8739cc8ed6047d4182300abaea6ed454b8a283c2060d447624e5  campaign/reviews/literature-integration-GE-X-morse-FourPoint.json
```

Local AFP copy (untracked, so `shasum -a 256`): `a8474fd1d3b2cd82163203bccb252b5b623c20b6b9582f6c931a428602d9dbd2  .lake/logs/lead8-Gromov_Hyperbolicity.thy`.

## Mechanical evidence reused (not repeated)

The integration manifest `campaign/reviews/literature-integration-GE-X-morse-FourPoint.json` has verdict PASS at commit d43d924221. Its file-hash check was run at 9690b6c690. It reports:
- `lean`: GE-X-morse-FourPoint `proved`.
- fingerprint n1:0000000092c51169: the recorded and live values agree.
- holes, quality (linters), joint-import, import-closure, config-pins: all PASS.
- freeze-to-current: the frozen module changed only by "imports its provider" and "body links the provider".
- provider-chronology: the provider was first added in 8856c6496, after the freeze ab267020d.
- `conditional_on` is empty, so the target is not conditional on any external stub.

Its module and node sha256 values equal my receipt hashes above. I made no Lean invocation and ran no build.

## Finding-by-finding comparison

### F1. Exact frozen type (PASS)

The frozen theorem `GrassmannianYangyang.Hyperbolic.productBound_iff_fourPoint` at the candidate matches the node's Lean block verbatim:
`{X : Type*} [MetricSpace X] (δ : ℝ) (hδ : 0 ≤ δ) : ProductBound X δ ↔ ∀ x y z w : X, dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ`.

`git diff ab267020d 267bb60aca5c` on the frozen file shows only two changes: the added `import GrassmannianYangyang.Library.Hyperbolic.FourPoint`, and the change from `by sorry` to the provider term `GrassmannianYangyang.Library.Hyperbolic.productBound_iff_fourPoint δ hδ`. The provider has the identical signature.

### F2. Definition of the statement input (PASS)

`ProductBound X δ := 0 ≤ δ ∧ ∀ x y z w, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z`.

At the pinned Mathlib, `Metric.gromovProduct x y z = (dist x y + dist x z - dist y z)/2`, with the base point first (Mathlib/Topology/MetricSpace/GromovProduct.lean:42). So `gromovProduct w x y` is AFP's `Gromov_product_at w x y = (dist w x + dist w y - dist x y)/2`, and the pointwise product inequality is AFP's `hyperb_ineq` and the `Gromov_hyperbolic_subsetI2` hypothesis with e = w. (names-exception: Isabelle/AFP names, not Lean)

### F3. Source correspondence: pointwise variable order and factor 2 (PASS)

The checks below use the AFP copy at lines 73–85, 187–190 and 218–228.
- `hyperb_quad_ineq` (l.187–190) reads `dist x y + dist z t ≤ max (dist x z + dist y t) (dist x t + dist y z) + 2 * deltaG`. (names-exception: Isabelle/AFP names, not Lean)
- `hyperb_ineq` (l.224–227) derives the product form from `hyperb_quad_ineq[of e y x z]`. That instance is `dist e y + dist x z ≤ max (dist e x + dist y z) (dist e z + dist y x) + 2δ`. (names-exception: Isabelle/AFP names, not Lean)
- The Lean right-hand side at the same quadruple, with w = e, is `dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2δ`. The left sum is the same. The two max arguments are the same sums, swapped (dist x y + dist z e ↔ dist e z + dist y x, and dist x e + dist y z ↔ dist e x + dist y z). `max` is commutative.
- Conclusion: the Lean four-point form is exactly the AFP instance that `hyperb_ineq` uses, at the same quadruple with base point w = e. The additive term is 2δ in both, from clearing the /2 of the Gromov product. (names-exception: Isabelle/AFP names, not Lean)
- `Gromov_hyperbolic_subsetI2` (l.78–85) is the converse direction. Over all quadruples, the Lean four-point inequality for all (x,y,z,w) is a relabelling of AFP's `Gromov_hyperbolic_subset` condition for all (x,y,z,t). (names-exception: Isabelle/AFP names, not Lean)

I checked the algebra independently. With 2p_xz = d(w,x)+d(w,z)−d(x,z), and similarly for p_xy and p_yz:
- p_xy ≤ p_xz+δ ⇔ d(x,z)+d(y,w) ≤ d(x,y)+d(z,w)+2δ.
- p_yz ≤ p_xz+δ ⇔ d(x,z)+d(y,w) ≤ d(x,w)+d(y,z)+2δ.
- min(a,b)−δ ≤ c ⇔ a ≤ c+δ ∨ b ≤ c+δ. Together these give the max form.

This matches node Step 1.

### F4. Nonnegativity and empty carrier (PASS)

AFP's `Gromov_hyperbolic_subset` has no sign condition. `delta_nonneg` (l.218–222) derives 0 ≤ deltaG from `hyperb_quad_ineq[of x x x x]` after obtaining a point. That works because HOL types are nonempty. (names-exception: Isabelle/AFP names, not Lean)

Lean types may be empty. For an empty X the four-point side holds vacuously for every δ. The project's `ProductBound` builds `0 ≤ δ` into the predicate, as the node's Conventions state. The theorem therefore takes `hδ : 0 ≤ δ` as a hypothesis, which keeps the equivalence true for empty X; without it, δ < 0 on an empty X would be a counterexample. The forward direction ignores hδ, and the reverse direction uses hδ for the first conjunct, so no point of X is chosen.

This is a faithful and necessary adaptation. It makes the statement no weaker than the source in any case the source covers. For a nonempty X, the four-point inequality at (x,x,x,x) already forces δ ≥ 0, so there hδ loses nothing.

### F5. Closed provider proof (PASS)

The provider `GrassmannianYangyang.Library.Hyperbolic.productBound_iff_fourPoint` proves a local `pointwise` equivalence:
- It rewrites with `sub_le_iff_le_add`, `min_le_iff`, `← max_add_add_right` and `le_max_iff`.
- It unfolds `Metric.gromovProduct_eq` and uses `dist_comm`.
- Each side of the `or_congr` closes with `linarith only [h]`.
- It then assembles the iff by applying `pointwise` at each quadruple, using `h.2` forward and `⟨hδ, …⟩` backward.

The proof contains no sorry, admit or axiom (integration `holes` PASS). It imports only the frozen Hyperbolic module and Mathlib. It implements node Steps 1 and 2 exactly as written.

### F6. History and chronology (PASS)

`git log` for the node, the frozen module and the provider gives this order:
- 291ce0483 and e813b66ab: specify and prepare.
- ede21867f: statement review PASS by ctx_14a975911418.
- ab267020d: freeze.
- 8856c6496: provider proof.
- 9690b6c69: link and status.
- 267bb60aca: integration PASS.

The provider postdates the freeze, and the statement review precedes the freeze.

### F7. API and clarity (PASS, no findings)

The provider is a single short theorem in its library namespace, with a docstring that cites AFP. The node's Proof and Lean-correspondence sections accurately describe the Lean route.

One remark, which is not a finding: the frozen theorem's docstring repeats the convention sentence rather than stating the theorem. This is cosmetic and frozen.

## Verdict

- GE-X-morse-FourPoint: **PASS**. The acceptance is unconditional because `conditional_on` is empty.

## Not checked

- I made no Lean recompilation. I relied on the integration manifest and logs under `formalization_Yangyang/.lake/logs/integration-literature/20261215T030700Z/`.
- I did not run a full build or an axiom audit (`remote_verify.py`); those remain milestone checks.
- I did not compare the local AFP copy against the upstream AFP mirror.
- The statement review of GE-X-morse-Hyperbolic (the input definition) was not re-reviewed. I judged only the properties of `ProductBound` that this proof uses, from its Lean body.

## Name check

The command was run from `formalization_Yangyang/`: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-12-four-point-acceptance.md --import GrassmannianYangyang.Frozen.Hyperbolic.FourPoint GrassmannianYangyang.Library.Hyperbolic.FourPoint`. It exited 0, and its log is `.lake/logs/lead-12-four-point-acceptance-checknames.log`:

    OK check-names: 1 file(s), 9 distinct name(s), 9 found in sources, 0 by Lean probe, 0 unresolved

Isabelle/AFP identifiers are on lines marked as name exceptions. The first run, from the repository root, failed with unresolved names because it had no Lake source roots. That was an invocation-directory issue, not a report error.
