import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50259 : moveTest 50259 = true := by kernel_check_true
private theorem target50259 : target (flat 50259) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50260 : moveTest 50260 = true := by kernel_check_true
private theorem target50260 : target (flat 50260) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50261 : moveTest 50261 = true := by kernel_check_true
private theorem target50261 : target (flat 50261) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50262 : moveTest 50262 = true := by kernel_check_true
private theorem target50262 : target (flat 50262) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50263 : moveTest 50263 = true := by kernel_check_true
private theorem target50263 : target (flat 50263) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50264 : moveTest 50264 = true := by kernel_check_true
private theorem target50264 : target (flat 50264) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50265 : moveTest 50265 = true := by kernel_check_true
private theorem target50265 : target (flat 50265) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50266 : moveTest 50266 = true := by kernel_check_true
private theorem target50266 : target (flat 50266) = 17143 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 50259 ≤ a) (hi : a < 50267) :
    CheckedAddress a := by
  have choice : a = 50259 ∨ a = 50260 ∨ a = 50261 ∨ a = 50262 ∨ a = 50263 ∨ a = 50264 ∨ a = 50265 ∨ a = 50266 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50259]
    exact ⟨move50259, price17136⟩
  · unfold CheckedAddress
    rw [target50260]
    exact ⟨move50260, price17141⟩
  · unfold CheckedAddress
    rw [target50261]
    exact ⟨move50261, price17141⟩
  · unfold CheckedAddress
    rw [target50262]
    exact ⟨move50262, price17143⟩
  · unfold CheckedAddress
    rw [target50263]
    exact ⟨move50263, price17136⟩
  · unfold CheckedAddress
    rw [target50264]
    exact ⟨move50264, price17141⟩
  · unfold CheckedAddress
    rw [target50265]
    exact ⟨move50265, price17141⟩
  · unfold CheckedAddress
    rw [target50266]
    exact ⟨move50266, price17143⟩

end Levine.RankThreeLowCharts.Chart249
