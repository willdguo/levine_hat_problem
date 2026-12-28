import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor024Slice00
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor024Slice02
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor024Slice04
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor024Slice06
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor024Slice08
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor024Slice10

namespace Levine.ChartWalshPrice.Mixed5_2995

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData024 : minorData024.all (fun v => v.receipt.static (field (r:=5) 2995)) = true :=
  by
    have split : minorData024 = ((minorData024.drop 0).take 2) ++ ((minorData024.drop 2).take 2) ++ ((minorData024.drop 4).take 2) ++ ((minorData024.drop 6).take 2) ++ ((minorData024.drop 8).take 2) ++ ((minorData024.drop 10).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData024_slice00, valid_minorData024_slice02, valid_minorData024_slice04, valid_minorData024_slice06, valid_minorData024_slice08, valid_minorData024_slice10, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_2995
