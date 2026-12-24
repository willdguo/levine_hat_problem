import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0274

namespace Levine.RankThreeLowCharts.Chart274
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price18687 : RankThreeLowModel.test 18687 = true := by kernel_check_true

theorem capChecks18687 :
    let q := RankThreeLowModel.row 18687
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps18687 :
    let q := RankThreeLowModel.row 18687
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18687 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart274
