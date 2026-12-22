import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58305 : moveTest 58305 = true := by kernel_check_true
private theorem target58305 : target (flat 58305) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58306 : moveTest 58306 = true := by kernel_check_true
private theorem target58306 : target (flat 58306) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58307 : moveTest 58307 = true := by kernel_check_true
private theorem target58307 : target (flat 58307) = 19152 := of_decide_eq_true (by kernel_check_true)

private theorem move58308 : moveTest 58308 = true := by kernel_check_true
private theorem target58308 : target (flat 58308) = 19155 := of_decide_eq_true (by kernel_check_true)

private theorem move58309 : moveTest 58309 = true := by kernel_check_true
private theorem target58309 : target (flat 58309) = 19143 := of_decide_eq_true (by kernel_check_true)

private theorem move58310 : moveTest 58310 = true := by kernel_check_true
private theorem target58310 : target (flat 58310) = 19156 := of_decide_eq_true (by kernel_check_true)

private theorem move58311 : moveTest 58311 = true := by kernel_check_true
private theorem target58311 : target (flat 58311) = 19156 := of_decide_eq_true (by kernel_check_true)

private theorem move58312 : moveTest 58312 = true := by kernel_check_true
private theorem target58312 : target (flat 58312) = 19165 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 58305 ≤ a) (hi : a < 58313) :
    CheckedAddress a := by
  have choice : a = 58305 ∨ a = 58306 ∨ a = 58307 ∨ a = 58308 ∨ a = 58309 ∨ a = 58310 ∨ a = 58311 ∨ a = 58312 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58305]
    exact ⟨move58305, price19160⟩
  · unfold CheckedAddress
    rw [target58306]
    exact ⟨move58306, price19160⟩
  · unfold CheckedAddress
    rw [target58307]
    exact ⟨move58307, price19152⟩
  · unfold CheckedAddress
    rw [target58308]
    exact ⟨move58308, price19155⟩
  · unfold CheckedAddress
    rw [target58309]
    exact ⟨move58309, price19143⟩
  · unfold CheckedAddress
    rw [target58310]
    exact ⟨move58310, price19156⟩
  · unfold CheckedAddress
    rw [target58311]
    exact ⟨move58311, price19156⟩
  · unfold CheckedAddress
    rw [target58312]
    exact ⟨move58312, price19165⟩

end Levine.RankThreeLowCharts.Chart290
