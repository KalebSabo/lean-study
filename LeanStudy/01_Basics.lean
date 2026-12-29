/-
  01_Basics.lean — Values, Functions, Types, and Recursion

  Tip: Open this file in VS Code with the `lean4` extension and place your
  cursor on `#check` or `#eval` lines to see output in the Lean Infoview.
-/

namespace LeanStudy.Basics

-- `def` binds a name to a value or function. Lean infers types when obvious,
-- but writing explicit type annotations (`: Nat`, `: String`) is good practice.
def greeting : String := "Hello, Lean 4!"
def answer : Nat := 42

-- `#check` asks Lean for the type of an expression (without running it).
#check greeting
#check answer

-- `#eval` evaluates an expression and prints the result.
#eval greeting
#eval answer + 8

-- Functions take parameters with `(name : Type)` and return a result type.
def square (n : Nat) : Nat :=
  n * n

#eval square 7

-- Anonymous (lambda) functions use `fun x => ...` (or `λ x => ...`).
def double : Nat → Nat :=
  fun x => x * 2

#eval double 21

-- Local bindings inside a function use `let`.
def hypotenuseSquared (a b : Nat) : Nat :=
  let a2 := a * a
  let b2 := b * b
  a2 + b2

#eval hypotenuseSquared 3 4

-- Structural recursion on `Nat`: Lean checks that every recursive function
-- terminates (here `n` strictly decreases in `n + 1 -> n`).
def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

#eval factorial 5

-- `Option α` represents a value that may be present (`some x`) or absent (`none`),
-- avoiding null-pointer bugs.
def safeDiv (a b : Nat) : Option Nat :=
  if b == 0 then none else some (a / b)

#eval safeDiv 10 2
#eval safeDiv 10 0

end LeanStudy.Basics
