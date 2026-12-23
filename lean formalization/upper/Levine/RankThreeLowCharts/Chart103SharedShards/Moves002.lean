import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34154 : moveTest 34154 = true := by kernel_check_true
private theorem target34154 : target (flat 34154) = 10882 := of_decide_eq_true (by kernel_check_true)

private theorem move34155 : moveTest 34155 = true := by kernel_check_true
private theorem target34155 : target (flat 34155) = 10911 := of_decide_eq_true (by kernel_check_true)

private theorem move34156 : moveTest 34156 = true := by kernel_check_true
private theorem target34156 : target (flat 34156) = 10911 := of_decide_eq_true (by kernel_check_true)

private theorem move34157 : moveTest 34157 = true := by kernel_check_true
private theorem target34157 : target (flat 34157) = 10912 := of_decide_eq_true (by kernel_check_true)

private theorem move34158 : moveTest 34158 = true := by kernel_check_true
private theorem target34158 : target (flat 34158) = 10912 := of_decide_eq_true (by kernel_check_true)

private theorem move34159 : moveTest 34159 = true := by kernel_check_true
private theorem target34159 : target (flat 34159) = 10863 := of_decide_eq_true (by kernel_check_true)

private theorem move34160 : moveTest 34160 = true := by kernel_check_true
private theorem target34160 : target (flat 34160) = 10883 := of_decide_eq_true (by kernel_check_true)

private theorem move34161 : moveTest 34161 = true := by kernel_check_true
private theorem target34161 : target (flat 34161) = 10883 := of_decide_eq_true (by kernel_check_true)

private theorem move34162 : moveTest 34162 = true := by kernel_check_true
private theorem target34162 : target (flat 34162) = 10931 := of_decide_eq_true (by kernel_check_true)

private theorem move34163 : moveTest 34163 = true := by kernel_check_true
private theorem target34163 : target (flat 34163) = 10913 := of_decide_eq_true (by kernel_check_true)

private theorem move34164 : moveTest 34164 = true := by kernel_check_true
private theorem target34164 : target (flat 34164) = 10913 := of_decide_eq_true (by kernel_check_true)

private theorem move34165 : moveTest 34165 = true := by kernel_check_true
private theorem target34165 : target (flat 34165) = 10863 := of_decide_eq_true (by kernel_check_true)

private theorem move34166 : moveTest 34166 = true := by kernel_check_true
private theorem target34166 : target (flat 34166) = 10883 := of_decide_eq_true (by kernel_check_true)

private theorem move34167 : moveTest 34167 = true := by kernel_check_true
private theorem target34167 : target (flat 34167) = 10883 := of_decide_eq_true (by kernel_check_true)

private theorem move34168 : moveTest 34168 = true := by kernel_check_true
private theorem target34168 : target (flat 34168) = 10931 := of_decide_eq_true (by kernel_check_true)

private theorem move34169 : moveTest 34169 = true := by kernel_check_true
private theorem target34169 : target (flat 34169) = 10913 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 34154 ≤ a) (hi : a < 34170) :
    CheckedAddress a := by
  have choice : a = 34154 ∨ a = 34155 ∨ a = 34156 ∨ a = 34157 ∨ a = 34158 ∨ a = 34159 ∨ a = 34160 ∨ a = 34161 ∨ a = 34162 ∨ a = 34163 ∨ a = 34164 ∨ a = 34165 ∨ a = 34166 ∨ a = 34167 ∨ a = 34168 ∨ a = 34169 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34154]
    exact ⟨move34154, price10882⟩
  · unfold CheckedAddress
    rw [target34155]
    exact ⟨move34155, price10911⟩
  · unfold CheckedAddress
    rw [target34156]
    exact ⟨move34156, price10911⟩
  · unfold CheckedAddress
    rw [target34157]
    exact ⟨move34157, price10912⟩
  · unfold CheckedAddress
    rw [target34158]
    exact ⟨move34158, price10912⟩
  · unfold CheckedAddress
    rw [target34159]
    exact ⟨move34159, price10863⟩
  · unfold CheckedAddress
    rw [target34160]
    exact ⟨move34160, price10883⟩
  · unfold CheckedAddress
    rw [target34161]
    exact ⟨move34161, price10883⟩
  · unfold CheckedAddress
    rw [target34162]
    exact ⟨move34162, price10931⟩
  · unfold CheckedAddress
    rw [target34163]
    exact ⟨move34163, price10913⟩
  · unfold CheckedAddress
    rw [target34164]
    exact ⟨move34164, price10913⟩
  · unfold CheckedAddress
    rw [target34165]
    exact ⟨move34165, price10863⟩
  · unfold CheckedAddress
    rw [target34166]
    exact ⟨move34166, price10883⟩
  · unfold CheckedAddress
    rw [target34167]
    exact ⟨move34167, price10883⟩
  · unfold CheckedAddress
    rw [target34168]
    exact ⟨move34168, price10931⟩
  · unfold CheckedAddress
    rw [target34169]
    exact ⟨move34169, price10913⟩

end Levine.RankThreeLowCharts.Chart103
