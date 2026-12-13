# Coordinator review of the math_orchestrator drafts 59d0375b9..704bdfd77

Coordinator (chat, Claude Opus 5.5 medium), 2026-12-13. Read-only source checks split over three built-in subagents
(disjoint node sets); every decision below is the coordinator's. External PDFs (Burrin, IPT, GR, RHW, Han, BLP) were not
opened, so page-level claims about them stay unchecked until the statement reviews.

## Adopted as they stand (16)
GE-S2-generator, GE-S3-C2, GE-S6-GB, GE-S5-variation, GE-S4-count, GE-S4-hyp, GE-S4-track, GE-P4.3,
GE-S3-iterate, GE-S3-scale, GE-L2.7, GE-L2.9, GE-S2-Fourier, GE-S2-gap, GE-S6-null, GE-S6-quotient.

## Adopted, with a small fix requested (3)
- GE-S6-inject: "Lemma 5.2 proof ... explicitly dispenses with positive curvature" claims more than paper 06:98-99,
  122-123, which only say the step "uses no curvature assumption". Reword as the authors' observation.
- GE-S6-spec: the child's "T>δ" is a project adaptation (enlarging T by shortening traced subintervals); label it so,
  not as Cor. 6.4.
- GE-L3-local: say that "minimize sgn(b)A on the circle when A'=δ" uses ∫δ=0 from GE-S3-action via GE-S3-trace.

## Returned (4)
- GE-L5.1: Conventions widen the scope to every piecewise C¹ competitor in the unoriented free homotopy class and to
  rectifiable competitors, while the Statement keeps the same-monodromy restriction; the extension is unlabelled and
  contradicts the open issue and the Lean status. Either make it a labelled project extension in the Statement (and fix
  the Lean status) or drop the sentence.
- GE-S5-continue: Conventions now specialise to the §5 hypothesis χ(M)<0, but front matter still says
  `variant: generalized`; set `variant: source`.
- GE-S4-Bonahon: the external node now carries an internal proof through GE-S4-domain / GE-S4-pair, while GE-S4-pair
  uses GE-S4-Bonahon (circular, undeclared). Move the bridge from Bonahon's tangent-line pairing to the paper's
  linked-endpoint convention (04-currents.tex:13-22) and the density step into GE-S4-domain/GE-S4-pair or a separate
  bridge node; keep the external node the cited statement only; remove the self-referential Conventions sentence; keep
  the open issue about registering its declaration as an open issue.
- GE-S1-nonpositive: the outline covers only nonorientable M (connected orientation cover, GE-L2.2). Add the orientable
  case (RHW then Han on M itself), per paper 01:110-111 "when necessary", and add the proposed GE-X-RHW and GE-X-Han to
  `proof_inputs` once they exist (or record them as proposed in Open issues).

## Noted for later
- overleaf 01-introduction.tex:1 and 06-conclusion.tex:1/9 do not contain the §6 special-case material; the
  704bdfd77 nodes rest on paper/sections only. Locators should cite paper/ for these.
- GE-X-blpExpansion uses BLP's sesquilinear pairing while GE-S2-Fourier uses a bilinear one; state the translation.
- GE-S2-WF-local's "no wavefront ⇒ analytic" has no source citation in the paper text.

# Second and third batches (2026-12-13, coordinator)

## External statements 0867198a1..61f6459bb
Checked by a read-only subagent against the paper's citing sentences and consumers (the cited PDFs are not in the repo,
so "checked PDF SHA" lines are unverified). Adopted (14): GE-X-contrerasOliveira, GE-X-blpSmoothProjection,
GE-X-blpExpansion, GE-T2.8, GE-T2.10, GE-X-swCriterion, GE-X-swOperator, GE-X-greenLine, GE-X-liStaffa,
GE-X-abbondandoloMajer, GE-X-morseTracking, GE-X-whitneyEmbedding, GE-X-whitneyApproximation, GE-S4-Bonahon; and the
consumer edits to GE-S4-pair, GE-S4-density, GE-S2-generator.
Returned (5):
- GE-X-primeReturnPerturbation: the registered predicate claims the smooth-neighbourhood statement while the cited
  Corollary 4.2 is C²; the bridge sits inside the external obligation. Keep the external node to the C² corollary; the
  smooth step becomes internal (the proposed GE-S5-smoothReturn, below). Tie β to γ; do not quote (32) from inside a
  proof as a cited fact; make the author name consistent with GE-S5-prime.
