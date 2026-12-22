import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices000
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

private theorem move19003 : moveTest 19003 = true := by kernel_check_true
private theorem target19003 : target (flat 19003) = 3250 := of_decide_eq_true (by kernel_check_true)

private theorem move19004 : moveTest 19004 = true := by kernel_check_true
private theorem target19004 : target (flat 19004) = 3249 := of_decide_eq_true (by kernel_check_true)

private theorem move19005 : moveTest 19005 = true := by kernel_check_true
private theorem target19005 : target (flat 19005) = 3250 := of_decide_eq_true (by kernel_check_true)

private theorem move19006 : moveTest 19006 = true := by kernel_check_true
private theorem target19006 : target (flat 19006) = 3250 := of_decide_eq_true (by kernel_check_true)

private theorem move19007 : moveTest 19007 = true := by kernel_check_true
private theorem target19007 : target (flat 19007) = 3253 := of_decide_eq_true (by kernel_check_true)

private theorem move19008 : moveTest 19008 = true := by kernel_check_true
private theorem target19008 : target (flat 19008) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move19009 : moveTest 19009 = true := by kernel_check_true
private theorem target19009 : target (flat 19009) = 3251 := of_decide_eq_true (by kernel_check_true)

private theorem move19010 : moveTest 19010 = true := by kernel_check_true
private theorem target19010 : target (flat 19010) = 3258 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 19003 ≤ a) (hi : a < 19011) :
    CheckedAddress a := by
  have choice : a = 19003 ∨ a = 19004 ∨ a = 19005 ∨ a = 19006 ∨ a = 19007 ∨ a = 19008 ∨ a = 19009 ∨ a = 19010 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19003]
    exact ⟨move19003, price3250⟩
  · unfold CheckedAddress
    rw [target19004]
    exact ⟨move19004, price3249⟩
  · unfold CheckedAddress
    rw [target19005]
    exact ⟨move19005, price3250⟩
  · unfold CheckedAddress
    rw [target19006]
    exact ⟨move19006, price3250⟩
  · unfold CheckedAddress
    rw [target19007]
    exact ⟨move19007, price3253⟩
  · unfold CheckedAddress
    rw [target19008]
    exact ⟨move19008, price3256⟩
  · unfold CheckedAddress
    rw [target19009]
    exact ⟨move19009, price3251⟩
  · unfold CheckedAddress
    rw [target19010]
    exact ⟨move19010, price3258⟩

end Levine.RankThreeLowCharts.Chart41
