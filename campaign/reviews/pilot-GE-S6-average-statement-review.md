# Independent statement review: GE-S6-average v1

Verdict: **PASS** for GE-S6-average (scope `statement`, before the freeze; no proof verdict).

## Reviewer and provenance

- Agent `claude`, model `claude-opus-5-5`, effort `high`, role `reviewer`, stage `statement`.
- Task `task_6ac87161e22b`, Dispatch `ctx_e8516d19bcfd`, Orca session
  `orca_session_id:59c64128-4c00-4271-8895-d231329e0a84`.
- Assigning lead: Task `task_97dd2eecd1a4`, Dispatch `ctx_50e14ff970f8`, Run `run:run_23c5d31be0d7`.
  Independent copy to paper coordinator Run `run:run_cef001381d97`.
- Independence: I authored nothing in the conclusion package. I wrote no Lean, ran no
  compiler or proof experiment, and made no proof contribution.

## Reviewed versions

Worktree `pilot-ge-s6-average`, HEAD `66dfba71d7fc448ca6bdd486a57ffb6275e805a7` (the
candidate), clean apart from the untracked `formalization_Yangyang/campaign/worker-reports/`.
The node and module were last changed in `da1795017`, an ancestor of the candidate.

Output of `campaign_ops.py receipt-hashes --commit 66dfba71d7fc448ca6bdd486a57ffb6275e805a7 ...`
(paths relative to the Git root):

```
sha256 ba82e2b19afad4650a804a34b2a15e69e48f1ed9b7bf2382e93f1ad8e2afc5e8  formalization_Yangyang/blueprint/nodes/GE-S6-average.md
sha256 4beceac5494a54003e3fa08e790f68270d29faa9bb3914b391e5c32b21c04eb0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeightedLimit.lean
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
```

The node hash matches the brief's `ba82e2b19afad465…`. The working-tree node, before I appended my
verdict line, had the same sha256.

## Elaborated statement

I reran `check_blueprint.py --review GE-S6-average` from the formalization_Yangyang directory. It exited 0
in 7.36 s and printed the same text as `.lake/logs/pilot-ge-s6-average-review.log`:

```
∀ {ℓ a : ℕ → ℝ} {L : ℝ},
  (∀ (j : ℕ), LT.lt.{0} (0 : ℝ) (ℓ j)) →
    Filter.Tendsto.{0, 0} (fun (n : ℕ) => ∑ j ∈ Finset.range n, ℓ j) Filter.atTop.{0} Filter.atTop.{0} →
      Filter.Tendsto.{0, 0} a Filter.atTop.{0} (nhds.{0} L) →
        Filter.Tendsto.{0, 0}
          (fun (n : ℕ) =>
            HDiv.hDiv.{0, 0, 0} (∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} n (1 : ℕ)), HMul.hMul.{0, 0, 0} (ℓ j) (a j))
              (∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} n (1 : ℕ)), ℓ j))
          Filter.atTop.{0} (nhds.{0} L)
```

The print is complete. It has no `⋯`, no printer failure and no fallback marker. Every binder
has an explicit type (`ℕ → ℝ`, `ℝ`), and the literals are typed (`(0 : ℝ)`, `(1 : ℕ)`). There
are no coercions. The only flagged operation is `divByZero: x / 0 = 0`.

## Finding-by-finding comparison

Source: the proof of Theorem 1.1 at `paper/sections/06-conclusion.tex:25-34`, with
`thm:main` at `overleaf/sections/01-introduction.tex:28`. The averages are those of
`eq:averages` at `paper/sections/03-conjugate-points.tex:349-352`. Quoted from the bytes:

> Fix one of these metrics. The sum of the lengths tends to infinity
> since a nonconstant closed geodesic of a fixed compact metric has
> a positive length lower bound given by the injectivity radius.
> For each continuous test, split the average \eqref{eq:averages}
> into a fixed finite initial part and a tail on which the normalized
> orbit errors are uniformly small. The initial part has vanishing
> relative weight, so the averages converge to $m_g$.

