import Levine.RankThreeLowCharts.Chart889SharedShards.Input
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart889
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100102 : moveTest 100102 = true := by kernel_check_true
private theorem target100102 : target (flat 100102) = 42669 := of_decide_eq_true (by kernel_check_true)

private theorem move100103 : moveTest 100103 = true := by kernel_check_true
private theorem target100103 : target (flat 100103) = 42705 := of_decide_eq_true (by kernel_check_true)

private theorem move100104 : moveTest 100104 = true := by kernel_check_true
private theorem target100104 : target (flat 100104) = 42691 := of_decide_eq_true (by kernel_check_true)

private theorem move100105 : moveTest 100105 = true := by kernel_check_true
private theorem target100105 : target (flat 100105) = 42696 := of_decide_eq_true (by kernel_check_true)

private theorem move100106 : moveTest 100106 = true := by kernel_check_true
private theorem target100106 : target (flat 100106) = 42687 := of_decide_eq_true (by kernel_check_true)

private theorem move100107 : moveTest 100107 = true := by kernel_check_true
private theorem target100107 : target (flat 100107) = 42673 := of_decide_eq_true (by kernel_check_true)

private theorem move100108 : moveTest 100108 = true := by kernel_check_true
private theorem target100108 : target (flat 100108) = 42716 := of_decide_eq_true (by kernel_check_true)

private theorem move100109 : moveTest 100109 = true := by kernel_check_true
private theorem target100109 : target (flat 100109) = 42711 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 100102 ≤ a) (hi : a < 100110) :
    CheckedAddress a := by
  have choice : a = 100102 ∨ a = 100103 ∨ a = 100104 ∨ a = 100105 ∨ a = 100106 ∨ a = 100107 ∨ a = 100108 ∨ a = 100109 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100102]
    exact ⟨move100102, price42669⟩
  · unfold CheckedAddress
    rw [target100103]
    exact ⟨move100103, price42705⟩
  · unfold CheckedAddress
    rw [target100104]
    exact ⟨move100104, price42691⟩
  · unfold CheckedAddress
    rw [target100105]
    exact ⟨move100105, price42696⟩
  · unfold CheckedAddress
    rw [target100106]
    exact ⟨move100106, price42687⟩
  · unfold CheckedAddress
    rw [target100107]
    exact ⟨move100107, price42673⟩
  · unfold CheckedAddress
    rw [target100108]
    exact ⟨move100108, price42716⟩
  · unfold CheckedAddress
    rw [target100109]
    exact ⟨move100109, price42711⟩

end Levine.RankThreeLowCharts.Chart889
