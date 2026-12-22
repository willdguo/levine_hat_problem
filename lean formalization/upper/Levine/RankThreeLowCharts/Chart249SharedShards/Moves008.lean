import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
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

private theorem move50307 : moveTest 50307 = true := by kernel_check_true
private theorem target50307 : target (flat 50307) = 17140 := of_decide_eq_true (by kernel_check_true)

private theorem move50308 : moveTest 50308 = true := by kernel_check_true
private theorem target50308 : target (flat 50308) = 17143 := of_decide_eq_true (by kernel_check_true)

private theorem move50309 : moveTest 50309 = true := by kernel_check_true
private theorem target50309 : target (flat 50309) = 17137 := of_decide_eq_true (by kernel_check_true)

private theorem move50310 : moveTest 50310 = true := by kernel_check_true
private theorem target50310 : target (flat 50310) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50311 : moveTest 50311 = true := by kernel_check_true
private theorem target50311 : target (flat 50311) = 17139 := of_decide_eq_true (by kernel_check_true)

private theorem move50312 : moveTest 50312 = true := by kernel_check_true
private theorem target50312 : target (flat 50312) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50313 : moveTest 50313 = true := by kernel_check_true
private theorem target50313 : target (flat 50313) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50314 : moveTest 50314 = true := by kernel_check_true
private theorem target50314 : target (flat 50314) = 17140 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 50307 ≤ a) (hi : a < 50315) :
    CheckedAddress a := by
  have choice : a = 50307 ∨ a = 50308 ∨ a = 50309 ∨ a = 50310 ∨ a = 50311 ∨ a = 50312 ∨ a = 50313 ∨ a = 50314 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50307]
    exact ⟨move50307, price17140⟩
  · unfold CheckedAddress
    rw [target50308]
    exact ⟨move50308, price17143⟩
  · unfold CheckedAddress
    rw [target50309]
    exact ⟨move50309, price17137⟩
  · unfold CheckedAddress
    rw [target50310]
    exact ⟨move50310, price17139⟩
  · unfold CheckedAddress
    rw [target50311]
    exact ⟨move50311, price17139⟩
  · unfold CheckedAddress
    rw [target50312]
    exact ⟨move50312, price17135⟩
  · unfold CheckedAddress
    rw [target50313]
    exact ⟨move50313, price17142⟩
  · unfold CheckedAddress
    rw [target50314]
    exact ⟨move50314, price17140⟩

end Levine.RankThreeLowCharts.Chart249
