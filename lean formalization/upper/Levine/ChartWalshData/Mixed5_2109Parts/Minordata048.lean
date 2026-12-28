import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor048Slice00
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor048Slice02
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor048Slice04
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor048Slice06
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor048Slice08
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor048Slice10
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor048Slice12
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor048Slice14

namespace Levine.ChartWalshPrice.Mixed5_2109

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData048 : minorData048.all (fun v => v.receipt.static (field (r:=5) 2109)) = true :=
  by
    have split : minorData048 = ((minorData048.drop 0).take 2) ++ ((minorData048.drop 2).take 2) ++ ((minorData048.drop 4).take 2) ++ ((minorData048.drop 6).take 2) ++ ((minorData048.drop 8).take 2) ++ ((minorData048.drop 10).take 2) ++ ((minorData048.drop 12).take 2) ++ ((minorData048.drop 14).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData048_slice00, valid_minorData048_slice02, valid_minorData048_slice04, valid_minorData048_slice06, valid_minorData048_slice08, valid_minorData048_slice10, valid_minorData048_slice12, valid_minorData048_slice14, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_2109
