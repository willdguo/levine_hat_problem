import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98973 : moveTest 98973 = true := by kernel_check_true
private theorem target98973 : target (flat 98973) = 42237 := of_decide_eq_true (by kernel_check_true)

private theorem move98974 : moveTest 98974 = true := by kernel_check_true
private theorem target98974 : target (flat 98974) = 42240 := of_decide_eq_true (by kernel_check_true)

private theorem move98975 : moveTest 98975 = true := by kernel_check_true
private theorem target98975 : target (flat 98975) = 42217 := of_decide_eq_true (by kernel_check_true)

private theorem move98976 : moveTest 98976 = true := by kernel_check_true
private theorem target98976 : target (flat 98976) = 42238 := of_decide_eq_true (by kernel_check_true)

private theorem move98977 : moveTest 98977 = true := by kernel_check_true
private theorem target98977 : target (flat 98977) = 42221 := of_decide_eq_true (by kernel_check_true)

private theorem move98978 : moveTest 98978 = true := by kernel_check_true
private theorem target98978 : target (flat 98978) = 42246 := of_decide_eq_true (by kernel_check_true)

private theorem move98979 : moveTest 98979 = true := by kernel_check_true
private theorem target98979 : target (flat 98979) = 42249 := of_decide_eq_true (by kernel_check_true)

private theorem move98980 : moveTest 98980 = true := by kernel_check_true
private theorem target98980 : target (flat 98980) = 42223 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 98973 ≤ a) (hi : a < 98981) :
    CheckedAddress a := by
  have choice : a = 98973 ∨ a = 98974 ∨ a = 98975 ∨ a = 98976 ∨ a = 98977 ∨ a = 98978 ∨ a = 98979 ∨ a = 98980 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98973]
    exact ⟨move98973, price42237⟩
  · unfold CheckedAddress
    rw [target98974]
    exact ⟨move98974, price42240⟩
  · unfold CheckedAddress
    rw [target98975]
    exact ⟨move98975, price42217⟩
  · unfold CheckedAddress
    rw [target98976]
    exact ⟨move98976, price42238⟩
  · unfold CheckedAddress
    rw [target98977]
    exact ⟨move98977, price42221⟩
  · unfold CheckedAddress
    rw [target98978]
    exact ⟨move98978, price42246⟩
  · unfold CheckedAddress
    rw [target98979]
    exact ⟨move98979, price42249⟩
  · unfold CheckedAddress
    rw [target98980]
    exact ⟨move98980, price42223⟩

end Levine.RankThreeLowCharts.Chart842
