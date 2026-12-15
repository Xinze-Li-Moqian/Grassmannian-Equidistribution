# Acceptance review: GE-X-morse-TightFourPoint v1 (Lead 19)

## Verdict

- `GE-X-morse-TightFourPoint` (interface version 1): **PASS**, unconditional (the integration manifest's `conditional_on` is `{}`; there are no external stubs).

## Reviewer identity and provenance

- Reviewer session: Orca terminal `structworker_5228ba58-0716-402e-a90f-8312baaff608`, Orca session `orca_session_id:f0482915-7e16-4028-8d87-2bf985c136a0`. Task `task_e8fd4fce8f4b`, Dispatch `ctx_65e96e50cb90`.
- Agent/model/effort: claude / claude-opus-5-5 / medium. Role `reviewer`, stage `acceptance`.
- Assigning lead: Lead 19 (Task `task_49b4343a8dd5`, Dispatch `ctx_82b6332ee672`, registered launch `ctx_5111f8ccdecb`, lead Run `run_34fe464a0ff3`).
- Independence: I authored nothing in the literature package and made no proof contribution. I ran no compiler proof experiments.

## Reviewed objects

Candidate commit `8edf3c876c6602b2beb8134d1c0662574a0db2fa` ("Verify scoped integration for GE-X-morse-TightFourPoint"). The node and Lean modules were linked and formalized at `62d76f1bb`. Those files did not change between `cfda0d3f8`, the commit whose file hashes the manifest records, and the candidate (`git diff --quiet cfda0d3f8 8edf3c876 -- formalization_Yangyang/GrassmannianYangyang blueprint/nodes/GE-X-morse-TightFourPoint.md` returned 0).

Hashes at the candidate, from `campaign_ops.py receipt-hashes --commit 8edf3c876c6602b2beb8134d1c0662574a0db2fa ...`:

| sha256 | path |
| --- | --- |
| c007b4bd9cc58a6ac6353166494695fc76832b0c292c455a7b54626854303fa1 | blueprint/nodes/GE-X-morse-TightFourPoint.md |
| 1305243e8d13da40020f265a9dc7134f24ed56e3698295963b31be61253300ab | formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightFourPoint.lean |
| ed5e398c796d6ee66ca5ce4c968d70514eb637c6a3e3c90f422883a91b3486ca | formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/TightFourPoint.lean |
| 1b6f9407786c5178a427647c951e258068064d3e9b5ffecaf8c7dd1467f74b31 | campaign/reviews/literature-integration-GE-X-morse-TightFourPoint.json |
| d4ef18ecec0d805da5d678301e8095ad0b352de2c073f2b521cc7b6106f32d17 | blueprint/nodes/GE-X-morse-TightFunction.md |
| a7e346272ab2672e1c86536ced7d7c5a6c00b589f2e8e55ce6fb9b419e50a08e | blueprint/nodes/GE-X-morse-TightMetric.md |
| 72808953360cf52ad1dedf8f87d0478201fa53f594a18709faa84649ca2cb583 | formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightFunction.lean |
| 0eab009e8098614b9b47c7a9f5e5f34cb6e354b0f847f7084e64927ed76b5add | formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightMetric.lean |

The node, frozen-module and provider hashes equal the `file-hashes` entries in the integration manifest.

External sources I read:
- Lang, *Injective hulls of certain discrete metric spaces and groups*, arXiv:1107.5971v2. Fetched from `https://arxiv.org/pdf/1107.5971v2` (sha256 16182eee9f66186ff3a71df1aef15211bdc349a44e7b41fa98986acc96a68663, 37 pages) and extracted with Ghostscript `txtwrite`. Pages 3–4 give definition (1.3) and Proposition 1.3. Pages 31–32 give the proof of Proposition 1.3.
- AFP Bonk_Schramm_Extension.thy (Isabelle), the local copy `.lake/logs/lead8-Bonk_Schramm_Extension.thy` (sha256 1a0baf6a0a30fd5436e24e2134634c6ca11375ef6a2e7fee4d839a04977c2ea0, computed with `shasum -a 256`). Line 1238 is `lemma (in Gromov_hyperbolic_space) Bonk_Schramm_extension_hyperbolic: "Gromov_hyperbolic_subset (deltaG(TYPE('a))) (UNIV::('a Bonk_Schramm_extension) set)"`.

## Findings

1. **Source correspondence: PASS.**
   - Lang defines δ-hyperbolicity in (1.3) as `d(w,x)+d(y,z) ≤ max{d(w,y)+d(x,z), d(x,y)+d(w,z)} + δ` for all `w,x,y,z`. This is an additive sum form with δ unhalved.
   - Proposition 1.3, first assertion: "Let X be a δ-hyperbolic metric space. Then E(X) is δ-hyperbolic as well."
   - Renaming Lang's `(w,x,y,z)` to the Lean `(x,z,y,w)` turns (1.3) into exactly `hX`: `dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + K`, with `K = δ`. The conclusion is the same inequality for `D` on `(f,g,h,j)` with the same renaming. So the node transfers Lang's inequality with the constant unchanged, as its Conventions section says.
   - Lang's `E(X)` consists of the extremal functions on `X` with the sup-norm distance. These are the minimal elements of Δ(X), equivalently `f(x) = sup_y (d(x,y) − f(y))`. The frozen `IsTightFunction`, i.e. `(∀ x y, dist x y ≤ f x + f y) ∧ ∀ x, (⨆ y, dist x y - f y) = f x`, encodes exactly this characterization. `D u v = ⨆ x, |u x - v x|` is the sup norm. By `tightMetricBounds` (accepted), the range is bounded above for tight `f, g`, so the `iSup` is the true supremum and not a junk value.
   - The Lean statement differs from the source in two harmless ways. It assumes `[Nonempty X]`, which Lang's E(X) construction implicitly needs and TightMetric requires. It allows any real `K`, not only `δ ≥ 0`. For `K < 0` the hypothesis already fails at `x = y = z = w`, so the generalization is harmless.
   - The AFP citation is labelled as an analogue: the AFP lemma uses the Bonk–Schramm extension, not the tight span. Its conclusion is that the extension stays hyperbolic with the same Isabelle deltaG parameter. That matches this node's role in the same-parameter geodesic extension. The citation is accurate as worded ("tight-span version of").

2. **Exact linked type: PASS.** The frozen statement at the freeze commit `ab267020d` (read with `git show ab267020d1dd:.../Frozen/Hyperbolic/TightFourPoint.lean`) is identical to the statement block in the node and to the provider's signature, apart from the `:= by sorry` changing to `:= GrassmannianYangyang.Library.Hyperbolic.tightFourPoint hX hf hg hh hj`. The manifest's `freeze-to-current` lists only "imports its provider" and "body links the provider". The fingerprint `n1:00000000325b4289` is the recorded value and equals the live value, according to the manifest's `fingerprints` check. I did not recompute it.

3. **Uses of the frozen inputs: PASS.**
   - The provider uses only these two properties of `IsTightFunction`, both through `tightMetricBounds`:
     - `hcross` is `((tightMetricBounds (X := X)).2.2 _ _ hu hv).2 r |>.2`. That is the second conjunct of the third component, `D f g ≤ r ↔ ∀ x y, dist x y - f x - g y ≤ r`, which is exactly the cross-coordinate criterion the node's Steps 1–2 cite.
     - The forward direction at `r = D u v` (`.mp le_rfl`) gives the four pointwise bounds `hfg`, `hhj`, `hfj`, `hgh`. The reverse direction is applied twice: once to `(f,h)` with `r = B − D g j`, and once inside it to `(g,j)` with `r = B − (dist x z − f x − h z)`. This matches Step 1.
   - I checked the arithmetic by hand. From `hX x y z w`, both branches satisfy `branch − Σ ≤` the corresponding sum of sup distances, where `Σ = f x + g y + h z + j w`. Hence `dist x z + dist y w − Σ ≤ B`. This rearranges to `dist y w − g y − j w ≤ B − (dist x z − f x − h z)`, then `D g j ≤ B − (dist x z − f x − h z)`, then `dist x z − f x − h z ≤ B − D g j`, then `D f h ≤ B − D g j`. The argument is correct and is Lang's proof (pp. 31–32) in sup form, without the ε. Lang's ε comes from approximating the sup norm by a single pair of points; the criterion removes the need for it.
   - TightMetric's criterion follows Lang's §3 (3.1)–(3.2). TightMetric is accepted, so I did not re-review it.

4. **Quadruple ordering: PASS.**
   - `productBound_iff_fourPoint` (FourPoint, accepted) produces `dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ`. That is exactly `hX` with `K = 2 * δ`.
   - The `hfour` hypothesis of `GrassmannianYangyang.Hyperbolic.Provider.sameDeltaExtensionOfTightSpan` (TightSpanAssembly) is `D f h + D g j ≤ max (D f g + D h j) (D f j + D g h) + 2 * δ`. That is exactly the conclusion with `K = 2 * δ`.
   - The consumer `Library/Hyperbolic/SameDeltaExtension.lean` calls `tightFourPoint ((productBound_iff_fourPoint δ hδ.1).mp hδ)` with no reordering.

5. **Provider: PASS.**
   - `GrassmannianYangyang.Library.Hyperbolic.tightFourPoint` is closed: it contains no `sorry`, `admit` or axiom (manifest `holes` PASS), and a `linarith` with `le_total` case split replaces a fragile tactic chain.
   - Its imports are `Frozen.Hyperbolic.TightFunction` (public), `Frozen.Hyperbolic.TightMetric` and `Mathlib.Tactic.Linarith`. These agree with `proof_inputs: [GE-X-morse-TightMetric]` and `statement_inputs: [GE-X-morse-TightFunction]`. The node's open-issue note correctly explains why FourPoint is not a proof input.
   - The API is minimal and sensible: the frozen theorem is a one-line delegation.

6. **Provider-after-freeze chronology: PASS.** I read `git log` for the node, the frozen module and the provider:
   - Statement review: `ede21867f` (2026-12-14 21:53:04 −0500, reviewer `ctx_14a975911418`, verdict pass).
   - Freeze: `ab267020d` (21:55:49).
   - Expansion: `3b9e16a9b` (21:59:30).
   - Provider first added in `146b08143` (22:44:42). This is the only commit that adds the file (`git log --diff-filter=A`), and `ab267020d` is an ancestor of it (`git merge-base --is-ancestor`).
   - Link and formalize: `62d76f1bb` (22:48:05).
   - So the provider postdates the freeze.

7. **Integration manifest: PASS.** `campaign/reviews/literature-integration-GE-X-morse-TightFourPoint.json` (schema `campaign-integration-manifest/v2`) has verdict `PASS`, `failed: []`, `conditional_on: {}` and `lean` state `proved`. The checks for node gates, fingerprints, importers (SameDeltaExtension fingerprint `n1:00000000a898db4e` unchanged), freeze-to-current, review chronology, import closure, provider chronology, file hashes, quality and linters, joint import, holes and config pins all pass. I reused it and did not repeat those checks.
   - Note (not a defect): the manifest's top-level `commit` is `4d5603f8f`, while its `file-hashes` were taken at `cfda0d3f8`. The relevant files are byte-identical across both and at the candidate (see "Reviewed objects").
   - Note (not a defect): `import-closure` reports that neither module is reachable from the root `GrassmannianYangyang`. The full build and axiom check (`remote_verify.py`) must cover them separately.

8. **Clarity: no findings.** The node's proof sections and Lean correspondence describe the actual provider accurately.

## Mechanical evidence I executed

- `campaign_ops.py receipt-hashes` on the candidate (above). After committing the report I ran it again on the report itself; the hash is in the deliveries.
- `pgrep -x lean | wc -l` returned 1 before the checker invocation.
- The checker, `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-19-tight-four-point-acceptance.md --import GrassmannianYangyang.Frozen.Hyperbolic.TightFourPoint GrassmannianYangyang.Library.Hyperbolic.TightFourPoint` with timeout 1800, run from `formalization_Yangyang/`. Its output is logged to `formalization_Yangyang/.lake/logs/lead19-tight-four-point-acceptance-checknames.log`. It exited 0 with `OK check-names: 1 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved`. A first run failed on three report names (the Isabelle file name, `deltaG`, and a shortened Lean name). I fixed those in this report only, before committing, and the rerun is the one quoted.

## Not checked

- I did not recompute fingerprints and did not run `--lean`, a full build or the axiom audit. I relied on the PASS manifest for these.
- I did not re-review the TightFunction and TightMetric statements; their statement and acceptance reviews stand. I did not review SameDeltaExtension beyond its call site.
- I read Lang's text through a Ghostscript text extraction of the arXiv v2 PDF. Some math symbols are garbled in that extraction, but the quoted inequalities are legible.
