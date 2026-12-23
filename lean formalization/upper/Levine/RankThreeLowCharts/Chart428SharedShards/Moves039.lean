import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68307 : moveTest 68307 = true := by kernel_check_true
private theorem target68307 : target (flat 68307) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68308 : moveTest 68308 = true := by kernel_check_true
private theorem target68308 : target (flat 68308) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68309 : moveTest 68309 = true := by kernel_check_true
private theorem target68309 : target (flat 68309) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68310 : moveTest 68310 = true := by kernel_check_true
private theorem target68310 : target (flat 68310) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68311 : moveTest 68311 = true := by kernel_check_true
private theorem target68311 : target (flat 68311) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68312 : moveTest 68312 = true := by kernel_check_true
private theorem target68312 : target (flat 68312) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68313 : moveTest 68313 = true := by kernel_check_true
private theorem target68313 : target (flat 68313) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68314 : moveTest 68314 = true := by kernel_check_true
private theorem target68314 : target (flat 68314) = 24107 := of_decide_eq_true (by kernel_check_true)

theorem moves39 (a : ℕ) (lo : 68307 ≤ a) (hi : a < 68315) :
    CheckedAddress a := by
  have choice : a = 68307 ∨ a = 68308 ∨ a = 68309 ∨ a = 68310 ∨ a = 68311 ∨ a = 68312 ∨ a = 68313 ∨ a = 68314 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68307]
    exact ⟨move68307, price24094⟩
  · unfold CheckedAddress
    rw [target68308]
    exact ⟨move68308, price24094⟩
  · unfold CheckedAddress
    rw [target68309]
    exact ⟨move68309, price24085⟩
  · unfold CheckedAddress
    rw [target68310]
    exact ⟨move68310, price24083⟩
  · unfold CheckedAddress
    rw [target68311]
    exact ⟨move68311, price24108⟩
  · unfold CheckedAddress
    rw [target68312]
    exact ⟨move68312, price24108⟩
  · unfold CheckedAddress
    rw [target68313]
    exact ⟨move68313, price24107⟩
  · unfold CheckedAddress
    rw [target68314]
    exact ⟨move68314, price24107⟩

end Levine.RankThreeLowCharts.Chart428
