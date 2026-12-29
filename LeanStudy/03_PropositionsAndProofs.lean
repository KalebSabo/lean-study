/-
  03_PropositionsAndProofs.lean — Curry-Howard: Propositions as Types

  In Lean, a mathematical statement (`Prop`) is a type, and a proof of that
  statement is a value (term) of that type!
-/

namespace LeanStudy.Proofs

-- Implication (`P → Q`) is literally a function type: given a proof of `P`,
-- return a proof of `Q`.
theorem modus_ponens (P Q : Prop) (hp : P) (hpq : P → Q) : Q :=
  hpq hp

-- Conjunction (`P ∧ Q`, "P and Q") is built with `And.intro hp hq`.
-- You can extract components with `.left` (`.1`) and `.right` (`.2`).
theorem and_comm_term (P Q : Prop) (h : P ∧ Q) : Q ∧ P :=
  And.intro h.right h.left

-- Disjunction (`P ∨ Q`, "P or Q") is built with `Or.inl` (left) or `Or.inr` (right).
-- To use a proof of `P ∨ Q`, pattern match or call `Or.elim`.
theorem or_comm_term (P Q : Prop) (h : P ∨ Q) : Q ∨ P :=
  match h with
  | Or.inl hp => Or.inr hp
  | Or.inr hq => Or.inl hq

-- Negation (`¬P`) is defined as `P → False`.
-- If you have both `hp : P` and `hnp : ¬P`, then `hnp hp` produces `False`,
-- and `False.elim` proves anything from a contradiction!
theorem absurd_example (P Q : Prop) (hp : P) (hnp : ¬P) : Q :=
  False.elim (hnp hp)

-- Logical equivalence (`P ↔ Q`) is a pair of implications (`P → Q` and `Q → P`).
theorem iff_symm (P Q : Prop) (h : P ↔ Q) : Q ↔ P :=
  Iff.intro h.mpr h.mp

end LeanStudy.Proofs
