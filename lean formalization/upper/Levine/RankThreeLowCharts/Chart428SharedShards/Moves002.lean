import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68011 : moveTest 68011 = true := by kernel_check_true
private theorem target68011 : target (flat 68011) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68012 : moveTest 68012 = true := by kernel_check_true
private theorem target68012 : target (flat 68012) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68013 : moveTest 68013 = true := by kernel_check_true
private theorem target68013 : target (flat 68013) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68014 : moveTest 68014 = true := by kernel_check_true
private theorem target68014 : target (flat 68014) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68015 : moveTest 68015 = true := by kernel_check_true
private theorem target68015 : target (flat 68015) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68016 : moveTest 68016 = true := by kernel_check_true
private theorem target68016 : target (flat 68016) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68017 : moveTest 68017 = true := by kernel_check_true
private theorem target68017 : target (flat 68017) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68018 : moveTest 68018 = true := by kernel_check_true
private theorem target68018 : target (flat 68018) = 24088 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 68011 ≤ a) (hi : a < 68019) :
    CheckedAddress a := by
  have choice : a = 68011 ∨ a = 68012 ∨ a = 68013 ∨ a = 68014 ∨ a = 68015 ∨ a = 68016 ∨ a = 68017 ∨ a = 68018 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68011]
    exact ⟨move68011, price24094⟩
  · unfold CheckedAddress
    rw [target68012]
    exact ⟨move68012, price24088⟩
  · unfold CheckedAddress
    rw [target68013]
    exact ⟨move68013, price24094⟩
  · unfold CheckedAddress
    rw [target68014]
    exact ⟨move68014, price24094⟩
  · unfold CheckedAddress
    rw [target68015]
    exact ⟨move68015, price24087⟩
  · unfold CheckedAddress
    rw [target68016]
    exact ⟨move68016, price24087⟩
  · unfold CheckedAddress
    rw [target68017]
    exact ⟨move68017, price24093⟩
  · unfold CheckedAddress
    rw [target68018]
    exact ⟨move68018, price24088⟩

end Levine.RankThreeLowCharts.Chart428
