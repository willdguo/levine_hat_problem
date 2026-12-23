import Levine.RankThreeLowCharts.Chart1150SharedShards.Input
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1150
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109894 : moveTest 109894 = true := by kernel_check_true
private theorem target109894 : target (flat 109894) = 46344 := of_decide_eq_true (by kernel_check_true)

private theorem move109895 : moveTest 109895 = true := by kernel_check_true
private theorem target109895 : target (flat 109895) = 46375 := of_decide_eq_true (by kernel_check_true)

private theorem move109896 : moveTest 109896 = true := by kernel_check_true
private theorem target109896 : target (flat 109896) = 46366 := of_decide_eq_true (by kernel_check_true)

private theorem move109897 : moveTest 109897 = true := by kernel_check_true
private theorem target109897 : target (flat 109897) = 46356 := of_decide_eq_true (by kernel_check_true)

private theorem move109898 : moveTest 109898 = true := by kernel_check_true
private theorem target109898 : target (flat 109898) = 46353 := of_decide_eq_true (by kernel_check_true)

private theorem move109899 : moveTest 109899 = true := by kernel_check_true
private theorem target109899 : target (flat 109899) = 46350 := of_decide_eq_true (by kernel_check_true)

private theorem move109900 : moveTest 109900 = true := by kernel_check_true
private theorem target109900 : target (flat 109900) = 46359 := of_decide_eq_true (by kernel_check_true)

private theorem move109901 : moveTest 109901 = true := by kernel_check_true
private theorem target109901 : target (flat 109901) = 46351 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 109894 ≤ a) (hi : a < 109902) :
    CheckedAddress a := by
  have choice : a = 109894 ∨ a = 109895 ∨ a = 109896 ∨ a = 109897 ∨ a = 109898 ∨ a = 109899 ∨ a = 109900 ∨ a = 109901 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109894]
    exact ⟨move109894, price46344⟩
  · unfold CheckedAddress
    rw [target109895]
    exact ⟨move109895, price46375⟩
  · unfold CheckedAddress
    rw [target109896]
    exact ⟨move109896, price46366⟩
  · unfold CheckedAddress
    rw [target109897]
    exact ⟨move109897, price46356⟩
  · unfold CheckedAddress
    rw [target109898]
    exact ⟨move109898, price46353⟩
  · unfold CheckedAddress
    rw [target109899]
    exact ⟨move109899, price46350⟩
  · unfold CheckedAddress
    rw [target109900]
    exact ⟨move109900, price46359⟩
  · unfold CheckedAddress
    rw [target109901]
    exact ⟨move109901, price46351⟩

end Levine.RankThreeLowCharts.Chart1150
