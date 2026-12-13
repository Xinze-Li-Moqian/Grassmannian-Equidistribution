# Acceptance review: GE-S6-average v1 (package conclusion)

Verdict: **PASS** for GE-S6-average (scope `acceptance`). It is not conditional on any external stub.

## Reviewer and provenance

- Agent `claude`, model `claude-opus-5-5`, effort `medium`, role `reviewer`, stage `acceptance`.
- Task `task_5249a176c4c7`, Dispatch `ctx_e9d0dea4e57a`, Orca session
  `orca_session_id:e1d7b9aa-5377-4273-b3f7-9468b2c813f6`. `$ORCA_TERMINAL_HANDLE` was
  `structworker_4f569159-08ad-41a6-a114-cd619f010c6f`, which is not a `term_…` handle, so the
  verdict line uses the Dispatch id.
- Independence: I authored nothing in the conclusion package. I wrote no Lean and made no proof
  contribution. My only compiler run was a `#print axioms` query in a scratch file outside the repository.

## Reviewed versions

Candidate `ff861bc94276fdced17181c98d045ecf0b01e004` on `formalize-thm11`. The provider was committed
in `de5ed35fcd28bce1da45bce24220c576ad15b9e1`, an ancestor of the candidate. `git diff --quiet ff861bc94`
over the node, `formalization_Yangyang/GrassmannianYangyang`, `formalization` and `paper` reported no differences.

Output of `campaign_ops.py receipt-hashes --commit ff861bc94276fdced17181c98d045ecf0b01e004 ...`:

```
sha256 ff7ee7213f96d9c3c8f30159f74cf16df857072e0026c929211d55912f7d8d10  blueprint/nodes/GE-S6-average.md
sha256 6b42eba93d02d3575fd632385a460cb0cb3966e693d19c73ce1a8cc46f48e37b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeightedLimit.lean
sha256 1401f26a32912f42877a534be75b95a70b92c635844a745c4617880e824b6bba  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/WeightedLimit.lean
sha256 1bff632d476f92f2d0df0b5d7bbc58b4d5f3830bb6b4b254928660d947852fbf  formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
sha256 93ba97f24a4c4f289d8d56afcd19a6727121cba19be22c9bf91fe5704709e301  campaign/reviews/conclusion-integration.json
sha256 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3  formalization_Yangyang/lakefile.toml
sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
```

The node hash matches the brief's `ff7ee7213f96d9c3…`. Fingerprint `n1:000000006726809a` comes from the
integration manifest (live = recorded). I did not recompute it.

## The two FAIL checks in the integration manifest

### 1. provider-chronology: I agree it is a checker defect, and the rule holds

- `git show 26d967132:formalization_Yangyang/blueprint/nodes/GE-S6-average.md` shows `status: statement-frozen`
  and `lean_fingerprint: n1:000000006726809a`. The commit subject is "Mark GE-S6-average statement-frozen (pilot)".
  The freeze edit `bf5797977` is an ancestor of it.
- `git show 26d967132:formalization_Yangyang/GrassmannianYangyang/Provider/Paper/WeightedLimit.lean` fails with
  "exists on disk, but not in '26d967132'". So the provider did not exist at the freeze.
