# Homoclinic returns near a hyperbolic closed orbit

These are alternative schematic plates for Proposition 4.2. A follows the orbit around a full tube. B enlarges a small angular sector immediately after each crossing of the section. The coordinates of p, q2, q1 and q are horizontally aligned in B(b) and B(c), to within the rounding of the drawing.

## Editing and compiling

- Run `python3 plates.py` from this directory with Python 3.10 or later and pdfLaTeX on PATH. Python requires only the standard library. TeX requires standalone, lmodern, graphicx, amsmath, amssymb and TikZ. Use `python3 plates.py B` to regenerate only B.
- Change the chart, palette, mesh or depth tests in model.py. Edit views, labels, cuts and panel layouts in plates.py. The small PDF writer and TeX wrapper template live in vector.py. The two *-caption.tex files are independent inputs.
- The generated *-geometry.pdf files contain transparent vector paths and shadings. The *-figure.tex files overlay real TeX labels in a TikZ picture. These pairs are included so that `pdflatex A.tex` and `pdflatex B.tex` also work without Python. Running the generator overwrites the wrappers and label overlays.
- For publication, the figure alone can be typeset by inputting A-figure.tex or B-figure.tex with the matching geometry PDF on the graphics path. Put the caption in the paper's own caption command. The standalone wrapper includes a caption for review.
- A 2850 px proof can be reproduced with `pdftoppm -scale-to 2850 -singlefile -png A.pdf A`.

## Geometry and scope

Use phase t modulo one and transverse coordinates (u,v), stable and unstable respectively. These drawing variables are unrelated to the invariant distribution in the proof. The reference HTML motivated the use of a bent annulus, an upright collar and a decaying spiral. Both plates use one revised analytic chart. Its precise embedding is in world().

The local model has t'=1, u'=-k u, v'=k v with k=-log(rho) and rho=0.46. Thus Gamma is u=v=0. The blue sheet is v=0 and the local red sheet is u=0. The transverse arrows show the action on normal directions. Only the arrows tangent to Gamma and H indicate flow. This models positive multipliers. Negative multipliers can yield alternating sides on the section.

For the returning sheet use lifted time T, phase t=T modulo one and u=d(T)=1.48 rho^T with v free. The sheet is locally invariant away from its cropped boundaries. Its intersection with v=0 is an incoming spiral H. The past excursion and its attachment to the outgoing unstable sheet are outside this local model. No particular metric or global geodesic flow is reconstructed. The displayed widths are clipping windows, not material boundaries.

At H the two tangent planes are spanned respectively by (partial_t, partial_u) and (partial_t - k d partial_u, partial_v). They span the ambient space and share exactly the flow line. The sheet never reaches u=0 at finite time. At the same phase, different turns have distinct values d(T). In the drawn domain |v|<=1 and -.83<=u<=1.84, the cylindrical radius is positive, |r_v|<=.59 and |z_u|<.35. Equal positions at fixed phase would imply |Delta u|<=.59 |Delta v| and |Delta v|<=.35 |Delta u|. Thus the chart is nonsingular and injective, including near the inner rim. Crossings caused by the projection need not be intersections in space.

Sigma has phase zero. In panel (c) the analytic chart is x=u(1+.17v+.11v^2), y=v. Its positive multiplier preserves the order of all returned arcs and fixes the stable axis pointwise. It sends the local unstable trace to x=0 (dashed) and the orbit crossings to (d(n),0). The small section sketch includes later crossings beyond those drawn in (b). Open circles and arrows on the arc through q illustrate the same argument at each q_n. For y nonzero the factor y^m can be divided out, and continuity gives B(x_n,0)=0.
