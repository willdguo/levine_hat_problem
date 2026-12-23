import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77185 : moveTest 77185 = true := by kernel_check_true
private theorem target77185 : target (flat 77185) = 29445 := of_decide_eq_true (by kernel_check_true)

private theorem move77186 : moveTest 77186 = true := by kernel_check_true
private theorem target77186 : target (flat 77186) = 29451 := of_decide_eq_true (by kernel_check_true)

private theorem move77187 : moveTest 77187 = true := by kernel_check_true
private theorem target77187 : target (flat 77187) = 29435 := of_decide_eq_true (by kernel_check_true)

private theorem move77188 : moveTest 77188 = true := by kernel_check_true
private theorem target77188 : target (flat 77188) = 29423 := of_decide_eq_true (by kernel_check_true)

private theorem move77189 : moveTest 77189 = true := by kernel_check_true
private theorem target77189 : target (flat 77189) = 29469 := of_decide_eq_true (by kernel_check_true)

private theorem move77190 : moveTest 77190 = true := by kernel_check_true
private theorem target77190 : target (flat 77190) = 29452 := of_decide_eq_true (by kernel_check_true)

private theorem move77191 : moveTest 77191 = true := by kernel_check_true
private theorem target77191 : target (flat 77191) = 29437 := of_decide_eq_true (by kernel_check_true)

private theorem move77192 : moveTest 77192 = true := by kernel_check_true
private theorem target77192 : target (flat 77192) = 29425 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 77185 ≤ a) (hi : a < 77193) :
    CheckedAddress a := by
  have choice : a = 77185 ∨ a = 77186 ∨ a = 77187 ∨ a = 77188 ∨ a = 77189 ∨ a = 77190 ∨ a = 77191 ∨ a = 77192 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77185]
    exact ⟨move77185, price29445⟩
  · unfold CheckedAddress
    rw [target77186]
    exact ⟨move77186, price29451⟩
  · unfold CheckedAddress
    rw [target77187]
    exact ⟨move77187, price29435⟩
  · unfold CheckedAddress
    rw [target77188]
    exact ⟨move77188, price29423⟩
  · unfold CheckedAddress
    rw [target77189]
    exact ⟨move77189, price29469⟩
  · unfold CheckedAddress
    rw [target77190]
    exact ⟨move77190, price29452⟩
  · unfold CheckedAddress
    rw [target77191]
    exact ⟨move77191, price29437⟩
  · unfold CheckedAddress
    rw [target77192]
    exact ⟨move77192, price29425⟩

end Levine.RankThreeLowCharts.Chart481
