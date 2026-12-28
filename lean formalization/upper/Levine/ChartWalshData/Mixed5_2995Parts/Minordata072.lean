import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor072Slice00
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor072Slice02
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor072Slice04
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor072Slice06
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor072Slice08
import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Minor072Slice10

namespace Levine.ChartWalshPrice.Mixed5_2995

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData072 : minorData072.all (fun v => v.receipt.static (field (r:=5) 2995)) = true :=
  by
    have split : minorData072 = ((minorData072.drop 0).take 2) ++ ((minorData072.drop 2).take 2) ++ ((minorData072.drop 4).take 2) ++ ((minorData072.drop 6).take 2) ++ ((minorData072.drop 8).take 2) ++ ((minorData072.drop 10).take 2) := by rfl
    rw [split]
    simp only [List.all_append, valid_minorData072_slice00, valid_minorData072_slice02, valid_minorData072_slice04, valid_minorData072_slice06, valid_minorData072_slice08, valid_minorData072_slice10, Bool.and_true, Bool.true_and]

end Levine.ChartWalshPrice.Mixed5_2995
