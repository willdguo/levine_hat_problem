import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50123 : moveTest 50123 = true := by kernel_check_true
private theorem target50123 : target (flat 50123) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50124 : moveTest 50124 = true := by kernel_check_true
private theorem target50124 : target (flat 50124) = 17121 := of_decide_eq_true (by kernel_check_true)

private theorem move50125 : moveTest 50125 = true := by kernel_check_true
private theorem target50125 : target (flat 50125) = 17109 := of_decide_eq_true (by kernel_check_true)

private theorem move50126 : moveTest 50126 = true := by kernel_check_true
private theorem target50126 : target (flat 50126) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50127 : moveTest 50127 = true := by kernel_check_true
private theorem target50127 : target (flat 50127) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50128 : moveTest 50128 = true := by kernel_check_true
private theorem target50128 : target (flat 50128) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50129 : moveTest 50129 = true := by kernel_check_true
private theorem target50129 : target (flat 50129) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50130 : moveTest 50130 = true := by kernel_check_true
private theorem target50130 : target (flat 50130) = 17121 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 50123 ≤ a) (hi : a < 50131) :
    CheckedAddress a := by
  have choice : a = 50123 ∨ a = 50124 ∨ a = 50125 ∨ a = 50126 ∨ a = 50127 ∨ a = 50128 ∨ a = 50129 ∨ a = 50130 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50123]
    exact ⟨move50123, price17113⟩
  · unfold CheckedAddress
    rw [target50124]
    exact ⟨move50124, price17121⟩
  · unfold CheckedAddress
    rw [target50125]
    exact ⟨move50125, price17109⟩
  · unfold CheckedAddress
    rw [target50126]
    exact ⟨move50126, price17114⟩
  · unfold CheckedAddress
    rw [target50127]
    exact ⟨move50127, price17122⟩
  · unfold CheckedAddress
    rw [target50128]
    exact ⟨move50128, price17110⟩
  · unfold CheckedAddress
    rw [target50129]
    exact ⟨move50129, price17113⟩
  · unfold CheckedAddress
    rw [target50130]
    exact ⟨move50130, price17121⟩

end Levine.RankThreeLowCharts.Chart245
