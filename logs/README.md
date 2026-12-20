# Verification record for the two pinned-distance questions

The checks below were run by the contributor. Independent mathematical review of this edition is pending. Reproduction from a clean clone is described in [lean/README.md](../lean/README.md).

## Version 2

- [Build transcript](build.txt) records the initial compilation and the successful resumed Lake build of Audit and CheckBoth. We used the existing mathlib cache, compiled 103 of the 150 upstream modules afresh and reused 47 from our earlier build of the same pinned sources. We compared all 150 Lean object files byte for byte to that build. All 150 Lake dependency hashes and output records also agreed. All four local modules were compiled for this edition. Lake reports module migration warnings.
- [Statement and axiom audit](axioms.txt) gives the definitions, the full type of JSP530.erdos654 and the axioms for the five audited theorems. [CheckBoth](both.txt) checks both projections as well as the conjunction. Its open Classical namespace displays Classical.choice as choice. Both direct file checks use Lean’s warningAsError option.
- [Kernel replay](v2-replay.txt) covers the four local modules. [Upstream replay](upstream-replay.txt) records the earlier stock Lean kernel check of all 150 Conjectures modules together with the upstream MissionMatch statement check. MissionMatch is an extra test outside the import graph of this repository. The two replays are separate. [verify.sh](../lean/verify.sh) gives the command to replay all 154 modules in a single invocation.
- [Import and source check](index.txt) covers the project import graph, the declaration links in the [proof map](../paper/ProofMap.md), and the bundled upstream checksums. [Typesetting record](typeset.txt) covers the conversion of the source manuscript and the PDF build. The [finite tests](../checks/results.txt) are supplemental.

## Original proof

[Original commit](https://github.com/dawncx0825/JSP000530-pinned-distances/commit/e7559d3627fb463f04a0e6512f8bba6fe07f7ebd) · [Axiom output](original-axioms.txt) · [Local kernel replay](original-replay.txt)

Axes.lean, Solution.lean and Audit.lean are byte-identical across both versions. The last zero in each original replay log is the process exit code. The standalone CheckBoth module and the in-tree copy of the upstream sources were added in version 2.
