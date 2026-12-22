import Levine.RankThreeLowCharts.LocalListed

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem price45842 : RankThreeLowModel.test 45842 = true := by kernel_check_true

theorem capChecks45842 :
    let q := RankThreeLowModel.row 45842
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps45842 :
    let q := RankThreeLowModel.row 45842
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45842 x (List.mem_finRange x)


theorem price45843 : RankThreeLowModel.test 45843 = true := by kernel_check_true

theorem capChecks45843 :
    let q := RankThreeLowModel.row 45843
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

theorem caps45843 :
    let q := RankThreeLowModel.row 45843
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45843 x (List.mem_finRange x)


end Levine.RankThreeLowCharts.Chart1093
