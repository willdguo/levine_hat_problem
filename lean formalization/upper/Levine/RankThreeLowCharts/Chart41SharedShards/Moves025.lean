import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move19067 : moveTest 19067 = true := by kernel_check_true
private theorem target19067 : target (flat 19067) = 3251 := of_decide_eq_true (by kernel_check_true)

private theorem move19068 : moveTest 19068 = true := by kernel_check_true
private theorem target19068 : target (flat 19068) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move19069 : moveTest 19069 = true := by kernel_check_true
private theorem target19069 : target (flat 19069) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move19070 : moveTest 19070 = true := by kernel_check_true
private theorem target19070 : target (flat 19070) = 3263 := of_decide_eq_true (by kernel_check_true)

private theorem move19071 : moveTest 19071 = true := by kernel_check_true
private theorem target19071 : target (flat 19071) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move19072 : moveTest 19072 = true := by kernel_check_true
private theorem target19072 : target (flat 19072) = 3260 := of_decide_eq_true (by kernel_check_true)

private theorem move19073 : moveTest 19073 = true := by kernel_check_true
private theorem target19073 : target (flat 19073) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move19074 : moveTest 19074 = true := by kernel_check_true
private theorem target19074 : target (flat 19074) = 3271 := of_decide_eq_true (by kernel_check_true)


theorem moves25 (a : ℕ) (lo : 19067 ≤ a) (hi : a < 19075) :
    CheckedAddress a := by
  have choice : a = 19067 ∨ a = 19068 ∨ a = 19069 ∨ a = 19070 ∨ a = 19071 ∨ a = 19072 ∨ a = 19073 ∨ a = 19074 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19067]
    exact ⟨move19067, price3251⟩
  · unfold CheckedAddress
    rw [target19068]
    exact ⟨move19068, price3256⟩
  · unfold CheckedAddress
    rw [target19069]
    exact ⟨move19069, price3256⟩
  · unfold CheckedAddress
    rw [target19070]
    exact ⟨move19070, price3263⟩
  · unfold CheckedAddress
    rw [target19071]
    exact ⟨move19071, price3271⟩
  · unfold CheckedAddress
    rw [target19072]
    exact ⟨move19072, price3260⟩
  · unfold CheckedAddress
    rw [target19073]
    exact ⟨move19073, price3271⟩
  · unfold CheckedAddress
    rw [target19074]
    exact ⟨move19074, price3271⟩

end Levine.RankThreeLowCharts.Chart41
