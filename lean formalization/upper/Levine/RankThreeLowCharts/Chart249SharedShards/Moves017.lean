import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50379 : moveTest 50379 = true := by kernel_check_true
private theorem target50379 : target (flat 50379) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50380 : moveTest 50380 = true := by kernel_check_true
private theorem target50380 : target (flat 50380) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50381 : moveTest 50381 = true := by kernel_check_true
private theorem target50381 : target (flat 50381) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50382 : moveTest 50382 = true := by kernel_check_true
private theorem target50382 : target (flat 50382) = 17133 := of_decide_eq_true (by kernel_check_true)

private theorem move50383 : moveTest 50383 = true := by kernel_check_true
private theorem target50383 : target (flat 50383) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50384 : moveTest 50384 = true := by kernel_check_true
private theorem target50384 : target (flat 50384) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50385 : moveTest 50385 = true := by kernel_check_true
private theorem target50385 : target (flat 50385) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50386 : moveTest 50386 = true := by kernel_check_true
private theorem target50386 : target (flat 50386) = 17137 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 50379 ≤ a) (hi : a < 50387) :
    CheckedAddress a := by
  have choice : a = 50379 ∨ a = 50380 ∨ a = 50381 ∨ a = 50382 ∨ a = 50383 ∨ a = 50384 ∨ a = 50385 ∨ a = 50386 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50379]
    exact ⟨move50379, price17142⟩
  · unfold CheckedAddress
    rw [target50380]
    exact ⟨move50380, price17135⟩
  · unfold CheckedAddress
    rw [target50381]
    exact ⟨move50381, price17142⟩
  · unfold CheckedAddress
    rw [target50382]
    exact ⟨move50382, price17133⟩
  · unfold CheckedAddress
    rw [target50383]
    exact ⟨move50383, price17137⟩
  · unfold CheckedAddress
    rw [target50384]
    exact ⟨move50384, price17135⟩
  · unfold CheckedAddress
    rw [target50385]
    exact ⟨move50385, price17135⟩
  · unfold CheckedAddress
    rw [target50386]
    exact ⟨move50386, price17137⟩

end Levine.RankThreeLowCharts.Chart249
