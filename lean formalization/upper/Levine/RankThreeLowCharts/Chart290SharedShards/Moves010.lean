import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58289 : moveTest 58289 = true := by kernel_check_true
private theorem target58289 : target (flat 58289) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58290 : moveTest 58290 = true := by kernel_check_true
private theorem target58290 : target (flat 58290) = 19164 := of_decide_eq_true (by kernel_check_true)

private theorem move58291 : moveTest 58291 = true := by kernel_check_true
private theorem target58291 : target (flat 58291) = 19164 := of_decide_eq_true (by kernel_check_true)

private theorem move58292 : moveTest 58292 = true := by kernel_check_true
private theorem target58292 : target (flat 58292) = 19157 := of_decide_eq_true (by kernel_check_true)

private theorem move58293 : moveTest 58293 = true := by kernel_check_true
private theorem target58293 : target (flat 58293) = 19158 := of_decide_eq_true (by kernel_check_true)

private theorem move58294 : moveTest 58294 = true := by kernel_check_true
private theorem target58294 : target (flat 58294) = 19163 := of_decide_eq_true (by kernel_check_true)

private theorem move58295 : moveTest 58295 = true := by kernel_check_true
private theorem target58295 : target (flat 58295) = 19152 := of_decide_eq_true (by kernel_check_true)

private theorem move58296 : moveTest 58296 = true := by kernel_check_true
private theorem target58296 : target (flat 58296) = 19145 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 58289 ≤ a) (hi : a < 58297) :
    CheckedAddress a := by
  have choice : a = 58289 ∨ a = 58290 ∨ a = 58291 ∨ a = 58292 ∨ a = 58293 ∨ a = 58294 ∨ a = 58295 ∨ a = 58296 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58289]
    exact ⟨move58289, price19161⟩
  · unfold CheckedAddress
    rw [target58290]
    exact ⟨move58290, price19164⟩
  · unfold CheckedAddress
    rw [target58291]
    exact ⟨move58291, price19164⟩
  · unfold CheckedAddress
    rw [target58292]
    exact ⟨move58292, price19157⟩
  · unfold CheckedAddress
    rw [target58293]
    exact ⟨move58293, price19158⟩
  · unfold CheckedAddress
    rw [target58294]
    exact ⟨move58294, price19163⟩
  · unfold CheckedAddress
    rw [target58295]
    exact ⟨move58295, price19152⟩
  · unfold CheckedAddress
    rw [target58296]
    exact ⟨move58296, price19145⟩

end Levine.RankThreeLowCharts.Chart290
