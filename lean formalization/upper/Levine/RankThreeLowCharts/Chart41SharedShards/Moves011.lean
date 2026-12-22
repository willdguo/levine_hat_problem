import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18955 : moveTest 18955 = true := by kernel_check_true
private theorem target18955 : target (flat 18955) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move18956 : moveTest 18956 = true := by kernel_check_true
private theorem target18956 : target (flat 18956) = 3263 := of_decide_eq_true (by kernel_check_true)

private theorem move18957 : moveTest 18957 = true := by kernel_check_true
private theorem target18957 : target (flat 18957) = 3263 := of_decide_eq_true (by kernel_check_true)

private theorem move18958 : moveTest 18958 = true := by kernel_check_true
private theorem target18958 : target (flat 18958) = 3263 := of_decide_eq_true (by kernel_check_true)

private theorem move18959 : moveTest 18959 = true := by kernel_check_true
private theorem target18959 : target (flat 18959) = 3272 := of_decide_eq_true (by kernel_check_true)

private theorem move18960 : moveTest 18960 = true := by kernel_check_true
private theorem target18960 : target (flat 18960) = 3262 := of_decide_eq_true (by kernel_check_true)

private theorem move18961 : moveTest 18961 = true := by kernel_check_true
private theorem target18961 : target (flat 18961) = 3270 := of_decide_eq_true (by kernel_check_true)

private theorem move18962 : moveTest 18962 = true := by kernel_check_true
private theorem target18962 : target (flat 18962) = 3266 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 18955 ≤ a) (hi : a < 18963) :
    CheckedAddress a := by
  have choice : a = 18955 ∨ a = 18956 ∨ a = 18957 ∨ a = 18958 ∨ a = 18959 ∨ a = 18960 ∨ a = 18961 ∨ a = 18962 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18955]
    exact ⟨move18955, price3256⟩
  · unfold CheckedAddress
    rw [target18956]
    exact ⟨move18956, price3263⟩
  · unfold CheckedAddress
    rw [target18957]
    exact ⟨move18957, price3263⟩
  · unfold CheckedAddress
    rw [target18958]
    exact ⟨move18958, price3263⟩
  · unfold CheckedAddress
    rw [target18959]
    exact ⟨move18959, price3272⟩
  · unfold CheckedAddress
    rw [target18960]
    exact ⟨move18960, price3262⟩
  · unfold CheckedAddress
    rw [target18961]
    exact ⟨move18961, price3270⟩
  · unfold CheckedAddress
    rw [target18962]
    exact ⟨move18962, price3266⟩

end Levine.RankThreeLowCharts.Chart41
