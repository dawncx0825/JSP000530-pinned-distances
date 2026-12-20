# Erdős 654 · proof and source map

[Paper](main.pdf) · [Statement check](../lean/CheckBoth.lean) · [erdos654](../lean/Solution.lean#L94) · [Axiom output](../logs/axioms.txt) · [Source index](Dependencies.tsv)

The theorem answers the two eventual questions on [the current problem page](https://www.erdosproblems.com/654). The pin lies in the set and is deleted before counting. The only geometric restriction forbids a four-element cospherical subset, including circles whose center is outside the set.

## Part I · Xiru An

| Pages | Argument | Lean declaration |
| --- | --- | --- |
| 1, 5 | The plane, admissibility and positive distance count | [Admissible and D](../lean/Solution.lean#L13-L16), [eqD and cap_iff](../lean/Solution.lean#L18-L37) |
| 2 | Signed even and odd progressions, disjoint axes | [signedCard](../lean/Axes.lean#L27), [xParity and yParity](../lean/Axes.lean#L35-L49), [disj](../lean/Axes.lean#L59) |
| 2 | Two roots on each axis would have the same product, contradicting parity | [roots](../lean/Axes.lean#L77), [cap](../lean/Axes.lean#L92) |
| 2 | Each positive coordinate magnitude on the opposite axis contributes at most one distance | [cross](../lean/Axes.lean#L133), [pinBound](../lean/Axes.lean#L147) |
| 2, 5 | Choose horizontal and vertical subset sizes separately and prove the strict bound for all sizes | [upper](../lean/Axes.lean#L160), [every_size](../lean/Solution.lean#L39) |
| 2, 5 | Set epsilon to one quarter and contradict eventuality | [negative](../lean/Solution.lean#L47) |
| 1–2 | From a strict mean improvement η, take c = η/2. Bound the total by the threshold times n plus n times the number of good pins. The slack identity gives the quadratic defect. | [noFour_slack_identity](../lean/Conjectures/ErdosPinnedDistances.lean#L224), [density](../lean/Solution.lean#L58) |
| 1, 5 | Extract a pin from a positive cardinality and pair the result with the first answer | [erdos654](../lean/Solution.lean#L94), [both and projections](../lean/CheckBoth.lean#L25-L27) |

The theorem in Lean is the conjunction of the two quantified answers. The extremal-function limit notation, equality at the ordered endpoint in the explicit example, and the finite direction estimate on p. 3 are written arguments. The Lean proof uses only the strict upper inequality. No optimal constant is asserted.

## Part II · Solved Conjectures project

The [original manuscript](sources/ARBITRARY-COLLINEARITIES.md) is included in full, with its own notation. This map indicates the main steps behind the sum bound used in Part I. A declaration may combine several written steps.

| Pages | Step | Entry point |
| --- | --- | --- |
| 6–8 | Reduce a failure to near-extremal configurations. Bound ordered three-base completions in two prescribed subsets. | [nearExtremal_of_noFour_failure](../lean/Conjectures/ErdosPinnedDistanceNoFourSequence.lean#L17), [local_three_base_bound_explicit](../lean/Conjectures/ErdosPinnedDistanceIncidenceLocal.lean#L55) |
| 8–10 | Sample farthest cells and control conflicts by moments. | [farthest_sample_moment](../lean/Conjectures/ErdosPinnedDistanceHullEstimate.lean#L24) |
| 11–12 | Normalize positive-density subsets. Pass from a finite chain to a closed chain of positive mass and mark a root. | [normalize_node_compact](../lean/Conjectures/ErdosPinnedDistanceNodeCompact.lean#L93), [positive_chain_of_iid](../lean/Conjectures/ErdosPinnedDistanceLongChain.lean#L69), [exists_marked_root](../lean/Conjectures/ErdosPinnedDistanceHullMarkedRoot.lean#L44) |
| 12–13 | Choose a small neighborhood. Concentrate marked mass on atoms and pass to a child with shorter intervals. | [chainPayoff_neighborhood](../lean/Conjectures/ErdosPinnedDistanceChainPayoff.lean#L17), [node_marks_are_atomic](../lean/Conjectures/ErdosPinnedDistanceHullAtomicMarks.lean#L39), [child_intervals](../lean/Conjectures/ErdosPinnedDistanceDescentIntervals.lean#L14) |
| 12–13 | A fixed positive width bound contradicts repeated contraction. | [smaller](../lean/Conjectures/ErdosPinnedDistanceDescentStep.lean#L13), [width_lower](../lean/Conjectures/ErdosPinnedDistanceDescentStop.lean#L11), [no_infinite_width_descent](../lean/Conjectures/ErdosPinnedDistanceDescentNode.lean#L70) |
| 13–15 | Appendix A excludes a positive fraction of collinear sites in a near-extremal sequence. | [collinear_sparsity_of_near_extremal](../lean/Conjectures/ErdosPinnedDistanceIncidencePlane.lean#L200) |
| 15–18 | Appendix B bounds reflected partners across two carrier families. | [euclidean_carrier_family_bound](../lean/Conjectures/ErdosPinnedDistanceCarrierFamily.lean#L58) |
| 18–22 | Appendix C controls collisions and proves the two terminal obstructions. | [terminal_collision_obstruction](../lean/Conjectures/ErdosPinnedDistanceCarrierCollisionLimit.lean#L48), [spatial_chain_zero and rank_chain_complement](../lean/Conjectures/ErdosPinnedDistanceCarrierTerminals.lean#L21-L34) |
| 6, 12–13 | Combine the preceding estimates to obtain the mean theorem. | [noFour_meanGap](../lean/Conjectures/ErdosPinnedDistanceTheorem.lean#L11), [erdos_654_one_third](../lean/Conjectures/ErdosPinnedDistanceTheorem.lean#L28) |

For the source and license of Part II see [NOTICE](../NOTICE.md). The separate near-one assertion in general position and the one-third question with only site-centered circles restricted are outside the theorem.

## Rebuild the manuscript

Run `python3 typeset_source.py` and `tectonic main.tex` in this directory. The first command regenerates [MeanGap.tex](MeanGap.tex) from the licensed Markdown, preserving the 768 inline formulas and 32 displays. The second compiles [main.tex](main.tex) including Part II. The source index is regenerated with `python3 checks/index530.py` at the repository root.
