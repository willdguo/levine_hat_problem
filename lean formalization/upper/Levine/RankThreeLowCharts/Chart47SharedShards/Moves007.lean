import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20128 : moveTest 20128 = true := by kernel_check_true
private theorem target20128 : target (flat 20128) = 3857 := of_decide_eq_true (by kernel_check_true)

private theorem move20129 : moveTest 20129 = true := by kernel_check_true
private theorem target20129 : target (flat 20129) = 3899 := of_decide_eq_true (by kernel_check_true)

private theorem move20130 : moveTest 20130 = true := by kernel_check_true
private theorem target20130 : target (flat 20130) = 3888 := of_decide_eq_true (by kernel_check_true)

private theorem move20131 : moveTest 20131 = true := by kernel_check_true
private theorem target20131 : target (flat 20131) = 3888 := of_decide_eq_true (by kernel_check_true)

private theorem move20132 : moveTest 20132 = true := by kernel_check_true
private theorem target20132 : target (flat 20132) = 3857 := of_decide_eq_true (by kernel_check_true)

private theorem move20133 : moveTest 20133 = true := by kernel_check_true
private theorem target20133 : target (flat 20133) = 3899 := of_decide_eq_true (by kernel_check_true)

private theorem move20134 : moveTest 20134 = true := by kernel_check_true
private theorem target20134 : target (flat 20134) = 3879 := of_decide_eq_true (by kernel_check_true)

private theorem move20135 : moveTest 20135 = true := by kernel_check_true
private theorem target20135 : target (flat 20135) = 3916 := of_decide_eq_true (by kernel_check_true)

private theorem move20136 : moveTest 20136 = true := by kernel_check_true
private theorem target20136 : target (flat 20136) = 3868 := of_decide_eq_true (by kernel_check_true)

private theorem move20137 : moveTest 20137 = true := by kernel_check_true
private theorem target20137 : target (flat 20137) = 3874 := of_decide_eq_true (by kernel_check_true)

private theorem move20138 : moveTest 20138 = true := by kernel_check_true
private theorem target20138 : target (flat 20138) = 3911 := of_decide_eq_true (by kernel_check_true)

private theorem move20139 : moveTest 20139 = true := by kernel_check_true
private theorem target20139 : target (flat 20139) = 3881 := of_decide_eq_true (by kernel_check_true)

private theorem move20140 : moveTest 20140 = true := by kernel_check_true
private theorem target20140 : target (flat 20140) = 3853 := of_decide_eq_true (by kernel_check_true)

private theorem move20141 : moveTest 20141 = true := by kernel_check_true
private theorem target20141 : target (flat 20141) = 3895 := of_decide_eq_true (by kernel_check_true)

private theorem move20142 : moveTest 20142 = true := by kernel_check_true
private theorem target20142 : target (flat 20142) = 3862 := of_decide_eq_true (by kernel_check_true)

private theorem move20143 : moveTest 20143 = true := by kernel_check_true
private theorem target20143 : target (flat 20143) = 3871 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 20128 ≤ a) (hi : a < 20144) :
    CheckedAddress a := by
  have choice : a = 20128 ∨ a = 20129 ∨ a = 20130 ∨ a = 20131 ∨ a = 20132 ∨ a = 20133 ∨ a = 20134 ∨ a = 20135 ∨ a = 20136 ∨ a = 20137 ∨ a = 20138 ∨ a = 20139 ∨ a = 20140 ∨ a = 20141 ∨ a = 20142 ∨ a = 20143 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20128]
    exact ⟨move20128, price3857⟩
  · unfold CheckedAddress
    rw [target20129]
    exact ⟨move20129, price3899⟩
  · unfold CheckedAddress
    rw [target20130]
    exact ⟨move20130, price3888⟩
  · unfold CheckedAddress
    rw [target20131]
    exact ⟨move20131, price3888⟩
  · unfold CheckedAddress
    rw [target20132]
    exact ⟨move20132, price3857⟩
  · unfold CheckedAddress
    rw [target20133]
    exact ⟨move20133, price3899⟩
  · unfold CheckedAddress
    rw [target20134]
    exact ⟨move20134, price3879⟩
  · unfold CheckedAddress
    rw [target20135]
    exact ⟨move20135, price3916⟩
  · unfold CheckedAddress
    rw [target20136]
    exact ⟨move20136, price3868⟩
  · unfold CheckedAddress
    rw [target20137]
    exact ⟨move20137, price3874⟩
  · unfold CheckedAddress
    rw [target20138]
    exact ⟨move20138, price3911⟩
  · unfold CheckedAddress
    rw [target20139]
    exact ⟨move20139, price3881⟩
  · unfold CheckedAddress
    rw [target20140]
    exact ⟨move20140, price3853⟩
  · unfold CheckedAddress
    rw [target20141]
    exact ⟨move20141, price3895⟩
  · unfold CheckedAddress
    rw [target20142]
    exact ⟨move20142, price3862⟩
  · unfold CheckedAddress
    rw [target20143]
    exact ⟨move20143, price3871⟩

end Levine.RankThreeLowCharts.Chart47
