import Levine.RankThreeLowCharts.Chart405SharedShards.Input
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67242 : moveTest 67242 = true := by kernel_check_true
private theorem target67242 : target (flat 67242) = 23760 := of_decide_eq_true (by kernel_check_true)

private theorem move67243 : moveTest 67243 = true := by kernel_check_true
private theorem target67243 : target (flat 67243) = 23756 := of_decide_eq_true (by kernel_check_true)

private theorem move67244 : moveTest 67244 = true := by kernel_check_true
private theorem target67244 : target (flat 67244) = 23746 := of_decide_eq_true (by kernel_check_true)

private theorem move67245 : moveTest 67245 = true := by kernel_check_true
private theorem target67245 : target (flat 67245) = 23791 := of_decide_eq_true (by kernel_check_true)

private theorem move67246 : moveTest 67246 = true := by kernel_check_true
private theorem target67246 : target (flat 67246) = 23793 := of_decide_eq_true (by kernel_check_true)

private theorem move67247 : moveTest 67247 = true := by kernel_check_true
private theorem target67247 : target (flat 67247) = 23743 := of_decide_eq_true (by kernel_check_true)

private theorem move67248 : moveTest 67248 = true := by kernel_check_true
private theorem target67248 : target (flat 67248) = 23778 := of_decide_eq_true (by kernel_check_true)

private theorem move67249 : moveTest 67249 = true := by kernel_check_true
private theorem target67249 : target (flat 67249) = 23787 := of_decide_eq_true (by kernel_check_true)

private theorem move67250 : moveTest 67250 = true := by kernel_check_true
private theorem target67250 : target (flat 67250) = 23740 := of_decide_eq_true (by kernel_check_true)

private theorem move67251 : moveTest 67251 = true := by kernel_check_true
private theorem target67251 : target (flat 67251) = 23744 := of_decide_eq_true (by kernel_check_true)

private theorem move67252 : moveTest 67252 = true := by kernel_check_true
private theorem target67252 : target (flat 67252) = 23745 := of_decide_eq_true (by kernel_check_true)

private theorem move67253 : moveTest 67253 = true := by kernel_check_true
private theorem target67253 : target (flat 67253) = 23737 := of_decide_eq_true (by kernel_check_true)

private theorem move67254 : moveTest 67254 = true := by kernel_check_true
private theorem target67254 : target (flat 67254) = 23736 := of_decide_eq_true (by kernel_check_true)

private theorem move67255 : moveTest 67255 = true := by kernel_check_true
private theorem target67255 : target (flat 67255) = 23781 := of_decide_eq_true (by kernel_check_true)

private theorem move67256 : moveTest 67256 = true := by kernel_check_true
private theorem target67256 : target (flat 67256) = 23755 := of_decide_eq_true (by kernel_check_true)

private theorem move67257 : moveTest 67257 = true := by kernel_check_true
private theorem target67257 : target (flat 67257) = 23759 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 67242 ≤ a) (hi : a < 67258) :
    CheckedAddress a := by
  have choice : a = 67242 ∨ a = 67243 ∨ a = 67244 ∨ a = 67245 ∨ a = 67246 ∨ a = 67247 ∨ a = 67248 ∨ a = 67249 ∨ a = 67250 ∨ a = 67251 ∨ a = 67252 ∨ a = 67253 ∨ a = 67254 ∨ a = 67255 ∨ a = 67256 ∨ a = 67257 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67242]
    exact ⟨move67242, price23760⟩
  · unfold CheckedAddress
    rw [target67243]
    exact ⟨move67243, price23756⟩
  · unfold CheckedAddress
    rw [target67244]
    exact ⟨move67244, price23746⟩
  · unfold CheckedAddress
    rw [target67245]
    exact ⟨move67245, price23791⟩
  · unfold CheckedAddress
    rw [target67246]
    exact ⟨move67246, price23793⟩
  · unfold CheckedAddress
    rw [target67247]
    exact ⟨move67247, price23743⟩
  · unfold CheckedAddress
    rw [target67248]
    exact ⟨move67248, price23778⟩
  · unfold CheckedAddress
    rw [target67249]
    exact ⟨move67249, price23787⟩
  · unfold CheckedAddress
    rw [target67250]
    exact ⟨move67250, price23740⟩
  · unfold CheckedAddress
    rw [target67251]
    exact ⟨move67251, price23744⟩
  · unfold CheckedAddress
    rw [target67252]
    exact ⟨move67252, price23745⟩
  · unfold CheckedAddress
    rw [target67253]
    exact ⟨move67253, price23737⟩
  · unfold CheckedAddress
    rw [target67254]
    exact ⟨move67254, price23736⟩
  · unfold CheckedAddress
    rw [target67255]
    exact ⟨move67255, price23781⟩
  · unfold CheckedAddress
    rw [target67256]
    exact ⟨move67256, price23755⟩
  · unfold CheckedAddress
    rw [target67257]
    exact ⟨move67257, price23759⟩

end Levine.RankThreeLowCharts.Chart405
