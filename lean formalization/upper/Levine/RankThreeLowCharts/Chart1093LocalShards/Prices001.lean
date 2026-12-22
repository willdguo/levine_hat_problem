import Levine.RankThreeLowCharts.LocalListed

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45838 : RankThreeLowModel.test 45838 = true := by kernel_check_true

theorem capChecks45838 :
    let q := RankThreeLowModel.row 45838
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps45838 :
    let q := RankThreeLowModel.row 45838
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45838 x (List.mem_finRange x)


theorem price45839 : RankThreeLowModel.test 45839 = true := by kernel_check_true

theorem capChecks45839 :
    let q := RankThreeLowModel.row 45839
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps45839 :
    let q := RankThreeLowModel.row 45839
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45839 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart1093