- GE-T2.11: mark the 3-jet reading inline in the Statement (the quote says k-jet); align the truncation locator with
  p. 768 as the paper says (02:150-151), or record the difference.
- GE-X-blpSzego: the predicate assumes only modes 0, ±1 smooth, stronger than (4.1); fix the predicate or move the gap
  out of the external statement; fix the locator (02:118-134 does not cite BLP's Szegő projector). Low priority: no
  consumer.
- GE-X-symplecticReturn: the cited text gives only that the linearized return is symplectic; move "P preserves this
  restriction" for the nonlinear map to project application (paper 03:233-234) or quote support.
- GE-S6-GB: Burrin Thm 6 may cover only oriented surfaces; record that, or state the oriented case and keep the descent
  to nonorientable surfaces as an internal step. Use K_g = scalarCurvature/2 consistently with GE-S6-Hopf.

## Doubt resolutions ce6edc6a2..53d0936c8
Adopted: the routes for GE-S5-move and GE-T1.4 (doubts filled; frozen statements unchanged). GE-S5-move proof_inputs
gain GE-S5-axis and GE-S2-cont. GE-S5-referenceLaw is not split out now (the selection lead may propose it).
GE-S5-smoothReturn (geodesics, consumer GE-S5-prime) is accepted in principle as the internal smooth-return helper; the
node is created when geodesics is staffed, replacing the GE-X-primeReturnPerturbation smooth claim.

## Revisions of the five returned externals, 28099d274..6e6aa0d14
Adopted. GE-X-primeReturnPerturbation is now the C² Corollary 4.2 only, the smooth step is internal (GE-S5-smoothReturn,
to be created with geodesics; then replace GE-S5-prime's edge). GE-T2.11 marks the 3-jet reading with p. 768.
GE-X-blpSzego keeps all-mode smoothness and moves the low-mode regularity out of the stub. GE-X-symplecticReturn keeps
only the cited linear statement; nonlinear preservation is project application. GE-S6-GB is orientation-free with the
Burrin Def. 11/14 and Thm 6 vs Thm 7 evidence and K_g = scalarCurvature/2.

# Fourth batch 021e731b6..4d9d084b7 (2026-12-13, successor coordinator)

## 021e731b6 adopted (GE-D2-return, GE-D2-KS, GE-D2-jet)
Read in full by the coordinator. GE-D2-return: the marked return germ (P,τ) on a regular transverse disk, multipliers as
eigenvalues of the complexified DP(0), and the nondegenerate / hyperbolic / elliptic / irrational-elliptic clauses match
overleaf/sections/02-preliminaries.tex:299-305; the iterate convention matches 338-345 (lifts with Φ or Φ²). GE-D2-KS:
the set-approach convention for Wˢ/Wᵘ and Γ=Δ in transversality match 307-316. GE-D2-jet: the Contreras p. 768 turn
normalisation (α=2πa, b=4πβ) is not checked against the PDF; it stays for the statement review. The orchestrator's claim
on GE-D2-return is released for the dynamics lead.

## 086c18e61..4d9d084b7 (12 commits, 29 nodes): decided
Read-only source checks by three built-in subagents (disjoint commit sets); spot checks by the coordinator (GE-D2-mode
inputs, GE-S3-gap lines 46-52). Every decision is the coordinator's. External PDFs not opened: those citations stay
unchecked until the statement reviews. No node is returned.

### Adopted as they stand (12)
GE-S3-realize, GE-S3-cluster, GE-S3-mark, GE-D4-push, GE-S4-first, GE-D5-conformal, GE-S5-prime, GE-S5-diagonal,
GE-S1-disk, and (after the earlier return, now satisfied in the file by 0f81a15a5) the orientable case of GE-S1-nonpositive
(its citation fix is below). GE-S5-prime's adopted helper mathematics (variation formula, Vandermonde independence) was
checked; Contreras-Paternain Lemma 4.3 stays unchecked (external).

### Adopted, with a fix requested (17), sent to the orchestrator
1. GE-D2-mode: add GE-D1-admissible to statement_inputs (no cycle).
2. GE-D2-wave: label the SW B.2 criterion-as-definition a project adaptation (sentence, or variant: project); agreement
   with Hormander's WF_A is GE-X-swCriterion. Cite paper/sections/02-preliminaries.tex:80 for the inverse transpose.
3. GE-S3-transverse: replace the last two sentences (u-levels belong to GE-S3-saturate/GE-S3-factor) by "In every
   neighborhood of each hit the arc contains points with y≠0. Thus distinct x_n≠0 accumulate at 0, with no uniform arc
   size or multiplier sign required."
4. GE-S3-gap: end the outline at "...by a countable exhaustion." (the pointwise bound is GE-S3-sign); cite 03:22-48.
5. GE-S3-hit: delete the leftover old outline paragraph; cite only 03:74-80.
6. GE-L3-local: "the metric jet in turns" -> "Contreras's cubic normal form in turns a+β|z|² (via GE-D2-jet)".
7. GE-S3-disk: "a positive power of the prime transverse return of the closed orbit through the cycle point".
8. GE-S3-open: delete the analytic-approximation sentence (GE-S3-approx); cite 03:267-304.
9. GE-D4-current: list GE-S4-hyp in statement_inputs (no cycle) or reword to "any auxiliary hyperbolic model (existence:
   GE-S4-hyp)".
10. GE-S4-sine: keep only the two Haar-coefficient sentences; move the ν̂_x / frame / full-area sentences to GE-S4-max or
    GE-S4-diff; cite 04:342-346.
11. GE-D5-class: move "multiplies the curve current by n" to GE-D4-curve (listing it here would be a cycle); replace "as in
    the current model" by "a fixed universal covering"; remove the duplicated "Write N for..." paragraph.
12. GE-S5-Fermi: the Statement says ε>0 but GE-S5-smoothReturn needs signed ε and sums of bumps. Widen to "every real ε,
    and for Σεⱼfⱼ with bumps χⱼ, K+Σεⱼχⱼ on the trace" and set variant: project (a statement change: needs its review).
13. GE-S5-self: dropping χ(M)<0 widens the source (05:3); set variant: generalized or add the sentence.
14. GE-S5-limit: cite 02:4-24; write g_* (or "r = g_* of 02:4").
15. GE-S1-nonpositive: cite "(project clarification of 'ergodic' in paper/sections/01-introduction.tex:107; RHW/Han
    unchecked (external))".
16. GE-S6-quotient: delete the last two sentences (GR quotient specification) and move them to GE-S6-spec, aligning its Open
    issues; cite 06:79-98. The one-ε expansivity with continuous surjection ρ is not Bowen-Walters: the statement review
    must confirm it word for word against GR Def 1.1.
17. GE-S1-approx: cite audit/CLOSING_LEMMA.md:49-54 and use radius 1/j (as the kept sentence and the source say).
    GE-S1-pullback: delete the "discard and reindex" sentence (belongs to GE-C1.2) and drop GE-S1-jet from proof_inputs.
    GE-S1-generic: cite 01:47-59; drop or label the 0..k-1 reindexing.

Claims: GE-S5-prime released; GE-D2-mode and GE-D2-wave stay with the orchestrator until fixes 1-2 land.
