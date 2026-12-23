import Levine.RankThreeLowCharts.Chart405SharedShards.Input
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67210 : moveTest 67210 = true := by kernel_check_true
private theorem target67210 : target (flat 67210) = 23737 := of_decide_eq_true (by kernel_check_true)

private theorem move67211 : moveTest 67211 = true := by kernel_check_true
private theorem target67211 : target (flat 67211) = 23772 := of_decide_eq_true (by kernel_check_true)

private theorem move67212 : moveTest 67212 = true := by kernel_check_true
private theorem target67212 : target (flat 67212) = 23740 := of_decide_eq_true (by kernel_check_true)

private theorem move67213 : moveTest 67213 = true := by kernel_check_true
private theorem target67213 : target (flat 67213) = 23786 := of_decide_eq_true (by kernel_check_true)

private theorem move67214 : moveTest 67214 = true := by kernel_check_true
private theorem target67214 : target (flat 67214) = 23743 := of_decide_eq_true (by kernel_check_true)

private theorem move67215 : moveTest 67215 = true := by kernel_check_true
private theorem target67215 : target (flat 67215) = 23746 := of_decide_eq_true (by kernel_check_true)

private theorem move67216 : moveTest 67216 = true := by kernel_check_true
private theorem target67216 : target (flat 67216) = 23736 := of_decide_eq_true (by kernel_check_true)

private theorem move67217 : moveTest 67217 = true := by kernel_check_true
private theorem target67217 : target (flat 67217) = 23758 := of_decide_eq_true (by kernel_check_true)

private theorem move67218 : moveTest 67218 = true := by kernel_check_true
private theorem target67218 : target (flat 67218) = 23778 := of_decide_eq_true (by kernel_check_true)

private theorem move67219 : moveTest 67219 = true := by kernel_check_true
private theorem target67219 : target (flat 67219) = 23791 := of_decide_eq_true (by kernel_check_true)

private theorem move67220 : moveTest 67220 = true := by kernel_check_true
private theorem target67220 : target (flat 67220) = 23755 := of_decide_eq_true (by kernel_check_true)

private theorem move67221 : moveTest 67221 = true := by kernel_check_true
private theorem target67221 : target (flat 67221) = 23775 := of_decide_eq_true (by kernel_check_true)

private theorem move67222 : moveTest 67222 = true := by kernel_check_true
private theorem target67222 : target (flat 67222) = 23787 := of_decide_eq_true (by kernel_check_true)

private theorem move67223 : moveTest 67223 = true := by kernel_check_true
private theorem target67223 : target (flat 67223) = 23793 := of_decide_eq_true (by kernel_check_true)

private theorem move67224 : moveTest 67224 = true := by kernel_check_true
private theorem target67224 : target (flat 67224) = 23759 := of_decide_eq_true (by kernel_check_true)

private theorem move67225 : moveTest 67225 = true := by kernel_check_true
private theorem target67225 : target (flat 67225) = 23751 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 67210 ≤ a) (hi : a < 67226) :
    CheckedAddress a := by
  have choice : a = 67210 ∨ a = 67211 ∨ a = 67212 ∨ a = 67213 ∨ a = 67214 ∨ a = 67215 ∨ a = 67216 ∨ a = 67217 ∨ a = 67218 ∨ a = 67219 ∨ a = 67220 ∨ a = 67221 ∨ a = 67222 ∨ a = 67223 ∨ a = 67224 ∨ a = 67225 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67210]
    exact ⟨move67210, price23737⟩
  · unfold CheckedAddress
    rw [target67211]
    exact ⟨move67211, price23772⟩
  · unfold CheckedAddress
    rw [target67212]
    exact ⟨move67212, price23740⟩
  · unfold CheckedAddress
    rw [target67213]
    exact ⟨move67213, price23786⟩
  · unfold CheckedAddress
    rw [target67214]
    exact ⟨move67214, price23743⟩
  · unfold CheckedAddress
    rw [target67215]
    exact ⟨move67215, price23746⟩
  · unfold CheckedAddress
    rw [target67216]
    exact ⟨move67216, price23736⟩
  · unfold CheckedAddress
    rw [target67217]
    exact ⟨move67217, price23758⟩
  · unfold CheckedAddress
    rw [target67218]
    exact ⟨move67218, price23778⟩
  · unfold CheckedAddress
    rw [target67219]
    exact ⟨move67219, price23791⟩
  · unfold CheckedAddress
    rw [target67220]
    exact ⟨move67220, price23755⟩
  · unfold CheckedAddress
    rw [target67221]
    exact ⟨move67221, price23775⟩
  · unfold CheckedAddress
    rw [target67222]
    exact ⟨move67222, price23787⟩
  · unfold CheckedAddress
    rw [target67223]
    exact ⟨move67223, price23793⟩
  · unfold CheckedAddress
    rw [target67224]
    exact ⟨move67224, price23759⟩
  · unfold CheckedAddress
    rw [target67225]
    exact ⟨move67225, price23751⟩

end Levine.RankThreeLowCharts.Chart405
