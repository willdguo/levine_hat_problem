import Levine.MarkedCutTable
import Levine.StarNumerics
import Levine.GraphicMinorCodes

namespace Levine.LocalStarPrice
open GraphicMinor.Codes

inductive Price where
  | short
  | marked (edge : Fin 16)
  | star (weights : WeightedStarBudget.Certificate)

/-- The right-hand side in the test `sum(value) ≥ fee`. For a star price,
`value` is the negative vertex deficit. -/
def fee (p q : ℕ) : Price → ℤ
  | .short => q
  | .marked _ => 0
  | .star a => 2*(WeightedStarBudget.edgeSum a : ℤ) + (a.scale : ℤ)*((q:ℤ)-10) +
      1 - (a.threshold : ℤ)*((p:ℤ)+1)

def value : Price → ℕ → ℤ
  | .short, c => 2*(SmallCutWeight.weight c : ℤ)
  | .marked e, c => (if e.val=0 then (30:ℤ) else 32) - 5*((MarkedCutTable.peak c +
      (if e.val=0 then 0 else if (MarkedCutTable.winners c).testBit (e.val-1) then 1 else 0) : ℕ):ℤ)
  | .star a, c => -(WeightedStarBudget.loss a c : ℤ)

/-- The zero cut belongs to every cut space, so it bears the fixed cost. -/
def adjusted {r : ℕ} (p q : ℕ) (z : Price) (field : Code (r+4) → ℕ) (x : Code (r+4)) :=
  value z (field x) - if x = 0 then fee p q z else 0

def rawValid : Price → Bool
  | .star a => decide (a.threshold ≤ 4096)
  | _ => true

def valid (p q : ℕ) (z : Price) := decide (|fee p q z| ≤ 4096) && rawValid z

end Levine.LocalStarPrice
