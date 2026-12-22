import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110304 : moveTest 110304 = true := by kernel_check_true
private theorem target110304 : target (flat 110304) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110305 : moveTest 110305 = true := by kernel_check_true
private theorem target110305 : target (flat 110305) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110306 : moveTest 110306 = true := by kernel_check_true
private theorem target110306 : target (flat 110306) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110307 : moveTest 110307 = true := by kernel_check_true
private theorem target110307 : target (flat 110307) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110308 : moveTest 110308 = true := by kernel_check_true
private theorem target110308 : target (flat 110308) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110309 : moveTest 110309 = true := by kernel_check_true
private theorem target110309 : target (flat 110309) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110310 : moveTest 110310 = true := by kernel_check_true
private theorem target110310 : target (flat 110310) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110311 : moveTest 110311 = true := by kernel_check_true
private theorem target110311 : target (flat 110311) = 46714 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 110304 ≤ a) (hi : a < 110312) :
    CheckedAddress a := by
  have choice : a = 110304 ∨ a = 110305 ∨ a = 110306 ∨ a = 110307 ∨ a = 110308 ∨ a = 110309 ∨ a = 110310 ∨ a = 110311 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110304]
    exact ⟨move110304, price46714⟩
  · unfold CheckedAddress
    rw [target110305]
    exact ⟨move110305, price46714⟩
  · unfold CheckedAddress
    rw [target110306]
    exact ⟨move110306, price46714⟩
  · unfold CheckedAddress
    rw [target110307]
    exact ⟨move110307, price46714⟩
  · unfold CheckedAddress
    rw [target110308]
    exact ⟨move110308, price46714⟩
  · unfold CheckedAddress
    rw [target110309]
    exact ⟨move110309, price46714⟩
  · unfold CheckedAddress
    rw [target110310]
    exact ⟨move110310, price46714⟩
  · unfold CheckedAddress
    rw [target110311]
    exact ⟨move110311, price46714⟩

end Levine.RankThreeLowCharts.Chart1183
