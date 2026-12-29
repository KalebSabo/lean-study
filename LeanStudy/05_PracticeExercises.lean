/-
  05_PracticeExercises.lean — Hands-On Exercises

  Replace each `sorry` with a working proof or implementation.
  Watch the Lean Infoview panel in VS Code to see your current hypotheses and goal!
-/

namespace LeanStudy.Exercises

-- Exercise 1 (Functions): Implement `isEven` returning `true` for even `Nat`, `false` for odd.
def isEven (n : Nat) : Bool :=
  sorry

-- Exercise 2 (Logic): Prove `P → Q → P`.
-- Hint: `intro hp`, `intro _hq`, `exact hp`
theorem ex_const (P Q : Prop) : P → Q → P := by
  sorry

-- Exercise 3 (Conjunction): Prove `(P ∧ Q) ∧ R → P ∧ (Q ∧ R)`.
-- Hint: `intro h`, destruct with `rcases h with ⟨⟨hp, hq⟩, hr⟩`, then `exact ⟨hp, hq, hr⟩`
theorem ex_and_assoc (P Q R : Prop) : (P ∧ Q) ∧ R → P ∧ (Q ∧ R) := by
  sorry

-- Exercise 4 (Disjunction): Prove `P → P ∨ Q`.
-- Hint: `intro hp`, `left`, `exact hp`
theorem ex_or_intro_left (P Q : Prop) : P → P ∨ Q := by
  sorry

-- Exercise 5 (Induction): Prove `0 + n = n` using `induction n` (without `Nat.zero_add`).
-- Hint: base case `rfl`; inductive step `rw [Nat.add_succ, ih]` (or `simp`).
theorem ex_zero_add (n : Nat) : 0 + n = n := by
  sorry

-- Exercise 6 (Lists): Prove `(xs.reverse).length = xs.length`.
-- Hint: `induction xs` or `simp`.
theorem ex_reverse_length {α : Type} (xs : List α) :
    xs.reverse.length = xs.length := by
  sorry

end LeanStudy.Exercises
