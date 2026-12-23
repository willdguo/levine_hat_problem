import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77201 : moveTest 77201 = true := by kernel_check_true
private theorem target77201 : target (flat 77201) = 29436 := of_decide_eq_true (by kernel_check_true)

private theorem move77202 : moveTest 77202 = true := by kernel_check_true
private theorem target77202 : target (flat 77202) = 29424 := of_decide_eq_true (by kernel_check_true)

private theorem move77203 : moveTest 77203 = true := by kernel_check_true
private theorem target77203 : target (flat 77203) = 29454 := of_decide_eq_true (by kernel_check_true)

private theorem move77204 : moveTest 77204 = true := by kernel_check_true
private theorem target77204 : target (flat 77204) = 29438 := of_decide_eq_true (by kernel_check_true)

private theorem move77205 : moveTest 77205 = true := by kernel_check_true
private theorem target77205 : target (flat 77205) = 29426 := of_decide_eq_true (by kernel_check_true)

private theorem move77206 : moveTest 77206 = true := by kernel_check_true
private theorem target77206 : target (flat 77206) = 29471 := of_decide_eq_true (by kernel_check_true)

private theorem move77207 : moveTest 77207 = true := by kernel_check_true
private theorem target77207 : target (flat 77207) = 29444 := of_decide_eq_true (by kernel_check_true)

private theorem move77208 : moveTest 77208 = true := by kernel_check_true
private theorem target77208 : target (flat 77208) = 29457 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 77201 ≤ a) (hi : a < 77209) :
    CheckedAddress a := by
  have choice : a = 77201 ∨ a = 77202 ∨ a = 77203 ∨ a = 77204 ∨ a = 77205 ∨ a = 77206 ∨ a = 77207 ∨ a = 77208 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77201]
    exact ⟨move77201, price29436⟩
  · unfold CheckedAddress
    rw [target77202]
    exact ⟨move77202, price29424⟩
  · unfold CheckedAddress
    rw [target77203]
    exact ⟨move77203, price29454⟩
  · unfold CheckedAddress
    rw [target77204]
    exact ⟨move77204, price29438⟩
  · unfold CheckedAddress
    rw [target77205]
    exact ⟨move77205, price29426⟩
  · unfold CheckedAddress
    rw [target77206]
    exact ⟨move77206, price29471⟩
  · unfold CheckedAddress
    rw [target77207]
    exact ⟨move77207, price29444⟩
  · unfold CheckedAddress
    rw [target77208]
    exact ⟨move77208, price29457⟩

end Levine.RankThreeLowCharts.Chart481
