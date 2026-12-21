[Recorded module changes](lean/module-edits.json) list additional explicit Mathlib imports and helper definitions made public where their values or types appear in public declarations. The integrity check reverses these edits and the standard header transformation, then compares the original hashes.

Original contributions in this verification edition are licensed under Apache-2.0. Third-party code and text retain the licenses and notices below. All 150 Lean dependency modules have new module, import and visibility headers.

# Contributions and source record

Xiru An ([dawncx0825](https://github.com/dawncx0825)) prepared the combined proof and submission with OpenAI Codex. The [initial proof commit](https://github.com/dawncx0825/JSP000530-pinned-distances/commit/e7559d3627fb463f04a0e6512f8bba6fe07f7ebd) contains the same `Axes.lean`, `Solution.lean` and `Audit.lean` as version 2. This edition includes a separate statement check and the complete text and Lean sources of the mean-gap dependency.

## Mathematical sources

- [Erdős, 1987, p. 168](https://www.renyi.hu/~p_erdos/1987-27.pdf#page=2), display (3) and the paragraph after (4), and the [two current questions](https://www.erdosproblems.com/654). The eventual statements follow [Formal Conjectures, parts.i and parts.ii](https://github.com/google-deepmind/formal-conjectures/blob/ecc6eb8fff91580c0a16ad135adae1d1323b2c35/FormalConjectures/ErdosProblems/654.lean). The proof imports no conjecture placeholders.
- [Feng et al., arXiv:2601.22401v3, Remark 3.1 and Theorem 3](https://arxiv.org/pdf/2601.22401v3) report Aletheia’s counterexample for multiples of four. [PR 348](https://github.com/TheJustinSunPrize/awards/pull/348) records an earlier even/odd formalization by ketianzhang1-lang. The local proof handles arbitrary sizes, including different axis populations and unpaired endpoints.
- [Solved Conjectures, November 2026](https://github.com/1337isnot1337/solved-conjectures/pull/968) proves the mean gap under arbitrary collinearities. The project [credits the WadeDavis research session with Codex](https://github.com/1337isnot1337/solved-conjectures/tree/3456562bf6997ea7fb9ecf439e1670c872ece665/results/erdos-general-position-pinned-distances). Its [December 2 formalization](https://github.com/1337isnot1337/solved-conjectures/pull/1249) already proves the second answer. This repository derives the density and quadratic defect from that theorem and combines the two answers.

## Reproduced material

The following works come from [1337isnot1337/solved-conjectures at 3456562bf6997ea7fb9ecf439e1670c872ece665](https://github.com/1337isnot1337/solved-conjectures/tree/3456562bf6997ea7fb9ecf439e1670c872ece665). Copyright © 2026 Repository contributors. The [MIT license](paper/sources/LICENSE) applies to this reproduced material.

- [150 Lean files with updated module headers](lean/Conjectures/) match, after reversing the import and visibility edits, the `source_sha256` entries of the [upstream receipt](https://github.com/1337isnot1337/solved-conjectures/blob/3456562bf6997ea7fb9ecf439e1670c872ece665/results/erdos-general-position-pinned-distances/verification/complete/receipt.json). The [crossing lemma](lean/Conjectures/ErdosPinnedDistanceIncidenceCrossing.lean) retains the upstream acknowledgment of Hongjin He, the original revision and the full Apache 2.0 license.
- [The complete upstream manuscript](paper/sources/ARBITRARY-COLLINEARITIES.md) matches the [original file](https://github.com/1337isnot1337/solved-conjectures/blob/3456562bf6997ea7fb9ecf439e1670c872ece665/results/erdos-general-position-pinned-distances/ARBITRARY-COLLINEARITIES.md). [Part II](paper/MeanGap.tex) is generated for print. The conversion changes markup, breaks long displays, removes HTML anchors and resolves relative links to the pinned source revision. The credit on p. 6 distinguishes the reproduced text from Part I.
- [Local checksum list](lean/upstream.sha256) and [verification script](lean/prepare.py) cover these files and their license. No upstream proof binaries are distributed.

The selected formalization is the combined statement in `JSP530.erdos654`. Neither the two original answers nor the imported library is claimed as a new discovery by the submitter. No independent referee report for this combined edition is claimed.
