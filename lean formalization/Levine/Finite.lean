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
