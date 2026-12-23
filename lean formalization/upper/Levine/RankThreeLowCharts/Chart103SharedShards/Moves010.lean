import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34282 : moveTest 34282 = true := by kernel_check_true
private theorem target34282 : target (flat 34282) = 10930 := of_decide_eq_true (by kernel_check_true)

private theorem move34283 : moveTest 34283 = true := by kernel_check_true
private theorem target34283 : target (flat 34283) = 10910 := of_decide_eq_true (by kernel_check_true)

private theorem move34284 : moveTest 34284 = true := by kernel_check_true
private theorem target34284 : target (flat 34284) = 10910 := of_decide_eq_true (by kernel_check_true)

private theorem move34285 : moveTest 34285 = true := by kernel_check_true
private theorem target34285 : target (flat 34285) = 10855 := of_decide_eq_true (by kernel_check_true)

private theorem move34286 : moveTest 34286 = true := by kernel_check_true
private theorem target34286 : target (flat 34286) = 10848 := of_decide_eq_true (by kernel_check_true)

private theorem move34287 : moveTest 34287 = true := by kernel_check_true
private theorem target34287 : target (flat 34287) = 10854 := of_decide_eq_true (by kernel_check_true)

private theorem move34288 : moveTest 34288 = true := by kernel_check_true
private theorem target34288 : target (flat 34288) = 10854 := of_decide_eq_true (by kernel_check_true)

private theorem move34289 : moveTest 34289 = true := by kernel_check_true
private theorem target34289 : target (flat 34289) = 10902 := of_decide_eq_true (by kernel_check_true)

private theorem move34290 : moveTest 34290 = true := by kernel_check_true
private theorem target34290 : target (flat 34290) = 10873 := of_decide_eq_true (by kernel_check_true)

private theorem move34291 : moveTest 34291 = true := by kernel_check_true
private theorem target34291 : target (flat 34291) = 10869 := of_decide_eq_true (by kernel_check_true)

private theorem move34292 : moveTest 34292 = true := by kernel_check_true
private theorem target34292 : target (flat 34292) = 10899 := of_decide_eq_true (by kernel_check_true)

private theorem move34293 : moveTest 34293 = true := by kernel_check_true
private theorem target34293 : target (flat 34293) = 10899 := of_decide_eq_true (by kernel_check_true)

private theorem move34294 : moveTest 34294 = true := by kernel_check_true
private theorem target34294 : target (flat 34294) = 10901 := of_decide_eq_true (by kernel_check_true)

private theorem move34295 : moveTest 34295 = true := by kernel_check_true
private theorem target34295 : target (flat 34295) = 10867 := of_decide_eq_true (by kernel_check_true)

private theorem move34296 : moveTest 34296 = true := by kernel_check_true
private theorem target34296 : target (flat 34296) = 10897 := of_decide_eq_true (by kernel_check_true)

private theorem move34297 : moveTest 34297 = true := by kernel_check_true
private theorem target34297 : target (flat 34297) = 10901 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 34282 ≤ a) (hi : a < 34298) :
    CheckedAddress a := by
  have choice : a = 34282 ∨ a = 34283 ∨ a = 34284 ∨ a = 34285 ∨ a = 34286 ∨ a = 34287 ∨ a = 34288 ∨ a = 34289 ∨ a = 34290 ∨ a = 34291 ∨ a = 34292 ∨ a = 34293 ∨ a = 34294 ∨ a = 34295 ∨ a = 34296 ∨ a = 34297 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34282]
    exact ⟨move34282, price10930⟩
  · unfold CheckedAddress
    rw [target34283]
    exact ⟨move34283, price10910⟩
  · unfold CheckedAddress
    rw [target34284]
    exact ⟨move34284, price10910⟩
  · unfold CheckedAddress
    rw [target34285]
    exact ⟨move34285, price10855⟩
  · unfold CheckedAddress
    rw [target34286]
    exact ⟨move34286, price10848⟩
  · unfold CheckedAddress
    rw [target34287]
    exact ⟨move34287, price10854⟩
  · unfold CheckedAddress
    rw [target34288]
    exact ⟨move34288, price10854⟩
  · unfold CheckedAddress
    rw [target34289]
    exact ⟨move34289, price10902⟩
  · unfold CheckedAddress
    rw [target34290]
    exact ⟨move34290, price10873⟩
  · unfold CheckedAddress
    rw [target34291]
    exact ⟨move34291, price10869⟩
  · unfold CheckedAddress
    rw [target34292]
    exact ⟨move34292, price10899⟩
  · unfold CheckedAddress
    rw [target34293]
    exact ⟨move34293, price10899⟩
  · unfold CheckedAddress
    rw [target34294]
    exact ⟨move34294, price10901⟩
  · unfold CheckedAddress
    rw [target34295]
    exact ⟨move34295, price10867⟩
  · unfold CheckedAddress
    rw [target34296]
    exact ⟨move34296, price10897⟩
  · unfold CheckedAddress
    rw [target34297]
    exact ⟨move34297, price10901⟩

end Levine.RankThreeLowCharts.Chart103
