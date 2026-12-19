import Levine.ChartWalshData.Guided4_3228
import Levine.ChartWalshData.Guided4_2552
import Levine.ChartWalshData.Guided4_1892
import Levine.ChartWalshData.Guided4_5740
import Levine.ChartWalshData.Guided4_4688
import Levine.ChartWalshData.Guided4_3249
import Levine.ChartWalshData.Guided4_5687
import Levine.ChartWalshData.Guided4_1318
import Levine.ChartWalshData.Guided4_1999
import Levine.ChartWalshData.Guided4_60
import Levine.ChartWalshData.Guided4_2127
import Levine.ChartWalshData.Guided4_1143
import Levine.ChartWalshData.Guided4_4569
import Levine.ChartWalshData.Guided4_3414
import Levine.ChartWalshData.Guided4_2537
import Levine.ChartWalshData.Parallel4_2383
import Levine.ChartWalshData.Parallel6_60
import Levine.ChartWalshData.Selection
import Levine.LocalDoubleData.Selection
import Levine.MiddleRankReceipts
import Levine.RankFourLocalData.Complete

/-! Collect the independent tests for dimensions four to six. In each
test the rank and index are tied to the quotient basis in its conclusion. -/
namespace Levine.MiddleRankIndex

open SpaceCensus PhysicalChartRanks

def costs (r : ℕ) : Verified r :=
  Verified.ofReceipts (MiddleRankCosts.receipts r) (MiddleRankCosts.checked_of_selected (r := r))

def localPrices : (r : ℕ) → Verified r
  | 4 => Verified.ofReceipts RankFourLocal.receipts RankFourLocal.checked_of_selected
  | r => Verified.empty r

def parallel : (r : ℕ) → Verified r
  | 4 => Verified.ofList [
      Verified.single ChartWalshPrice.Parallel4_2383.checked]
  | 6 => Verified.ofList [
      Verified.single ChartWalshPrice.Parallel6_60.checked]
  | r => Verified.empty r

def guided : (r : ℕ) → Verified r
  | 4 => Verified.ofList [
      Verified.single ChartWalshPrice.Guided4_3228.checked,
      Verified.single ChartWalshPrice.Guided4_2552.checked,
      Verified.single ChartWalshPrice.Guided4_1892.checked,
      Verified.single ChartWalshPrice.Guided4_5740.checked,
      Verified.single ChartWalshPrice.Guided4_4688.checked,
      Verified.single ChartWalshPrice.Guided4_3249.checked,
      Verified.single ChartWalshPrice.Guided4_5687.checked,
      Verified.single ChartWalshPrice.Guided4_1318.checked,
      Verified.single ChartWalshPrice.Guided4_1999.checked,
      Verified.single ChartWalshPrice.Guided4_60.checked,
      Verified.single ChartWalshPrice.Guided4_2127.checked,
      Verified.single ChartWalshPrice.Guided4_1143.checked,
      Verified.single ChartWalshPrice.Guided4_4569.checked,
      Verified.single ChartWalshPrice.Guided4_3414.checked,
      Verified.single ChartWalshPrice.Guided4_2537.checked]
  | r => Verified.empty r

def index (r : ℕ) : Verified r :=
  Verified.ofList [walsh r, costs r, localPrices r, parallel r, guided r]

def selected (r k : ℕ) : Bool :=
  (index r).bits.testBit k || LocalDoubleCut.selected r k

theorem checked_of_selected {r : ℕ} (k : Fin (Archive.count r))
    (h : selected r k.val = true) : Checked (Archive.basis r k.val) := by
  rcases Bool.or_eq_true_iff.mp h with h | h
  · exact (index r).sound k h
  · exact LocalDoubleCut.checked_of_selected k h

end Levine.MiddleRankIndex
