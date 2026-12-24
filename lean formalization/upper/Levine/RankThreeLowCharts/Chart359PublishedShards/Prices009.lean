import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0359

namespace Levine.RankThreeLowCharts.Chart359
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price21178 : RankThreeLowModel.test 21178 = true := by kernel_check_true

theorem capChecks21178 :
    let q := RankThreeLowModel.row 21178
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps21178 :
    let q := RankThreeLowModel.row 21178
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21178 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart359
