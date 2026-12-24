import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price17572 : RankThreeLowModel.test 17572 = true := by kernel_check_true

theorem capChecks17572 :
    let q := RankThreeLowModel.row 17572
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps17572 :
    let q := RankThreeLowModel.row 17572
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17572 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart256
