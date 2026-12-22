import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18891 : moveTest 18891 = true := by kernel_check_true
private theorem target18891 : target (flat 18891) = 3258 := of_decide_eq_true (by kernel_check_true)

private theorem move18892 : moveTest 18892 = true := by kernel_check_true
private theorem target18892 : target (flat 18892) = 3272 := of_decide_eq_true (by kernel_check_true)

private theorem move18893 : moveTest 18893 = true := by kernel_check_true
private theorem target18893 : target (flat 18893) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move18894 : moveTest 18894 = true := by kernel_check_true
private theorem target18894 : target (flat 18894) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move18895 : moveTest 18895 = true := by kernel_check_true
private theorem target18895 : target (flat 18895) = 3265 := of_decide_eq_true (by kernel_check_true)

private theorem move18896 : moveTest 18896 = true := by kernel_check_true
private theorem target18896 : target (flat 18896) = 3269 := of_decide_eq_true (by kernel_check_true)

private theorem move18897 : moveTest 18897 = true := by kernel_check_true
private theorem target18897 : target (flat 18897) = 3254 := of_decide_eq_true (by kernel_check_true)

private theorem move18898 : moveTest 18898 = true := by kernel_check_true
private theorem target18898 : target (flat 18898) = 3266 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 18891 ≤ a) (hi : a < 18899) :
    CheckedAddress a := by
  have choice : a = 18891 ∨ a = 18892 ∨ a = 18893 ∨ a = 18894 ∨ a = 18895 ∨ a = 18896 ∨ a = 18897 ∨ a = 18898 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18891]
    exact ⟨move18891, price3258⟩
  · unfold CheckedAddress
    rw [target18892]
    exact ⟨move18892, price3272⟩
  · unfold CheckedAddress
    rw [target18893]
    exact ⟨move18893, price3271⟩
  · unfold CheckedAddress
    rw [target18894]
    exact ⟨move18894, price3271⟩
  · unfold CheckedAddress
    rw [target18895]
    exact ⟨move18895, price3265⟩
  · unfold CheckedAddress
    rw [target18896]
    exact ⟨move18896, price3269⟩
  · unfold CheckedAddress
    rw [target18897]
    exact ⟨move18897, price3254⟩
  · unfold CheckedAddress
    rw [target18898]
    exact ⟨move18898, price3266⟩

end Levine.RankThreeLowCharts.Chart41
