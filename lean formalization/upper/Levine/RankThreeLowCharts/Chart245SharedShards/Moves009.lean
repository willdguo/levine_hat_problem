import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50099 : moveTest 50099 = true := by kernel_check_true
private theorem target50099 : target (flat 50099) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50100 : moveTest 50100 = true := by kernel_check_true
private theorem target50100 : target (flat 50100) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50101 : moveTest 50101 = true := by kernel_check_true
private theorem target50101 : target (flat 50101) = 17106 := of_decide_eq_true (by kernel_check_true)

private theorem move50102 : moveTest 50102 = true := by kernel_check_true
private theorem target50102 : target (flat 50102) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50103 : moveTest 50103 = true := by kernel_check_true
private theorem target50103 : target (flat 50103) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50104 : moveTest 50104 = true := by kernel_check_true
private theorem target50104 : target (flat 50104) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50105 : moveTest 50105 = true := by kernel_check_true
private theorem target50105 : target (flat 50105) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50106 : moveTest 50106 = true := by kernel_check_true
private theorem target50106 : target (flat 50106) = 17120 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 50099 ≤ a) (hi : a < 50107) :
    CheckedAddress a := by
  have choice : a = 50099 ∨ a = 50100 ∨ a = 50101 ∨ a = 50102 ∨ a = 50103 ∨ a = 50104 ∨ a = 50105 ∨ a = 50106 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50099]
    exact ⟨move50099, price17113⟩
  · unfold CheckedAddress
    rw [target50100]
    exact ⟨move50100, price17120⟩
  · unfold CheckedAddress
    rw [target50101]
    exact ⟨move50101, price17106⟩
  · unfold CheckedAddress
    rw [target50102]
    exact ⟨move50102, price17129⟩
  · unfold CheckedAddress
    rw [target50103]
    exact ⟨move50103, price17114⟩
  · unfold CheckedAddress
    rw [target50104]
    exact ⟨move50104, price17129⟩
  · unfold CheckedAddress
    rw [target50105]
    exact ⟨move50105, price17114⟩
  · unfold CheckedAddress
    rw [target50106]
    exact ⟨move50106, price17120⟩

end Levine.RankThreeLowCharts.Chart245
