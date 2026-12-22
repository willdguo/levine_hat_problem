import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50411 : moveTest 50411 = true := by kernel_check_true
private theorem target50411 : target (flat 50411) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50412 : moveTest 50412 = true := by kernel_check_true
private theorem target50412 : target (flat 50412) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50413 : moveTest 50413 = true := by kernel_check_true
private theorem target50413 : target (flat 50413) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50414 : moveTest 50414 = true := by kernel_check_true
private theorem target50414 : target (flat 50414) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50415 : moveTest 50415 = true := by kernel_check_true
private theorem target50415 : target (flat 50415) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50416 : moveTest 50416 = true := by kernel_check_true
private theorem target50416 : target (flat 50416) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50417 : moveTest 50417 = true := by kernel_check_true
private theorem target50417 : target (flat 50417) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50418 : moveTest 50418 = true := by kernel_check_true
private theorem target50418 : target (flat 50418) = 17139 := of_decide_eq_true (by kernel_check_true)


theorem moves21 (a : ℕ) (lo : 50411 ≤ a) (hi : a < 50419) :
    CheckedAddress a := by
  have choice : a = 50411 ∨ a = 50412 ∨ a = 50413 ∨ a = 50414 ∨ a = 50415 ∨ a = 50416 ∨ a = 50417 ∨ a = 50418 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50411]
    exact ⟨move50411, price17137⟩
  · unfold CheckedAddress
    rw [target50412]
    exact ⟨move50412, price17135⟩
  · unfold CheckedAddress
    rw [target50413]
    exact ⟨move50413, price17135⟩
  · unfold CheckedAddress
    rw [target50414]
    exact ⟨move50414, price17137⟩
  · unfold CheckedAddress
    rw [target50415]
    exact ⟨move50415, price17137⟩
  · unfold CheckedAddress
    rw [target50416]
    exact ⟨move50416, price17135⟩
  · unfold CheckedAddress
    rw [target50417]
    exact ⟨move50417, price17142⟩
  · unfold CheckedAddress
    rw [target50418]
    exact ⟨move50418, price17139⟩

end Levine.RankThreeLowCharts.Chart249
