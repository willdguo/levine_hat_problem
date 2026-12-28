import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor080Slice00
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor080Slice02
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor080Slice04
import Levine.ChartWalshData.Mixed5_3126HistoricalSplit.Minor080Slice06

namespace Levine.ChartWalshPrice.Mixed5_3126

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData080 : minorData080.all (fun v => v.receipt.static (field (r:=5) 3126)) = true :=
  by
    have split : minorData080 = ((minorData080.drop 0).take 2) ++ ((minorData080.drop 2).take 2) ++ ((minorData080.drop 4).take 2) ++ ((minorData080.drop 6).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData080_slice00, valid_minorData080_slice02, valid_minorData080_slice04, valid_minorData080_slice06, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_3126
