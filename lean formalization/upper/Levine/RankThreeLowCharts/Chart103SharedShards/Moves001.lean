import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34138 : moveTest 34138 = true := by kernel_check_true
private theorem target34138 : target (flat 34138) = 10922 := of_decide_eq_true (by kernel_check_true)

private theorem move34139 : moveTest 34139 = true := by kernel_check_true
private theorem target34139 : target (flat 34139) = 10916 := of_decide_eq_true (by kernel_check_true)

private theorem move34140 : moveTest 34140 = true := by kernel_check_true
private theorem target34140 : target (flat 34140) = 10864 := of_decide_eq_true (by kernel_check_true)

private theorem move34141 : moveTest 34141 = true := by kernel_check_true
private theorem target34141 : target (flat 34141) = 10892 := of_decide_eq_true (by kernel_check_true)

private theorem move34142 : moveTest 34142 = true := by kernel_check_true
private theorem target34142 : target (flat 34142) = 10892 := of_decide_eq_true (by kernel_check_true)

private theorem move34143 : moveTest 34143 = true := by kernel_check_true
private theorem target34143 : target (flat 34143) = 10932 := of_decide_eq_true (by kernel_check_true)

private theorem move34144 : moveTest 34144 = true := by kernel_check_true
private theorem target34144 : target (flat 34144) = 10921 := of_decide_eq_true (by kernel_check_true)

private theorem move34145 : moveTest 34145 = true := by kernel_check_true
private theorem target34145 : target (flat 34145) = 10915 := of_decide_eq_true (by kernel_check_true)

private theorem move34146 : moveTest 34146 = true := by kernel_check_true
private theorem target34146 : target (flat 34146) = 10915 := of_decide_eq_true (by kernel_check_true)

private theorem move34147 : moveTest 34147 = true := by kernel_check_true
private theorem target34147 : target (flat 34147) = 10862 := of_decide_eq_true (by kernel_check_true)

private theorem move34148 : moveTest 34148 = true := by kernel_check_true
private theorem target34148 : target (flat 34148) = 10882 := of_decide_eq_true (by kernel_check_true)

private theorem move34149 : moveTest 34149 = true := by kernel_check_true
private theorem target34149 : target (flat 34149) = 10882 := of_decide_eq_true (by kernel_check_true)

private theorem move34150 : moveTest 34150 = true := by kernel_check_true
private theorem target34150 : target (flat 34150) = 10911 := of_decide_eq_true (by kernel_check_true)

private theorem move34151 : moveTest 34151 = true := by kernel_check_true
private theorem target34151 : target (flat 34151) = 10911 := of_decide_eq_true (by kernel_check_true)

private theorem move34152 : moveTest 34152 = true := by kernel_check_true
private theorem target34152 : target (flat 34152) = 10862 := of_decide_eq_true (by kernel_check_true)

private theorem move34153 : moveTest 34153 = true := by kernel_check_true
private theorem target34153 : target (flat 34153) = 10882 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 34138 ≤ a) (hi : a < 34154) :
    CheckedAddress a := by
  have choice : a = 34138 ∨ a = 34139 ∨ a = 34140 ∨ a = 34141 ∨ a = 34142 ∨ a = 34143 ∨ a = 34144 ∨ a = 34145 ∨ a = 34146 ∨ a = 34147 ∨ a = 34148 ∨ a = 34149 ∨ a = 34150 ∨ a = 34151 ∨ a = 34152 ∨ a = 34153 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34138]
    exact ⟨move34138, price10922⟩
  · unfold CheckedAddress
    rw [target34139]
    exact ⟨move34139, price10916⟩
  · unfold CheckedAddress
    rw [target34140]
    exact ⟨move34140, price10864⟩
  · unfold CheckedAddress
    rw [target34141]
    exact ⟨move34141, price10892⟩
  · unfold CheckedAddress
    rw [target34142]
    exact ⟨move34142, price10892⟩
  · unfold CheckedAddress
    rw [target34143]
    exact ⟨move34143, price10932⟩
  · unfold CheckedAddress
    rw [target34144]
    exact ⟨move34144, price10921⟩
  · unfold CheckedAddress
    rw [target34145]
    exact ⟨move34145, price10915⟩
  · unfold CheckedAddress
    rw [target34146]
    exact ⟨move34146, price10915⟩
  · unfold CheckedAddress
    rw [target34147]
    exact ⟨move34147, price10862⟩
  · unfold CheckedAddress
    rw [target34148]
    exact ⟨move34148, price10882⟩
  · unfold CheckedAddress
    rw [target34149]
    exact ⟨move34149, price10882⟩
  · unfold CheckedAddress
    rw [target34150]
    exact ⟨move34150, price10911⟩
  · unfold CheckedAddress
    rw [target34151]
    exact ⟨move34151, price10911⟩
  · unfold CheckedAddress
    rw [target34152]
    exact ⟨move34152, price10862⟩
  · unfold CheckedAddress
    rw [target34153]
    exact ⟨move34153, price10882⟩

end Levine.RankThreeLowCharts.Chart103
