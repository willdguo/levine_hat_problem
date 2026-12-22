import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50163 : moveTest 50163 = true := by kernel_check_true
private theorem target50163 : target (flat 50163) = 17128 := of_decide_eq_true (by kernel_check_true)

private theorem move50164 : moveTest 50164 = true := by kernel_check_true
private theorem target50164 : target (flat 50164) = 17111 := of_decide_eq_true (by kernel_check_true)

private theorem move50165 : moveTest 50165 = true := by kernel_check_true
private theorem target50165 : target (flat 50165) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50166 : moveTest 50166 = true := by kernel_check_true
private theorem target50166 : target (flat 50166) = 17126 := of_decide_eq_true (by kernel_check_true)

private theorem move50167 : moveTest 50167 = true := by kernel_check_true
private theorem target50167 : target (flat 50167) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50168 : moveTest 50168 = true := by kernel_check_true
private theorem target50168 : target (flat 50168) = 17115 := of_decide_eq_true (by kernel_check_true)

private theorem move50169 : moveTest 50169 = true := by kernel_check_true
private theorem target50169 : target (flat 50169) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50170 : moveTest 50170 = true := by kernel_check_true
private theorem target50170 : target (flat 50170) = 17127 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 50163 ≤ a) (hi : a < 50171) :
    CheckedAddress a := by
  have choice : a = 50163 ∨ a = 50164 ∨ a = 50165 ∨ a = 50166 ∨ a = 50167 ∨ a = 50168 ∨ a = 50169 ∨ a = 50170 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50163]
    exact ⟨move50163, price17128⟩
  · unfold CheckedAddress
    rw [target50164]
    exact ⟨move50164, price17111⟩
  · unfold CheckedAddress
    rw [target50165]
    exact ⟨move50165, price17127⟩
  · unfold CheckedAddress
    rw [target50166]
    exact ⟨move50166, price17126⟩
  · unfold CheckedAddress
    rw [target50167]
    exact ⟨move50167, price17116⟩
  · unfold CheckedAddress
    rw [target50168]
    exact ⟨move50168, price17115⟩
  · unfold CheckedAddress
    rw [target50169]
    exact ⟨move50169, price17116⟩
  · unfold CheckedAddress
    rw [target50170]
    exact ⟨move50170, price17127⟩

end Levine.RankThreeLowCharts.Chart245
