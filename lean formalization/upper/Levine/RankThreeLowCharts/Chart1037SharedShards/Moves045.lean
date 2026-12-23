import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106967 : moveTest 106967 = true := by kernel_check_true
private theorem target106967 : target (flat 106967) = 45330 := of_decide_eq_true (by kernel_check_true)

private theorem move106968 : moveTest 106968 = true := by kernel_check_true
private theorem target106968 : target (flat 106968) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106969 : moveTest 106969 = true := by kernel_check_true
private theorem target106969 : target (flat 106969) = 45356 := of_decide_eq_true (by kernel_check_true)

private theorem move106970 : moveTest 106970 = true := by kernel_check_true
private theorem target106970 : target (flat 106970) = 45350 := of_decide_eq_true (by kernel_check_true)

private theorem move106971 : moveTest 106971 = true := by kernel_check_true
private theorem target106971 : target (flat 106971) = 45333 := of_decide_eq_true (by kernel_check_true)

private theorem move106972 : moveTest 106972 = true := by kernel_check_true
private theorem target106972 : target (flat 106972) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106973 : moveTest 106973 = true := by kernel_check_true
private theorem target106973 : target (flat 106973) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106974 : moveTest 106974 = true := by kernel_check_true
private theorem target106974 : target (flat 106974) = 45343 := of_decide_eq_true (by kernel_check_true)

theorem moves45 (a : ℕ) (lo : 106967 ≤ a) (hi : a < 106975) :
    CheckedAddress a := by
  have choice : a = 106967 ∨ a = 106968 ∨ a = 106969 ∨ a = 106970 ∨ a = 106971 ∨ a = 106972 ∨ a = 106973 ∨ a = 106974 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106967]
    exact ⟨move106967, price45330⟩
  · unfold CheckedAddress
    rw [target106968]
    exact ⟨move106968, price45332⟩
  · unfold CheckedAddress
    rw [target106969]
    exact ⟨move106969, price45356⟩
  · unfold CheckedAddress
    rw [target106970]
    exact ⟨move106970, price45350⟩
  · unfold CheckedAddress
    rw [target106971]
    exact ⟨move106971, price45333⟩
  · unfold CheckedAddress
    rw [target106972]
    exact ⟨move106972, price45331⟩
  · unfold CheckedAddress
    rw [target106973]
    exact ⟨move106973, price45347⟩
  · unfold CheckedAddress
    rw [target106974]
    exact ⟨move106974, price45343⟩

end Levine.RankThreeLowCharts.Chart1037
