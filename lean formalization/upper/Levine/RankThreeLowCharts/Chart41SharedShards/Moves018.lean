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

private theorem move19011 : moveTest 19011 = true := by kernel_check_true
private theorem target19011 : target (flat 19011) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move19012 : moveTest 19012 = true := by kernel_check_true
private theorem target19012 : target (flat 19012) = 3251 := of_decide_eq_true (by kernel_check_true)

private theorem move19013 : moveTest 19013 = true := by kernel_check_true
private theorem target19013 : target (flat 19013) = 3258 := of_decide_eq_true (by kernel_check_true)

private theorem move19014 : moveTest 19014 = true := by kernel_check_true
private theorem target19014 : target (flat 19014) = 3254 := of_decide_eq_true (by kernel_check_true)

private theorem move19015 : moveTest 19015 = true := by kernel_check_true
private theorem target19015 : target (flat 19015) = 3254 := of_decide_eq_true (by kernel_check_true)

private theorem move19016 : moveTest 19016 = true := by kernel_check_true
private theorem target19016 : target (flat 19016) = 3254 := of_decide_eq_true (by kernel_check_true)

private theorem move19017 : moveTest 19017 = true := by kernel_check_true
private theorem target19017 : target (flat 19017) = 3251 := of_decide_eq_true (by kernel_check_true)

private theorem move19018 : moveTest 19018 = true := by kernel_check_true
private theorem target19018 : target (flat 19018) = 3256 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 19011 ≤ a) (hi : a < 19019) :
    CheckedAddress a := by
  have choice : a = 19011 ∨ a = 19012 ∨ a = 19013 ∨ a = 19014 ∨ a = 19015 ∨ a = 19016 ∨ a = 19017 ∨ a = 19018 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19011]
    exact ⟨move19011, price3256⟩
  · unfold CheckedAddress
    rw [target19012]
    exact ⟨move19012, price3251⟩
  · unfold CheckedAddress
    rw [target19013]
    exact ⟨move19013, price3258⟩
  · unfold CheckedAddress
    rw [target19014]
    exact ⟨move19014, price3254⟩
  · unfold CheckedAddress
    rw [target19015]
    exact ⟨move19015, price3254⟩
  · unfold CheckedAddress
    rw [target19016]
    exact ⟨move19016, price3254⟩
  · unfold CheckedAddress
    rw [target19017]
    exact ⟨move19017, price3251⟩
  · unfold CheckedAddress
    rw [target19018]
    exact ⟨move19018, price3256⟩

end Levine.RankThreeLowCharts.Chart41
