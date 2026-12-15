# Revision notes

## Correction to the audit, 12 December 2026

**E1 withdrawn. Claim I-c verified.** This correction supersedes the earlier audit, ledger, dependency and novelty entries on draft [12] and the deletion proposed in R6. The word search missed the formula $f(q,p)=f(q,-p)$. Immediately after Theorem 1.2, [Liu–Liu v3, pp. 3–4](https://arxiv.org/pdf/2206.15152v3#page=3) observe that their (1.1) for 1-currents admits smooth tests even in the unit covector for generic symmetric Finsler metrics. Their Riemannian Theorem 1.4 tests functions on the base. Section 1.1 explains why genericity in the larger space does not settle the Riemannian question. The original audit files are intact.

## Scope and page concordance

The source was the 14-page [draft](draft.pdf) at `df8574f66b876c7ec3fac5e660bafdcc293049d7` (SHA-256 `37396aef8c725b7002803faced7f1b8e9cb2e99298e0bb58e2857f1a0b33a0c7`). The checkout contained no manuscript TeX. The [revision](main.pdf) keeps the title, all six sections, the numbering through Remark 6.2 and the quantifiers of Theorems 1.1–1.3. The draft supplied no author line. The new introduction illustrates the angular law on a disk and explains the two open sets before outlining the proofs. The [notation audit](NOTATION_AUDIT.md) covers the final editorial pass.

| Draft pages | Revision pages | Material checked against the rendered draft |
|---|---|---|
| 1–2 | 1–3 | Abstract, introduction, comparisons, Theorems 1.1–1.3 and (1.1)–(1.6) |
| 3–4 | 3–6 | Strategy, index form, Fourier transport, dynamics and (2.1)–(2.8) |
| 4–6 | 6–9 | Lemma 3.1 through Proposition 3.4, (3.1)–(3.3) |
| 6–7 | 9–10 | Proposition 3.5, proof of Theorem 1.2 and (3.4) |
| 7–9 | 11–13 | Currents, orientation cover, Lemmas 4.1–4.2 and (4.1)–(4.8) |
| 9–10 | 14–15 | Proposition 4.3 and (4.9)–(4.13) |
| 10–12 | 15–18 | Lemmas 5.1–5.2, continuation and variation, Proposition 5.3, (5.1)–(5.9), Theorem 1.3 for negative Euler characteristic |
| 12–13 | 18–19 | Completion of Theorem 1.3, Theorem 1.1, no-focal-points argument, Corollary 6.1, Remark 6.2 |
| 13–14 | 19–20 | References |

## Proof revisions and source checks

- **R1, G1, M11.** I integrated [G1](G1.md) after comparing both G1 reports. [Contreras, pp. 763–764, 768–770](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=4) gives the smooth endpoint in Theorem C(i). The definition of $\mathcal G_0$ supplies the jet conditions on all multiples and transversality including equal orbits. The proof on p. 770 addresses the prescribed orbit. Part (ii) alone would give a hyperbolic set of unspecified location. The unnumbered lemma on pp. 5–6 proves accumulation at the specified point by a rescaled iterate estimate, disk exactness and a crossing with trace greater than two. This keeps the fixed negative test from Corollary 3.2.
- **Proposition 3.5.** [Contreras–Oliveira v2, p. 2, Theorem A](https://arxiv.org/pdf/2205.14848v2#page=2) gives homoclinic existence at the smooth metric. Kupka–Smale (ii) gives transversality. The proof checks the actual orientation lift, including periods $T,2T$ and distinct lifts of one orbit. Only hyperbolicity, the strict test and the crossing must persist. A basic smooth neighborhood controls finitely many derivatives. We approximate downstairs at that order using [Whitney, §8, Theorems 1 and 2(a),(d), p. 654](https://people.math.osu.edu/davis.12/courses/6701/whitney36.pdf#page=11). Equal weights on the two sheets give descent. No finite-regularity genericity transfer is used.
- **R2, M3–M4.** [Strohmaier–Witten v2](https://arxiv.org/pdf/2302.02709v2) §2.3, Propositions B.2 and D.2 and the unnumbered Appendix C rules justify the analytic criteria. Lemma 3.3 constructs the angular cutoffs, explains the fixed base cutoff and uses covariance under analytic time maps. Proposition 3.4 uses pointwise invariance on the analytic saturation, an analytic stable curve and (2.8). [Abbondandolo–Majer, Theorem 3.1 and §§2–3](https://arxiv.org/pdf/math/0506292v2#page=10) supplies the stable curve and the sequence construction used for persistence.
- **R3, M1–M2.** Both endpoint equations and frame changes are explicit. Lemma 3.1 identifies the Abel limit in distributions and on smaller support gaps before taking the angular derivative. See [Bohr–Lefeuvre–Paternain v3](https://arxiv.org/pdf/2301.07391v3), Corollaries 4.2–4.3 and, for the sphere, Lemma 2.2 and the curvature-independent step in the proof of Lemma 5.2.
- **R4–R5, M5–M7.** Section 4 uses [Bonahon, Propositions 4.4–4.5](https://www.math.mcgill.ca/pprzytyc/ends.pdf) for individual weighted classes and intersection. It gives the two-sheet factors, joint endpoint continuity by uniform [Morse tracking](https://arxiv.org/pdf/1810.04579), and the crossing criterion by [ray divergence, published Proposition A.1](https://link.springer.com/article/10.1007/s00574-025-00463-6). The cutoff denominator in (4.6) is controlled on the relevant lines. Relative to [Constantine, §4](https://arxiv.org/pdf/1507.04970v1), the current has factor $2/\pi$. Ordered pairs of unoriented lines give two contributions per self-crossing. Proposition 4.3 checks uniqueness of lifted short crossings, four orientation weights, chart margins, kernel mass $1+O(\varepsilon^2)$ and differentiation for measurable angular coefficients.
- **M9–M10.** Lemma 5.2 relabels differing traces and treats iterates and antiperiodic normal Jacobi coefficients. Equation (2.1) allows bounded finite masses. Section 5 continues each class separately, differentiates on a neighborhood of the closed parameter ball, proves uniform convergence and uses the constant test in the diagonal selection. The category argument selects distinct images at one metric. [Hopf, p. 47, indexed scan](https://pmc.ncbi.nlm.nih.gov/articles/PMC1062913/pdf/pnas01535-0027.pdf) supplies the equality case in §6. Theorem 1.1 retains cumulative length weighting.
- **R6–R7.** See E1 above. Section 1.1 distinguishes the [MNS question](https://arxiv.org/pdf/1712.06238v2#page=3), [varying anisotropies](https://arxiv.org/pdf/2610.18599v2#page=3), [generic contact forms](https://arxiv.org/pdf/1812.01869v2) and [periodic directions](https://doi.org/10.1017/etds.2024.86). It relates [Conjecture 3](https://akatok.s3.amazonaws.com/pub/AKCMP1991.pdf#page=3) to [Han, Theorem 1.1](https://arxiv.org/pdf/2611.18817v1) and [Rodriguez Hertz–Rodriguez Hertz–Wu, Theorem 1.1](https://arxiv.org/pdf/2610.27697v2), and explains the role of reversal here.
- **R8, M8.** The separate deduction in §6 uses [Gelfert–Ruggiero v2](https://arxiv.org/pdf/1703.07455v2), §§3–4, Theorem 5.1 and §6.1, Corollary 6.4. It accounts for transition times in specification, periodic lifts in interval fibers, nullity of the parallel vectors in the countable strips and disintegration. The main proofs are independent of this deduction.

## Bibliography and limits of verification

**R9.** The table translates draft reference numbers to the keys and numbers in [the new bibliography](references.tex).

| Draft | Final | Draft | Final |
|---|---|---|---|
| 1 | Removed Anosov as [5] covers all iterates | 9 | `Hopf` [14] |
| 2 | `BLP` [2] | 10 | `Irie` [16] |
| 3 | `Bonahon` [3], 1986 in place of 1988 | 11 | `LiStaffa` [18] |
| 4 | `CKMS` [6] | 12 | `LiuLiu` [19] |
| 5 | `Constantine` [4] | 13 | `MR` [20] |
| 6 | `CO` [7] | 14 | `MNS` [21] |
| 7 | `GR` [10] | 15 | `SW` [23] |
| 8 | `Han` [13] | 16 | `Whitney` [24] |

Additions are `AbbondandoloMajer` [1], `Contreras` [5], `DeRosaHalavati` [8], `Flaminio` [9], `Morse` [11], `Green1954` [12], `Hormander` [15], `KKW` [17] and `RHW` [22]. [7] uses the [published title and pagination](https://link.springer.com/article/10.1007/s10884-024-10349-8) and locates the theorem in v2. [3] cites the English translation of Chapters IV–VI. French titles in [3] and [9] are rendered in English.

- [Li–Staffa v3, Theorem 1.1](https://arxiv.org/pdf/2205.13694v3#page=1) applies to closed 2-manifolds without an orientability restriction. The AMS full text was inaccessible. The [publisher record via Crossref](https://api.crossref.org/works/10.1090/tran/9028) identifies the issue in its URL. The page range was checked against [Oberwolfach Report 28/2024, p. 1590](https://publications.mfo.de/bitstream/handle/mfo/4223/OWR_2024_28.pdf?isAllowed=y&sequence=1#page=28) and [this journal bibliography, entry 8](https://www.aimsciences.org/article/doi/10.3934/jmd.2026006).
- The original Flaminio and Green articles were unavailable. The historical attributions rely on [BLP, §1.2](https://arxiv.org/pdf/2301.07391v3#page=5) and [Sutton, Theorem 1.2](https://arxiv.org/pdf/math/0302072) for Flaminio and the published Proposition A.1 of [20] for Green. The Hörmander book preview was limited. The locator 8.5.6′ comes through [23], Appendix D. I omitted other unconfirmed theorem numbers.

I found no unresolved step requiring a conditional main theorem. This first manuscript awaits author and referee review.

## Build and comparison

Run `cd paper && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex`. TeX Live 2026, pdfTeX 1.40.29 and latexmk 4.87 produced 20 pages. A clean directory starting with only `main.tex`, `references.tex` and the six section files produced an identical PDF in the paired builds. Extracted text and all page renders matched. I inspected every page, including unnumbered arguments and formulas. Both final logs were clean, including font, box and reference checks. All 23 fonts are embedded.

Checked 16 numbered results, the unnumbered local lemma, 40 numbered and 32 unnumbered displays, 71 unique labels, 100 internal references and 51 citations using all 24 bibliography keys. The proof of Theorem 1.2 ends on p. 10, the two parts of Theorem 1.3 meet on p. 18, and Theorem 1.1 is proved on p. 18.
