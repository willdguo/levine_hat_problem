import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87137 : moveTest 87137 = true := by kernel_check_true
private theorem target87137 : target (flat 87137) = 35373 := of_decide_eq_true (by kernel_check_true)

private theorem move87138 : moveTest 87138 = true := by kernel_check_true
private theorem target87138 : target (flat 87138) = 35340 := of_decide_eq_true (by kernel_check_true)

private theorem move87139 : moveTest 87139 = true := by kernel_check_true
private theorem target87139 : target (flat 87139) = 35358 := of_decide_eq_true (by kernel_check_true)

private theorem move87140 : moveTest 87140 = true := by kernel_check_true
private theorem target87140 : target (flat 87140) = 35339 := of_decide_eq_true (by kernel_check_true)

private theorem move87141 : moveTest 87141 = true := by kernel_check_true
private theorem target87141 : target (flat 87141) = 35362 := of_decide_eq_true (by kernel_check_true)

private theorem move87142 : moveTest 87142 = true := by kernel_check_true
private theorem target87142 : target (flat 87142) = 35361 := of_decide_eq_true (by kernel_check_true)

private theorem move87143 : moveTest 87143 = true := by kernel_check_true
private theorem target87143 : target (flat 87143) = 35355 := of_decide_eq_true (by kernel_check_true)

private theorem move87144 : moveTest 87144 = true := by kernel_check_true
private theorem target87144 : target (flat 87144) = 35353 := of_decide_eq_true (by kernel_check_true)

private theorem move87145 : moveTest 87145 = true := by kernel_check_true
private theorem target87145 : target (flat 87145) = 35353 := of_decide_eq_true (by kernel_check_true)

private theorem move87146 : moveTest 87146 = true := by kernel_check_true
private theorem target87146 : target (flat 87146) = 35355 := of_decide_eq_true (by kernel_check_true)

private theorem move87147 : moveTest 87147 = true := by kernel_check_true
private theorem target87147 : target (flat 87147) = 35342 := of_decide_eq_true (by kernel_check_true)

private theorem move87148 : moveTest 87148 = true := by kernel_check_true
private theorem target87148 : target (flat 87148) = 35391 := of_decide_eq_true (by kernel_check_true)

private theorem move87149 : moveTest 87149 = true := by kernel_check_true
private theorem target87149 : target (flat 87149) = 35388 := of_decide_eq_true (by kernel_check_true)

private theorem move87150 : moveTest 87150 = true := by kernel_check_true
private theorem target87150 : target (flat 87150) = 35390 := of_decide_eq_true (by kernel_check_true)

private theorem move87151 : moveTest 87151 = true := by kernel_check_true
private theorem target87151 : target (flat 87151) = 35400 := of_decide_eq_true (by kernel_check_true)

private theorem move87152 : moveTest 87152 = true := by kernel_check_true
private theorem target87152 : target (flat 87152) = 35345 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 87137 ≤ a) (hi : a < 87153) :
    CheckedAddress a := by
  have choice : a = 87137 ∨ a = 87138 ∨ a = 87139 ∨ a = 87140 ∨ a = 87141 ∨ a = 87142 ∨ a = 87143 ∨ a = 87144 ∨ a = 87145 ∨ a = 87146 ∨ a = 87147 ∨ a = 87148 ∨ a = 87149 ∨ a = 87150 ∨ a = 87151 ∨ a = 87152 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87137]
    exact ⟨move87137, price35373⟩
  · unfold CheckedAddress
    rw [target87138]
    exact ⟨move87138, price35340⟩
  · unfold CheckedAddress
    rw [target87139]
    exact ⟨move87139, price35358⟩
  · unfold CheckedAddress
    rw [target87140]
    exact ⟨move87140, price35339⟩
  · unfold CheckedAddress
    rw [target87141]
    exact ⟨move87141, price35362⟩
  · unfold CheckedAddress
    rw [target87142]
    exact ⟨move87142, price35361⟩
  · unfold CheckedAddress
    rw [target87143]
    exact ⟨move87143, price35355⟩
  · unfold CheckedAddress
    rw [target87144]
    exact ⟨move87144, price35353⟩
  · unfold CheckedAddress
    rw [target87145]
    exact ⟨move87145, price35353⟩
  · unfold CheckedAddress
    rw [target87146]
    exact ⟨move87146, price35355⟩
  · unfold CheckedAddress
    rw [target87147]
    exact ⟨move87147, price35342⟩
  · unfold CheckedAddress
    rw [target87148]
    exact ⟨move87148, price35391⟩
  · unfold CheckedAddress
    rw [target87149]
    exact ⟨move87149, price35388⟩
  · unfold CheckedAddress
    rw [target87150]
    exact ⟨move87150, price35390⟩
  · unfold CheckedAddress
    rw [target87151]
    exact ⟨move87151, price35400⟩
  · unfold CheckedAddress
    rw [target87152]
    exact ⟨move87152, price35345⟩

end Levine.RankThreeLowCharts.Chart624
