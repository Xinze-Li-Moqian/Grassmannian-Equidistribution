# Statement review: jacobi remaining theorem statements (GE-L2.3, GE-L2.4, GE-S2-covector, GE-L2.5)

- Reviewer: Dispatch `ctx_8de5ed8c76db`, Task `task_db369c2ec527`, Orca session `orca_session_id:14894483-28d3-4a59-a52e-93d9efe513d3` (environment handle `structworker_565eee5a-6a97-4012-9edc-8a060a153988`; no `term_` handle is set, so the verdict lines use the Dispatch id).
- Agent/model/effort: claude / claude-opus-5-5 / medium, role reviewer, stage statement. I authored nothing in the jacobi package.
- Assigning lead: Run `run:run_ddd112c20fc9` (provenance task_4932eea95e05, ctx_ecf3b2e00f26). Copy to the intake `dispatch:ctx_6b3063b291d6` (fallback: paper coordinator `run:run_cef001381d97`).
- Date: 2026-12-13. Scope: statement only. No proof verdict.
- Candidate: `b327dfe4e3940885075ef888f0ab36e5729f9fc9` on formalize-thm11. `git status` shows no working-tree change to any reviewed file below.

## Hashes of reviewed blobs

Computed by `campaign_ops.py receipt-hashes --commit b327dfe4e3940885075ef888f0ab36e5729f9fc9 ...`:

```
sha256 258336be0ecc6430f6dc11e14103a5c9104ab45de721ebc57469d9bce3226dfb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IndexCriterion.lean
sha256 b5fbaee71eabde3a71eb2a1d87311730831292d961d12aa4e9f63a1493aa691b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.lean
sha256 c5dea77dc1f40f51dbcbe44a5a37337bd6b00294064d34ac083241efc3731af6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CovectorTransport.lean
sha256 e64ca4bfea6619133595da6f7bd32ba574f041b905ac0b07e5e231b97beac0a7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/JacobiCotangentTransport.lean
sha256 9f8300fb3b525ad925d93531a97659c9f1ca1c9b6e0c026ad712c533a033b671  blueprint/nodes/GE-L2.3.md
sha256 c5b208a9a14969162bb6f412234c3fe9988fa4fbb12ce17d137a667a8ac2985c  blueprint/nodes/GE-L2.4.md
sha256 7a76c6a744c3590d7f7aa546ad497715bd51a4c561d6cd10f6d5fc5e8fe627ae  blueprint/nodes/GE-S2-covector.md
sha256 7d17165e96d2bc345f0a9629b7da78f5f1c16832d23112209e3ad5335110098d  blueprint/nodes/GE-L2.5.md
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
```

The node hashes match the brief's prefixes.

## Mechanical evidence (executed)

- From the formalization_Yangyang directory: `python3 .../check_blueprint.py --root ../blueprint --no-build --review <ID>` for each of the four IDs. All exited 0 with `[statement checked]`. Logs: `formalization_Yangyang/.lake/logs/jacobi/rv-<ID>-review.log`. Each is byte-identical (`diff -q`, exit 0) to the lead's `index-criterion-`, `positive-jacobi-`, `covector-` and `jacobi-transport-review-final.log`. No print contains `⋯` and none has a printer failure or fallback marker. The only operation flagged is divByZero in GE-L2.4.
- The `--review` print hides instance arguments, so it does not show which topology GE-L2.3 uses. I ran a targeted probe: a run_cmd command that prints, with `pp.explicit`, only the `TopologicalSpace` argument of each `nhds` and `IsOpen` occurrence in the type of `indexCriterion`. It printed no proof terms. Command: `lake env lean $TMPDIR/rv/Probe.lean`, exit 0. Log: `formalization_Yangyang/.lake/logs/jacobi/rv-topology-probe.log`. Result:
  - The persistence `nhds` uses `instTopologicalSpaceProd (chartC2Topology …) (instTopologicalSpaceSubtype …)`: the chart C² topology on metrics times the subspace topology on the unit sphere.
  - `IsOpen {g | ¬NoConjugatePoints g}` uses `chartCInftyTopology` (scoped instance of the TauCeti MetricCInfty scope).
  - The two `IsOpen` on `{z | conjugate g z}` use the subtype topology of `UnitSphere g`.
