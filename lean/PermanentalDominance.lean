import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-permanental-dominance, Tier 1 pilot

This library builds the recorded problem-level layer
of quantitative permanental dominance on real rank
two Gram matrices. It records the permanent of a
2 by 2 matrix, the permanent of a recorded Gram
matrix [[a, b], [b, c]], and the determinant of that
Gram matrix. It states the quantitative dominance
class as a recorded schema form in the same file.

The proved layer is elementary real algebra. The
2 by 2 permanent is recorded as a * d + b * c, and
this file proves its positivity at positive data,
its doubling in one entry, its additivity in one
entry, its symmetry in the off-diagonal entries,
and its value at a zero entry. The Gram permanent
is recorded as a * c + b^2, and the Gram determinant
is recorded as a * c - b^2. This file proves the
dominance fact that the determinant value is at most
the permanent value, the gap identity that the
difference of the two values is 2 * b^2, the
reconstruction of the permanent value from the
determinant value plus the gap, positivity of the
Gram permanent at positive data, and the Gram
permanent value at b = 0. The dominance fact and the
gap identity are algebra on the recorded forms.

The stated layer is the matrix layer. The
quantitative permanental dominance class (bench
task lieb-permanental-dominance) is stated as a
recorded schema form with named parameters. The
schema form is labelled a recorded schema form in
its docstring. No general permanent, no Gram matrix
theory, and no quantitative dominance theorem for
general matrices of that layer is proved here. That
layer is the GAP step.

Physlib holds zero files on permanental dominance.
The expansion recount records the permanent grep at
0 files in Physics in Lean, and no library holds
permanents or Gram matrix dominance. The recount is
in the expansion run workspace, file
evidence/mapping-bench-recount-v01.md.

The problem class this library records: quantitative
permanental dominance on real rank-two Gram
matrices, bench task lieb-permanental-dominance.
The permanental dominance circle of results is
Lieb, Journal of Mathematical Physics 7 (1966).
The quantitative bench form on rank-two Gram
matrices is open.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the dominance classes. It does not prove them.
GAP.md names each gap.
-/

namespace PermanentalDominance

/-- The recorded permanent of a 2 by 2 matrix:
a * d + b * c, for the recorded matrix [[a, b],
[c, d]]. -/
noncomputable def per2 (a b c d : ℝ) : ℝ :=
  a * d + b * c

/-- The recorded permanent of the Gram matrix
[[a, b], [b, c]]: a * c + b^2. -/
noncomputable def gramPer (a b c : ℝ) : ℝ :=
  a * c + b ^ 2

/-- The recorded determinant of the Gram matrix
[[a, b], [b, c]]: a * c - b^2. -/
noncomputable def gramDet (a b c : ℝ) : ℝ :=
  a * c - b ^ 2

/-- A recorded schema form of the quantitative
permanental dominance class, bench task
lieb-permanental-dominance. `DominanceClass` is a
parameter: `DominanceClass k` marks the constant
value k as a quantitative dominance constant for
real rank-two Gram matrices in the recorded class.
The schema says a positive quantitative dominance
constant exists in the recorded class. The general
permanent theory, and the quantitative dominance
dominance theorem for general matrices, are not
built here.
That layer is the GAP step. This file does not
prove this statement. -/
def PermanentalDominanceStatement
    (DominanceClass : ℝ → Prop) : Prop :=
  ∃ k : ℝ, DominanceClass k ∧ 0 < k

/-- The dominance fact on the recorded forms: the
Gram determinant value is at most the Gram
permanent value. -/
theorem gramDet_le_gramPer (a b c : ℝ) :
    gramDet a b c ≤ gramPer a b c := by
  unfold gramDet gramPer
  linarith [sq_nonneg b]

/-- The gap identity: the difference of the Gram
permanent value and the Gram determinant value is
2 * b^2. -/
theorem gramPer_sub_gramDet (a b c : ℝ) :
    gramPer a b c - gramDet a b c = 2 * b ^ 2 := by
  unfold gramPer gramDet
  ring

/-- The Gram permanent value is the Gram determinant
value plus the gap term 2 * b^2. -/
theorem gramPer_eq_gramDet_add (a b c : ℝ) :
    gramPer a b c = gramDet a b c + 2 * b ^ 2 := by
  unfold gramPer gramDet
  ring

/-- The 2 by 2 permanent value is positive at
positive data. The positivity of a, of b, of c,
and of d are hypotheses of the theorem. -/
theorem per2_pos {a b c d : ℝ} (ha : 0 < a)
    (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    0 < per2 a b c d := by
  unfold per2
  positivity

/-- Doubling the first entry doubles the part of
the permanent value that contains it, recorded as
an identity with the remaining term. -/
theorem per2_double_a (a b c d : ℝ) :
    per2 (2 * a) b c d
      = 2 * per2 a b c d - b * c := by
  unfold per2
  ring

/-- The 2 by 2 permanent value is additive in the
first entry. -/
theorem per2_add_a (a1 a2 b c d : ℝ) :
    per2 (a1 + a2) b c d
      = per2 a1 b c d + per2 a2 b c d - b * c := by
  unfold per2
  ring

/-- The 2 by 2 permanent value is symmetric in the
off-diagonal entries b and c. -/
theorem per2_symm_bc (a b c d : ℝ) :
    per2 a b c d = per2 a c b d := by
  unfold per2
  ring

/-- The 2 by 2 permanent value at a zero first entry
is the product of the off-diagonal entries. -/
theorem per2_zero_a (b c d : ℝ) :
    per2 0 b c d = b * c := by
  unfold per2
  ring

/-- The Gram permanent value is positive at positive
diagonal data with a nonzero off-diagonal entry.
The positivity of a and of c, and b being nonzero,
are hypotheses of the theorem. -/
theorem gramPer_pos {a b c : ℝ} (ha : 0 < a)
    (hc : 0 < c) (hb : b ≠ 0) :
    0 < gramPer a b c := by
  unfold gramPer
  have h1 : 0 < a * c := mul_pos ha hc
  have h2 : 0 < b ^ 2 := by
    apply sq_pos_of_ne_zero
    exact hb
  linarith

/-- The Gram permanent value at b = 0 is the product
of the diagonal entries. -/
theorem gramPer_zero_b (a c : ℝ) :
    gramPer a 0 c = a * c := by
  unfold gramPer
  ring

end PermanentalDominance

#print axioms PermanentalDominance.gramDet_le_gramPer
#print axioms PermanentalDominance.gramPer_sub_gramDet
#print axioms PermanentalDominance.gramPer_eq_gramDet_add
#print axioms PermanentalDominance.per2_pos
#print axioms PermanentalDominance.per2_double_a
#print axioms PermanentalDominance.per2_add_a
#print axioms PermanentalDominance.per2_symm_bc
#print axioms PermanentalDominance.per2_zero_a
#print axioms PermanentalDominance.gramPer_pos
#print axioms PermanentalDominance.gramPer_zero_b
