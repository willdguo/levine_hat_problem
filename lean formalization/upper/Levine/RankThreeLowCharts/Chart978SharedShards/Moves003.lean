import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices025
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102518 : moveTest 102518 = true := by kernel_check_true
private theorem target102518 : target (flat 102518) = 44303 := of_decide_eq_true (by kernel_check_true)

private theorem move102519 : moveTest 102519 = true := by kernel_check_true
private theorem target102519 : target (flat 102519) = 44263 := of_decide_eq_true (by kernel_check_true)

private theorem move102520 : moveTest 102520 = true := by kernel_check_true
private theorem target102520 : target (flat 102520) = 44300 := of_decide_eq_true (by kernel_check_true)

private theorem move102521 : moveTest 102521 = true := by kernel_check_true
private theorem target102521 : target (flat 102521) = 44291 := of_decide_eq_true (by kernel_check_true)

private theorem move102522 : moveTest 102522 = true := by kernel_check_true
private theorem target102522 : target (flat 102522) = 44307 := of_decide_eq_true (by kernel_check_true)

private theorem move102523 : moveTest 102523 = true := by kernel_check_true
private theorem target102523 : target (flat 102523) = 44308 := of_decide_eq_true (by kernel_check_true)

private theorem move102524 : moveTest 102524 = true := by kernel_check_true
private theorem target102524 : target (flat 102524) = 44299 := of_decide_eq_true (by kernel_check_true)

private theorem move102525 : moveTest 102525 = true := by kernel_check_true
private theorem target102525 : target (flat 102525) = 44304 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 102518 ≤ a) (hi : a < 102526) :
    CheckedAddress a := by
  have choice : a = 102518 ∨ a = 102519 ∨ a = 102520 ∨ a = 102521 ∨ a = 102522 ∨ a = 102523 ∨ a = 102524 ∨ a = 102525 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102518]
    exact ⟨move102518, price44303⟩
  · unfold CheckedAddress
    rw [target102519]
    exact ⟨move102519, price44263⟩
  · unfold CheckedAddress
    rw [target102520]
    exact ⟨move102520, price44300⟩
  · unfold CheckedAddress
    rw [target102521]
    exact ⟨move102521, price44291⟩
  · unfold CheckedAddress
    rw [target102522]
    exact ⟨move102522, price44307⟩
  · unfold CheckedAddress
    rw [target102523]
    exact ⟨move102523, price44308⟩
  · unfold CheckedAddress
    rw [target102524]
    exact ⟨move102524, price44299⟩
  · unfold CheckedAddress
    rw [target102525]
    exact ⟨move102525, price44304⟩

end Levine.RankThreeLowCharts.Chart978
