import Levine.RankThreeLowCharts.Row1208LocalCaps

namespace Levine.RankThreeLowModel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem local1193CapCheck :
    let q := row 46721
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! ) = true := by
  dsimp only
  kernel_check_true

theorem local1193Caps :
    let q := row 46721
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp local1193CapCheck x (List.mem_finRange x)

end Levine.RankThreeLowModel
