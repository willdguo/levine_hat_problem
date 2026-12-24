import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0311

namespace Levine.RankThreeLowCharts.Chart311
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price20455 : RankThreeLowModel.test 20455 = true := by kernel_check_true

theorem capChecks20455 :
    let q := RankThreeLowModel.row 20455
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps20455 :
    let q := RankThreeLowModel.row 20455
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20455 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart311
