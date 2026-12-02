import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! Exact rational expressions in the finite triangle certificate. -/

namespace Levine.Triangle.Numerics

open Finset

def expPoly (x : ℚ) := ∑ j ∈ range 12, x^j / j.factorial

def lnTwoUpper : ℚ := 693148/1000000
def lnTwoLower : ℚ := 69314718/100000000

def estimateCost (w : ℚ) (k : ℕ) (m : ℚ) : ℚ := w*(1+k*lnTwoUpper+m)

def priceNat (a : Fin 3) : ℕ := a.val+4

def priceLogUpper (a : Fin 3) : ℚ :=
  if a = 0 then 733737/8388608 else if a = 1 then 744817/16777216 else 375271/16777216

end Levine.Triangle.Numerics
