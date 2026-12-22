import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18867 : moveTest 18867 = true := by kernel_check_true
private theorem target18867 : target (flat 18867) = 3255 := of_decide_eq_true (by kernel_check_true)

private theorem move18868 : moveTest 18868 = true := by kernel_check_true
private theorem target18868 : target (flat 18868) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18869 : moveTest 18869 = true := by kernel_check_true
private theorem target18869 : target (flat 18869) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18870 : moveTest 18870 = true := by kernel_check_true
private theorem target18870 : target (flat 18870) = 3257 := of_decide_eq_true (by kernel_check_true)

private theorem move18871 : moveTest 18871 = true := by kernel_check_true
private theorem target18871 : target (flat 18871) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move18872 : moveTest 18872 = true := by kernel_check_true
private theorem target18872 : target (flat 18872) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move18873 : moveTest 18873 = true := by kernel_check_true
private theorem target18873 : target (flat 18873) = 3273 := of_decide_eq_true (by kernel_check_true)

private theorem move18874 : moveTest 18874 = true := by kernel_check_true
private theorem target18874 : target (flat 18874) = 3250 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 18867 ≤ a) (hi : a < 18875) :
    CheckedAddress a := by
  have choice : a = 18867 ∨ a = 18868 ∨ a = 18869 ∨ a = 18870 ∨ a = 18871 ∨ a = 18872 ∨ a = 18873 ∨ a = 18874 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18867]
    exact ⟨move18867, price3255⟩
  · unfold CheckedAddress
    rw [target18868]
    exact ⟨move18868, price3267⟩
  · unfold CheckedAddress
    rw [target18869]
    exact ⟨move18869, price3267⟩
  · unfold CheckedAddress
    rw [target18870]
    exact ⟨move18870, price3257⟩
  · unfold CheckedAddress
    rw [target18871]
    exact ⟨move18871, price3268⟩
  · unfold CheckedAddress
    rw [target18872]
    exact ⟨move18872, price3268⟩
  · unfold CheckedAddress
    rw [target18873]
    exact ⟨move18873, price3273⟩
  · unfold CheckedAddress
    rw [target18874]
    exact ⟨move18874, price3250⟩

end Levine.RankThreeLowCharts.Chart41
