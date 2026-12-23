import Levine.RankThreeLowCharts.Chart377SharedShards.Input
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66190 : moveTest 66190 = true := by kernel_check_true
private theorem target66190 : target (flat 66190) = 23226 := of_decide_eq_true (by kernel_check_true)

private theorem move66191 : moveTest 66191 = true := by kernel_check_true
private theorem target66191 : target (flat 66191) = 23150 := of_decide_eq_true (by kernel_check_true)

private theorem move66192 : moveTest 66192 = true := by kernel_check_true
private theorem target66192 : target (flat 66192) = 23139 := of_decide_eq_true (by kernel_check_true)

private theorem move66193 : moveTest 66193 = true := by kernel_check_true
private theorem target66193 : target (flat 66193) = 23132 := of_decide_eq_true (by kernel_check_true)

private theorem move66194 : moveTest 66194 = true := by kernel_check_true
private theorem target66194 : target (flat 66194) = 23144 := of_decide_eq_true (by kernel_check_true)

private theorem move66195 : moveTest 66195 = true := by kernel_check_true
private theorem target66195 : target (flat 66195) = 23233 := of_decide_eq_true (by kernel_check_true)

private theorem move66196 : moveTest 66196 = true := by kernel_check_true
private theorem target66196 : target (flat 66196) = 23172 := of_decide_eq_true (by kernel_check_true)

private theorem move66197 : moveTest 66197 = true := by kernel_check_true
private theorem target66197 : target (flat 66197) = 23200 := of_decide_eq_true (by kernel_check_true)

private theorem move66198 : moveTest 66198 = true := by kernel_check_true
private theorem target66198 : target (flat 66198) = 23222 := of_decide_eq_true (by kernel_check_true)

private theorem move66199 : moveTest 66199 = true := by kernel_check_true
private theorem target66199 : target (flat 66199) = 23137 := of_decide_eq_true (by kernel_check_true)

private theorem move66200 : moveTest 66200 = true := by kernel_check_true
private theorem target66200 : target (flat 66200) = 23174 := of_decide_eq_true (by kernel_check_true)

private theorem move66201 : moveTest 66201 = true := by kernel_check_true
private theorem target66201 : target (flat 66201) = 23202 := of_decide_eq_true (by kernel_check_true)

private theorem move66202 : moveTest 66202 = true := by kernel_check_true
private theorem target66202 : target (flat 66202) = 23224 := of_decide_eq_true (by kernel_check_true)

private theorem move66203 : moveTest 66203 = true := by kernel_check_true
private theorem target66203 : target (flat 66203) = 23164 := of_decide_eq_true (by kernel_check_true)

private theorem move66204 : moveTest 66204 = true := by kernel_check_true
private theorem target66204 : target (flat 66204) = 23192 := of_decide_eq_true (by kernel_check_true)

private theorem move66205 : moveTest 66205 = true := by kernel_check_true
private theorem target66205 : target (flat 66205) = 23214 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 66190 ≤ a) (hi : a < 66206) :
    CheckedAddress a := by
  have choice : a = 66190 ∨ a = 66191 ∨ a = 66192 ∨ a = 66193 ∨ a = 66194 ∨ a = 66195 ∨ a = 66196 ∨ a = 66197 ∨ a = 66198 ∨ a = 66199 ∨ a = 66200 ∨ a = 66201 ∨ a = 66202 ∨ a = 66203 ∨ a = 66204 ∨ a = 66205 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66190]
    exact ⟨move66190, price23226⟩
  · unfold CheckedAddress
    rw [target66191]
    exact ⟨move66191, price23150⟩
  · unfold CheckedAddress
    rw [target66192]
    exact ⟨move66192, price23139⟩
  · unfold CheckedAddress
    rw [target66193]
    exact ⟨move66193, price23132⟩
  · unfold CheckedAddress
    rw [target66194]
    exact ⟨move66194, price23144⟩
  · unfold CheckedAddress
    rw [target66195]
    exact ⟨move66195, price23233⟩
  · unfold CheckedAddress
    rw [target66196]
    exact ⟨move66196, price23172⟩
  · unfold CheckedAddress
    rw [target66197]
    exact ⟨move66197, price23200⟩
  · unfold CheckedAddress
    rw [target66198]
    exact ⟨move66198, price23222⟩
  · unfold CheckedAddress
    rw [target66199]
    exact ⟨move66199, price23137⟩
  · unfold CheckedAddress
    rw [target66200]
    exact ⟨move66200, price23174⟩
  · unfold CheckedAddress
    rw [target66201]
    exact ⟨move66201, price23202⟩
  · unfold CheckedAddress
    rw [target66202]
    exact ⟨move66202, price23224⟩
  · unfold CheckedAddress
    rw [target66203]
    exact ⟨move66203, price23164⟩
  · unfold CheckedAddress
    rw [target66204]
    exact ⟨move66204, price23192⟩
  · unfold CheckedAddress
    rw [target66205]
    exact ⟨move66205, price23214⟩

end Levine.RankThreeLowCharts.Chart377
