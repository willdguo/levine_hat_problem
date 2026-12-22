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

private theorem move50419 : moveTest 50419 = true := by kernel_check_true
private theorem target50419 : target (flat 50419) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50420 : moveTest 50420 = true := by kernel_check_true
private theorem target50420 : target (flat 50420) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50421 : moveTest 50421 = true := by kernel_check_true
private theorem target50421 : target (flat 50421) = 17140 := of_decide_eq_true (by kernel_check_true)

private theorem move50422 : moveTest 50422 = true := by kernel_check_true
private theorem target50422 : target (flat 50422) = 17140 := of_decide_eq_true (by kernel_check_true)

private theorem move50423 : moveTest 50423 = true := by kernel_check_true
private theorem target50423 : target (flat 50423) = 17138 := of_decide_eq_true (by kernel_check_true)

private theorem move50424 : moveTest 50424 = true := by kernel_check_true
private theorem target50424 : target (flat 50424) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50425 : moveTest 50425 = true := by kernel_check_true
private theorem target50425 : target (flat 50425) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50426 : moveTest 50426 = true := by kernel_check_true
private theorem target50426 : target (flat 50426) = 17142 := of_decide_eq_true (by kernel_check_true)


theorem moves22 (a : ℕ) (lo : 50419 ≤ a) (hi : a < 50427) :
    CheckedAddress a := by
  have choice : a = 50419 ∨ a = 50420 ∨ a = 50421 ∨ a = 50422 ∨ a = 50423 ∨ a = 50424 ∨ a = 50425 ∨ a = 50426 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50419]
    exact ⟨move50419, price17139⟩
  · unfold CheckedAddress
    rw [target50420]
    exact ⟨move50420, price17142⟩
  · unfold CheckedAddress
    rw [target50421]
    exact ⟨move50421, price17140⟩
  · unfold CheckedAddress
    rw [target50422]
    exact ⟨move50422, price17140⟩
  · unfold CheckedAddress
    rw [target50423]
    exact ⟨move50423, price17138⟩
  · unfold CheckedAddress
    rw [target50424]
    exact ⟨move50424, price17143⟩
  · unfold CheckedAddress
    rw [target50425]
    exact ⟨move50425, price17143⟩
  · unfold CheckedAddress
    rw [target50426]
    exact ⟨move50426, price17142⟩

end Levine.RankThreeLowCharts.Chart249
