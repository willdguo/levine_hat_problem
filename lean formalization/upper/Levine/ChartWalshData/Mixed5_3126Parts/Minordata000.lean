import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor000Slice00
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor000Slice02
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor000Slice04
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor000Slice06
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor000Slice08
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor000Slice10
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor000Slice12
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor000Slice14

namespace Levine.ChartWalshPrice.Mixed5_3126

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData000 : minorData000.all (fun v => v.receipt.static (field (r:=5) 3126)) = true :=
  by
    have split : minorData000 = ((minorData000.drop 0).take 2) ++ ((minorData000.drop 2).take 2) ++ ((minorData000.drop 4).take 2) ++ ((minorData000.drop 6).take 2) ++ ((minorData000.drop 8).take 2) ++ ((minorData000.drop 10).take 2) ++ ((minorData000.drop 12).take 2) ++ ((minorData000.drop 14).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData000_slice00, valid_minorData000_slice02, valid_minorData000_slice04, valid_minorData000_slice06, valid_minorData000_slice08, valid_minorData000_slice10, valid_minorData000_slice12, valid_minorData000_slice14, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_3126
