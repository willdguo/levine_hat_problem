import Levine.ChartWalshData.PivotSelection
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
import Levine.ChartWalshData.Guided4_4619
import Levine.ChartWalshData.Guided4_2554
import Levine.ChartWalshData.Guided4_5239
import Levine.ChartWalshData.Guided4_868
import Levine.ChartWalshData.Guided4_4670
import Levine.ChartWalshData.Guided4_2656
import Levine.ChartWalshData.Guided4_5516
import Levine.ChartWalshData.Guided4_5738
import Levine.ChartWalshData.Guided4_2328
import Levine.ChartWalshData.Guided4_5443
import Levine.ChartWalshData.Guided4_3220
import Levine.ChartWalshData.Guided4_3616
import Levine.ChartWalshData.Guided4_5093
import Levine.ChartWalshData.Parallel4_2383
import Levine.ChartWalshData.Parallel6_60
import Levine.ChartWalshData.Selection
import Levine.LocalDoubleData.Selection
import Levine.LocalDoublePolarData.Selection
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
      Verified.single ChartWalshPrice.Guided4_2537.checked,
      Verified.single ChartWalshPrice.Guided4_4619.checked,
      Verified.single ChartWalshPrice.Guided4_2554.checked,
      Verified.single ChartWalshPrice.Guided4_5239.checked,
      Verified.single ChartWalshPrice.Guided4_868.checked,
      Verified.single ChartWalshPrice.Guided4_4670.checked,
      Verified.single ChartWalshPrice.Guided4_2656.checked,
      Verified.single ChartWalshPrice.Guided4_5516.checked,
      Verified.single ChartWalshPrice.Guided4_5738.checked,
      Verified.single ChartWalshPrice.Guided4_2328.checked,
      Verified.single ChartWalshPrice.Guided4_5443.checked,
      Verified.single ChartWalshPrice.Guided4_3220.checked,
      Verified.single ChartWalshPrice.Guided4_3616.checked,
      Verified.single ChartWalshPrice.Guided4_5093.checked]
  | r => Verified.empty r

def index (r : ℕ) : Verified r :=
  Verified.ofList [walsh r, costs r, localPrices r, parallel r, guided r, pivot r]

def selected (r k : ℕ) : Bool :=
  (index r).bits.testBit k || LocalDoubleCut.selected r k || LocalDoubleCut.Polar.selected r k

theorem checked_of_selected {r : ℕ} (k : Fin (Archive.count r))
    (h : selected r k.val = true) : Checked (Archive.basis r k.val) := by
  rcases Bool.or_eq_true_iff.mp h with h | h
  · rcases Bool.or_eq_true_iff.mp h with h | h
    · exact (index r).sound k h
    · exact LocalDoubleCut.checked_of_selected k h
  · exact LocalDoubleCut.Polar.checked_of_selected k h

end Levine.MiddleRankIndex
