import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor016Slice00
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor016Slice02
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor016Slice04
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor016Slice06
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor016Slice08
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor016Slice10
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor016Slice12
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor016Slice14

namespace Levine.ChartWalshPrice.Mixed5_3126

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData016 : minorData016.all (fun v => v.receipt.static (field (r:=5) 3126)) = true :=
  by
    have split : minorData016 = ((minorData016.drop 0).take 2) ++ ((minorData016.drop 2).take 2) ++ ((minorData016.drop 4).take 2) ++ ((minorData016.drop 6).take 2) ++ ((minorData016.drop 8).take 2) ++ ((minorData016.drop 10).take 2) ++ ((minorData016.drop 12).take 2) ++ ((minorData016.drop 14).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData016_slice00, valid_minorData016_slice02, valid_minorData016_slice04, valid_minorData016_slice06, valid_minorData016_slice08, valid_minorData016_slice10, valid_minorData016_slice12, valid_minorData016_slice14, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_3126
