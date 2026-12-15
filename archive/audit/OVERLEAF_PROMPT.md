# Prepare a statements-only Overleaf manuscript for the author

Work in the current grassmannian-equidistribution checkout. Execute the task through a clean build and a tested ZIP archive. The author will write the proofs by hand, starting with Lemma 3.1. The existing full paper is the reference for this work. This instruction supersedes the earlier full-manuscript writing prompt for this task.

## Protect the reference and the author's future work

Inspect the working tree and index before editing. Keep the current `paper/` directory in place as the complete reference edition. Existing tools and notes refer to its paths, and some files may already be staged. Add only a short `paper/REFERENCE.md` identifying this role and pointing to `../overleaf/main.tex` for the author's working copy. Preserve every pre-existing file there byte for byte, including untracked files, both PDFs, the six section sources, the bibliography and the audit notes. Do not compile in that directory. Check the original file hashes at the end.

Create an independent sibling directory `overleaf/`. Work from the current full `paper/main.tex` and its inputs, not the older 14-page PDF. Do not edit the reference manuscript, audit reports, site, reader or Git index. Do not commit, push, upload or open an Overleaf project. If this task has already been run, preserve all author-written material. Never regenerate over an existing working copy. Build a separate candidate under a fresh name in that case.

## What the author should see

Produce a conventional English amsart article with the existing title, preamble, six numbered sections and shared theorem counters. Retain the existing section filenames in `overleaf/sections/` and use ordinary editable LaTeX with relative inputs. Keep `main.tex` at the project root. Omit the abstract, literature survey, motivation, proof outlines, discussion and acknowledgments. Do not invent author metadata. Retain only the following material.

- All 16 numbered items, with their original environments, numbers and semantic labels. Preserve the exact mathematical statements of Theorems 1.1–1.3, the five results 3.1–3.5, the three results 4.1–4.3, the three results 5.1–5.3 and Corollary 6.1. Keep Remark 6.2 as the concise mathematical observation about the flat torus, omitting the construction and subsequent discussion.
- The unnumbered local lemma “Hyperbolic cycles near an elliptic point” in Section 2, including its hypotheses. Keep it unnumbered.
- Only definitions, standing assumptions, conventions and formulas required to read those statements independently. Check especially the three sets of metrics in (1.3), normalized versus unnormalized measures, the conditions defining the class of invariant probabilities, conjugate directions, the current and its normalization, and any restrictions on Euler characteristic or orientation introduced outside the environments. Preserve any needed citations. Avoid extra aliases and do not add new results.
- Preserve the formulas inside statements and the labels of retained displays. Allow automatic equation renumbering when proof displays disappear. Resolve all references without dummy equations or hard-coded counters. Keep the complete editable bibliography in `overleaf/references.tex` for later use. Leave its input commented out if no citations remain. Otherwise typeset only the cited entries and keep unused entries as source comments for later restoration.

## Leave room to write, without printing placeholders

Read all six files. Remove every argument, including derivations in prose, case reductions, explanations after statements, demonstrations inside remarks and passages outside proof environments. Check Sections 2, 4, 5 and 6 especially carefully. Do not store proofs in comments, hidden environments, switches, auxiliary files or the ZIP. Do not include proof sketches, hints, outlines, TODO boxes, empty proof environments, QED symbols or blank pages.

At each original proof site leave a single searchable source comment and a blank line. For example, immediately after the statement of Lemma 3.1 in `sections/03-conjugate-points.tex`, use

```tex
% WRITE HERE — Proof of Lemma 3.1 (lem:support).

```

Use the same convention for the unnumbered local lemma. Keep the deferred proof of Theorem 1.2 at the end of Section 3. Keep the two original sites for Theorem 1.3 in Sections 5 and 6, labelled by scope. Keep the proof of Theorem 1.1 in Section 6. Do not duplicate those placeholders after the statements in Section 1. Preserve insertion points for essential unnumbered arguments with short neutral source comments only. Avoid empty subsection headings. Give Section 6 a short neutral title that fits its remaining statements.

## Deliver and verify

1. Deliver the eight editable source files in `overleaf/`, a compiled preview at `overleaf/main.pdf`, and `grassmannian-overleaf.zip` in the repository root. Keep build auxiliaries outside the working copy.
2. Package only `main.tex`, `references.tex` and the six `sections/*.tex` files. The ZIP must open directly to `main.tex` with no enclosing folder. No reference files, PDFs, Markdown, symlinks or machine-specific paths.
3. Extract the ZIP into an empty temporary directory. Run `latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex` there. Check for unresolved citations or references, duplicate labels, missing glyphs and overfull boxes. Inspect the rendered PDF and use that clean build for the preview.
4. Compare statements, labels, hypotheses and numbering with the full reference. Verify 16 numbered items plus the unnumbered local lemma. Read the retained prose and inspect the ZIP source for leaked proof material. Check that the 17 original proof sites each have a writing marker, including both parts of Theorem 1.3. Verify that adding a temporary proof environment at the Lemma 3.1 comment in a disposable copy compiles normally. Keep the delivered version empty of proofs.
5. Report briefly in Chinese with the reference directory, upload ZIP, preview PDF, exact first writing location for Lemma 3.1, verification results and any remaining limitations. End the task there. Leave the mathematical writing to the author.
