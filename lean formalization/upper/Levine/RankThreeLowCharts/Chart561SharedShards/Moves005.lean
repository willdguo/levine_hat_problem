import Levine.RankThreeLowCharts.Chart561SharedShards.Input
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84186 : moveTest 84186 = true := by kernel_check_true
private theorem target84186 : target (flat 84186) = 33248 := of_decide_eq_true (by kernel_check_true)

private theorem move84187 : moveTest 84187 = true := by kernel_check_true
private theorem target84187 : target (flat 84187) = 33267 := of_decide_eq_true (by kernel_check_true)

private theorem move84188 : moveTest 84188 = true := by kernel_check_true
private theorem target84188 : target (flat 84188) = 33270 := of_decide_eq_true (by kernel_check_true)

private theorem move84189 : moveTest 84189 = true := by kernel_check_true
private theorem target84189 : target (flat 84189) = 33268 := of_decide_eq_true (by kernel_check_true)

private theorem move84190 : moveTest 84190 = true := by kernel_check_true
private theorem target84190 : target (flat 84190) = 33269 := of_decide_eq_true (by kernel_check_true)

private theorem move84191 : moveTest 84191 = true := by kernel_check_true
private theorem target84191 : target (flat 84191) = 33249 := of_decide_eq_true (by kernel_check_true)

private theorem move84192 : moveTest 84192 = true := by kernel_check_true
private theorem target84192 : target (flat 84192) = 33252 := of_decide_eq_true (by kernel_check_true)

private theorem move84193 : moveTest 84193 = true := by kernel_check_true
private theorem target84193 : target (flat 84193) = 33250 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 84186 ≤ a) (hi : a < 84194) :
    CheckedAddress a := by
  have choice : a = 84186 ∨ a = 84187 ∨ a = 84188 ∨ a = 84189 ∨ a = 84190 ∨ a = 84191 ∨ a = 84192 ∨ a = 84193 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84186]
    exact ⟨move84186, price33248⟩
  · unfold CheckedAddress
    rw [target84187]
    exact ⟨move84187, price33267⟩
  · unfold CheckedAddress
    rw [target84188]
    exact ⟨move84188, price33270⟩
  · unfold CheckedAddress
    rw [target84189]
    exact ⟨move84189, price33268⟩
  · unfold CheckedAddress
    rw [target84190]
    exact ⟨move84190, price33269⟩
  · unfold CheckedAddress
    rw [target84191]
    exact ⟨move84191, price33249⟩
  · unfold CheckedAddress
    rw [target84192]
    exact ⟨move84192, price33252⟩
  · unfold CheckedAddress
    rw [target84193]
    exact ⟨move84193, price33250⟩

end Levine.RankThreeLowCharts.Chart561
