# A C∞-Closing Lemma and Equidistribution for Geodesic Flows on Surfaces

[Read the paper](paper/main.pdf) · [Working draft](overleaf/main.pdf) · [Lean formalization](formalization/README.md) · [Revision notes](paper/REVISION_NOTES.md)

The paper studies where closed geodesics go and which directions they follow.
For a generic smooth metric on a closed connected surface, it gives a sequence
of closed geodesics whose unoriented tangent lines, weighted by arclength,
equidistribute with respect to Liouville measure. The surface may be nonorientable.

## Manuscripts

| Edition | Files | How to use it |
| --- | --- | --- |
| Reference edition | [PDF](paper/main.pdf) · [LaTeX](paper/main.tex) | Read the full proofs here. The interactive reader follows this edition. |
| Overleaf working draft | [PDF](overleaf/main.pdf) · [LaTeX](overleaf/main.tex) | Use this draft for editing and for the manuscript labels in the Lean project. |
| Yangyang Li’s draft | [main.tex](handwritten_paper_Yangyang/main.tex) · [Original folder](handwritten_paper_Yangyang/) | The folder preserves Yangyang’s draft and a separate AI-generated manuscript under their original filenames. |

The editions evolve independently. The [statement review](docs/lean/MATHEMATICAL_REVIEW.md)
explains how the Lean statements relate to the unit tangent bundle formulation.

## Lean formalization

The [Grassmannian library](formalization/README.md) is the sole active Lean project.
Start with [the four statements](formalization/Grassmannian/Theorems/Statements.lean)
and their [proofs](formalization/Grassmannian/Theorems/Main.lean).
All four proofs are conditional. The [nine open inputs](docs/lean/OBLIGATIONS.md)
are grouped by mathematical problem and linked to their exact Lean declarations.

From the repository root, with the pinned Lean toolchain and packages installed, run

~~~sh
cd formalization
lake build
python3 ../tools/lean/verify.py --no-build
~~~

The [dependency map](docs/lean/DEPENDENCIES.md), [migration record](docs/lean/MIGRATION.md)
and [verification report](docs/lean/VERIFICATION.md) describe the mathematical organization,
earlier developments and reproducible checks.

## Interactive reader

The CloK reader links statements to proofs, cited passages and bibliography
entries. From the repository root, install the dependencies and start the reader.

```sh
npm --prefix reader install
npm --prefix reader run dev
```

Open [the reader](http://localhost:3011/). This copy of the CloK-Website
network reader comes from commit `9e78166` (2026-12-11). It includes the
[compiled network](reader/.compiled/) and the [Astrolabe package](reader/vendor/).

After editing the reference edition in `paper/`, rebuild the network from the repository root.

```sh
python3 source/build_data.py
npm --prefix reader run network
```

The [extractor](source/build_data.py) reads the LaTeX into [data.json](source/data.json).
The second command generates the [vault](vault/) and compiles it for the [reader](reader/).
Edits to the Overleaf and Yangyang drafts do not affect this network.

## Review history and supporting material

The [original audit](audit/AUDIT.md) and [claim ledger](audit/CLAIM_LEDGER.md)
refer to the [14-page draft](paper/draft.pdf). Consult the
[revision notes](paper/REVISION_NOTES.md) for subsequent changes, including
the proof of Proposition 3.5. The [dependency review](audit/DEPENDENCIES.md)
records checks of external results.

The archive contains [background notes](archive/notes/),
[interactive illustrations](archive/interactive/) and [previous exports](archive/exports/).
