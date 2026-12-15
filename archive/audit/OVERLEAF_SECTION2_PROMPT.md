# Reorganize Section 2 of the author's working manuscript

Implement the reorganization in the existing local `overleaf/` project now. The author is writing the proofs by hand. The goal is to define reusable objects once, give reusable results precise labels, and let the proofs cite exactly what they use.

## Scope and preservation

Inspect the working tree, index and live sources first. Read `overleaf/main.tex`, `macros.tex`, all six sections and `references.tex`. Consult the complete `paper/` edition for mathematical scope and locators only. Keep that edition, the audits and the Git index untouched. Save a private pre-edit copy of the working sources for comparison. Do not regenerate the working copy from the reference or an older ZIP.

Edit principally `overleaf/sections/02-preliminaries.tex` and `03-conjugate-points.tex`. Make only necessary changes to references, cross-references and the separate notation sheet. Preserve the author's mathematical arguments, including unfinished passages and work added since this instruction. Move existing arguments intact where indicated, with minimal grammar and variable changes. Never replace a handwritten proof by a placeholder. Do not import proofs from the reference paper, invent missing arguments, complete unfinished proofs or add proof sketches. You may write precise definitions, conventions, formulas, mathematical statements, attributions and short transitions. Reserve missing in-house proofs for the author with one searchable source comment per proof. No empty proof environments, visible placeholders, or audit terminology in the PDF.

## Section 2. Preliminaries

Keep `sec:preliminaries` and the six-section project structure. Use exactly the following five subsections within the existing Section 2 file. These should be concise mathematical preliminaries in English. Include only inputs the manuscript uses. Preserve existing semantic labels when possible. Give independent results that later proofs invoke their own labels. Use the existing theorem environments and counters. Avoid turning every identity into a lemma.

### 2.1 Invariant measures and disintegration — sec:measures

- Refer to the definition of $\mathcal P_g$ in Section 1 and its existing labels `eq:conditions`, `eq:flow-invariance`, `eq:reversal-invariance` and `eq:area-projection`. Preserve (1.4a)–(1.4c) and the Liouville macros. Do not repeat the definition.
- Move the general disintegration formula from the author's Lemma 3.1 to this subsection. Give it `eq:disintegration`. Use the conditional probabilities on the actual fibers and express them in angular coordinates only in local frames. State the almost-everywhere qualification and how reversal acts on the conditionals. Keep the specific zero-mass argument in Lemma 3.1.
- Retain radial identification under variation of the metric. State weak-limit invariance and a compactness and closed graph lemma for the admissible probabilities. Include the equal-weight lift to the orientation double cover with its normalization and pushforward. Preserve the existing writing sites.

### 2.2 Geodesic flow and Jacobi fields — sec:jacobi

- Retain the complete geodesic $\gamma_{x,v}$, conjugate points, parallel normal, normal Jacobi equation and index form `eq:index`. On oriented surfaces introduce $X,V,H=[V,X]$ with the bracket signs used in the reference. Keep clear which facts work without orientability.
- State the index criterion for conjugate points, persistence of a strict negative compactly supported variation, and the positive-solution identity `eq:positive-jacobi`. Make the exclusion of a global positive normal Jacobi solution directly citable.
- Give the transport calculation shared by Lemmas 3.1 and 3.3 a single reusable statement. For a covector transported by the inverse-transpose differential of the flow, evaluation on $V$ solves the normal Jacobi equation. Include the nontriviality condition for a nonzero covector annihilating $X$. Record the specialization $j(t)=-(Vh)(\geoflow{g}{t}(x,v))$ when $h$ is smooth with $Xh=0$ in a neighborhood of the orbit. Do not assume the globally defined distribution is smooth everywhere.

### 2.3 Fiberwise Fourier analysis — sec:fourier

