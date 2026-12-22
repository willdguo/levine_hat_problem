import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18947 : moveTest 18947 = true := by kernel_check_true
private theorem target18947 : target (flat 18947) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move18948 : moveTest 18948 = true := by kernel_check_true
private theorem target18948 : target (flat 18948) = 3251 := of_decide_eq_true (by kernel_check_true)

private theorem move18949 : moveTest 18949 = true := by kernel_check_true
private theorem target18949 : target (flat 18949) = 3258 := of_decide_eq_true (by kernel_check_true)

private theorem move18950 : moveTest 18950 = true := by kernel_check_true
private theorem target18950 : target (flat 18950) = 3254 := of_decide_eq_true (by kernel_check_true)

private theorem move18951 : moveTest 18951 = true := by kernel_check_true
private theorem target18951 : target (flat 18951) = 3254 := of_decide_eq_true (by kernel_check_true)

private theorem move18952 : moveTest 18952 = true := by kernel_check_true
private theorem target18952 : target (flat 18952) = 3254 := of_decide_eq_true (by kernel_check_true)

private theorem move18953 : moveTest 18953 = true := by kernel_check_true
private theorem target18953 : target (flat 18953) = 3251 := of_decide_eq_true (by kernel_check_true)

private theorem move18954 : moveTest 18954 = true := by kernel_check_true
private theorem target18954 : target (flat 18954) = 3256 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 18947 ≤ a) (hi : a < 18955) :
    CheckedAddress a := by
  have choice : a = 18947 ∨ a = 18948 ∨ a = 18949 ∨ a = 18950 ∨ a = 18951 ∨ a = 18952 ∨ a = 18953 ∨ a = 18954 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18947]
    exact ⟨move18947, price3256⟩
  · unfold CheckedAddress
    rw [target18948]
    exact ⟨move18948, price3251⟩
  · unfold CheckedAddress
    rw [target18949]
    exact ⟨move18949, price3258⟩
  · unfold CheckedAddress
    rw [target18950]
    exact ⟨move18950, price3254⟩
  · unfold CheckedAddress
    rw [target18951]
    exact ⟨move18951, price3254⟩
  · unfold CheckedAddress
    rw [target18952]
    exact ⟨move18952, price3254⟩
  · unfold CheckedAddress
    rw [target18953]
    exact ⟨move18953, price3251⟩
  · unfold CheckedAddress
    rw [target18954]
    exact ⟨move18954, price3256⟩

end Levine.RankThreeLowCharts.Chart41
