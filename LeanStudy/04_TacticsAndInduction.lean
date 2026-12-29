/-
  04_TacticsAndInduction.lean — Tactic Mode (`by`)

  Instead of writing proof terms by hand, `by ...` enters tactic mode, where
  you transform the goal step-by-step and watch the Lean Infoview update live.
-/

namespace LeanStudy.Tactics

-- `rfl` proves equalities where both sides reduce to the same value.
theorem two_plus_two : 2 + 2 = 4 := by
  rfl

-- `intro` moves hypotheses from `→` / `∀` into the local context.
-- `exact` closes the goal when you already have an exact matching term.
theorem imp_refl (P : Prop) : P → P := by
  intro hp
  exact hp

-- `constructor` splits `∧` or `↔` into two subgoals.
-- `cases` destructs an `∧` or `∨` hypothesis.
theorem and_swap (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro h
  cases h with
  | intro hp hq =>
    constructor
    · exact hq
    · exact hp

-- `rw` (rewrite) substitutes an equality in the goal.
theorem add_zero_left (n : Nat) : 0 + n = n := by
  rw [Nat.zero_add]

-- `induction` proves properties for all `Nat` by base case (`zero`) and step (`succ`).
theorem add_zero_right (n : Nat) : n + 0 = n := by
  induction n with
  | zero =>
    rfl
  | succ k ih =>
    -- `ih` is the induction hypothesis: `k + 0 = k`
    rw [Nat.succ_add, ih]

-- `simp` simplifies using Lean's built-in `@[simp]` lemmas.
theorem list_length_append {α : Type} (xs ys : List α) :
    (xs ++ ys).length = xs.length + ys.length := by
  simp

-- `omega` solves linear arithmetic over `Nat` and `Int` automatically.
theorem linear_arith_example (a b : Nat) (h : a < b) : a + 1 ≤ b := by
  omega

end LeanStudy.Tactics
