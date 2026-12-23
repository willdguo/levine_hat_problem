import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27305 : moveTest 27305 = true := by kernel_check_true
private theorem target27305 : target (flat 27305) = 6538 := of_decide_eq_true (by kernel_check_true)

private theorem move27306 : moveTest 27306 = true := by kernel_check_true
private theorem target27306 : target (flat 27306) = 6516 := of_decide_eq_true (by kernel_check_true)

private theorem move27307 : moveTest 27307 = true := by kernel_check_true
private theorem target27307 : target (flat 27307) = 6547 := of_decide_eq_true (by kernel_check_true)

private theorem move27308 : moveTest 27308 = true := by kernel_check_true
private theorem target27308 : target (flat 27308) = 6510 := of_decide_eq_true (by kernel_check_true)

private theorem move27309 : moveTest 27309 = true := by kernel_check_true
private theorem target27309 : target (flat 27309) = 6486 := of_decide_eq_true (by kernel_check_true)

private theorem move27310 : moveTest 27310 = true := by kernel_check_true
private theorem target27310 : target (flat 27310) = 6531 := of_decide_eq_true (by kernel_check_true)

private theorem move27311 : moveTest 27311 = true := by kernel_check_true
private theorem target27311 : target (flat 27311) = 6492 := of_decide_eq_true (by kernel_check_true)

private theorem move27312 : moveTest 27312 = true := by kernel_check_true
private theorem target27312 : target (flat 27312) = 6493 := of_decide_eq_true (by kernel_check_true)

private theorem move27313 : moveTest 27313 = true := by kernel_check_true
private theorem target27313 : target (flat 27313) = 6536 := of_decide_eq_true (by kernel_check_true)

private theorem move27314 : moveTest 27314 = true := by kernel_check_true
private theorem target27314 : target (flat 27314) = 6494 := of_decide_eq_true (by kernel_check_true)

private theorem move27315 : moveTest 27315 = true := by kernel_check_true
private theorem target27315 : target (flat 27315) = 6537 := of_decide_eq_true (by kernel_check_true)

private theorem move27316 : moveTest 27316 = true := by kernel_check_true
private theorem target27316 : target (flat 27316) = 6517 := of_decide_eq_true (by kernel_check_true)

private theorem move27317 : moveTest 27317 = true := by kernel_check_true
private theorem target27317 : target (flat 27317) = 6548 := of_decide_eq_true (by kernel_check_true)

private theorem move27318 : moveTest 27318 = true := by kernel_check_true
private theorem target27318 : target (flat 27318) = 6512 := of_decide_eq_true (by kernel_check_true)

private theorem move27319 : moveTest 27319 = true := by kernel_check_true
private theorem target27319 : target (flat 27319) = 6546 := of_decide_eq_true (by kernel_check_true)

private theorem move27320 : moveTest 27320 = true := by kernel_check_true
private theorem target27320 : target (flat 27320) = 6515 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 27305 ≤ a) (hi : a < 27321) :
    CheckedAddress a := by
  have choice : a = 27305 ∨ a = 27306 ∨ a = 27307 ∨ a = 27308 ∨ a = 27309 ∨ a = 27310 ∨ a = 27311 ∨ a = 27312 ∨ a = 27313 ∨ a = 27314 ∨ a = 27315 ∨ a = 27316 ∨ a = 27317 ∨ a = 27318 ∨ a = 27319 ∨ a = 27320 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27305]
    exact ⟨move27305, price6538⟩
  · unfold CheckedAddress
    rw [target27306]
    exact ⟨move27306, price6516⟩
  · unfold CheckedAddress
    rw [target27307]
    exact ⟨move27307, price6547⟩
  · unfold CheckedAddress
    rw [target27308]
    exact ⟨move27308, price6510⟩
  · unfold CheckedAddress
    rw [target27309]
    exact ⟨move27309, price6486⟩
  · unfold CheckedAddress
    rw [target27310]
    exact ⟨move27310, price6531⟩
  · unfold CheckedAddress
    rw [target27311]
    exact ⟨move27311, price6492⟩
  · unfold CheckedAddress
    rw [target27312]
    exact ⟨move27312, price6493⟩
  · unfold CheckedAddress
    rw [target27313]
    exact ⟨move27313, price6536⟩
  · unfold CheckedAddress
    rw [target27314]
    exact ⟨move27314, price6494⟩
  · unfold CheckedAddress
    rw [target27315]
    exact ⟨move27315, price6537⟩
  · unfold CheckedAddress
    rw [target27316]
    exact ⟨move27316, price6517⟩
  · unfold CheckedAddress
    rw [target27317]
    exact ⟨move27317, price6548⟩
  · unfold CheckedAddress
    rw [target27318]
    exact ⟨move27318, price6512⟩
  · unfold CheckedAddress
    rw [target27319]
    exact ⟨move27319, price6546⟩
  · unfold CheckedAddress
    rw [target27320]
    exact ⟨move27320, price6515⟩

end Levine.RankThreeLowCharts.Chart61
