import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18875 : moveTest 18875 = true := by kernel_check_true
private theorem target18875 : target (flat 18875) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move18876 : moveTest 18876 = true := by kernel_check_true
private theorem target18876 : target (flat 18876) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move18877 : moveTest 18877 = true := by kernel_check_true
private theorem target18877 : target (flat 18877) = 3258 := of_decide_eq_true (by kernel_check_true)

private theorem move18878 : moveTest 18878 = true := by kernel_check_true
private theorem target18878 : target (flat 18878) = 3272 := of_decide_eq_true (by kernel_check_true)

private theorem move18879 : moveTest 18879 = true := by kernel_check_true
private theorem target18879 : target (flat 18879) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move18880 : moveTest 18880 = true := by kernel_check_true
private theorem target18880 : target (flat 18880) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move18881 : moveTest 18881 = true := by kernel_check_true
private theorem target18881 : target (flat 18881) = 3257 := of_decide_eq_true (by kernel_check_true)

private theorem move18882 : moveTest 18882 = true := by kernel_check_true
private theorem target18882 : target (flat 18882) = 3268 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 18875 ≤ a) (hi : a < 18883) :
    CheckedAddress a := by
  have choice : a = 18875 ∨ a = 18876 ∨ a = 18877 ∨ a = 18878 ∨ a = 18879 ∨ a = 18880 ∨ a = 18881 ∨ a = 18882 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18875]
    exact ⟨move18875, price3256⟩
  · unfold CheckedAddress
    rw [target18876]
    exact ⟨move18876, price3256⟩
  · unfold CheckedAddress
    rw [target18877]
    exact ⟨move18877, price3258⟩
  · unfold CheckedAddress
    rw [target18878]
    exact ⟨move18878, price3272⟩
  · unfold CheckedAddress
    rw [target18879]
    exact ⟨move18879, price3271⟩
  · unfold CheckedAddress
    rw [target18880]
    exact ⟨move18880, price3271⟩
  · unfold CheckedAddress
    rw [target18881]
    exact ⟨move18881, price3257⟩
  · unfold CheckedAddress
    rw [target18882]
    exact ⟨move18882, price3268⟩

end Levine.RankThreeLowCharts.Chart41
