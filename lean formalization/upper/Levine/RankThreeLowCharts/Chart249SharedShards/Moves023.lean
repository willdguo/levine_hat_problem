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

private theorem move50427 : moveTest 50427 = true := by kernel_check_true
private theorem target50427 : target (flat 50427) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50428 : moveTest 50428 = true := by kernel_check_true
private theorem target50428 : target (flat 50428) = 17132 := of_decide_eq_true (by kernel_check_true)

private theorem move50429 : moveTest 50429 = true := by kernel_check_true
private theorem target50429 : target (flat 50429) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50430 : moveTest 50430 = true := by kernel_check_true
private theorem target50430 : target (flat 50430) = 17134 := of_decide_eq_true (by kernel_check_true)

private theorem move50431 : moveTest 50431 = true := by kernel_check_true
private theorem target50431 : target (flat 50431) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50432 : moveTest 50432 = true := by kernel_check_true
private theorem target50432 : target (flat 50432) = 17136 := of_decide_eq_true (by kernel_check_true)

private theorem move50433 : moveTest 50433 = true := by kernel_check_true
private theorem target50433 : target (flat 50433) = 17141 := of_decide_eq_true (by kernel_check_true)

private theorem move50434 : moveTest 50434 = true := by kernel_check_true
private theorem target50434 : target (flat 50434) = 17136 := of_decide_eq_true (by kernel_check_true)


theorem moves23 (a : ℕ) (lo : 50427 ≤ a) (hi : a < 50435) :
    CheckedAddress a := by
  have choice : a = 50427 ∨ a = 50428 ∨ a = 50429 ∨ a = 50430 ∨ a = 50431 ∨ a = 50432 ∨ a = 50433 ∨ a = 50434 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50427]
    exact ⟨move50427, price17136⟩
  · unfold CheckedAddress
    rw [target50428]
    exact ⟨move50428, price17132⟩
  · unfold CheckedAddress
    rw [target50429]
    exact ⟨move50429, price17134⟩
  · unfold CheckedAddress
    rw [target50430]
    exact ⟨move50430, price17134⟩
  · unfold CheckedAddress
    rw [target50431]
    exact ⟨move50431, price17141⟩
  · unfold CheckedAddress
    rw [target50432]
    exact ⟨move50432, price17136⟩
  · unfold CheckedAddress
    rw [target50433]
    exact ⟨move50433, price17141⟩
  · unfold CheckedAddress
    rw [target50434]
    exact ⟨move50434, price17136⟩

end Levine.RankThreeLowCharts.Chart249
