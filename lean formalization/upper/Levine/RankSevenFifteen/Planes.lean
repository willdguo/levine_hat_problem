import Levine.RankSevenFifteen.Plane51

/-! All 15 three-dimensional syndrome images, each with eight choices
for each of the seven independent tail bits. -/
namespace Levine.RankSeven.Fifteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem plane52 : covered 52 = true :=
  LiftBatch.covered_of_planes prices 52 (by kernel_check_true)

private theorem plane53 : covered 53 = true :=
  LiftBatch.covered_of_planes prices 53 (by kernel_check_true)

private theorem plane54 : covered 54 = true :=
  LiftBatch.covered_of_planes prices 54 (by kernel_check_true)

private theorem plane55 : covered 55 = true :=
  LiftBatch.covered_of_planes prices 55 (by kernel_check_true)

private theorem plane56 : covered 56 = true :=
  LiftBatch.covered_of_planes prices 56 (by kernel_check_true)

private theorem plane57 : covered 57 = true :=
  LiftBatch.covered_of_planes prices 57 (by kernel_check_true)

private theorem plane58 : covered 58 = true :=
  LiftBatch.covered_of_planes prices 58 (by kernel_check_true)

private theorem plane59 : covered 59 = true :=
  LiftBatch.covered_of_planes prices 59 (by kernel_check_true)

private theorem plane60 : covered 60 = true :=
  LiftBatch.covered_of_planes prices 60 (by kernel_check_true)

private theorem plane61 : covered 61 = true :=
  LiftBatch.covered_of_planes prices 61 (by kernel_check_true)

private theorem plane62 : covered 62 = true :=
  LiftBatch.covered_of_planes prices 62 (by kernel_check_true)

private theorem plane63 : covered 63 = true :=
  LiftBatch.covered_of_planes prices 63 (by kernel_check_true)

private theorem plane64 : covered 64 = true :=
  LiftBatch.covered_of_planes prices 64 (by kernel_check_true)

private theorem plane65 : covered 65 = true :=
  LiftBatch.covered_of_planes prices 65 (by kernel_check_true)

private theorem plane_at (i : Fin 15) :
    covered ⟨51+i.val, by omega⟩ = true := by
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

theorem all_planes (p : FourSubspaces.Index) (lo : 51 ≤ p.val) (hi : p.val < 66) :
    covered p = true := by
  let i : Fin 15 := ⟨p.val-51, by omega⟩
  have eq : p = ⟨51+i.val, by omega⟩ := Fin.ext (Nat.add_sub_of_le lo).symm
  rw [eq]
  exact plane_at i

end Levine.RankSeven.Fifteen
