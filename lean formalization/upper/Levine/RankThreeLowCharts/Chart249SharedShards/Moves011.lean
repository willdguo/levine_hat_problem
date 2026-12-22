import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50331 : moveTest 50331 = true := by kernel_check_true
private theorem target50331 : target (flat 50331) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50332 : moveTest 50332 = true := by kernel_check_true
private theorem target50332 : target (flat 50332) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50333 : moveTest 50333 = true := by kernel_check_true
private theorem target50333 : target (flat 50333) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50334 : moveTest 50334 = true := by kernel_check_true
private theorem target50334 : target (flat 50334) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50335 : moveTest 50335 = true := by kernel_check_true
private theorem target50335 : target (flat 50335) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50336 : moveTest 50336 = true := by kernel_check_true
private theorem target50336 : target (flat 50336) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50337 : moveTest 50337 = true := by kernel_check_true
private theorem target50337 : target (flat 50337) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50338 : moveTest 50338 = true := by kernel_check_true
private theorem target50338 : target (flat 50338) = 17142 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 50331 ≤ a) (hi : a < 50339) :
    CheckedAddress a := by
  have choice : a = 50331 ∨ a = 50332 ∨ a = 50333 ∨ a = 50334 ∨ a = 50335 ∨ a = 50336 ∨ a = 50337 ∨ a = 50338 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50331]
    exact ⟨move50331, price17143⟩
  · unfold CheckedAddress
    rw [target50332]
    exact ⟨move50332, price17139⟩
  · unfold CheckedAddress
    rw [target50333]
    exact ⟨move50333, price17137⟩
  · unfold CheckedAddress
    rw [target50334]
    exact ⟨move50334, price17143⟩
  · unfold CheckedAddress
    rw [target50335]
    exact ⟨move50335, price17138⟩
  · unfold CheckedAddress
    rw [target50336]
    exact ⟨move50336, price17143⟩
  · unfold CheckedAddress
    rw [target50337]
    exact ⟨move50337, price17142⟩
  · unfold CheckedAddress
    rw [target50338]
    exact ⟨move50338, price17142⟩

end Levine.RankThreeLowCharts.Chart249
