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

private theorem move50435 : moveTest 50435 = true := by kernel_check_true
private theorem target50435 : target (flat 50435) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50436 : moveTest 50436 = true := by kernel_check_true
private theorem target50436 : target (flat 50436) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50437 : moveTest 50437 = true := by kernel_check_true
private theorem target50437 : target (flat 50437) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50438 : moveTest 50438 = true := by kernel_check_true
private theorem target50438 : target (flat 50438) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50439 : moveTest 50439 = true := by kernel_check_true
private theorem target50439 : target (flat 50439) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50440 : moveTest 50440 = true := by kernel_check_true
private theorem target50440 : target (flat 50440) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50441 : moveTest 50441 = true := by kernel_check_true
private theorem target50441 : target (flat 50441) = 17142 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 50435 ≤ a) (hi : a < 50442) :
    CheckedAddress a := by
  have choice : a = 50435 ∨ a = 50436 ∨ a = 50437 ∨ a = 50438 ∨ a = 50439 ∨ a = 50440 ∨ a = 50441 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50435]
    exact ⟨move50435, price17137⟩
  · unfold CheckedAddress
    rw [target50436]
    exact ⟨move50436, price17139⟩
  · unfold CheckedAddress
    rw [target50437]
    exact ⟨move50437, price17139⟩
  · unfold CheckedAddress
    rw [target50438]
    exact ⟨move50438, price17138⟩
  · unfold CheckedAddress
    rw [target50439]
    exact ⟨move50439, price17143⟩
  · unfold CheckedAddress
    rw [target50440]
    exact ⟨move50440, price17143⟩
  · unfold CheckedAddress
    rw [target50441]
    exact ⟨move50441, price17142⟩

end Levine.RankThreeLowCharts.Chart249
