import Levine.ChartWalshData.Selection
import Levine.LocalDoubleData.Selection
import Levine.MiddleRankReceipts

/-! Collect the independent tests for dimensions four to six. In each
test the rank and index are tied to the quotient basis in its conclusion. -/
namespace Levine.MiddleRankIndex

open SpaceCensus PhysicalChartRanks

def costs (r : ℕ) : Verified r :=
  Verified.ofReceipts (MiddleRankCosts.receipts r) (MiddleRankCosts.checked_of_selected (r := r))

def index (r : ℕ) : Verified r :=
  Verified.ofList [walsh r, costs r]

def selected (r k : ℕ) : Bool :=
  (index r).bits.testBit k || LocalDoubleCut.selected r k

theorem checked_of_selected {r : ℕ} (k : Fin (Archive.count r))
    (h : selected r k.val = true) : Checked (Archive.basis r k.val) := by
  rcases Bool.or_eq_true_iff.mp h with h | h
  · exact (index r).sound k h
  · exact LocalDoubleCut.checked_of_selected k h

end Levine.MiddleRankIndex
