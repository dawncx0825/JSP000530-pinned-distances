This branch uses Lean module headers and the combined comparison target `Erdos654.both`. The historical notes below describe version 2. For Palomar use `lake build Challenge Solution`. The integrity script now reverses the header changes before comparing hashes.

# Verifying Erdős 654 in Lean 4

[Combined theorem](Solution.lean#L94) · [Statement comparison](CheckBoth.lean) · [Audit](Audit.lean) · [Proof map](../paper/ProofMap.md) · [Provenance](../NOTICE.md)

Use [Lean 4.35.0](lean-toolchain), Git, Python 3 and the [pinned mathlib manifest](lake-manifest.json) (mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`). From a clean clone, run

```sh
cd lean
lake exe cache get
./verify.sh
```

[verify.sh](verify.sh) checks the bundled sources, builds both audit targets, checks their statements and axioms with warnings treated as errors, and invokes Lean’s stock kernel checker on the project modules. The kernel replay imports the standard dependencies. It can take several minutes. The build may emit module-system migration warnings for older imports.

All 150 problem-specific modules of the Solved Conjectures dependency are in [Conjectures/](Conjectures/). [prepare.py](prepare.py) is now a local integrity check. It performs no downloads. The source files retain the upstream namespace and licenses. This project uses its own [Lake configuration](lakefile.toml), omitting the upstream 4,500 MB process limit that caused an allocation failure on the test machine.

## What gets checked

1. [Axes.lean](Axes.lean) constructs a set of every size with `4 * pinnedCount P x < 3*n` at every pin. It uses the upstream definitions and mathlib.
2. [Solution.lean](Solution.lean) connects the circle and distance definitions and proves the quantified negative statement. It imports the [mean theorem](Conjectures/ErdosPinnedDistanceTheorem.lean#L28) to derive `density` and then `erdos654`.
3. [Audit.lean](Audit.lean) prints the geometric predicates, exact combined type and transitive axioms. [CheckBoth.lean](CheckBoth.lean) restates both questions with primitive definitions, assigns the combined proof directly to the new type, and projects each answer. This tests statement equivalence, not mathematical independence.
4. [Verification records](../logs/README.md) distinguish the build, kernel replay and axiom audit. The three standard axioms are `propext`, `Classical.choice` and `Quot.sound`. Opening the Classical namespace shortens the second name to `choice` in the statement check.

The ordered-list equality, the supplementary direction estimate and the limit notation in the paper are written consequences. The formal target directly states the two eventual propositions, which require neither an optimal constant nor a limit for the extremal function.
