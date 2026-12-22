import Levine.RankThreeLowCharts.Chart249SharedShards.Input
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart249SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50299 : moveTest 50299 = true := by kernel_check_true
private theorem target50299 : target (flat 50299) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50300 : moveTest 50300 = true := by kernel_check_true
private theorem target50300 : target (flat 50300) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50301 : moveTest 50301 = true := by kernel_check_true
private theorem target50301 : target (flat 50301) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50302 : moveTest 50302 = true := by kernel_check_true
private theorem target50302 : target (flat 50302) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50303 : moveTest 50303 = true := by kernel_check_true
private theorem target50303 : target (flat 50303) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50304 : moveTest 50304 = true := by kernel_check_true
private theorem target50304 : target (flat 50304) = 17135 := of_decide_eq_true (by kernel_check_true)

private theorem move50305 : moveTest 50305 = true := by kernel_check_true
private theorem target50305 : target (flat 50305) = 17142 := of_decide_eq_true (by kernel_check_true)

private theorem move50306 : moveTest 50306 = true := by kernel_check_true
private theorem target50306 : target (flat 50306) = 17140 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 50299 ≤ a) (hi : a < 50307) :
    CheckedAddress a := by
  have choice : a = 50299 ∨ a = 50300 ∨ a = 50301 ∨ a = 50302 ∨ a = 50303 ∨ a = 50304 ∨ a = 50305 ∨ a = 50306 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50299]
    exact ⟨move50299, price17135⟩
  · unfold CheckedAddress
    rw [target50300]
    exact ⟨move50300, price17142⟩
  · unfold CheckedAddress
    rw [target50301]
    exact ⟨move50301, price17142⟩
  · unfold CheckedAddress
    rw [target50302]
    exact ⟨move50302, price17135⟩
  · unfold CheckedAddress
    rw [target50303]
    exact ⟨move50303, price17142⟩
  · unfold CheckedAddress
    rw [target50304]
    exact ⟨move50304, price17135⟩
  · unfold CheckedAddress
    rw [target50305]
    exact ⟨move50305, price17142⟩
  · unfold CheckedAddress
    rw [target50306]
    exact ⟨move50306, price17140⟩

end Levine.RankThreeLowCharts.Chart249
