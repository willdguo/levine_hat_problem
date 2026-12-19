import Levine.ChartWalshLinear
import Levine.LocalDoublePolarPaid

/-! A price chosen for one resolved cut space can combine its own
weighted exterior scores with the endpoint equations. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open LocalDoubleCut.Polar

abbrev WeightedEntry (r : ℕ) :=
  PhysicalCutMasks.Exterior.Certificate × List (LinearGroup r)

variable {r k : ℕ}

def weightedCheck (k : ℕ) (xs : Array (WeightedEntry r)) (a m : ℕ) :=
  xs[a]?.any (fun q => Price.paid k m q.1 q.2)

set_option maxHeartbeats 1200000 in
theorem weighted_safe (patterns : Patterns r) (xs : Array (WeightedEntry r)) :
    Spaces.Safe r k (weightedCheck k xs) := by
  intro n i j _ _ chart rank a m rep ok f high
  unfold weightedCheck at ok
  cases e : xs[a]? with
  | none => simp [e] at ok
  | some q =>
    simp only [e, Option.any_some] at ok
    exact (Price.rejects patterns rep chart rank q.1 q.2 ok high).elim

end Levine.ChartWalshPrice.Adaptive.Pivot
