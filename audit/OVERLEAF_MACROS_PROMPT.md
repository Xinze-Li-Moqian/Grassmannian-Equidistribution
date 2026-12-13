# Unify mathematical typography in the statements-only Overleaf manuscript

Implement this change now in the existing local `overleaf/` project. The author will type the proofs by hand. Keep the project easy to read, edit and upload. Do not regenerate the working copy from the full paper.

## Typography chosen by the author

Create `overleaf/macros.tex`. Load it once from `overleaf/main.tex` after the AMS packages and before the document begins. Use the existing amsart fonts. Put these definitions in the macro file, checking for existing definitions first.

```latex
% Support and singular support, both upright mathematical operators.
\DeclareMathOperator{\supp}{supp}
\DeclareMathOperator{\singsupp}{sing\,supp}

% Each argument is a metric, possibly with its own decoration or index.
\newcommand{\Liouville}[1]{\mathcal{L}_{#1}}       % mass A_g on S_g M
\newcommand{\LiouvilleProb}[1]{\mathfrak{m}_{#1}} % probability on S_g M
\newcommand{\GrassmannianProb}[1]{\Lambda_{#1}}    % probability on G_1(M)
```

Move the existing operator declarations from the preamble into the same file, preserving names and output. In particular, move the existing declaration of `\supp` instead of declaring it twice. Use only ordinary ASCII letters in command names. No invisible characters. Group related commands with short English comments.

Use these measure commands consistently in the working manuscript. The intended visual changes are calligraphic capital L for the unnormalized measure and Fraktur lowercase m for its normalization. Keep the uppercase Greek Lambda for the pushforward. Review each occurrence by meaning, including differentials, nested arguments and other metrics. Never replace ordinary letters globally. Preserve the distinction between the current, the current map, the measure, and its probability normalization.

Check the following identities against the existing manuscript. They are typesetting tests, not a request to insert new equations.

```latex
d\Liouville{g}=dA_g\,\frac{d\theta}{2\pi}=A_g\,d\LiouvilleProb{g},
\qquad C_g=\mathcal C_g(\Liouville{g}).
\qquad \mathcal P_g=\{\LiouvilleProb{g}\}.
```

The last equality is a conclusion under the rigidity hypotheses. Preserve its scope. Check the first two identities in Section 4, the normalization and pushforward in Section 1, and the typography of the rigidity statements in Section 3.

## Keep the source economical

Read the six sections of `paper/` only to understand notation needed when proofs are added. Keep standard LaTeX for simple variables, indices, common operators and one-off expressions. For a frequently repeated structure whose arguments matter, a small semantic macro is appropriate, for example `\geoflow{g}{t}` for `\varphi_{t}^{g}`. Avoid synonyms for the same object. Do not redesign unrelated symbols or introduce additional mathematical abbreviations.

Preserve the author's text, all six sections, all existing labels, theorem and equation numbers, bibliographic entries and writing markers. Include no new proof text, hints, examples or empty proof environments. If the author has already written material, preserve it and limit edits to unambiguous notation changes. Keep the reference `paper/`, audit files, unrelated work and Git index untouched. Do not commit, push or upload to Overleaf.

## Check the result and deliver it

- Make a separate one-page notation sheet with source commands, rendered symbols, meanings and a few examples useful for handwriting the proofs. Include `\supp\mu`, `\singsupp F`, `\LiouvilleProb{\widehat g}`, and `\LiouvilleProb{h_j}`. Use the actual macro file to render the sheet. Keep the sheet and its source outside the manuscript and upload ZIP.
- Compile the working manuscript and inspect the rendered formulas for legibility, operator spacing, subscripts, line breaks and missing glyphs. Compare with the previous working PDF. Verify all 16 numbered items and the unnumbered local lemma remain, and that all original writing markers survive. Clear any new warnings and resolve broken references.
- Refresh `overleaf/main.pdf` and rebuild `grassmannian-overleaf.zip` at the repository root. Include `main.tex`, `macros.tex`, `references.tex` and all six section files, plus any essential author-added dependencies. Put `main.tex` at the ZIP root. Exclude reference material, build artifacts and the notation sheet.
- Unzip into a fresh directory and run `latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex` there. Do not rely on files outside the extracted project.
- Report briefly in Chinese with links to the macro source, notation sheet, preview PDF and upload ZIP. List the final commands for the three measures, support and singular support, and flag any unresolved issue.
