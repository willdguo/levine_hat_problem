import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49805 : moveTest 49805 = true := by kernel_check_true
private theorem target49805 : target (flat 49805) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49806 : moveTest 49806 = true := by kernel_check_true
private theorem target49806 : target (flat 49806) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49807 : moveTest 49807 = true := by kernel_check_true
private theorem target49807 : target (flat 49807) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49808 : moveTest 49808 = true := by kernel_check_true
private theorem target49808 : target (flat 49808) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49809 : moveTest 49809 = true := by kernel_check_true
private theorem target49809 : target (flat 49809) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49810 : moveTest 49810 = true := by kernel_check_true
private theorem target49810 : target (flat 49810) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49811 : moveTest 49811 = true := by kernel_check_true
private theorem target49811 : target (flat 49811) = 17080 := of_decide_eq_true (by kernel_check_true)

private theorem move49812 : moveTest 49812 = true := by kernel_check_true
private theorem target49812 : target (flat 49812) = 17089 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 49805 ≤ a) (hi : a < 49813) :
    CheckedAddress a := by
  have choice : a = 49805 ∨ a = 49806 ∨ a = 49807 ∨ a = 49808 ∨ a = 49809 ∨ a = 49810 ∨ a = 49811 ∨ a = 49812 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49805]
    exact ⟨move49805, price17097⟩
  · unfold CheckedAddress
    rw [target49806]
    exact ⟨move49806, price17090⟩
  · unfold CheckedAddress
    rw [target49807]
    exact ⟨move49807, price17089⟩
  · unfold CheckedAddress
    rw [target49808]
    exact ⟨move49808, price17086⟩
  · unfold CheckedAddress
    rw [target49809]
    exact ⟨move49809, price17097⟩
  · unfold CheckedAddress
    rw [target49810]
    exact ⟨move49810, price17095⟩
  · unfold CheckedAddress
    rw [target49811]
    exact ⟨move49811, price17080⟩
  · unfold CheckedAddress
    rw [target49812]
    exact ⟨move49812, price17089⟩

end Levine.RankThreeLowCharts.Chart242
