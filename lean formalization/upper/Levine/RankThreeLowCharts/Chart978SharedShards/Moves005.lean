import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices025
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102534 : moveTest 102534 = true := by kernel_check_true
private theorem target102534 : target (flat 102534) = 44280 := of_decide_eq_true (by kernel_check_true)

private theorem move102535 : moveTest 102535 = true := by kernel_check_true
private theorem target102535 : target (flat 102535) = 44290 := of_decide_eq_true (by kernel_check_true)

private theorem move102536 : moveTest 102536 = true := by kernel_check_true
private theorem target102536 : target (flat 102536) = 44267 := of_decide_eq_true (by kernel_check_true)

private theorem move102537 : moveTest 102537 = true := by kernel_check_true
private theorem target102537 : target (flat 102537) = 44297 := of_decide_eq_true (by kernel_check_true)

private theorem move102538 : moveTest 102538 = true := by kernel_check_true
private theorem target102538 : target (flat 102538) = 44259 := of_decide_eq_true (by kernel_check_true)

private theorem move102539 : moveTest 102539 = true := by kernel_check_true
private theorem target102539 : target (flat 102539) = 44307 := of_decide_eq_true (by kernel_check_true)

private theorem move102540 : moveTest 102540 = true := by kernel_check_true
private theorem target102540 : target (flat 102540) = 44308 := of_decide_eq_true (by kernel_check_true)

private theorem move102541 : moveTest 102541 = true := by kernel_check_true
private theorem target102541 : target (flat 102541) = 44299 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 102534 ≤ a) (hi : a < 102542) :
    CheckedAddress a := by
  have choice : a = 102534 ∨ a = 102535 ∨ a = 102536 ∨ a = 102537 ∨ a = 102538 ∨ a = 102539 ∨ a = 102540 ∨ a = 102541 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102534]
    exact ⟨move102534, price44280⟩
  · unfold CheckedAddress
    rw [target102535]
    exact ⟨move102535, price44290⟩
  · unfold CheckedAddress
    rw [target102536]
    exact ⟨move102536, price44267⟩
  · unfold CheckedAddress
    rw [target102537]
    exact ⟨move102537, price44297⟩
  · unfold CheckedAddress
    rw [target102538]
    exact ⟨move102538, price44259⟩
  · unfold CheckedAddress
    rw [target102539]
    exact ⟨move102539, price44307⟩
  · unfold CheckedAddress
    rw [target102540]
    exact ⟨move102540, price44308⟩
  · unfold CheckedAddress
    rw [target102541]
    exact ⟨move102541, price44299⟩

end Levine.RankThreeLowCharts.Chart978
