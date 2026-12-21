## Palomar verification edition

Use the `lean/` project with `lake exe cache get` and `lake build Challenge Solution`. [Challenge](lean/Challenge.lean) states the two questions together with one isolated placeholder. [Solution](lean/Solution.lean) proves the expanded statement as `Erdos654.both` via the original `JSP530.erdos654`. The [source record](NOTICE.md) explains the Lean module port. Line references and local audit logs below describe the [original edition](https://github.com/dawncx0825/JSP000530-pinned-distances/tree/99831446a7842b895c0b116f8b377c06d7bee8f8).

# A Unified Lean 4 Formalization of Both Questions in Erdős 654

**Xiru An** · [JSP-000530](https://github.com/TheJustinSunPrize/awards/pull/5877) · [Erdős 654](https://www.erdosproblems.com/654) · Version 2 · 20 December 2026 · [中文说明](README.zh-CN.md)

[Complete paper (23 pages)](paper/main.pdf) · [Proof map](paper/ProofMap.md) · [Lean theorem](lean/Solution.lean#L94) · [Check both statements](lean/CheckBoth.lean#L25) · [Verification](lean/README.md) · [Attribution](NOTICE.md)

For an $n$-point set in the Euclidean plane with no four points on a circle, count the different **positive** distances from each point to the others. Collinearities are unrestricted. Let $f(n)$ be the smallest possible maximum count. There is an absolute $c>0$ such that, for all sufficiently large $n$,

$$
(1/3+c)n < f(n) \le \lceil 3n/4\rceil-1 .
$$

The near-one assertion is false. The strict one-third improvement holds. The constant is non-effective. The exact optimal coefficient remains undetermined.

## Where to start

| Question | Written proof | Lean proof |
| --- | --- | --- |
| Can every pin have fewer than $3n/4$ distances? | The parity construction on p. 2 works for every positive size. | [Construction](lean/Axes.lean#L160) and [quantified negation](lean/Solution.lean#L47) |
| Must some pin beat one third by an absolute proportion? | The mean theorem on pp. 6–22 implies the density and defect bounds on pp. 1–2. | [Mean theorem](lean/Conjectures/ErdosPinnedDistanceTheorem.lean#L28) and [density](lean/Solution.lean#L58) |
| How do the two answers fit together? | Theorem 1 on p. 1 and the two quantified statements on p. 5. | [Combined target](lean/Solution.lean#L94) and [separate projections](lean/CheckBoth.lean#L25-L27) |

The [paper directory](paper/) includes the [main LaTeX file](paper/main.tex) and [full lower-bound source](paper/sources/ARBITRARY-COLLINEARITIES.md). The [Lean directory](lean/) includes the problem-specific modules and **all 150 imported Solved Conjectures modules**. Only Lean, mathlib and their normal build dependencies are external to the proof package.

## Reproduce

With Python 3, Git and elan installed, run the following from the repository root.

```sh
cd lean
lake exe cache get
./verify.sh
```

See the [build record](logs/build.txt), [axioms](logs/axioms.txt), [two-part statement check](logs/both.txt) and [kernel checks](logs/README.md). To rebuild the paper, run `cd paper && python3 typeset_source.py && tectonic main.tex`. The full generated TeX is also checked in. For the supplementary finite tests, run `python3 -B checks/check530.py` at the repository root.

## Contributions

Xiru An, with OpenAI Codex, developed the all-size parity proof, positive-density and quadratic-defect deductions, combined Lean theorem and exposition. The original two-axis counterexample is due to Aletheia as reported by Feng et al. The unrestricted mean theorem and its Lean proof are the work of the Solved Conjectures project. The full source, license and prior implementations are identified in [NOTICE.md](NOTICE.md). The prize committee determines attribution, priority and eligibility.
