import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106959 : moveTest 106959 = true := by kernel_check_true
private theorem target106959 : target (flat 106959) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106960 : moveTest 106960 = true := by kernel_check_true
private theorem target106960 : target (flat 106960) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106961 : moveTest 106961 = true := by kernel_check_true
private theorem target106961 : target (flat 106961) = 45334 := of_decide_eq_true (by kernel_check_true)

private theorem move106962 : moveTest 106962 = true := by kernel_check_true
private theorem target106962 : target (flat 106962) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106963 : moveTest 106963 = true := by kernel_check_true
private theorem target106963 : target (flat 106963) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106964 : moveTest 106964 = true := by kernel_check_true
private theorem target106964 : target (flat 106964) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106965 : moveTest 106965 = true := by kernel_check_true
private theorem target106965 : target (flat 106965) = 45336 := of_decide_eq_true (by kernel_check_true)

private theorem move106966 : moveTest 106966 = true := by kernel_check_true
private theorem target106966 : target (flat 106966) = 45346 := of_decide_eq_true (by kernel_check_true)

theorem moves44 (a : ℕ) (lo : 106959 ≤ a) (hi : a < 106967) :
    CheckedAddress a := by
  have choice : a = 106959 ∨ a = 106960 ∨ a = 106961 ∨ a = 106962 ∨ a = 106963 ∨ a = 106964 ∨ a = 106965 ∨ a = 106966 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106959]
    exact ⟨move106959, price45337⟩
  · unfold CheckedAddress
    rw [target106960]
    exact ⟨move106960, price45344⟩
  · unfold CheckedAddress
    rw [target106961]
    exact ⟨move106961, price45334⟩
  · unfold CheckedAddress
    rw [target106962]
    exact ⟨move106962, price45347⟩
  · unfold CheckedAddress
    rw [target106963]
    exact ⟨move106963, price45348⟩
  · unfold CheckedAddress
    rw [target106964]
    exact ⟨move106964, price45343⟩
  · unfold CheckedAddress
    rw [target106965]
    exact ⟨move106965, price45336⟩
  · unfold CheckedAddress
    rw [target106966]
    exact ⟨move106966, price45346⟩

end Levine.RankThreeLowCharts.Chart1037
