import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor032Slice00
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor032Slice02
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor032Slice04
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor032Slice06
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor032Slice08
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor032Slice10
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor032Slice12
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor032Slice14

namespace Levine.ChartWalshPrice.Mixed5_2109

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData032 : minorData032.all (fun v => v.receipt.static (field (r:=5) 2109)) = true :=
  by
    have split : minorData032 = ((minorData032.drop 0).take 2) ++ ((minorData032.drop 2).take 2) ++ ((minorData032.drop 4).take 2) ++ ((minorData032.drop 6).take 2) ++ ((minorData032.drop 8).take 2) ++ ((minorData032.drop 10).take 2) ++ ((minorData032.drop 12).take 2) ++ ((minorData032.drop 14).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData032_slice00, valid_minorData032_slice02, valid_minorData032_slice04, valid_minorData032_slice06, valid_minorData032_slice08, valid_minorData032_slice10, valid_minorData032_slice12, valid_minorData032_slice14, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_2109
