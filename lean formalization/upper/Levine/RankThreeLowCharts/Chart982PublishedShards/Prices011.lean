import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0982

namespace Levine.RankThreeLowCharts.Chart982
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price44321 : RankThreeLowModel.test 44321 = true := by kernel_check_true

theorem capChecks44321 :
    let q := RankThreeLowModel.row 44321
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps44321 :
    let q := RankThreeLowModel.row 44321
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks44321 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart982