- `check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/jacobi-remaining-theorem-statements.md`: `OK check-names: 1 file(s), 13 distinct name(s), 13 found in sources, 0 by Lean probe, 0 unresolved`.
- No shared rebuild. No proof experiment.

## Finding-by-finding comparison

### GE-L2.3: Index criterion (`GrassmannianYangyang.indexCriterion`)

Source (overleaf 02-preliminaries.tex:90-97): γ has conjugate points iff it admits a negative compactly supported index variation. A negative value I(b,b)<0 persists for the same b under small changes of (x,v) and small C² changes of g, using radial identification. Directions with conjugate points form an open invariant set, and 𝒞 is open.

1. **Equivalence.** `∀ g z, HasConjugatePoints g (π ∘ φ_t z) ↔ ∃ b, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0`.
   - The tests are real, smooth and compactly supported, which matches C_c^∞(ℝ).
   - `normalIndex` (frozen GE-D2-index) is ∫((b')² − (scal_g/2)(γ_z(t)) b²) dt over all of ℝ. That is the source's (eq:index) with K_g = scal/2 on a surface.
   - `HasConjugatePoints` (GE-D1-jacobi) is a nonzero Jacobi field on the full line vanishing at two distinct times.
   - Matches.
2. **Persistence.** For smooth compactly supported b with `normalIndex g z b < 0`, `∀ᶠ p in 𝓝 (g, z), normalIndex p.1 (radial g p.1 p.2) b < 0`.
   - The topology is chart C² on the metric factor (probe confirmed) times the topology of `UnitSphere g`.
   - Nearby directions of the original sphere are carried to the new sphere by the radial homeomorphism (GE-D2-radial). The test b is the same.
   - This is exactly "same b, small changes of (x,v), small C² changes of g, using radial identification". Matches.
   - Every source conjunct is present.
3. **Open invariant set.**
   - `IsOpen {z | conjugate g z}` holds in the subspace topology of the sphere.
   - `conjugate g (φ_t z) ↔ conjugate g z` holds for every real t.
   - "Invariant" is read as flow invariance, which is what the source's argument (translation of tests) gives. Matches.
4. **𝒞 open.** `IsOpen {g | ¬NoConjugatePoints g}` in `chartCInftyTopology`.
   - GE-D1-region defines 𝒞 as the complement of 𝒩 in the smooth topology. The introduction (overleaf 01-introduction.tex:5, 70) puts the C^∞ topology on Met^∞(M) and sets 𝒞 = Met^∞(M) ∖ 𝒩.
   - The probe confirms the C^∞ instance. This topology is consistent with the frozen GE-S2-closed, which opens the same scope.
   - Matches.
5. **Ambient hypotheses.** finrank B = 2, a compact T2 smooth manifold, second countable, connected, and a Borel measurable structure. All are satisfiable and implied by the Conventions (closed connected surface). No orientation is assumed, which matches "The preceding statements require no orientation".

Verdict GE-L2.3: **PASS**.

### GE-L2.4: Positive Jacobi solutions (`GrassmannianYangyang.positiveJacobiSolutions`)

Source (overleaf 02-preliminaries.tex:100-109): a positive solution j of the normal Jacobi equation along γ on all of ℝ gives I_γ(b,b)=∫ j² ((b/j)')² for b ∈ C_c^∞. In particular, a geodesic with conjugate points admits no such solution.

1. **Hypotheses.**
   - `ContDiff ℝ 2 j`: the minimal regularity for a classical solution.
   - `∀ t, 0 < j t`: strict positivity on the full line.
   - `∀ t, deriv (deriv j) t = -(g.scalarCurvature (π φ_t z) / 2) * j t`: this is j'' + K j = 0 with K = K_g∘γ and K_g = scal/2. It is the same curvature expression that `normalIndex` uses.
2. **Identity.** For every smooth compactly supported b, `normalIndex g z b = ∫ t, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2`.
   - This is the exact equation (eq:positive-jacobi).
   - **Division convention:** the checker flags `x / 0 = 0`. Because j > 0 everywhere, `b s / j s` never divides by zero, so the convention is never used and the quotient is the real quotient.
   - Both integrands are continuous and compactly supported, so the Bochner convention of returning 0 for a non-integrable function is not triggered either.
3. **Exclusion.** `¬HasConjugatePoints g (π ∘ φ_t z)`: "a geodesic with conjugate points admits no such solution", stated in contrapositive form. Matches.

Verdict GE-L2.4: **PASS**.

### GE-S2-covector: Transported covectors (`GrassmannianYangyang.covectorTransport`)

Source (paper 02-preliminaries.tex:78-87; overleaf 120-129): ξ_t = ((D_zφ_t)^{-1})^*ξ and j(t)=ξ_t(V). Pairing with W differentiates to pairing with [X,W]. Hence j' = −ξ_t(H) and j'' = −K_g(γ_z(t)) j. If ξ≠0 annihilates X, then j and j' do not vanish together.

1. **Setting.**
   - `letI` installs g's Riemannian bundle, so `AngularFrame o ∞`, `X`, `H` and `gaussianCurvature` all refer to g.
   - o is an arbitrary orientation. If M is not orientable the statement is vacuous, which matches the Conventions' "Assume M oriented".
2. **Charts.**
   - c is any angular chart with z ∈ c.source.
   - d : ℝ → AngularFrame is any family with orbit t ∈ (d t).source for **every** t ∈ ℝ, so the chosen family covers the entire orbit.
   - Such c and d exist by the frozen GE-S2-frame (clause 1), so the statement is not vacuous on oriented M.
3. **Transport.** `pairing a t v = ξ (fderiv (y ↦ c.chart (φ_{-t} (a.chart.symm y))) (a.chart (orbit t)) v)`.
   - This is the derivative of the **actual negative-time map** φ_{-t} = φ_t^{-1}, read between the smooth angular charts a at z_t and c at z.
   - So pairing a t v = ξ((D_zφ_t)^{-1} w), where w is the vector with coordinates v. This is exactly ξ_t(w).
   - The chart c fixes the coordinates at z, so an arbitrary ξ : (B×ℝ)→L ℝ represents an **arbitrary covector** in T*_z(S_gM).
4. **Pairing with a local vector field.**
   - For every t and every W : B×ℝ → B×ℝ that is C^∞ at y = a.chart(orbit t), with a = d t fixed, the statement gives `HasDerivAt (s ↦ pairing a s (W (a.chart (orbit s)))) (pairing a t (lieBracket ℝ (a.X e) W y)) t`.
   - Mathlib's `lieBracket V W x = DW(x)(V x) − DV(x)(W x)` is the convention [A,B]f = A(Bf) − B(Af). So this is d/dt ξ_t(W(z_t)) = ξ_t([X,W](z_t)).
   - W is required to be smooth only at the point y, which makes it smooth near y. This is a harmless generalization of "smooth field".
   - Because a.source is open, the times s involved stay in the chart near t. Matches.
5. **j and its derivatives.**
   - `j t = pairing (d t) t (0,1)`. By the frozen GE-S2-frame, V is the constant coordinate field (0,1) in every angular chart and is preserved by transitions, so j(t) = ξ_t(V(z_t)) does not depend on the chart.
   - `HasDerivAt j (−pairing (d t) t (H_{d t}(…))) t` gives j' = −ξ_t(H). The sign agrees with [X,V] = −[V,X] = −H.
   - `ContDiff ℝ 2 j` holds.
   - `deriv (deriv j) t = −gaussianCurvature (orbit t).val.proj * j t` is j'' = −K_g(πz_t) j. Here `gaussianCurvature` is the Levi-Civita scalar curvature over 2.
   - All match.
6. **Nonvanishing.** `ξ ≠ 0 → ξ(c.X e (c.chart e z)) = 0 → ∀ t, j t = 0 → deriv j t ≠ 0`.
   - This says "(j, j') never vanishes if ξ≠0 and ξ(X(z))=0".
   - X_c in chart c is the geodesic generator by the frozen GE-S2-frame (HasDerivAt of the orbit equals X). Matches.

Verdict GE-S2-covector: **PASS**.

### GE-L2.5: Cotangent transport (`GrassmannianYangyang.jacobiCotangentTransport`)

Source (overleaf 02-preliminaries.tex:120-136; paper 03-conjugate-points.tex:52-58).

1. **First clause.** It has the same setting, charts and `pairing` as GE-S2-covector, with ξ now universally quantified inside. For **every** ξ it gives:
   - j' = −ξ_t(H);
   - j ∈ C²;
   - j'' = −K_g(πz_t) j, which is the normal Jacobi equation along γ_{x,v} with K_g = scal/2, as in GE-D2-index;
   - if ξ≠0 and ξ(X_z)=0, then j and j' have no common zero.

   These are all the conclusions of the first paragraph of the lemma, and the arbitrary-covector clauses match the source. The transport is again the derivative of the actual φ_{-t} between angular charts, and d covers the entire orbit.
2. **Local first integral, hypotheses.**
   - U is open and contains orbit t for every t ∈ ℝ: "an open neighbourhood of the orbit".
   - h : S_gM → ℝ is real-valued.
   - For every q ∈ U and every angular chart a containing q, `h ∘ a.chart.symm` is C^∞ at a.chart q, and its derivative annihilates X_a there. That is, h is smooth on U and Xh = 0 on U.
   - Angular charts cover U (GE-S2-frame), so this is the source hypothesis.
   - Smoothness is required only on U, not globally. This weakens the hypothesis, is still true, and is what the paper uses in §3 (h = Im F near the orbit).
3. **Local first integral, conclusion.**
   - ξ := −fderiv (h ∘ c.chart.symm) (c.chart z) is −dh_{(x,v)} in chart c coordinates.
   - The conclusion is `∀ t, j ξ t = −fderiv (h ∘ (d t).chart.symm) ((d t).chart (orbit t)) (0,1)`, which is j(t) = −(Vh)(φ_t(x,v)). The sign is preserved.
   - Together with clause 1, applied to this ξ, "gives the solution" holds. Matches.

Verdict GE-L2.5: **PASS**.

## Cross-node observations (non-blocking, no change requested)

- **N1 (API, curvature spelling).** GE-L2.4 and `normalIndex` write the curvature as `g.scalarCurvature x / 2`. GE-S2-covector and GE-L2.5 write `Surface.gaussianCurvature 𝓘(ℝ,B) x` under `letI RiemannianBundle := ⟨g.toRiemannianMetric⟩`.
  - The two are the same quantity by definition: TauCeti `ContMDiffRiemannianMetric.scalarCurvature_def` holds by `rfl` and gives the Levi-Civita scalar curvature under the same `letI`, and `gaussianCurvature` is defined as that over 2.
  - The consumer GE-S3-J, which feeds L2.5's j into L2.4, will need this one-step bridge. This is not a source mismatch.
- **N2 (printer).** The `--review` print omits instance arguments, including the `letI` topology and the Riemannian-bundle instance. I resolved the topology question with the targeted probe above. The Riemannian-bundle instance was judged from the Lean source of the four statement files, whose hashes are listed above.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-L2.3 | PASS |
| GE-L2.4 | PASS |
| GE-S2-covector | PASS |
| GE-L2.5 | PASS |

Canonical freezes, fingerprints and status changes are left to the paper coordinator.

## Not checked

- No proof verdict. I did not check the provability of the GE-X-morseIndex conditional.
- I did not re-verify the inputs' frozen or accepted statements (GE-D2-index, GE-D1-*, GE-S2-frame and the others) beyond reading their Lean definitions where this review needed them.
- I did not run `check_blueprint.py --lean` and did not compute fingerprints.
- I did not compare against `paper/main.pdf` page images; the comparison used the overleaf and paper `.tex` sources.
- I did not rerun `--check-print` separately; the `--review` runs include the typed print and passed.
