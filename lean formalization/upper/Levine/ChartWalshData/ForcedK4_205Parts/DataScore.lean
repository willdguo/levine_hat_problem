import Levine.ChartWalshData.ForcedK4_205Parts.Score0Cut000
import Levine.ChartWalshData.ForcedK4_205Parts.Score0Cut064
import Levine.ChartWalshData.ForcedK4_205Parts.Score0Cut128
import Levine.ChartWalshData.ForcedK4_205Parts.Score0Cut192
import Levine.ChartWalshData.ForcedK4_205Parts.Score1Cut000
import Levine.ChartWalshData.ForcedK4_205Parts.Score1Cut064
import Levine.ChartWalshData.ForcedK4_205Parts.Score1Cut128
import Levine.ChartWalshData.ForcedK4_205Parts.Score1Cut192
import Levine.ChartWalshData.ForcedK4_205Parts.Score2Cut000
import Levine.ChartWalshData.ForcedK4_205Parts.Score2Cut064
import Levine.ChartWalshData.ForcedK4_205Parts.Score2Cut128
import Levine.ChartWalshData.ForcedK4_205Parts.Score2Cut192

namespace Levine.ChartWalshPrice.ForcedK4_205
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem score : core.scoreValid 205 = true := by
  unfold Packed4.scoreValid
  apply List.all_eq_true.mpr
  intro s _
  apply List.all_eq_true.mpr
  intro x _
  fin_cases s
  · simpa only [scoreCut, dif_pos x.isLt] using
      (combine (combine score0_0 score0_64) (combine score0_128 score0_192)) x.val (Nat.zero_le _) x.isLt
  · simpa only [scoreCut, dif_pos x.isLt] using
      (combine (combine score1_0 score1_64) (combine score1_128 score1_192)) x.val (Nat.zero_le _) x.isLt
  · simpa only [scoreCut, dif_pos x.isLt] using
      (combine (combine score2_0 score2_64) (combine score2_128 score2_192)) x.val (Nat.zero_le _) x.isLt

end Levine.ChartWalshPrice.ForcedK4_205
