# lean-permanental-dominance

[![Lean](https://github.com/richardsondx/lean-permanental-dominance/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-permanental-dominance/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Quantitative permanental dominance on real rank-two Gram matrices, in Lean. The library builds the recorded problem-level layer of permanental dominance: the permanent of a recorded 2 by 2 matrix is recorded as a * d + b * c, the permanent of the recorded Gram matrix [[a, b], [b, c]] as a * c + b^2, and its determinant as a * c - b^2. It proves the dominance fact that the determinant value is at most the permanent value on the recorded forms, the gap identity that the difference of the two values is 2 * b^2, permanent positivity, doubling and additivity identities, off-diagonal symmetry, and Gram permanent positivity. It states the quantitative dominance class as a recorded schema form with named parameters. No general permanent theory and no quantitative dominance theorem for general matrices of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: permanent algebra on 2 by 2 forms and Gram form algebra, with the general matrix layer as a recorded schema form. No library in this program holds permanents or Gram matrix dominance. This pilot builds the missing problem-level layer only. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. The expansion recount records the permanent grep at 0 files in Physics in Lean, and no library holds permanents or Gram matrix dominance. This library records the problem-level layer of that area only. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: the recount records the permanent grep at 0 files in Physics in Lean. No library holds permanents or Gram matrix dominance. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `gramDet_le_gramPer` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): the dominance fact on the recorded forms: the Gram determinant value is at most the Gram permanent value.
- `gramPer_sub_gramDet` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): the gap identity: the difference of the Gram permanent value and the Gram determinant value is 2 * b^2.
- `gramPer_eq_gramDet_add` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): the Gram permanent value is the Gram determinant value plus the gap term 2 * b^2.
- `per2_pos` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): the 2 by 2 permanent value is positive at positive data. The positivity of a, of b, of c, and of d are hypotheses of the theorem.
- `per2_double_a` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): doubling the first entry gives the recorded identity for the 2 by 2 permanent value.
- `per2_add_a` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): additivity in the first entry gives the recorded identity for the 2 by 2 permanent value.
- `per2_symm_bc` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): the 2 by 2 permanent value is symmetric in the off-diagonal entries b and c.
- `per2_zero_a` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): the 2 by 2 permanent value at a zero first entry is the product of the off-diagonal entries.
- `gramPer_pos` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): the Gram permanent value is positive at positive diagonal data with a nonzero off-diagonal entry. The positivity of a and of c, and b being nonzero, are hypotheses of the theorem.
- `gramPer_zero_b` in [lean/PermanentalDominance.lean](lean/PermanentalDominance.lean): the Gram permanent value at b = 0 is the product of the diagonal entries.

One statement sits in the same file, stated and not proved:

- `PermanentalDominanceStatement`: a recorded schema form of the quantitative permanental dominance class, bench task lieb-permanental-dominance. `DominanceClass` is a parameter that marks a constant value as a quantitative dominance constant for real rank-two Gram matrices in the recorded class. The schema says a positive quantitative dominance constant exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded Gram class: the dominance fact, the gap identity, and the reconstruction identity on the recorded forms.
- The recorded 2 by 2 permanent class: positivity, doubling and additivity identities, off-diagonal symmetry, and the zero entry value.
- The recorded Gram permanent class: positivity at positive data and the value at b = 0.
- A recorded schema form, in Lean, of the quantitative permanental dominance class.

## What this project does not claim

- It does not build a general permanent for matrices of general size and it does not build Gram matrix theory.
- It does not prove a quantitative dominance theorem for general matrices. The dominance fact in this file is algebra on the recorded rank-two forms.
- It does not prove any bound with a named constant for a general class of matrices.

Those items are open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build PermanentalDominance
```

Exit 0, no sorry. The check compiles lean/PermanentalDominance.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

The expansion recount records the permanent grep at 0 files in Physics in Lean, and no library holds permanents or Gram matrix dominance. This project builds the recorded problem-level class and proves its first theorems. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-permanental-dominance,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-permanental-dominance: Quantitative permanental dominance on real rank-two Gram matrices in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-permanental-dominance}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
