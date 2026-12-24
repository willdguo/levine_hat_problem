import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0494

namespace Levine.RankThreeLowCharts.Chart494
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price30136 : RankThreeLowModel.test 30136 = true := by kernel_check_true

theorem capChecks30136 :
    let q := RankThreeLowModel.row 30136
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps30136 :
    let q := RankThreeLowModel.row 30136
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30136 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart494
