import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50067 : moveTest 50067 = true := by kernel_check_true
private theorem target50067 : target (flat 50067) = 17121 := of_decide_eq_true (by kernel_check_true)

private theorem move50068 : moveTest 50068 = true := by kernel_check_true
private theorem target50068 : target (flat 50068) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50069 : moveTest 50069 = true := by kernel_check_true
private theorem target50069 : target (flat 50069) = 17121 := of_decide_eq_true (by kernel_check_true)

private theorem move50070 : moveTest 50070 = true := by kernel_check_true
private theorem target50070 : target (flat 50070) = 17112 := of_decide_eq_true (by kernel_check_true)

private theorem move50071 : moveTest 50071 = true := by kernel_check_true
private theorem target50071 : target (flat 50071) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50072 : moveTest 50072 = true := by kernel_check_true
private theorem target50072 : target (flat 50072) = 17119 := of_decide_eq_true (by kernel_check_true)

private theorem move50073 : moveTest 50073 = true := by kernel_check_true
private theorem target50073 : target (flat 50073) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50074 : moveTest 50074 = true := by kernel_check_true
private theorem target50074 : target (flat 50074) = 17124 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 50067 ≤ a) (hi : a < 50075) :
    CheckedAddress a := by
  have choice : a = 50067 ∨ a = 50068 ∨ a = 50069 ∨ a = 50070 ∨ a = 50071 ∨ a = 50072 ∨ a = 50073 ∨ a = 50074 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50067]
    exact ⟨move50067, price17121⟩
  · unfold CheckedAddress
    rw [target50068]
    exact ⟨move50068, price17122⟩
  · unfold CheckedAddress
    rw [target50069]
    exact ⟨move50069, price17121⟩
  · unfold CheckedAddress
    rw [target50070]
    exact ⟨move50070, price17112⟩
  · unfold CheckedAddress
    rw [target50071]
    exact ⟨move50071, price17120⟩
  · unfold CheckedAddress
    rw [target50072]
    exact ⟨move50072, price17119⟩
  · unfold CheckedAddress
    rw [target50073]
    exact ⟨move50073, price17125⟩
  · unfold CheckedAddress
    rw [target50074]
    exact ⟨move50074, price17124⟩

end Levine.RankThreeLowCharts.Chart245
