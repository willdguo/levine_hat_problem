import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor060Slice00
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor060Slice02
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor060Slice04
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor060Slice06
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor060Slice08
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor060Slice10

namespace Levine.ChartWalshPrice.Mixed5_2995

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData060 : minorData060.all (fun v => v.receipt.static (field (r:=5) 2995)) = true :=
  by
    have split : minorData060 = ((minorData060.drop 0).take 2) ++ ((minorData060.drop 2).take 2) ++ ((minorData060.drop 4).take 2) ++ ((minorData060.drop 6).take 2) ++ ((minorData060.drop 8).take 2) ++ ((minorData060.drop 10).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData060_slice00, valid_minorData060_slice02, valid_minorData060_slice04, valid_minorData060_slice06, valid_minorData060_slice08, valid_minorData060_slice10, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_2995
