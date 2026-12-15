# Use explicit position and velocity throughout the working manuscript

Apply this change now to the existing local `overleaf/` manuscript and the separate `notation-sheet.tex`. Read all six sections, the preamble and macros, including any new writing since the previous task. This is a global notation edit. Preserve the author's material, including every proof already started. Do not regenerate the manuscript, write missing proofs, or fill any insertion markers. Keep the complete reference edition in `paper/` unchanged.

## Convention

Write a point of the unit tangent bundle as $(x,v)\in S_gM$, with $x\in M$ and $v\in T_xM$, $|v|_g=1$. Use this convention wherever a symbol denotes the entire position–velocity pair. Keep $v$ for the velocity alone. Use the existing `\geoflow{g}{t}` macro and write the geodesic as `\gamma_{x,v}`. No new macro or alias for a pair.

- In the introduction, state once that throughout the paper $M$ is a closed connected smooth surface, not necessarily orientable. Define $S_gM$ at first use and keep the distinction between $(x,v)$ and $(x,[v])$. Keep the main theorem self-contained. Retain all stronger local hypotheses such as orientation, real analyticity and restrictions on Euler characteristic.
- In Section 2, write radial identification as $(x,v)\mapsto(x,v/|v|_g)$. Define the complete unit-speed geodesic by $\gamma_{x,v}(t)=\pi(\geoflow{g}{t}(x,v))$ with $\gamma_{x,v}(0)=x$ and $\dot\gamma_{x,v}(0)=v$. State that it has conjugate points if it admits a nonzero Jacobi field vanishing at two distinct times. Neither time needs to be zero. Retain the definition for a metric.
- Replace the statement of Lemma 3.1 with the following. Preserve its label and the material immediately after the lemma.

```tex
\begin{lemma}\label{lem:support}
For every $g\in\Met^\infty(M)$ and every $\mu\in\mathcal P_g$,
\[
  \{(x,v)\in S_gM : \gamma_{x,v}\text{ has conjugate points}\}
  \subseteq \supp\mu.
\]
\end{lemma}
```

- If the author has started this proof, update only the notation and necessary grammar. Use $\geoflow{g}{t}(x,v)$ for the point at time $t$. A product neighborhood around that point is centered over $\gamma_{x,v}(t)$, which may differ from $x$. In the same scope use $y\in U$ and $\mu_y$ for a varying base point and its conditional measure. Keep the common angular interval independent of $y$ in a fixed chart. Use $(x_t,v_t)$ only if repeated use warrants defining it. If no proof is present, leave the marker alone.
- In Lemma 3.3, the base point of a cotangent vector is itself a point of $S_gM$. Write the wavefront inclusion as below, retaining the existing equation environment and label.

```tex
\WF_A(u)\subseteq
\bigl\{((x,v),\xi)\in T^*(S_gM)\setminus 0 :
  \xi(X_{(x,v)})=0,\ \xi(V_{(x,v)})>0\bigr\}.
```

- Check all other sections, including flow differentials, vector field evaluation, periodic unit vectors and integrals. For example, in Lemma 4.2 write $\int_{S_gM}|v|_h\,d\Liouville{g}(x,v)$. Preserve free and bound variables and avoid collisions. Elsewhere $x$ may remain a dummy variable if no initial position is fixed in that scope. Do not change $\gamma_j$ indexing a sequence, $\gamma$ denoting an arbitrary curve, or $z$ used as a complex coordinate, a disk coordinate or another unrelated variable. Inspect meaning rather than running a literal global replacement.
- Update the one-page notation sheet with the pair, the initial-data geodesic and flow evaluation. Consolidate existing rows as needed. Keep the selected measure typography, operator names, labels and numbering intact.

## Verify and deliver

Inspect the diff and search the working sources and notation sheet for leftover shorthand. Check every remaining occurrence by meaning. Preserve all original author content, proof markers and mathematical hypotheses. Compile both PDFs, inspect the changed formulas and resolve typesetting or reference problems. Regenerate `grassmannian-overleaf.zip` from the working sources only, including `macros.tex` with `main.tex` at the ZIP root. Extract it into a clean directory and verify with `latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex`.

Do not touch the Git index, commit, push, upload, or overwrite an online project. Report the changed locations and build status briefly in Chinese. Include a short paste-ready notation patch for any already-written opening of Lemma 3.1 that exists only online. Do not supply new proof steps.
