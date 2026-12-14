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

The editions evolve independently. The [manuscript crosswalk](formalization/INFRASTRUCTURE.md#manuscript-crosswalk)
identifies differences between the working draft and the reference edition.

## Lean formalization

Both developments share [one Lake project](formalization/README.md). The default
[strict library](formalization/GrassmannianEquidistribution/) proves results
including Lemma 3.3 without placeholders. [Yangyang Li's development](formalization/GrassmannianYangyang/)
uses the same library to derive [Theorem 1.1](blueprint/nodes/GE-T1.1.md)
and [the smooth closing lemma](blueprint/nodes/GE-C1.2.md) from literature
assumptions. These results still depend on `sorry`. The joint audit reports
the assumptions used by each main result.

Use the [mathematical index](formalization/INFRASTRUCTURE.md) to look up a
manuscript result and its hypotheses, or the [library inventory](formalization/INVENTORY.md)
to find a Lean module. With [elan](https://github.com/leanprover/elan) installed,
run these commands from the repository root.

```sh
cd formalization
lake exe cache get
lake build
lake test
lake build ExternalInputs GrassmannianYangyang
lake env lean scripts/AuditCombined.lean
```

The [Lean project guide](formalization/README.md) covers pinned dependencies,
individual imports and additional checks.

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
