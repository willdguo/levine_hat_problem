import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107075 : moveTest 107075 = true := by kernel_check_true
private theorem target107075 : target (flat 107075) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107076 : moveTest 107076 = true := by kernel_check_true
private theorem target107076 : target (flat 107076) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107077 : moveTest 107077 = true := by kernel_check_true
private theorem target107077 : target (flat 107077) = 45367 := of_decide_eq_true (by kernel_check_true)

private theorem move107078 : moveTest 107078 = true := by kernel_check_true
private theorem target107078 : target (flat 107078) = 45362 := of_decide_eq_true (by kernel_check_true)

private theorem move107079 : moveTest 107079 = true := by kernel_check_true
private theorem target107079 : target (flat 107079) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107080 : moveTest 107080 = true := by kernel_check_true
private theorem target107080 : target (flat 107080) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107081 : moveTest 107081 = true := by kernel_check_true
private theorem target107081 : target (flat 107081) = 45367 := of_decide_eq_true (by kernel_check_true)

private theorem move107082 : moveTest 107082 = true := by kernel_check_true
private theorem target107082 : target (flat 107082) = 45371 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 107075 ≤ a) (hi : a < 107083) :
    CheckedAddress a := by
  have choice : a = 107075 ∨ a = 107076 ∨ a = 107077 ∨ a = 107078 ∨ a = 107079 ∨ a = 107080 ∨ a = 107081 ∨ a = 107082 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107075]
    exact ⟨move107075, price45365⟩
  · unfold CheckedAddress
    rw [target107076]
    exact ⟨move107076, price45369⟩
  · unfold CheckedAddress
    rw [target107077]
    exact ⟨move107077, price45367⟩
  · unfold CheckedAddress
    rw [target107078]
    exact ⟨move107078, price45362⟩
  · unfold CheckedAddress
    rw [target107079]
    exact ⟨move107079, price45369⟩
  · unfold CheckedAddress
    rw [target107080]
    exact ⟨move107080, price45365⟩
  · unfold CheckedAddress
    rw [target107081]
    exact ⟨move107081, price45367⟩
  · unfold CheckedAddress
    rw [target107082]
    exact ⟨move107082, price45371⟩

end Levine.RankThreeLowCharts.Chart1043
