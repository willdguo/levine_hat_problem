import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68982 : moveTest 68982 = true := by kernel_check_true
private theorem target68982 : target (flat 68982) = 24307 := of_decide_eq_true (by kernel_check_true)

private theorem move68983 : moveTest 68983 = true := by kernel_check_true
private theorem target68983 : target (flat 68983) = 24306 := of_decide_eq_true (by kernel_check_true)

private theorem move68984 : moveTest 68984 = true := by kernel_check_true
private theorem target68984 : target (flat 68984) = 24320 := of_decide_eq_true (by kernel_check_true)

private theorem move68985 : moveTest 68985 = true := by kernel_check_true
private theorem target68985 : target (flat 68985) = 24339 := of_decide_eq_true (by kernel_check_true)

private theorem move68986 : moveTest 68986 = true := by kernel_check_true
private theorem target68986 : target (flat 68986) = 24329 := of_decide_eq_true (by kernel_check_true)

private theorem move68987 : moveTest 68987 = true := by kernel_check_true
private theorem target68987 : target (flat 68987) = 24331 := of_decide_eq_true (by kernel_check_true)

private theorem move68988 : moveTest 68988 = true := by kernel_check_true
private theorem target68988 : target (flat 68988) = 24324 := of_decide_eq_true (by kernel_check_true)

private theorem move68989 : moveTest 68989 = true := by kernel_check_true
private theorem target68989 : target (flat 68989) = 24345 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 68982 ≤ a) (hi : a < 68990) :
    CheckedAddress a := by
  have choice : a = 68982 ∨ a = 68983 ∨ a = 68984 ∨ a = 68985 ∨ a = 68986 ∨ a = 68987 ∨ a = 68988 ∨ a = 68989 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68982]
    exact ⟨move68982, price24307⟩
  · unfold CheckedAddress
    rw [target68983]
    exact ⟨move68983, price24306⟩
  · unfold CheckedAddress
    rw [target68984]
    exact ⟨move68984, price24320⟩
  · unfold CheckedAddress
    rw [target68985]
    exact ⟨move68985, price24339⟩
  · unfold CheckedAddress
    rw [target68986]
    exact ⟨move68986, price24329⟩
  · unfold CheckedAddress
    rw [target68987]
    exact ⟨move68987, price24331⟩
  · unfold CheckedAddress
    rw [target68988]
    exact ⟨move68988, price24324⟩
  · unfold CheckedAddress
    rw [target68989]
    exact ⟨move68989, price24345⟩

end Levine.RankThreeLowCharts.Chart433
