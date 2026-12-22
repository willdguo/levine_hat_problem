import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50395 : moveTest 50395 = true := by kernel_check_true
private theorem target50395 : target (flat 50395) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50396 : moveTest 50396 = true := by kernel_check_true
private theorem target50396 : target (flat 50396) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50397 : moveTest 50397 = true := by kernel_check_true
private theorem target50397 : target (flat 50397) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50398 : moveTest 50398 = true := by kernel_check_true
private theorem target50398 : target (flat 50398) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50399 : moveTest 50399 = true := by kernel_check_true
private theorem target50399 : target (flat 50399) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50400 : moveTest 50400 = true := by kernel_check_true
private theorem target50400 : target (flat 50400) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50401 : moveTest 50401 = true := by kernel_check_true
private theorem target50401 : target (flat 50401) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50402 : moveTest 50402 = true := by kernel_check_true
private theorem target50402 : target (flat 50402) = 17136 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 50395 ≤ a) (hi : a < 50403) :
    CheckedAddress a := by
  have choice : a = 50395 ∨ a = 50396 ∨ a = 50397 ∨ a = 50398 ∨ a = 50399 ∨ a = 50400 ∨ a = 50401 ∨ a = 50402 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50395]
    exact ⟨move50395, price17136⟩
  · unfold CheckedAddress
    rw [target50396]
    exact ⟨move50396, price17132⟩
  · unfold CheckedAddress
    rw [target50397]
    exact ⟨move50397, price17134⟩
  · unfold CheckedAddress
    rw [target50398]
    exact ⟨move50398, price17134⟩
  · unfold CheckedAddress
    rw [target50399]
    exact ⟨move50399, price17141⟩
  · unfold CheckedAddress
    rw [target50400]
    exact ⟨move50400, price17136⟩
  · unfold CheckedAddress
    rw [target50401]
    exact ⟨move50401, price17141⟩
  · unfold CheckedAddress
    rw [target50402]
    exact ⟨move50402, price17136⟩

end Levine.RankThreeLowCharts.Chart249
