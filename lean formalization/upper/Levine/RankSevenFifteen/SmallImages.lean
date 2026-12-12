import Levine.RankSevenFifteen.Bank

/-! The first 51 restrictions have dimension at most two. We check the
whole tree of lifts for each of them, stopping at a paid prefix. -/
namespace Levine.RankSeven.Fifteen

open ChartWalsh

def covered (p : FourSubspaces.Index) : Bool := visit p (paid p) 7 []

set_option maxRecDepth 65536
set_option maxHeartbeats 12000000

private theorem small : (List.finRange 51).all
    (fun j => covered ⟨j.val, by omega⟩) = true := by
  kernel_check_true

theorem small_images (p : FourSubspaces.Index) (hp : p.val < 51) :
    covered p = true :=
  List.all_eq_true.mp small ⟨p.val, hp⟩ (List.mem_finRange _)

end Levine.RankSeven.Fifteen
