import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101239 : moveTest 101239 = true := by kernel_check_true
private theorem target101239 : target (flat 101239) = 43614 := of_decide_eq_true (by kernel_check_true)

private theorem move101240 : moveTest 101240 = true := by kernel_check_true
private theorem target101240 : target (flat 101240) = 43608 := of_decide_eq_true (by kernel_check_true)

private theorem move101241 : moveTest 101241 = true := by kernel_check_true
private theorem target101241 : target (flat 101241) = 43608 := of_decide_eq_true (by kernel_check_true)

private theorem move101242 : moveTest 101242 = true := by kernel_check_true
private theorem target101242 : target (flat 101242) = 43592 := of_decide_eq_true (by kernel_check_true)

private theorem move101243 : moveTest 101243 = true := by kernel_check_true
private theorem target101243 : target (flat 101243) = 43592 := of_decide_eq_true (by kernel_check_true)

private theorem move101244 : moveTest 101244 = true := by kernel_check_true
private theorem target101244 : target (flat 101244) = 43598 := of_decide_eq_true (by kernel_check_true)

private theorem move101245 : moveTest 101245 = true := by kernel_check_true
private theorem target101245 : target (flat 101245) = 43598 := of_decide_eq_true (by kernel_check_true)

private theorem move101246 : moveTest 101246 = true := by kernel_check_true
private theorem target101246 : target (flat 101246) = 43588 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 101239 ≤ a) (hi : a < 101247) :
    CheckedAddress a := by
  have choice : a = 101239 ∨ a = 101240 ∨ a = 101241 ∨ a = 101242 ∨ a = 101243 ∨ a = 101244 ∨ a = 101245 ∨ a = 101246 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101239]
    exact ⟨move101239, price43614⟩
  · unfold CheckedAddress
    rw [target101240]
    exact ⟨move101240, price43608⟩
  · unfold CheckedAddress
    rw [target101241]
    exact ⟨move101241, price43608⟩
  · unfold CheckedAddress
    rw [target101242]
    exact ⟨move101242, price43592⟩
  · unfold CheckedAddress
    rw [target101243]
    exact ⟨move101243, price43592⟩
  · unfold CheckedAddress
    rw [target101244]
    exact ⟨move101244, price43598⟩
  · unfold CheckedAddress
    rw [target101245]
    exact ⟨move101245, price43598⟩
  · unfold CheckedAddress
    rw [target101246]
    exact ⟨move101246, price43588⟩

end Levine.RankThreeLowCharts.Chart899
