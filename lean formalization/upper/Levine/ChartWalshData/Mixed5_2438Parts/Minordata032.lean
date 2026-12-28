import Levine.ChartWalshData.Mixed5_2438HistoricalSplit.Minor032Slice00
import Levine.ChartWalshData.Mixed5_2438HistoricalSplit.Minor032Slice02

namespace Levine.ChartWalshPrice.Mixed5_2438

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData032 : minorData032.all (fun v => v.receipt.static (field (r:=5) 2438)) = true :=
  by
    have split : minorData032 = ((minorData032.drop 0).take 2) ++ ((minorData032.drop 2).take 1) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData032_slice00, valid_minorData032_slice02, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_2438