1. **Mathematical content (agrees).** For one fixed continuous test, put
   ℓⱼ = ℓ_g(γⱼ) > 0 and aⱼ = η_{γⱼ}(test). Then ℓⱼaⱼ is the integral of the test along γⱼ, and the
   ratio is `eq:averages` evaluated on that test. The limit L is the integral of the test against
   m_g, and individual convergence `eq:individual` gives aⱼ → L. The paper's head/tail argument
   proves exactly this scalar claim: positive weights with divergent total and convergent values
   give convergent weighted averages with the same limit. The node isolates that step correctly.
   The claim is true (a Toeplitz / Stolz–Cesàro type fact), so freezing it introduces no false
   obligation.
2. **Hypotheses (agree, none missing or extra).** `hpos` matches positivity of lengths of
   nonconstant closed geodesics. It is weaker than the paper's uniform lower bound, which the
   paper uses only to derive divergence. `hdiv` is the paper's "sum of the lengths tends to
   infinity", and the paper derives it separately (GE-S6-sum in the consumer's proof inputs).
   `ha` is the per-test individual convergence. Dropping `hdiv` would make the claim false
   (summable weights), so it is necessary. Positivity is needed for the denominators.
3. **Indexing (agrees).** The paper sums j = 1..N. Lean uses `Finset.range (n + 1)`, that is
   j = 0..n, so N = n + 1 after the shift j ↦ j − 1. `atTop` limits are unaffected by the shift.
   Divergence over `range n` and over `range (n + 1)` are equivalent. All of this matches the
   node's Conventions section.
4. **Real division (benign).** The denominator over the nonempty `range (n + 1)` is a sum of
   strictly positive terms, so it is positive for every n. Lean's `x / 0 = 0` convention is
   therefore never used on the claimed sequence, and the flagged division-by-zero operation is
   intended.
5. **Node Statement versus Lean (agree).** "For real sequences ℓ,a with all ℓⱼ>0, divergent
   partial sums of ℓ and aⱼ→L, the ratio Σ_{j=0}^nℓⱼaⱼ / Σ_{j=0}^nℓⱼ tends to L." This matches the
   print term by term: ℝ-valued sequences on ℕ, `0 < ℓ j` for all j, `Tendsto … atTop atTop`,
   `Tendsto a atTop (𝓝 L)`, and the same ratio over `range (n + 1)`.
6. **API for the consumer (sensible).** GE-S6-O applies this per projected continuous test,
   with scalar real values. A real-valued scalar statement is the right interface. The node's
   Lean correspondence cites `GrassmannianEquidistribution.tendsto_weighted_averages` at
   `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:27`
   at `836d63c`. I read that blob (`git show 836d63c:…`). Its type agrees with the candidate
   binder for binder, up to `open Finset` and the explicit `j : ℕ`. I did not judge its proof.
7. **Nit, source locator (no effect on the verdict).** The node cites
   `paper/sections/06-conclusion.tex:29-34`. The step's divergence sentence begins at line 27,
   the averaging step ends at line 33, and line 34 is the projection to G₁(M), which belongs to
   GE-S6-O. Lines 27-33 would be tighter. The consumer GE-S6-O cites 25-34.
8. **Nit, docstring.** The module docstring says the candidate has "the type of
   `GrassmannianEquidistribution.tendsto_weighted_averages`". This is accurate (item 6).

No finding requires a change before the freeze.

## PASS/FAIL per node

| Node | Lean target | Verdict |
| --- | --- | --- |
| GE-S6-average | `GrassmannianYangyang.weightedLimit` | PASS |

## Not checked

- I gave no proof verdict and did not judge the proof of `tendsto_weighted_averages`.
- I ran no `lake env lean`, `--lean` or quality run. I relied on the `--review` print for the
  statement, and on the author's `.lake/logs/ge-s6-average-*` logs only as context.
- I did not compute or record a fingerprint. Freeze, fingerprint and status belong to the
  coordinator.
- `../paper/main.pdf` was absent (per the brief). I compared against the `.tex` sources only.
- The skill issue recorded in `campaign/reviews/pilot-GE-S6-average.md` about the provider-module
  layout is out of this review's scope.

## Name check

`check_blueprint.py --check-names campaign/reviews/pilot-GE-S6-average-statement-review.md`:
`OK check-names: 1 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.
