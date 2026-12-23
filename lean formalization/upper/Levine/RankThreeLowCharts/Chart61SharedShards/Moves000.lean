import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27193 : moveTest 27193 = true := by kernel_check_true
private theorem target27193 : target (flat 27193) = 6500 := of_decide_eq_true (by kernel_check_true)

private theorem move27194 : moveTest 27194 = true := by kernel_check_true
private theorem target27194 : target (flat 27194) = 6539 := of_decide_eq_true (by kernel_check_true)

private theorem move27195 : moveTest 27195 = true := by kernel_check_true
private theorem target27195 : target (flat 27195) = 6499 := of_decide_eq_true (by kernel_check_true)

private theorem move27196 : moveTest 27196 = true := by kernel_check_true
private theorem target27196 : target (flat 27196) = 6478 := of_decide_eq_true (by kernel_check_true)

private theorem move27197 : moveTest 27197 = true := by kernel_check_true
private theorem target27197 : target (flat 27197) = 6523 := of_decide_eq_true (by kernel_check_true)

private theorem move27198 : moveTest 27198 = true := by kernel_check_true
private theorem target27198 : target (flat 27198) = 6505 := of_decide_eq_true (by kernel_check_true)

private theorem move27199 : moveTest 27199 = true := by kernel_check_true
private theorem target27199 : target (flat 27199) = 6501 := of_decide_eq_true (by kernel_check_true)

private theorem move27200 : moveTest 27200 = true := by kernel_check_true
private theorem target27200 : target (flat 27200) = 6540 := of_decide_eq_true (by kernel_check_true)

private theorem move27201 : moveTest 27201 = true := by kernel_check_true
private theorem target27201 : target (flat 27201) = 6503 := of_decide_eq_true (by kernel_check_true)

private theorem move27202 : moveTest 27202 = true := by kernel_check_true
private theorem target27202 : target (flat 27202) = 6502 := of_decide_eq_true (by kernel_check_true)

private theorem move27203 : moveTest 27203 = true := by kernel_check_true
private theorem target27203 : target (flat 27203) = 6541 := of_decide_eq_true (by kernel_check_true)

private theorem move27204 : moveTest 27204 = true := by kernel_check_true
private theorem target27204 : target (flat 27204) = 6479 := of_decide_eq_true (by kernel_check_true)

private theorem move27205 : moveTest 27205 = true := by kernel_check_true
private theorem target27205 : target (flat 27205) = 6524 := of_decide_eq_true (by kernel_check_true)

private theorem move27206 : moveTest 27206 = true := by kernel_check_true
private theorem target27206 : target (flat 27206) = 6506 := of_decide_eq_true (by kernel_check_true)

private theorem move27207 : moveTest 27207 = true := by kernel_check_true
private theorem target27207 : target (flat 27207) = 6542 := of_decide_eq_true (by kernel_check_true)

private theorem move27208 : moveTest 27208 = true := by kernel_check_true
private theorem target27208 : target (flat 27208) = 6500 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 27193 ≤ a) (hi : a < 27209) :
    CheckedAddress a := by
  have choice : a = 27193 ∨ a = 27194 ∨ a = 27195 ∨ a = 27196 ∨ a = 27197 ∨ a = 27198 ∨ a = 27199 ∨ a = 27200 ∨ a = 27201 ∨ a = 27202 ∨ a = 27203 ∨ a = 27204 ∨ a = 27205 ∨ a = 27206 ∨ a = 27207 ∨ a = 27208 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27193]
    exact ⟨move27193, price6500⟩
  · unfold CheckedAddress
    rw [target27194]
    exact ⟨move27194, price6539⟩
  · unfold CheckedAddress
    rw [target27195]
    exact ⟨move27195, price6499⟩
  · unfold CheckedAddress
    rw [target27196]
    exact ⟨move27196, price6478⟩
  · unfold CheckedAddress
    rw [target27197]
    exact ⟨move27197, price6523⟩
  · unfold CheckedAddress
    rw [target27198]
    exact ⟨move27198, price6505⟩
  · unfold CheckedAddress
    rw [target27199]
    exact ⟨move27199, price6501⟩
  · unfold CheckedAddress
    rw [target27200]
    exact ⟨move27200, price6540⟩
  · unfold CheckedAddress
    rw [target27201]
    exact ⟨move27201, price6503⟩
  · unfold CheckedAddress
    rw [target27202]
    exact ⟨move27202, price6502⟩
  · unfold CheckedAddress
    rw [target27203]
    exact ⟨move27203, price6541⟩
  · unfold CheckedAddress
    rw [target27204]
    exact ⟨move27204, price6479⟩
  · unfold CheckedAddress
    rw [target27205]
    exact ⟨move27205, price6524⟩
  · unfold CheckedAddress
    rw [target27206]
    exact ⟨move27206, price6506⟩
  · unfold CheckedAddress
    rw [target27207]
    exact ⟨move27207, price6542⟩
  · unfold CheckedAddress
    rw [target27208]
    exact ⟨move27208, price6500⟩

end Levine.RankThreeLowCharts.Chart61
