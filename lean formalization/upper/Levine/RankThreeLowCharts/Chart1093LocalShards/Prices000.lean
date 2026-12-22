import Levine.RankThreeLowCharts.LocalListed

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45836 : RankThreeLowModel.test 45836 = true := by kernel_check_true

theorem capChecks45836 :
    let q := RankThreeLowModel.row 45836
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps45836 :
    let q := RankThreeLowModel.row 45836
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45836 x (List.mem_finRange x)


theorem price45837 : RankThreeLowModel.test 45837 = true := by kernel_check_true

theorem capChecks45837 :
    let q := RankThreeLowModel.row 45837
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps45837 :
    let q := RankThreeLowModel.row 45837
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45837 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart1093
