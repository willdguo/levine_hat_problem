import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor064Slice00
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor064Slice02
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor064Slice04
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor064Slice06
import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Minor064Slice08

namespace Levine.ChartWalshPrice.Mixed5_2109

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData064 : minorData064.all (fun v => v.receipt.static (field (r:=5) 2109)) = true :=
  by
    have split : minorData064 = ((minorData064.drop 0).take 2) ++ ((minorData064.drop 2).take 2) ++ ((minorData064.drop 4).take 2) ++ ((minorData064.drop 6).take 2) ++ ((minorData064.drop 8).take 1) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData064_slice00, valid_minorData064_slice02, valid_minorData064_slice04, valid_minorData064_slice06, valid_minorData064_slice08, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_2109
