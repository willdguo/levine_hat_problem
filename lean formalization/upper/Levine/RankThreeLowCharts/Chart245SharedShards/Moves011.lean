import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50115 : moveTest 50115 = true := by kernel_check_true
private theorem target50115 : target (flat 50115) = 17104 := of_decide_eq_true (by kernel_check_true)

private theorem move50116 : moveTest 50116 = true := by kernel_check_true
private theorem target50116 : target (flat 50116) = 17106 := of_decide_eq_true (by kernel_check_true)

private theorem move50117 : moveTest 50117 = true := by kernel_check_true
private theorem target50117 : target (flat 50117) = 17105 := of_decide_eq_true (by kernel_check_true)

private theorem move50118 : moveTest 50118 = true := by kernel_check_true
private theorem target50118 : target (flat 50118) = 17112 := of_decide_eq_true (by kernel_check_true)

private theorem move50119 : moveTest 50119 = true := by kernel_check_true
private theorem target50119 : target (flat 50119) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50120 : moveTest 50120 = true := by kernel_check_true
private theorem target50120 : target (flat 50120) = 17119 := of_decide_eq_true (by kernel_check_true)

private theorem move50121 : moveTest 50121 = true := by kernel_check_true
private theorem target50121 : target (flat 50121) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50122 : moveTest 50122 = true := by kernel_check_true
private theorem target50122 : target (flat 50122) = 17110 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 50115 ≤ a) (hi : a < 50123) :
    CheckedAddress a := by
  have choice : a = 50115 ∨ a = 50116 ∨ a = 50117 ∨ a = 50118 ∨ a = 50119 ∨ a = 50120 ∨ a = 50121 ∨ a = 50122 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50115]
    exact ⟨move50115, price17104⟩
  · unfold CheckedAddress
    rw [target50116]
    exact ⟨move50116, price17106⟩
  · unfold CheckedAddress
    rw [target50117]
    exact ⟨move50117, price17105⟩
  · unfold CheckedAddress
    rw [target50118]
    exact ⟨move50118, price17112⟩
  · unfold CheckedAddress
    rw [target50119]
    exact ⟨move50119, price17120⟩
  · unfold CheckedAddress
    rw [target50120]
    exact ⟨move50120, price17119⟩
  · unfold CheckedAddress
    rw [target50121]
    exact ⟨move50121, price17122⟩
  · unfold CheckedAddress
    rw [target50122]
    exact ⟨move50122, price17110⟩

end Levine.RankThreeLowCharts.Chart245
