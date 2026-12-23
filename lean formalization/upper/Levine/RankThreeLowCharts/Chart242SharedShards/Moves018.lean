import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49829 : moveTest 49829 = true := by kernel_check_true
private theorem target49829 : target (flat 49829) = 17091 := of_decide_eq_true (by kernel_check_true)

private theorem move49830 : moveTest 49830 = true := by kernel_check_true
private theorem target49830 : target (flat 49830) = 17093 := of_decide_eq_true (by kernel_check_true)

private theorem move49831 : moveTest 49831 = true := by kernel_check_true
private theorem target49831 : target (flat 49831) = 17088 := of_decide_eq_true (by kernel_check_true)

private theorem move49832 : moveTest 49832 = true := by kernel_check_true
private theorem target49832 : target (flat 49832) = 17084 := of_decide_eq_true (by kernel_check_true)

private theorem move49833 : moveTest 49833 = true := by kernel_check_true
private theorem target49833 : target (flat 49833) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49834 : moveTest 49834 = true := by kernel_check_true
private theorem target49834 : target (flat 49834) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49835 : moveTest 49835 = true := by kernel_check_true
private theorem target49835 : target (flat 49835) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49836 : moveTest 49836 = true := by kernel_check_true
private theorem target49836 : target (flat 49836) = 17095 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 49829 ≤ a) (hi : a < 49837) :
    CheckedAddress a := by
  have choice : a = 49829 ∨ a = 49830 ∨ a = 49831 ∨ a = 49832 ∨ a = 49833 ∨ a = 49834 ∨ a = 49835 ∨ a = 49836 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49829]
    exact ⟨move49829, price17091⟩
  · unfold CheckedAddress
    rw [target49830]
    exact ⟨move49830, price17093⟩
  · unfold CheckedAddress
    rw [target49831]
    exact ⟨move49831, price17088⟩
  · unfold CheckedAddress
    rw [target49832]
    exact ⟨move49832, price17084⟩
  · unfold CheckedAddress
    rw [target49833]
    exact ⟨move49833, price17095⟩
  · unfold CheckedAddress
    rw [target49834]
    exact ⟨move49834, price17097⟩
  · unfold CheckedAddress
    rw [target49835]
    exact ⟨move49835, price17097⟩
  · unfold CheckedAddress
    rw [target49836]
    exact ⟨move49836, price17095⟩

end Levine.RankThreeLowCharts.Chart242
