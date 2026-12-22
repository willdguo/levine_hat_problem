import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56847 : moveTest 56847 = true := by kernel_check_true
private theorem target56847 : target (flat 56847) = 18835 := of_decide_eq_true (by kernel_check_true)

private theorem move56848 : moveTest 56848 = true := by kernel_check_true
private theorem target56848 : target (flat 56848) = 18823 := of_decide_eq_true (by kernel_check_true)

private theorem move56849 : moveTest 56849 = true := by kernel_check_true
private theorem target56849 : target (flat 56849) = 18831 := of_decide_eq_true (by kernel_check_true)

private theorem move56850 : moveTest 56850 = true := by kernel_check_true
private theorem target56850 : target (flat 56850) = 18839 := of_decide_eq_true (by kernel_check_true)

private theorem move56851 : moveTest 56851 = true := by kernel_check_true
private theorem target56851 : target (flat 56851) = 18831 := of_decide_eq_true (by kernel_check_true)

private theorem move56852 : moveTest 56852 = true := by kernel_check_true
private theorem target56852 : target (flat 56852) = 18839 := of_decide_eq_true (by kernel_check_true)

private theorem move56853 : moveTest 56853 = true := by kernel_check_true
private theorem target56853 : target (flat 56853) = 18823 := of_decide_eq_true (by kernel_check_true)

private theorem move56854 : moveTest 56854 = true := by kernel_check_true
private theorem target56854 : target (flat 56854) = 18834 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 56847 ≤ a) (hi : a < 56855) :
    CheckedAddress a := by
  have choice : a = 56847 ∨ a = 56848 ∨ a = 56849 ∨ a = 56850 ∨ a = 56851 ∨ a = 56852 ∨ a = 56853 ∨ a = 56854 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56847]
    exact ⟨move56847, price18835⟩
  · unfold CheckedAddress
    rw [target56848]
    exact ⟨move56848, price18823⟩
  · unfold CheckedAddress
    rw [target56849]
    exact ⟨move56849, price18831⟩
  · unfold CheckedAddress
    rw [target56850]
    exact ⟨move56850, price18839⟩
  · unfold CheckedAddress
    rw [target56851]
    exact ⟨move56851, price18831⟩
  · unfold CheckedAddress
    rw [target56852]
    exact ⟨move56852, price18839⟩
  · unfold CheckedAddress
    rw [target56853]
    exact ⟨move56853, price18823⟩
  · unfold CheckedAddress
    rw [target56854]
    exact ⟨move56854, price18834⟩

end Levine.RankThreeLowCharts.Chart278
