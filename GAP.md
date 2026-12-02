# GAP, lean-permanental-dominance

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The permanental dominance circle of results: permanent bounds for Gram matrices and positive semidefinite matrices. Source: Lieb, Journal of Mathematical Physics 7 (1966), for the permanental dominance circle of results. Status: the paper frames the recorded class in this file. No general permanent and no Gram matrix theory is defined in Lean here.
- G2: Quantitative permanental dominance on real rank-two Gram matrices, bench task lieb-permanental-dominance: a quantitative dominance constant for the recorded rank-two class in general form. Source: open. Status: stated in Lean as a recorded schema form, PermanentalDominanceStatement, with `DominanceClass` as a parameter. The statement is not proved. The dominance fact and the gap identity in this file are algebra on the recorded forms for one recorded matrix shape.
- G3: The matrix link: from the recorded forms of this file to matrices, Gram matrices of vector families, permanents of general size, and dominance theorems over those objects. Source: open in Lean. The recorded class is proved in this file. The matrix layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: the dominance fact on the recorded forms, the gap identity, the reconstruction identity, permanent positivity, doubling and additivity identities, off-diagonal symmetry, and Gram permanent positivity and the value at b = 0.
- It states the quantitative permanental dominance class as a recorded schema form. It does not prove it.
- It does not solve the bench task lieb-permanental-dominance.
- It does not build a general permanent, a Gram matrix theory, or a dominance theorem for general matrices.
