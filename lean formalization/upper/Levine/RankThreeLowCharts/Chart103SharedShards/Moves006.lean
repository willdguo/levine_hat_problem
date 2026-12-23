import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34218 : moveTest 34218 = true := by kernel_check_true
private theorem target34218 : target (flat 34218) = 10904 := of_decide_eq_true (by kernel_check_true)

private theorem move34219 : moveTest 34219 = true := by kernel_check_true
private theorem target34219 : target (flat 34219) = 10905 := of_decide_eq_true (by kernel_check_true)

private theorem move34220 : moveTest 34220 = true := by kernel_check_true
private theorem target34220 : target (flat 34220) = 10858 := of_decide_eq_true (by kernel_check_true)

private theorem move34221 : moveTest 34221 = true := by kernel_check_true
private theorem target34221 : target (flat 34221) = 10877 := of_decide_eq_true (by kernel_check_true)

private theorem move34222 : moveTest 34222 = true := by kernel_check_true
private theorem target34222 : target (flat 34222) = 10877 := of_decide_eq_true (by kernel_check_true)

private theorem move34223 : moveTest 34223 = true := by kernel_check_true
private theorem target34223 : target (flat 34223) = 10927 := of_decide_eq_true (by kernel_check_true)

private theorem move34224 : moveTest 34224 = true := by kernel_check_true
private theorem target34224 : target (flat 34224) = 10906 := of_decide_eq_true (by kernel_check_true)

private theorem move34225 : moveTest 34225 = true := by kernel_check_true
private theorem target34225 : target (flat 34225) = 10906 := of_decide_eq_true (by kernel_check_true)

private theorem move34226 : moveTest 34226 = true := by kernel_check_true
private theorem target34226 : target (flat 34226) = 10905 := of_decide_eq_true (by kernel_check_true)

private theorem move34227 : moveTest 34227 = true := by kernel_check_true
private theorem target34227 : target (flat 34227) = 10858 := of_decide_eq_true (by kernel_check_true)

private theorem move34228 : moveTest 34228 = true := by kernel_check_true
private theorem target34228 : target (flat 34228) = 10877 := of_decide_eq_true (by kernel_check_true)

private theorem move34229 : moveTest 34229 = true := by kernel_check_true
private theorem target34229 : target (flat 34229) = 10877 := of_decide_eq_true (by kernel_check_true)

private theorem move34230 : moveTest 34230 = true := by kernel_check_true
private theorem target34230 : target (flat 34230) = 10927 := of_decide_eq_true (by kernel_check_true)

private theorem move34231 : moveTest 34231 = true := by kernel_check_true
private theorem target34231 : target (flat 34231) = 10906 := of_decide_eq_true (by kernel_check_true)

private theorem move34232 : moveTest 34232 = true := by kernel_check_true
private theorem target34232 : target (flat 34232) = 10906 := of_decide_eq_true (by kernel_check_true)

private theorem move34233 : moveTest 34233 = true := by kernel_check_true
private theorem target34233 : target (flat 34233) = 10859 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 34218 ≤ a) (hi : a < 34234) :
    CheckedAddress a := by
  have choice : a = 34218 ∨ a = 34219 ∨ a = 34220 ∨ a = 34221 ∨ a = 34222 ∨ a = 34223 ∨ a = 34224 ∨ a = 34225 ∨ a = 34226 ∨ a = 34227 ∨ a = 34228 ∨ a = 34229 ∨ a = 34230 ∨ a = 34231 ∨ a = 34232 ∨ a = 34233 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34218]
    exact ⟨move34218, price10904⟩
  · unfold CheckedAddress
    rw [target34219]
    exact ⟨move34219, price10905⟩
  · unfold CheckedAddress
    rw [target34220]
    exact ⟨move34220, price10858⟩
  · unfold CheckedAddress
    rw [target34221]
    exact ⟨move34221, price10877⟩
  · unfold CheckedAddress
    rw [target34222]
    exact ⟨move34222, price10877⟩
  · unfold CheckedAddress
    rw [target34223]
    exact ⟨move34223, price10927⟩
  · unfold CheckedAddress
    rw [target34224]
    exact ⟨move34224, price10906⟩
  · unfold CheckedAddress
    rw [target34225]
    exact ⟨move34225, price10906⟩
  · unfold CheckedAddress
    rw [target34226]
    exact ⟨move34226, price10905⟩
  · unfold CheckedAddress
    rw [target34227]
    exact ⟨move34227, price10858⟩
  · unfold CheckedAddress
    rw [target34228]
    exact ⟨move34228, price10877⟩
  · unfold CheckedAddress
    rw [target34229]
    exact ⟨move34229, price10877⟩
  · unfold CheckedAddress
    rw [target34230]
    exact ⟨move34230, price10927⟩
  · unfold CheckedAddress
    rw [target34231]
    exact ⟨move34231, price10906⟩
  · unfold CheckedAddress
    rw [target34232]
    exact ⟨move34232, price10906⟩
  · unfold CheckedAddress
    rw [target34233]
    exact ⟨move34233, price10859⟩

end Levine.RankThreeLowCharts.Chart103
