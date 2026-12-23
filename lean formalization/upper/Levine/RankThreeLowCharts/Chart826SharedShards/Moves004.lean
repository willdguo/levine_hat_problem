import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98498 : moveTest 98498 = true := by kernel_check_true
private theorem target98498 : target (flat 98498) = 41956 := of_decide_eq_true (by kernel_check_true)

private theorem move98499 : moveTest 98499 = true := by kernel_check_true
private theorem target98499 : target (flat 98499) = 41957 := of_decide_eq_true (by kernel_check_true)

private theorem move98500 : moveTest 98500 = true := by kernel_check_true
private theorem target98500 : target (flat 98500) = 41958 := of_decide_eq_true (by kernel_check_true)

private theorem move98501 : moveTest 98501 = true := by kernel_check_true
private theorem target98501 : target (flat 98501) = 41956 := of_decide_eq_true (by kernel_check_true)

private theorem move98502 : moveTest 98502 = true := by kernel_check_true
private theorem target98502 : target (flat 98502) = 41916 := of_decide_eq_true (by kernel_check_true)

private theorem move98503 : moveTest 98503 = true := by kernel_check_true
private theorem target98503 : target (flat 98503) = 41918 := of_decide_eq_true (by kernel_check_true)

private theorem move98504 : moveTest 98504 = true := by kernel_check_true
private theorem target98504 : target (flat 98504) = 41928 := of_decide_eq_true (by kernel_check_true)

private theorem move98505 : moveTest 98505 = true := by kernel_check_true
private theorem target98505 : target (flat 98505) = 41917 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 98498 ≤ a) (hi : a < 98506) :
    CheckedAddress a := by
  have choice : a = 98498 ∨ a = 98499 ∨ a = 98500 ∨ a = 98501 ∨ a = 98502 ∨ a = 98503 ∨ a = 98504 ∨ a = 98505 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98498]
    exact ⟨move98498, price41956⟩
  · unfold CheckedAddress
    rw [target98499]
    exact ⟨move98499, price41957⟩
  · unfold CheckedAddress
    rw [target98500]
    exact ⟨move98500, price41958⟩
  · unfold CheckedAddress
    rw [target98501]
    exact ⟨move98501, price41956⟩
  · unfold CheckedAddress
    rw [target98502]
    exact ⟨move98502, price41916⟩
  · unfold CheckedAddress
    rw [target98503]
    exact ⟨move98503, price41918⟩
  · unfold CheckedAddress
    rw [target98504]
    exact ⟨move98504, price41928⟩
  · unfold CheckedAddress
    rw [target98505]
    exact ⟨move98505, price41917⟩

end Levine.RankThreeLowCharts.Chart826
