import Levine.RankSevenThirteen.Bank
import Levine.RankSevenLiftBatch.Fast

namespace Levine.RankSeven.Thirteen
open LiftBatch

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem small : (List.finRange 51).all
    (fun i => covered prices ⟨i.val, by omega⟩) = true := by kernel_check_true

private theorem plane51 : covered prices 51 = true :=
  covered_of_planes prices 51 (by kernel_check_true)

private theorem plane52 : covered prices 52 = true :=
  covered_of_planes prices 52 (by kernel_check_true)

private theorem plane53 : covered prices 53 = true :=
  covered_of_planes prices 53 (by kernel_check_true)

private theorem plane54 : covered prices 54 = true :=
  covered_of_planes prices 54 (by kernel_check_true)

private theorem plane55 : covered prices 55 = true :=
  covered_of_planes prices 55 (by kernel_check_true)

private theorem plane56 : covered prices 56 = true :=
  covered_of_planes prices 56 (by kernel_check_true)

private theorem plane57 : covered prices 57 = true :=
  covered_of_planes prices 57 (by kernel_check_true)

private theorem plane58 : covered prices 58 = true :=
  covered_of_planes prices 58 (by kernel_check_true)

private theorem plane59 : covered prices 59 = true :=
  covered_of_planes prices 59 (by kernel_check_true)

private theorem plane60 : covered prices 60 = true :=
  covered_of_planes prices 60 (by kernel_check_true)

private theorem plane61 : covered prices 61 = true :=
  covered_of_planes prices 61 (by kernel_check_true)

private theorem plane62 : covered prices 62 = true :=
  covered_of_planes prices 62 (by kernel_check_true)

private theorem plane63 : covered prices 63 = true :=
  covered_of_planes prices 63 (by kernel_check_true)

private theorem plane64 : covered prices 64 = true :=
  covered_of_planes prices 64 (by kernel_check_true)

private theorem plane65 : covered prices 65 = true :=
  covered_of_planes prices 65 (by kernel_check_true)

private theorem atIndex (i : Fin 15) : covered prices ⟨51+i.val, by omega⟩ = true := by
  fin_cases i
  · exact plane51
  · exact plane52
  · exact plane53
  · exact plane54
  · exact plane55
  · exact plane56
  · exact plane57
  · exact plane58
  · exact plane59
  · exact plane60
  · exact plane61
  · exact plane62
  · exact plane63
  · exact plane64
  · exact plane65

theorem proper (p : FourSubspaces.Index) (hp : p.val < 66) : covered prices p = true := by
  rcases lt_or_ge p.val 51 with early | late
  · exact List.all_eq_true.mp small ⟨p.val, early⟩ (List.mem_finRange _)
  · let i : Fin 15 := ⟨p.val-51, by omega⟩
    have eq : p = ⟨51+i.val, by omega⟩ := Fin.ext (Nat.add_sub_of_le late).symm
    rw [eq]
    exact atIndex i

end Levine.RankSeven.Thirteen
