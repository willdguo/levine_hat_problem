import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34170 : moveTest 34170 = true := by kernel_check_true
private theorem target34170 : target (flat 34170) = 10913 := of_decide_eq_true (by kernel_check_true)

private theorem move34171 : moveTest 34171 = true := by kernel_check_true
private theorem target34171 : target (flat 34171) = 10914 := of_decide_eq_true (by kernel_check_true)

private theorem move34172 : moveTest 34172 = true := by kernel_check_true
private theorem target34172 : target (flat 34172) = 10914 := of_decide_eq_true (by kernel_check_true)

private theorem move34173 : moveTest 34173 = true := by kernel_check_true
private theorem target34173 : target (flat 34173) = 10864 := of_decide_eq_true (by kernel_check_true)

private theorem move34174 : moveTest 34174 = true := by kernel_check_true
private theorem target34174 : target (flat 34174) = 10892 := of_decide_eq_true (by kernel_check_true)

private theorem move34175 : moveTest 34175 = true := by kernel_check_true
private theorem target34175 : target (flat 34175) = 10892 := of_decide_eq_true (by kernel_check_true)

private theorem move34176 : moveTest 34176 = true := by kernel_check_true
private theorem target34176 : target (flat 34176) = 10932 := of_decide_eq_true (by kernel_check_true)

private theorem move34177 : moveTest 34177 = true := by kernel_check_true
private theorem target34177 : target (flat 34177) = 10921 := of_decide_eq_true (by kernel_check_true)

private theorem move34178 : moveTest 34178 = true := by kernel_check_true
private theorem target34178 : target (flat 34178) = 10915 := of_decide_eq_true (by kernel_check_true)

private theorem move34179 : moveTest 34179 = true := by kernel_check_true
private theorem target34179 : target (flat 34179) = 10915 := of_decide_eq_true (by kernel_check_true)

private theorem move34180 : moveTest 34180 = true := by kernel_check_true
private theorem target34180 : target (flat 34180) = 10917 := of_decide_eq_true (by kernel_check_true)

private theorem move34181 : moveTest 34181 = true := by kernel_check_true
private theorem target34181 : target (flat 34181) = 10856 := of_decide_eq_true (by kernel_check_true)

private theorem move34182 : moveTest 34182 = true := by kernel_check_true
private theorem target34182 : target (flat 34182) = 10874 := of_decide_eq_true (by kernel_check_true)

private theorem move34183 : moveTest 34183 = true := by kernel_check_true
private theorem target34183 : target (flat 34183) = 10874 := of_decide_eq_true (by kernel_check_true)

private theorem move34184 : moveTest 34184 = true := by kernel_check_true
private theorem target34184 : target (flat 34184) = 10925 := of_decide_eq_true (by kernel_check_true)

private theorem move34185 : moveTest 34185 = true := by kernel_check_true
private theorem target34185 : target (flat 34185) = 10903 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 34170 ≤ a) (hi : a < 34186) :
    CheckedAddress a := by
  have choice : a = 34170 ∨ a = 34171 ∨ a = 34172 ∨ a = 34173 ∨ a = 34174 ∨ a = 34175 ∨ a = 34176 ∨ a = 34177 ∨ a = 34178 ∨ a = 34179 ∨ a = 34180 ∨ a = 34181 ∨ a = 34182 ∨ a = 34183 ∨ a = 34184 ∨ a = 34185 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34170]
    exact ⟨move34170, price10913⟩
  · unfold CheckedAddress
    rw [target34171]
    exact ⟨move34171, price10914⟩
  · unfold CheckedAddress
    rw [target34172]
    exact ⟨move34172, price10914⟩
  · unfold CheckedAddress
    rw [target34173]
    exact ⟨move34173, price10864⟩
  · unfold CheckedAddress
    rw [target34174]
    exact ⟨move34174, price10892⟩
  · unfold CheckedAddress
    rw [target34175]
    exact ⟨move34175, price10892⟩
  · unfold CheckedAddress
    rw [target34176]
    exact ⟨move34176, price10932⟩
  · unfold CheckedAddress
    rw [target34177]
    exact ⟨move34177, price10921⟩
  · unfold CheckedAddress
    rw [target34178]
    exact ⟨move34178, price10915⟩
  · unfold CheckedAddress
    rw [target34179]
    exact ⟨move34179, price10915⟩
  · unfold CheckedAddress
    rw [target34180]
    exact ⟨move34180, price10917⟩
  · unfold CheckedAddress
    rw [target34181]
    exact ⟨move34181, price10856⟩
  · unfold CheckedAddress
    rw [target34182]
    exact ⟨move34182, price10874⟩
  · unfold CheckedAddress
    rw [target34183]
    exact ⟨move34183, price10874⟩
  · unfold CheckedAddress
    rw [target34184]
    exact ⟨move34184, price10925⟩
  · unfold CheckedAddress
    rw [target34185]
    exact ⟨move34185, price10903⟩

end Levine.RankThreeLowCharts.Chart103
