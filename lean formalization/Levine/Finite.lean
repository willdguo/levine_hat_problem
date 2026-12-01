import Std
import Lean.Elab.Tactic.Omega

/-! First finite lemmas for the Levine hat game. These do not establish
    the upper bound or identify finite and measurable strategy values. -/

namespace Levine

def hat (word i : Nat) : Int := if word.testBit i then 1 else -1

def mixed (word : Nat) : Bool := word != 0 && word != 7

def clockwise (word : Nat) : Nat :=
  if word.testBit 0 && !word.testBit 1 then 0
  else if word.testBit 1 && !word.testBit 2 then 1 else 2

def counterclockwise (word : Nat) : Nat :=
  if word.testBit 0 && !word.testBit 2 then 0
  else if word.testBit 1 && !word.testBit 0 then 1 else 2

def bothMixedTerm (x y : Nat) : Int :=
  if mixed x && mixed y
  then hat x (counterclockwise y) * hat y (clockwise x)
  else 0

/-- The signed mixed/mixed contribution from the first pair of triples is 24/64. -/
theorem bothMixedNumerator :
    ((List.range 8).flatMap fun x =>
      (List.range 8).map fun y => bothMixedTerm x y).sum = 24 := by
  decide

/-- Exactly four of the sixty-four pairs are monochromatic on both sides. -/
theorem bothMonochromeCount :
    ((List.range 8).flatMap fun x =>
      (List.range 8).filter fun y => !mixed x && !mixed y).length = 4 := by
  decide

/-- Algebraic recurrence for the proposed truncated strategy, scaled by 16^m.
    Its identification with the strategy payoff is a separate lemma. -/
def cyclicNumerator : Nat → Int
  | 0 => 0
  | m + 1 => 6 * (16 : Int)^m + cyclicNumerator m

theorem cyclicNumerator_closed (m : Nat) :
    5 * cyclicNumerator m = 2 * ((16 : Int)^m - 1) := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [cyclicNumerator, Int.pow_succ, Int.mul_comm ((16 : Int)^m) 16]
    omega

/-- Arithmetic of the final contraction for a common denominator.
    The family and supremum arguments that supply these hypotheses are separate. -/
theorem correlationOfContraction (u d : Int)
    (lower : 2 * d ≤ 5 * u) (upper : 20 * u ≤ 6 * d + 5 * u) :
    5 * u = 2 * d := by
  omega

end Levine

namespace Levine

/-- A finite stack consists of full three-bit words and a fresh fallback bit. -/
def Stack : Nat → Type
  | 0 => Bool
  | m + 1 => Fin 8 × Stack m

/-- A choice is either one of the first three coordinates or a choice in the tail. -/
def Choice : Nat → Type
  | 0 => Unit
  | m + 1 => Fin 3 ⊕ Choice m

private theorem clockwise_lt (w : Nat) : clockwise w < 3 := by
  unfold clockwise
  split
  · decide
  · split <;> decide

private theorem counterclockwise_lt (w : Nat) : counterclockwise w < 3 := by
  unfold counterclockwise
  split
  · decide
  · split <;> decide

/-- The player sees the other stack; choose the indicated cyclic transition in
    the first mixed word, or continue to the tail. -/
def select (reverse : Bool) : (m : Nat) → Stack m → Choice m
  | 0, _ => ()
  | m + 1, (w, tail) =>
    if mixed w.val then
      .inl ⟨if reverse then counterclockwise w.val else clockwise w.val, by
        cases reverse
        · exact clockwise_lt w.val
        · exact counterclockwise_lt w.val⟩
    else .inr (select reverse m tail)

def readHat : (m : Nat) → Stack m → Choice m → Int
  | 0, bit, _ => if (show Bool from bit) then 1 else -1
  | _ + 1, (w, _), .inl i => hat w.val i.val
  | m + 1, (_, tail), .inr i => readHat m tail i

def signedPayoff (m : Nat) (x y : Stack m) : Int :=
  readHat m x (select true m y) * readHat m y (select false m x)

/-- The complete first-block payoff for fixed signs selected in the two tails. -/
def blockPayoff (p q : Int) (x y : Nat) : Int :=
  (if mixed y then hat x (counterclockwise y) else p) *
  (if mixed x then hat y (clockwise x) else q)

def blockSum (p q : Int) : Int :=
  ((List.range 8).flatMap fun x =>
    (List.range 8).map fun y => blockPayoff p q x y).sum

/-- Includes the cancellation of both cases with exactly one monochrome word. -/
theorem blockSum_eq (p q : Int) (hp : p = -1 ∨ p = 1) (hq : q = -1 ∨ q = 1) :
    blockSum p q = 24 + 4 * p * q := by
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> decide

/-- The census uses the same payoff as the actual strategy on a pair of stacks. -/
theorem signedPayoff_succ (m : Nat) (x y : Fin 8) (xs ys : Stack m) :
    signedPayoff (m + 1) (x, xs) (y, ys) =
      blockPayoff (readHat m xs (select true m ys))
        (readHat m ys (select false m xs)) x.val y.val := by
  unfold signedPayoff blockPayoff
  by_cases hx : mixed x.val = true <;> by_cases hy : mixed y.val = true <;>
    simp [select, readHat, hx, hy]

end Levine
