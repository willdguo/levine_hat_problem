import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20144 : moveTest 20144 = true := by kernel_check_true
private theorem target20144 : target (flat 20144) = 3908 := of_decide_eq_true (by kernel_check_true)

private theorem move20145 : moveTest 20145 = true := by kernel_check_true
private theorem target20145 : target (flat 20145) = 3850 := of_decide_eq_true (by kernel_check_true)

private theorem move20146 : moveTest 20146 = true := by kernel_check_true
private theorem target20146 : target (flat 20146) = 3892 := of_decide_eq_true (by kernel_check_true)

private theorem move20147 : moveTest 20147 = true := by kernel_check_true
private theorem target20147 : target (flat 20147) = 3868 := of_decide_eq_true (by kernel_check_true)

private theorem move20148 : moveTest 20148 = true := by kernel_check_true
private theorem target20148 : target (flat 20148) = 3879 := of_decide_eq_true (by kernel_check_true)

private theorem move20149 : moveTest 20149 = true := by kernel_check_true
private theorem target20149 : target (flat 20149) = 3916 := of_decide_eq_true (by kernel_check_true)

private theorem move20150 : moveTest 20150 = true := by kernel_check_true
private theorem target20150 : target (flat 20150) = 3862 := of_decide_eq_true (by kernel_check_true)

private theorem move20151 : moveTest 20151 = true := by kernel_check_true
private theorem target20151 : target (flat 20151) = 3871 := of_decide_eq_true (by kernel_check_true)

private theorem move20152 : moveTest 20152 = true := by kernel_check_true
private theorem target20152 : target (flat 20152) = 3908 := of_decide_eq_true (by kernel_check_true)

private theorem move20153 : moveTest 20153 = true := by kernel_check_true
private theorem target20153 : target (flat 20153) = 3850 := of_decide_eq_true (by kernel_check_true)

private theorem move20154 : moveTest 20154 = true := by kernel_check_true
private theorem target20154 : target (flat 20154) = 3892 := of_decide_eq_true (by kernel_check_true)

private theorem move20155 : moveTest 20155 = true := by kernel_check_true
private theorem target20155 : target (flat 20155) = 3874 := of_decide_eq_true (by kernel_check_true)

private theorem move20156 : moveTest 20156 = true := by kernel_check_true
private theorem target20156 : target (flat 20156) = 3911 := of_decide_eq_true (by kernel_check_true)

private theorem move20157 : moveTest 20157 = true := by kernel_check_true
private theorem target20157 : target (flat 20157) = 3881 := of_decide_eq_true (by kernel_check_true)

private theorem move20158 : moveTest 20158 = true := by kernel_check_true
private theorem target20158 : target (flat 20158) = 3853 := of_decide_eq_true (by kernel_check_true)

private theorem move20159 : moveTest 20159 = true := by kernel_check_true
private theorem target20159 : target (flat 20159) = 3895 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 20144 ≤ a) (hi : a < 20160) :
    CheckedAddress a := by
  have choice : a = 20144 ∨ a = 20145 ∨ a = 20146 ∨ a = 20147 ∨ a = 20148 ∨ a = 20149 ∨ a = 20150 ∨ a = 20151 ∨ a = 20152 ∨ a = 20153 ∨ a = 20154 ∨ a = 20155 ∨ a = 20156 ∨ a = 20157 ∨ a = 20158 ∨ a = 20159 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20144]
    exact ⟨move20144, price3908⟩
  · unfold CheckedAddress
    rw [target20145]
    exact ⟨move20145, price3850⟩
  · unfold CheckedAddress
    rw [target20146]
    exact ⟨move20146, price3892⟩
  · unfold CheckedAddress
    rw [target20147]
    exact ⟨move20147, price3868⟩
  · unfold CheckedAddress
    rw [target20148]
    exact ⟨move20148, price3879⟩
  · unfold CheckedAddress
    rw [target20149]
    exact ⟨move20149, price3916⟩
  · unfold CheckedAddress
    rw [target20150]
    exact ⟨move20150, price3862⟩
  · unfold CheckedAddress
    rw [target20151]
    exact ⟨move20151, price3871⟩
  · unfold CheckedAddress
    rw [target20152]
    exact ⟨move20152, price3908⟩
  · unfold CheckedAddress
    rw [target20153]
    exact ⟨move20153, price3850⟩
  · unfold CheckedAddress
    rw [target20154]
    exact ⟨move20154, price3892⟩
  · unfold CheckedAddress
    rw [target20155]
    exact ⟨move20155, price3874⟩
  · unfold CheckedAddress
    rw [target20156]
    exact ⟨move20156, price3911⟩
  · unfold CheckedAddress
    rw [target20157]
    exact ⟨move20157, price3881⟩
  · unfold CheckedAddress
    rw [target20158]
    exact ⟨move20158, price3853⟩
  · unfold CheckedAddress
    rw [target20159]
    exact ⟨move20159, price3895⟩

end Levine.RankThreeLowCharts.Chart47
