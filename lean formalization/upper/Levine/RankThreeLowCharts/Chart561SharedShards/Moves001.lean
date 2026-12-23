import Levine.RankThreeLowCharts.Chart561SharedShards.Input
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84154 : moveTest 84154 = true := by kernel_check_true
private theorem target84154 : target (flat 84154) = 33234 := of_decide_eq_true (by kernel_check_true)

private theorem move84155 : moveTest 84155 = true := by kernel_check_true
private theorem target84155 : target (flat 84155) = 33246 := of_decide_eq_true (by kernel_check_true)

private theorem move84156 : moveTest 84156 = true := by kernel_check_true
private theorem target84156 : target (flat 84156) = 33247 := of_decide_eq_true (by kernel_check_true)

private theorem move84157 : moveTest 84157 = true := by kernel_check_true
private theorem target84157 : target (flat 84157) = 33245 := of_decide_eq_true (by kernel_check_true)

private theorem move84158 : moveTest 84158 = true := by kernel_check_true
private theorem target84158 : target (flat 84158) = 33240 := of_decide_eq_true (by kernel_check_true)

private theorem move84159 : moveTest 84159 = true := by kernel_check_true
private theorem target84159 : target (flat 84159) = 33235 := of_decide_eq_true (by kernel_check_true)

private theorem move84160 : moveTest 84160 = true := by kernel_check_true
private theorem target84160 : target (flat 84160) = 33260 := of_decide_eq_true (by kernel_check_true)

private theorem move84161 : moveTest 84161 = true := by kernel_check_true
private theorem target84161 : target (flat 84161) = 33241 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 84154 ≤ a) (hi : a < 84162) :
    CheckedAddress a := by
  have choice : a = 84154 ∨ a = 84155 ∨ a = 84156 ∨ a = 84157 ∨ a = 84158 ∨ a = 84159 ∨ a = 84160 ∨ a = 84161 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84154]
    exact ⟨move84154, price33234⟩
  · unfold CheckedAddress
    rw [target84155]
    exact ⟨move84155, price33246⟩
  · unfold CheckedAddress
    rw [target84156]
    exact ⟨move84156, price33247⟩
  · unfold CheckedAddress
    rw [target84157]
    exact ⟨move84157, price33245⟩
  · unfold CheckedAddress
    rw [target84158]
    exact ⟨move84158, price33240⟩
  · unfold CheckedAddress
    rw [target84159]
    exact ⟨move84159, price33235⟩
  · unfold CheckedAddress
    rw [target84160]
    exact ⟨move84160, price33260⟩
  · unfold CheckedAddress
    rw [target84161]
    exact ⟨move84161, price33241⟩

end Levine.RankThreeLowCharts.Chart561
