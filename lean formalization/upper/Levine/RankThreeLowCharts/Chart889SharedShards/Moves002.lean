import Levine.RankThreeLowCharts.Chart889SharedShards.Input
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart889
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100094 : moveTest 100094 = true := by kernel_check_true
private theorem target100094 : target (flat 100094) = 42701 := of_decide_eq_true (by kernel_check_true)

private theorem move100095 : moveTest 100095 = true := by kernel_check_true
private theorem target100095 : target (flat 100095) = 42706 := of_decide_eq_true (by kernel_check_true)

private theorem move100096 : moveTest 100096 = true := by kernel_check_true
private theorem target100096 : target (flat 100096) = 42699 := of_decide_eq_true (by kernel_check_true)

private theorem move100097 : moveTest 100097 = true := by kernel_check_true
private theorem target100097 : target (flat 100097) = 42681 := of_decide_eq_true (by kernel_check_true)

private theorem move100098 : moveTest 100098 = true := by kernel_check_true
private theorem target100098 : target (flat 100098) = 42667 := of_decide_eq_true (by kernel_check_true)

private theorem move100099 : moveTest 100099 = true := by kernel_check_true
private theorem target100099 : target (flat 100099) = 42677 := of_decide_eq_true (by kernel_check_true)

private theorem move100100 : moveTest 100100 = true := by kernel_check_true
private theorem target100100 : target (flat 100100) = 42671 := of_decide_eq_true (by kernel_check_true)

private theorem move100101 : moveTest 100101 = true := by kernel_check_true
private theorem target100101 : target (flat 100101) = 42688 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 100094 ≤ a) (hi : a < 100102) :
    CheckedAddress a := by
  have choice : a = 100094 ∨ a = 100095 ∨ a = 100096 ∨ a = 100097 ∨ a = 100098 ∨ a = 100099 ∨ a = 100100 ∨ a = 100101 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100094]
    exact ⟨move100094, price42701⟩
  · unfold CheckedAddress
    rw [target100095]
    exact ⟨move100095, price42706⟩
  · unfold CheckedAddress
    rw [target100096]
    exact ⟨move100096, price42699⟩
  · unfold CheckedAddress
    rw [target100097]
    exact ⟨move100097, price42681⟩
  · unfold CheckedAddress
    rw [target100098]
    exact ⟨move100098, price42667⟩
  · unfold CheckedAddress
    rw [target100099]
    exact ⟨move100099, price42677⟩
  · unfold CheckedAddress
    rw [target100100]
    exact ⟨move100100, price42671⟩
  · unfold CheckedAddress
    rw [target100101]
    exact ⟨move100101, price42688⟩

end Levine.RankThreeLowCharts.Chart889
