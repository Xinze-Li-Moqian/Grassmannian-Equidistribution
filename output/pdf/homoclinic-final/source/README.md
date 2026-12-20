# Figure 3

The paper inputs homoclinic.tex using TikZ. The three panels share one local model in turns t, stable coordinate u and unstable coordinate v. These drawing variables are independent of the distribution in the proof. The two local sheets are v=0 and u=0. The incoming sheet has u=1.48(0.46)^t with lifted t. Its intersection with v=0 is the incoming part of a single homoclinic orbit. Successive turns meet the section at distinct values of u. The distant excursion is omitted.

For a standalone preview, run pdflatex proof.tex. For a fresh projection, edit model.py (chart and visibility), plates.py (views, curves and labels) or vector.py (TikZ export), then run python3 plates.py with Python 3.10 or later. This replaces homoclinic.tex. The manuscript needs only that TeX file.
