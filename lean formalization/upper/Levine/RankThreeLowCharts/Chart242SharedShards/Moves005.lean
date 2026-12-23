import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49725 : moveTest 49725 = true := by kernel_check_true
private theorem target49725 : target (flat 49725) = 17080 := of_decide_eq_true (by kernel_check_true)

private theorem move49726 : moveTest 49726 = true := by kernel_check_true
private theorem target49726 : target (flat 49726) = 17091 := of_decide_eq_true (by kernel_check_true)

private theorem move49727 : moveTest 49727 = true := by kernel_check_true
private theorem target49727 : target (flat 49727) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49728 : moveTest 49728 = true := by kernel_check_true
private theorem target49728 : target (flat 49728) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49729 : moveTest 49729 = true := by kernel_check_true
private theorem target49729 : target (flat 49729) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49730 : moveTest 49730 = true := by kernel_check_true
private theorem target49730 : target (flat 49730) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49731 : moveTest 49731 = true := by kernel_check_true
private theorem target49731 : target (flat 49731) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49732 : moveTest 49732 = true := by kernel_check_true
private theorem target49732 : target (flat 49732) = 17089 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 49725 ≤ a) (hi : a < 49733) :
    CheckedAddress a := by
  have choice : a = 49725 ∨ a = 49726 ∨ a = 49727 ∨ a = 49728 ∨ a = 49729 ∨ a = 49730 ∨ a = 49731 ∨ a = 49732 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49725]
    exact ⟨move49725, price17080⟩
  · unfold CheckedAddress
    rw [target49726]
    exact ⟨move49726, price17091⟩
  · unfold CheckedAddress
    rw [target49727]
    exact ⟨move49727, price17097⟩
  · unfold CheckedAddress
    rw [target49728]
    exact ⟨move49728, price17089⟩
  · unfold CheckedAddress
    rw [target49729]
    exact ⟨move49729, price17090⟩
  · unfold CheckedAddress
    rw [target49730]
    exact ⟨move49730, price17089⟩
  · unfold CheckedAddress
    rw [target49731]
    exact ⟨move49731, price17097⟩
  · unfold CheckedAddress
    rw [target49732]
    exact ⟨move49732, price17089⟩

end Levine.RankThreeLowCharts.Chart242
