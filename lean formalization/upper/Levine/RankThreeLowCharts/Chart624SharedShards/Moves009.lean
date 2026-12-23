import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87121 : moveTest 87121 = true := by kernel_check_true
private theorem target87121 : target (flat 87121) = 35372 := of_decide_eq_true (by kernel_check_true)

private theorem move87122 : moveTest 87122 = true := by kernel_check_true
private theorem target87122 : target (flat 87122) = 35383 := of_decide_eq_true (by kernel_check_true)

private theorem move87123 : moveTest 87123 = true := by kernel_check_true
private theorem target87123 : target (flat 87123) = 35372 := of_decide_eq_true (by kernel_check_true)

private theorem move87124 : moveTest 87124 = true := by kernel_check_true
private theorem target87124 : target (flat 87124) = 35357 := of_decide_eq_true (by kernel_check_true)

private theorem move87125 : moveTest 87125 = true := by kernel_check_true
private theorem target87125 : target (flat 87125) = 35358 := of_decide_eq_true (by kernel_check_true)

private theorem move87126 : moveTest 87126 = true := by kernel_check_true
private theorem target87126 : target (flat 87126) = 35384 := of_decide_eq_true (by kernel_check_true)

private theorem move87127 : moveTest 87127 = true := by kernel_check_true
private theorem target87127 : target (flat 87127) = 35373 := of_decide_eq_true (by kernel_check_true)

private theorem move87128 : moveTest 87128 = true := by kernel_check_true
private theorem target87128 : target (flat 87128) = 35339 := of_decide_eq_true (by kernel_check_true)

private theorem move87129 : moveTest 87129 = true := by kernel_check_true
private theorem target87129 : target (flat 87129) = 35341 := of_decide_eq_true (by kernel_check_true)

private theorem move87130 : moveTest 87130 = true := by kernel_check_true
private theorem target87130 : target (flat 87130) = 35340 := of_decide_eq_true (by kernel_check_true)

private theorem move87131 : moveTest 87131 = true := by kernel_check_true
private theorem target87131 : target (flat 87131) = 35361 := of_decide_eq_true (by kernel_check_true)

private theorem move87132 : moveTest 87132 = true := by kernel_check_true
private theorem target87132 : target (flat 87132) = 35362 := of_decide_eq_true (by kernel_check_true)

private theorem move87133 : moveTest 87133 = true := by kernel_check_true
private theorem target87133 : target (flat 87133) = 35387 := of_decide_eq_true (by kernel_check_true)

private theorem move87134 : moveTest 87134 = true := by kernel_check_true
private theorem target87134 : target (flat 87134) = 35384 := of_decide_eq_true (by kernel_check_true)

private theorem move87135 : moveTest 87135 = true := by kernel_check_true
private theorem target87135 : target (flat 87135) = 35341 := of_decide_eq_true (by kernel_check_true)

private theorem move87136 : moveTest 87136 = true := by kernel_check_true
private theorem target87136 : target (flat 87136) = 35387 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 87121 ≤ a) (hi : a < 87137) :
    CheckedAddress a := by
  have choice : a = 87121 ∨ a = 87122 ∨ a = 87123 ∨ a = 87124 ∨ a = 87125 ∨ a = 87126 ∨ a = 87127 ∨ a = 87128 ∨ a = 87129 ∨ a = 87130 ∨ a = 87131 ∨ a = 87132 ∨ a = 87133 ∨ a = 87134 ∨ a = 87135 ∨ a = 87136 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87121]
    exact ⟨move87121, price35372⟩
  · unfold CheckedAddress
    rw [target87122]
    exact ⟨move87122, price35383⟩
  · unfold CheckedAddress
    rw [target87123]
    exact ⟨move87123, price35372⟩
  · unfold CheckedAddress
    rw [target87124]
    exact ⟨move87124, price35357⟩
  · unfold CheckedAddress
    rw [target87125]
    exact ⟨move87125, price35358⟩
  · unfold CheckedAddress
    rw [target87126]
    exact ⟨move87126, price35384⟩
  · unfold CheckedAddress
    rw [target87127]
    exact ⟨move87127, price35373⟩
  · unfold CheckedAddress
    rw [target87128]
    exact ⟨move87128, price35339⟩
  · unfold CheckedAddress
    rw [target87129]
    exact ⟨move87129, price35341⟩
  · unfold CheckedAddress
    rw [target87130]
    exact ⟨move87130, price35340⟩
  · unfold CheckedAddress
    rw [target87131]
    exact ⟨move87131, price35361⟩
  · unfold CheckedAddress
    rw [target87132]
    exact ⟨move87132, price35362⟩
  · unfold CheckedAddress
    rw [target87133]
    exact ⟨move87133, price35387⟩
  · unfold CheckedAddress
    rw [target87134]
    exact ⟨move87134, price35384⟩
  · unfold CheckedAddress
    rw [target87135]
    exact ⟨move87135, price35341⟩
  · unfold CheckedAddress
    rw [target87136]
    exact ⟨move87136, price35387⟩

end Levine.RankThreeLowCharts.Chart624