- Work on an oriented surface. Define the modes $\Omega_k$, the coefficients in a local oriented orthonormal frame and the convention for viewing measures as scalar distributions relative to `\LiouvilleProb{g}`. State the raising and lowering formulas for $\eta_\pm=(X\mp iH)/2$, their mapping properties and the equation for $(Xu)_k$ under `eq:fourier`.
- Relocate the author's existing Fourier calculations from Lemma 3.1. Retain the unit mass, coefficient bound, odd-mode cancellation by reversal and distributional convergence argument, with the relevant references to (1.4a)–(1.4c). Preserve the distinction between a local coefficient and the corresponding global mode.
- Package the positive-frequency construction as a labeled lemma, for example `lem:positive-modes`. For a real distribution $u$ with $Xu=0$, $u_0=1$ and $u_1=0$, set $F=1+2\sum_{k\ge1}u_k$. State $\operatorname{Re}F=u$, $XF=0$, $F_0=1$ and $F_1=0$. Preserve the author's proof by separation of strictly positive and strictly negative modes. Real-valuedness gives $u_{-1}=0$. Use the existing bounded-coefficient convergence argument only for the measure specialization. If generalizing the proof would require new work, state and prove only the admissible-measure version using the author's existing text. Do not silently assume arbitrary distribution coefficients are bounded.
- Give the radial Herglotz formula for $0<r<1$ and the Abel limit in distributions, with a label for later use. State uniform convergence of the kernel and its angular derivatives on compact subarcs separated from the support. Keep the specific cotangent integral, its sign estimate and their application to the orbit in Lemma 3.1 for the author to write.

### 2.4 Regularity of invariant distributions — sec:regularity

- Introduce singular support concisely. State the smooth regularity input from `\cite[Corollary~4.2]{BLP}` once, with the exact hypotheses and a reusable internal label. Clearly attribute this external result. It concerns singular support, not ordinary support. Keep its application to the chosen geodesic in Section 3.
- Separately collect the analytic wavefront conventions, analytic covariance, characteristic-set inclusion, the criterion for analyticity and the unique continuation input actually used by Lemma 3.3 and Proposition 3.4. Preserve the sign convention and the connectedness hypothesis. State only facts justified by the cited sources. Leave the manuscript's analytic rigidity arguments and conclusions in Section 3.

### 2.5 Generic dynamics and homoclinic orbits — sec:dynamics

- Give the needed return map and orbit terminology, transverse homoclinic definition, the precise smooth genericity input from Contreras and the homoclinic existence result of Contreras–Oliveira. Distinguish transversality from existence, keep all iterate and orientation hypotheses, and distinguish properties of a prescribed lifted metric from genericity upstairs. Preserve the author's writing sites for any necessary deductions.
- Move the existing unnumbered local lemma “Hyperbolic cycles near an elliptic point” together with its proof marker and any existing author text to Section 3 immediately before Proposition 3.5 (`prop:density`). Keep the lemma unnumbered so Proposition 3.5 retains its number. Use its descriptive name for references. Keep geodesic currents in Section 4.

## Reconnect the working proof of Lemma 3.1

The current proof includes the support argument, product neighborhood, disintegration, angular gap, Fourier construction, proof of $XF=0$ and application of BLP. Check for newer material before editing. Keep the contradiction, the author's orbit argument and the calculation of the common gap in place. Cite the relocated disintegration at its point of use. Replace only the transferred Fourier derivation with a short invocation of the new lemma that explicitly identifies $F$ for this $\mu$. Cite the regularity result in §2.4 and retain the reasoning giving smoothness near the orbit. When necessary, shrink the product chart around the chosen orbit point to stay in the smooth locus. Preserve the original almost-everywhere qualification. Do not continue the proof beyond the author's last sentence. Leave a source-only continuation marker there. Never duplicate a moved argument in both sections.

## Acceptance checks

- Compare the pre-edit and final sources. Account for each moved author-written passage and all remaining proof sites. Check the six sections, five new subsections, existing theorem numbers including 1.1–1.3 and 3.1–3.5, labels, equation references and the single relocated local lemma. Allow automatic renumbering within Section 2. Use semantic references throughout.
- Keep `(x,v)`, `\gamma_{x,v}`, `\geoflow{g}{t}`, the chosen typography, AMS layout and blue links. Activate needed bibliography entries in `overleaf/references.tex` without duplicates. Verify any new attribution against the original or explicitly flag what remains unchecked. Do not present a manuscript-specific deduction as a quotation from an external theorem.
- Build and inspect the rendered pages. Resolve missing glyphs, overfull displays, duplicate labels, undefined citations and broken links. Refresh `overleaf/main.pdf` and `grassmannian-overleaf.zip` with the current self-contained working sources. Put `main.tex` at the ZIP root and exclude PDFs, reference material and build files. Verify in a fresh extraction with `latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex`.
- Return a concise report in Chinese with a map of the five subsections, the exact LaTeX labels the author can cite in Lemma 3.1, where to resume handwriting, any missing author proofs or citation checks, and paths to the PDF and ZIP. Do not commit, push, upload or change a live Overleaf project.
