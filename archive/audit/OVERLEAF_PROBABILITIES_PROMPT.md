# Give the three conditions defining admissible probabilities individual references

Implement this editorial change in the current local `overleaf/` manuscript. Read the live sources first. The author is writing Lemma 3.1 by hand. Preserve that work, all other author text and every insertion marker. Do not generate or complete proofs. Keep the full reference edition in `paper/`, the audit files and the Git index unchanged.

## Definition and numbering

In Section 1, immediately after introducing the flow, reversal and projection and just before Theorem 1.2, give the definition of $\mathcal P_g$ for **every** smooth metric, independently of any genericity assumption. Move the three conditions out of Theorem 1.2. Use a named definition with upright body text. Let the equations carry the numbering so the theorem counter stays unchanged. In the preamble, if needed, add the following after the other theorem declarations, restoring the previous style afterward.

```tex
\theoremstyle{definition}
\newtheorem*{definition}{Definition}
\theoremstyle{remark}
```

Use the following block. Keep the names visible next to the formulas. Preserve the parent label for all three conditions and give each row its own clickable reference.

```tex
\begin{definition}[Admissible probabilities]
For $g\in\Met^\infty(M)$, let $\mathcal P_g$ denote the set of
Borel probability measures $\mu$ on $S_gM$ satisfying the following
three conditions.
\begin{subequations}\label{eq:conditions}
\begin{align}
  \text{Geodesic flow invariance}\qquad
    & (\geoflow{g}{t})_*\mu=\mu \quad (t\in\mathbb R),
      \label{eq:flow-invariance}\\
  \text{Reversal invariance}\qquad
    & R_*\mu=\mu,
      \label{eq:reversal-invariance}\\
  \text{Normalized area projection}\qquad
    & \pi_*\mu=\frac{dA_g}{A_g}.
      \label{eq:area-projection}
\end{align}
\end{subequations}
\end{definition}
```

Keep the entire definition together on the page where practical. Use automatic numbering. The expected references are (1.4), (1.4a), (1.4b) and (1.4c). Do not use manual tags or hard-coded numbers in the article.

## Update the uses

- Retain the label and all quantifiers of Theorem 1.2. Express the uniqueness assertion as $\mathcal P_g=\{\LiouvilleProb{g}\}$ for every metric in the stated residual subset of $\mathcal C$. Use inline math or an unnumbered display. Preserve the consequence for every base-equidistributed sequence. Keep (1.5) and (1.6) unchanged.
- Remove the duplicate definition at the start of Section 2. Preserve the full radial-identification sentence, and all other material.
- In the author's opening of the proof of Lemma 3.1, cite the flow condition at the exact point where it is used. The preferred replacement for the sentence about support is

```tex
By geodesic flow invariance~\eqref{eq:flow-invariance},
$\supp\mu$ is invariant under $\geoflow{g}{t}$ for every
$t\in\mathbb R$. Hence
```

  Keep the author's displayed conclusion and remaining proof. If the local version has evolved, make only the equivalent citation edit. Do not add another proof paragraph.
- Check all six sections for existing calls to these hypotheses. Cite individual conditions only when actually invoked, and use `\eqref{eq:conditions}` for the group. Keep statements about arbitrary finite measures distinct. In particular, $\pi_*\nu=dA_g$ in Section 4 is unnormalized and must not be identified with the third condition. Never infer membership in $\mathcal P_g$ from invariance alone.
- Update the standalone `notation-sheet.tex` to show the three English names and their source labels for quick lookup while typing. Keep the sheet to one page and outside the manuscript ZIP.

## Verify

Build the manuscript and notation sheet, inspect the rendered definition, and confirm from the auxiliary labels that Theorems 1.1–1.3, Lemma 3.1 and the surrounding equations retain their numbers. Check the parent and each child reference, the existing blue link style, page breaks, overflow and unresolved references. Verify the diff against the pre-edit working copy. Refresh the local PDFs and `grassmannian-overleaf.zip` with the current working sources only, including `macros.tex` and the six sections. Keep `main.tex` at the root of the ZIP. Extract into a fresh directory and run `latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex` there.

Report in Chinese with the three copyable reference commands, the revised sentence in Lemma 3.1, paths to the deliverables and any unresolved issues. Do not commit, push, upload or overwrite an online project.
