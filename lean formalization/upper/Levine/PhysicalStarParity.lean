import Levine.PhysicalStarPatterns

/-! Edge parity as a linear functional on physical cuts. -/
namespace Levine.PhysicalLeafWitness
open Anchor CutSpace QuotientBridge

def odd (edges : List (Fin 15)) (word : ℕ) := (edges.map fun e => word.testBit e.val).foldr Bool.xor false

def form : List (Fin 15) → Module.Dual Bit (Point → Bit)
  | [] => 0
  | e::es => LinearMap.proj (numbered e) + form es

theorem read (es : List (Fin 15)) (w : ℕ) : form es (LowStarChart.star w)=if odd es w then 1 else 0 := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    change LowStarChart.star w (numbered e) + form es (LowStarChart.star w) = _
    rw [ih]
    have step (j) (l) : odd (j::l) w = (w.testBit j.val ^^ odd l w) := rfl
    rw [step]
    simp only [LowStarChart.star,numbered.symm_apply_apply]
    cases w.testBit e.val <;> cases odd es w <;> decide

end Levine.PhysicalLeafWitness