- `git log --diff-filter=A -- <provider>` gives only `de5ed35fcd28…` ("Prove the GE-S6-average pilot through
  the strict library"). `git merge-base --is-ancestor 26d967132 de5ed35fc` succeeds.
- `git log --follow` on the node shows the order: statement review `49a90603a`, freeze `bf5797977`,
  mark frozen `26d967132`, provider `de5ed35fc`, promote `68e8e0521`, layout move `cb92b1094`. The
  checker's freeze date `cb92b1094` is the rename commit. The checker does not follow renames, and the
  move put the node at `blueprint/nodes/`.
- In the Statement and Conventions sections, the node at `26d967132` and at the candidate are byte-identical
  (`diff` of the extracted sections exited 0).

### 2. config-pins: I agree it is a checker defect, and the pins agree

- `formalization_Yangyang/lakefile.toml` declares `GrassmannianEquidistribution` with `path = "../formalization"`.
  The manifest records it as `type: path` with no rev. Lake does not install a path dependency under
  `.lake/packages`, so the finding "not installed under formalization_Yangyang/.lake/packages" is expected.
- Each of the 10 git packages under `formalization_Yangyang/.lake/packages` has `HEAD` equal to its manifest rev
  and no tracked changes. The upstream `formalization/lake-manifest.json` pins the same 10 revs, and both use
  toolchain `leanprover/lean4:v4.37.0-rc2`.
- `git status --porcelain -- formalization/` is empty.

## Source fidelity

Source: `paper/sections/06-conclusion.tex:25-34` (proof of Theorem 1.1 on 𝒪), with averages
`eq:averages` at `paper/sections/03-conjugate-points.tex:349-352`. Quoted lines 27-33:

> The sum of the lengths tends to infinity [...] For each continuous test, split the average
> \eqref{eq:averages} into a fixed finite initial part and a tail on which the normalized orbit errors
> are uniformly small. The initial part has vanishing relative weight, so the averages converge to $m_g$.

| Source element | Lean statement | Judgement |
|---|---|---|
| Positive lengths ℓ_g(γ_j) | `hpos : ∀ j, 0 < ℓ j` | matches (lengths of nonconstant closed geodesics) |
| "The sum of the lengths tends to infinity" | `hdiv`: `∑ j ∈ range n, ℓ j → atTop` | matches |
| For a fixed test H, ∫H dη_{γ_j} → ∫H dm_g (individual convergence) | `ha : Tendsto a atTop (𝓝 L)` | matches, scalar per test |
| Weighted average Σ_{j=1}^N ℓ_j η_j / Σ ℓ_j tested against H | ratio over `range (n+1)` | matches up to reindexing j ↦ j−1, N ↦ n+1 |
| "averages converge" | conclusion `→ 𝓝 L` | matches |

Lean division is total (`x / 0 = 0`), but it never applies here: every denominator over `range (n+1)` is
positive by `hpos`. The scalar lemma is exactly the step the paper sketches as "initial part plus
uniformly small tail". It is applied once per continuous test. The measure-level step that combines all
tests is a consumer concern (GE-S6-O, via `lengthEquidistributed_of_tendsto` upstream), not part of this
node. The statement is neither weaker nor stronger than the source requires. The earlier independent
statement review (`ctx_e8516d19bcfd`) reached the same conclusion, and I agree with it.

## Proof and API

- Frozen module diff `26d967132..ff861bc94`: it adds only `import GrassmannianYangyang.Provider.Paper.WeightedLimit`,
  and the body changes from `by sorry` to `Provider.weightedLimit hpos hdiv ha`. The signature is unchanged.
- The provider's signature is identical to the frozen one. Its body is
  `GrassmannianEquidistribution.tendsto_weighted_averages hpos hdiv ha`.
- Upstream proof (`Proof.lean:27-43`) follows the node's three steps. (1) `ℓ j (a j − L) =o ℓ`
  comes from `isLittleO_of_tendsto` and `ha`. (2) `IsLittleO.sum_range` with nonnegative weights and `hdiv`
  turns this into the centered sums divided by the total weight tending to 0. (3) The index shift is
  `tendsto_add_atTop_nat 1`, the algebraic rearrangement is `mul_sub`, `sum_sub_distrib` and `sum_mul`, and
  the positive denominator comes from `sum_pos` on the nonempty `range (n+1)`. The route is correct and is
  the standard Toeplitz argument.
- API: the scalar lemma is general and has no geometric assumptions, so it is the natural interface for GE-S6-O.
- Axioms: `lake env lean` on a scratch file with `#print axioms` for both declarations exited 0. Log:
  `formalization_Yangyang/.lake/logs/acceptance-GE-S6-average/axioms.log`. Both depend on
  `[propext, Classical.choice, Quot.sound]`, as expected.

## Findings

No blocking findings. Two nits that do not affect the verdict:

1. The node's `source:` range `06-conclusion.tex:29-34` starts mid-sentence. The divergence hypothesis is
   stated at lines 27-29, so `27-34` would be more precise.
2. The integration checker's `provider-chronology` and `freeze-to-current` both date the freeze to the rename
   commit `cb92b1094`. Provider chronology fails for this reason. `freeze-to-current` passes, but it compares
   from the wrong base. My own diff from the real freeze `26d967132` confirms that only permitted changes were
   made. The coordinator has already recorded these as skill_issue events.

## Not checked

- I did not rerun the integration checks that passed (build, linters, holes, fingerprints, joint import),
  and I did not do a full build or a remote verification.
- I did not recompute the fingerprint or rerun `check_blueprint.py --review`. I relied on the manifest and on
  the earlier statement review's elaborated print.
- I did not check `overleaf/sections/01-introduction.tex` beyond what the earlier statement review quoted.

## Per-node verdict

- GE-S6-average: **PASS**.
