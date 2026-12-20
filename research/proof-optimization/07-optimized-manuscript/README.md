# A $C^\infty$-closing lemma and equidistribution of closed geodesics on surfaces

These are local research drafts. The attribution of the base manuscript has been retained. Neither draft has been sent to the authors' remote project or to a journal.

* The proposed submission is [compact/main.pdf](compact/main.pdf). Its source starts at [compact/main.tex](compact/main.tex). It is independent of the other files in this package.
* The [full version](main.pdf) starts at [main.tex](main.tex). It adds length windows, simultaneous power weights, a more general fixed-metric criterion, angular laws, bounds in Wasserstein distance, the bounded-asymptote case and examples.
* The three companion texts in [supplements](supplements/) use results and section numbers of the full version. [Angles](supplements/angles.pdf) studies stability and sharpness, [distinct orbits](supplements/distinct.pdf) treats homoclinic excursions and simultaneous averages, and [periodic strips](supplements/strips.pdf) describes limits of long orbits. They have no assigned authors. The original source and research notes are preserved separately.

## Building the PDFs

Use a TeX Live installation with pdfLaTeX, latexmk, AMS packages, TikZ, microtype, Latin Modern and hyperref. Run from this directory.

~~~sh
latexmk -pdf -halt-on-error -interaction=nonstopmode -outdir=build main.tex
(cd compact && latexmk -pdf -halt-on-error -interaction=nonstopmode -outdir=build main.tex)
(cd supplements && latexmk -pdf -halt-on-error -interaction=nonstopmode -outdir=build angles.tex distinct.tex strips.tex)
~~~

The new PDFs appear in the three build directories. Both main versions have local bibliographies, macros and figure sources. No network access, shell escape, external figures, bibliography engine or Python generation step is required. The compact version is a snapshot. To modify it directly, edit a working copy of the compact directory. The research workspace also contains a regeneration script that overwrites the generated compact sources when deliberately invoked.

The green headings and text mark the generated parts of the Introduction as in the base manuscript. The drafts require author review. Their external geometric hypotheses and their formal coverage are documented separately in the research report.
