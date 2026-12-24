import Levine.RankFourMarked
import Levine.ChartFieldCached

namespace Levine.RankFourMarked.Fast
open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks RankSeven.BitScores
open private lookupCost from Levine.RankFiveMass
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def force (n : ℕ) (f : ℕ → ℤ) : ℤ :=
  match n with
  | 0 => f 0
  | k+1 => f (k+1)

private theorem force_eq (n : ℕ) (f : ℕ → ℤ) : force n f = f n := by
  cases n <;> rfl

def quickDigit (a : Fin 16) (c : ℕ) : ℤ :=
  force (MarkedCutTable.record c) fun z =>
    threshold a - (5 : ℤ) * (((z >>> 15) + MarkedCutPrice.extra a (z % 32768) : ℕ) : ℤ)

theorem quickDigit_eq (a : Fin 16) (c : ℕ) :
    quickDigit a c = MarkedMaskBudget.digit a c := by
  simp only [quickDigit, force_eq, MarkedMaskBudget.digit, MarkedCutPrice.upper,
    MarkedCutTable.peak, MarkedCutTable.winners]

def quickBudgets (k : ℕ) (as : List (Fin 16)) :=
  (as.map fun a => budget (b:=256) SingleCutMatrix4.matrix
    (fun x => quickDigit a (cachedField (r:=4) k x))).foldr (· ||| ·) 0

def accept (k : ℕ) := !RankFourMarked.selected k ||
  (decide (54 ≤ lookupCost (Archive.basis 4 k) 0) &&
    ((quickBudgets k (RankFourMarked.marks k) &&& RankFourMarked.needed) ==
      RankFourMarked.needed))

theorem accept_eq : accept = RankFourMarked.test := by
  funext k
  simp only [accept, RankFourMarked.test, SingleMarkedCharts.passes,
    quickBudgets, MarkedMaskBudget.budgets, quickDigit_eq, cachedField_eq]
  try rfl

end Levine.RankFourMarked.Fast
