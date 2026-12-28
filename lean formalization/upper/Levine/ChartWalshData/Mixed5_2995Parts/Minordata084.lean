import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor084Slice00
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor084Slice02
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor084Slice04
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor084Slice06
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor084Slice08

namespace Levine.ChartWalshPrice.Mixed5_2995

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData084 : minorData084.all (fun v => v.receipt.static (field (r:=5) 2995)) = true :=
  by
    have split : minorData084 = ((minorData084.drop 0).take 2) ++ ((minorData084.drop 2).take 2) ++ ((minorData084.drop 4).take 2) ++ ((minorData084.drop 6).take 2) ++ ((minorData084.drop 8).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData084_slice00, valid_minorData084_slice02, valid_minorData084_slice04, valid_minorData084_slice06, valid_minorData084_slice08, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_2995
