# Verifying both parts of Erdős 654

The proof target is [JSP530.erdos654](Solution.lean#L94). It conjoins the negative near-one statement and the strict positive one-third improvement. The input is a finite subset of Euclidean two-space. A four-element cospherical subset is forbidden, with no restriction on collinearity. We count the image of distance after erasing the pin. See [Audit.lean](Audit.lean) and the [actual output](axioms.txt).

## Reproduction from a fresh checkout

Use Git with partial-clone support, Python 3.9 or later and Lean via elan. Run the following from the repository root.

```sh
cd lean
python3 prepare.py
lake exe cache get
LEAN_NUM_THREADS=4 lake build Audit
lake env lean -DwarningAsError=true Audit.lean
LEAN_NUM_THREADS=2 lake env leanchecker -v Axes Solution Audit Conjectures
```

The last command is an additional stock kernel replay. The Lean version is 4.35.0. The [Lake manifest](lake-manifest.json) pins mathlib to 56a005855ea17e0b0958f73ec801ae140b0a1679 and fixes its dependencies. [prepare.py](prepare.py) checks out the Solved Conjectures dependency under .lake/upstream at [3456562bf6997ea7fb9ecf439e1670c872ece665](https://github.com/1337isnot1337/solved-conjectures/commit/3456562bf6997ea7fb9ecf439e1670c872ece665). It checks every imported project source against the SHA-256 list in the [upstream verification receipt](https://github.com/1337isnot1337/solved-conjectures/blob/3456562bf6997ea7fb9ecf439e1670c872ece665/results/erdos-general-position-pinned-distances/verification/complete/receipt.json). No downloaded project oleans are required. If a network interruption leaves an incomplete checkout, retry in a fresh directory.

The Lake library Conjectures points to the unchanged upstream source directory. This avoids the upstream project’s 4500 MB process limit, which caused an allocation error compiling the crossing lemma on the test Mac. Lake may print module-system migration warnings for imports. Verification here reused a matching local mathlib cache and rebuilt the 150 upstream modules and local files. The axiom audit lists only propext, Classical.choice and Quot.sound.

## Attribution and exact scope

- [Axes.lean](Axes.lean) gives the parity construction at **every** size. Only definitions from the upstream pinned-distance library and mathlib are needed for this part. We choose horizontal and vertical subsets separately, bound all pin counts and use integer parity to exclude cospherical quadruples. Feng et al. reported Aletheia's two-axis disproof in [Theorem 3](https://arxiv.org/pdf/2601.22401v3). An earlier even/odd implementation for sizes divisible by four was recorded in [PR 348](https://github.com/TheJustinSunPrize/awards/pull/348).
- The essential mean bound and its formalization belong to the [Solved Conjectures project](https://github.com/1337isnot1337/solved-conjectures/tree/3456562bf6997ea7fb9ecf439e1670c872ece665/results/erdos-general-position-pinned-distances). The project credits the unrestricted proof to the WadeDavis research session with Codex. Its [Lean theorem](https://github.com/1337isnot1337/solved-conjectures/blob/3456562bf6997ea7fb9ecf439e1670c872ece665/lean/Conjectures/ErdosPinnedDistanceTheorem.lean) proves part (ii) already. The upstream source retains credit to Hongjin He for the crossing-lemma work.
- [Solution.lean](Solution.lean) relates the geometric predicates, refutes the first eventual assertion, derives a quadratic defect and a positive proportion of good pins from the external theorem, then proves the combined target. Compare the [Formal Conjectures statements](https://github.com/google-deepmind/formal-conjectures/blob/ecc6eb8fff91580c0a16ad135adae1d1323b2c35/FormalConjectures/ErdosProblems/654.lean). No placeholder statements are imported.
- The local code and integration are a contribution of the dawncx0825 project developed using OpenAI Codex. The project does not claim discovery of either mathematical answer, priority for either component formalization, or authorship of the upstream library. The finite direction estimate in the [note](../paper/main.pdf) is outside the Lean target.
