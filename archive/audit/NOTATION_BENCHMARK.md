# When does a name earn its place?

The reader should be able to see the geometry in the statement and the operation in the proof. Keep a symbol when it helps the reader do either. Count the cost of learning it once and the benefit at each use. Treat the count as a prompt for editorial judgment.

## A comparison with a closely related paper

The reference is Marques, Neves and Song, [*Equidistribution of minimal hypersurfaces for generic metrics*](https://arxiv.org/pdf/1712.06238v2), arXiv:1712.06238v2, pp. 1–3 and 14–15. It poses the Grassmannian question and faces the same expository choice about weighted averages. The comparison below uses the original 14-page `paper/draft.pdf` (SHA-256 `37396aef8c725b7002803faced7f1b8e9cb2e99298e0bb58e2857f1a0b33a0c7`). It is a sample of named passages. Repeat the comparison on the final TeX before drawing conclusions about the revision.

**State the geometric average directly.** The two displays of the MNS Main Theorem both spell out the total volume of the first $q$ hypersurfaces. Neither introduces a separate name for that sum. A measure formulation follows on p. 3. Similarly, in Theorem 1.1 of our draft the reader can see that the upper integration limit and each summand in the denominator are the same length. Keep this visible. Adding $L_j$ and then a second name for the partial sum would send readers back through two definitions to see the weighting.

**Change notation when the mathematical task changes.** On pp. 14–15, MNS turn a geometric integral into an entry $X_{N,i}$ of a finite list. They then select, repeat and estimate list entries. This is the right point to name them. In our Proposition 5.3, the function $F_n(h)$ becomes the object of a convergence argument. Its benefit is clearest when comparing the same function at two metrics.

## Reproducible sample

Run `python3 audit/scripts/notation_cost.py` from the repository root. The script computes the arithmetic from transcribed formulas and manually verified uses. It does not claim to infer mathematical scope from TeX. The two hypothetical names are absent in the originals.

| Passage | Uses | Definition | Direct | Named | Direct / named |
|---|---:|---:|---:|---:|---:|
| MNS (1)–(2), hypothetical | 2 | 14 | 22 | 18 | 1.22 |
| Draft (1.2), hypothetical | 2 | 9 | 12 | 13 | 0.92 |
| MNS (13) to first bound on p. 15 | 4 | 23 | 90 | 45 | 2.00 |
| Draft (3.4) | 0 | 29 | 26 | 29 | 0.90 |
| Draft (5.5)–(5.7) | 5 | 14 | 43 | 42 | 1.02 |

- **MNS (1)–(2).** A hypothetical $S_q$ replacing the total volume twice saves four tokens across two pages. Retain the explicit denominators so each formula can be read on its own.
- **Draft (1.2).** A hypothetical $L_j=\ell_g(\gamma_j)$ adds one token over its two uses in the displayed statement. It also hides the metric. Keep the length explicit.
- **MNS (13) and the next page.** Count only unbarred $X$ from its definition through the first estimate bounding its absolute value. The four uses occur in (13), the sentence introducing the sequences, the assignment of a selected entry to $Y_j$, and the estimate. Include the changed indices $N(j),i(j)$ in both versions. The name halves the measured cost in this short span alone.
- **Draft (3.4).** The proof of Theorem 1.2 never refers again to the name $\mu_N$. The average itself must remain. A possible edit is to replace “Every weak subsequential limit of $\mu_N=\cdots$ belongs to …” by the following passage, retaining a display for the average.

  > Consider the length-weighted averages
  > $$
  > \frac{\sum_{j=1}^N \ell_g(\gamma_j)\,\eta_{\gamma_j}}
  >      {\sum_{j=1}^N \ell_g(\gamma_j)}.
  > $$
  > Each average is invariant under the geodesic flow and reversal. Its projection to the surface converges to normalized area by base equidistribution. Thus every weak subsequential limit satisfies all three conditions in (1.4) and equals $m_g$.

  Finish the compactness and pushforward argument. If a longer proof actually operates on these measures by name, reconsider the decision.
- **Draft (5.5)–(5.7).** Count the five calls of $F_n$ at $h,g_t,g_a,g,g_t$, respectively. The definition costs 14 tokens, the five calls cost 28, and the expanded expressions cost 43. Keep the name to make the equicontinuity argument readable.

## How to repeat the test

Compare two ways to write the same mathematics in the same passage. Count visible mathematical tokens only in the parts that change. The ratio is the direct cost divided by the cost with a name, including its definition. Values above one indicate shorter notation. This is a local length comparison. It measures neither Shannon information nor the difficulty of understanding a proof.

Count one token per variable, index, operator, number, visible delimiter or internal comma. Count a named operator such as $\operatorname{vol}$ as one, a fraction bar as one, and a differential $d$ as one. Ignore whitespace, TeX markup, typography and equation numbers. Charge an equals sign for a naming relation expressed in words. Use the same convention on both sides. For example $\ell_g(\gamma_j)$ costs six tokens and $L_j$ costs two. A definition adds nine. With two uses the comparison is $12/(9+4)$.

When removing only the left side of an equation, charge the right side on both sides of the comparison. When a definition can disappear entirely, charge it only to the named version. Count uses after the definition. Include index substitutions. Do not count a reused letter with a different meaning, or count the same savings twice for nested definitions. If expansion would change the argument, mark the comparison inapplicable and explain the object's role.

For a new sample, run `python3 audit/scripts/notation_cost.py path/to/passages.json` with an array of entries like the one below. Use `standalone` for a formula retained at the definition site in the direct version, as in (3.4).

```json
[
  {
    "label": "Theorem 1.1, hypothetical length alias",
    "definition": "L j = ℓ g ( γ j )",
    "uses": [["ℓ g ( γ j )", "L j"], ["ℓ g ( γ j )", "L j"]]
  }
]
```

## Read the revised paper without the ledger

For each borderline case, ask what the reader has to remember, where the definition is relative to its first use, and what geometric information disappears on substitution. Read the adjacent prose too. For instance, replace “reversal-invariant invariant probabilities” with “probability measures invariant under both the geodesic flow and reversal.” This improves clarity even though it uses more words.

Record actual decisions and source locations in `paper/NOTATION_AUDIT.md`. Keep review comments, counts and comparisons out of the paper. Give no overall score based on the sample.
