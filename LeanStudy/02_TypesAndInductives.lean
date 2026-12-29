/-
  02_TypesAndInductives.lean — Structures, Inductive Types, and Pattern Matching
-/

namespace LeanStudy.Types

-- `structure` defines a product type (like a C++ struct or record).
structure Point where
  x : Int
  y : Int
  deriving Repr, BEq

def origin : Point := { x := 0, y := 0 }
def stepRight (p : Point) : Point := { p with x := p.x + 1 }

#eval stepRight origin

-- `inductive` defines a sum type (tagged union / algebraic data type).
-- Here is a simple 3-case enum:
inductive Light where
  | red
  | yellow
  | green
  deriving Repr, BEq

def nextLight (l : Light) : Light :=
  match l with
  | .red    => .green
  | .green  => .yellow
  | .yellow => .red

#eval nextLight .red

-- Recursive inductive type: Peano natural numbers (`zero` and `succ`).
inductive MyNat where
  | zero : MyNat
  | succ : MyNat → MyNat
  deriving Repr

def myAdd (a b : MyNat) : MyNat :=
  match b with
  | .zero   => a
  | .succ k => .succ (myAdd a k)

#eval myAdd (.succ .zero) (.succ (.succ .zero))  -- 1 + 2 = 3

-- Generic inductive type: polymorphic linked list (`MyList α`).
inductive MyList (α : Type) where
  | empty : MyList α
  | cons  : α → MyList α → MyList α
  deriving Repr

def myLength {α : Type} : MyList α → Nat
  | .empty     => 0
  | .cons _ xs => 1 + myLength xs

#eval myLength (MyList.cons 10 (MyList.cons 20 MyList.empty))

end LeanStudy.Types
