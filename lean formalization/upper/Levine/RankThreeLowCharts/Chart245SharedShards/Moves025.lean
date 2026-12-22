import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50227 : moveTest 50227 = true := by kernel_check_true
private theorem target50227 : target (flat 50227) = 17112 := of_decide_eq_true (by kernel_check_true)

private theorem move50228 : moveTest 50228 = true := by kernel_check_true
private theorem target50228 : target (flat 50228) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50229 : moveTest 50229 = true := by kernel_check_true
private theorem target50229 : target (flat 50229) = 17124 := of_decide_eq_true (by kernel_check_true)

private theorem move50230 : moveTest 50230 = true := by kernel_check_true
private theorem target50230 : target (flat 50230) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50231 : moveTest 50231 = true := by kernel_check_true
private theorem target50231 : target (flat 50231) = 17119 := of_decide_eq_true (by kernel_check_true)

private theorem move50232 : moveTest 50232 = true := by kernel_check_true
private theorem target50232 : target (flat 50232) = 17128 := of_decide_eq_true (by kernel_check_true)

private theorem move50233 : moveTest 50233 = true := by kernel_check_true
private theorem target50233 : target (flat 50233) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50234 : moveTest 50234 = true := by kernel_check_true
private theorem target50234 : target (flat 50234) = 17125 := of_decide_eq_true (by kernel_check_true)


theorem moves25 (a : ℕ) (lo : 50227 ≤ a) (hi : a < 50235) :
    CheckedAddress a := by
  have choice : a = 50227 ∨ a = 50228 ∨ a = 50229 ∨ a = 50230 ∨ a = 50231 ∨ a = 50232 ∨ a = 50233 ∨ a = 50234 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50227]
    exact ⟨move50227, price17112⟩
  · unfold CheckedAddress
    rw [target50228]
    exact ⟨move50228, price17125⟩
  · unfold CheckedAddress
    rw [target50229]
    exact ⟨move50229, price17124⟩
  · unfold CheckedAddress
    rw [target50230]
    exact ⟨move50230, price17120⟩
  · unfold CheckedAddress
    rw [target50231]
    exact ⟨move50231, price17119⟩
  · unfold CheckedAddress
    rw [target50232]
    exact ⟨move50232, price17128⟩
  · unfold CheckedAddress
    rw [target50233]
    exact ⟨move50233, price17120⟩
  · unfold CheckedAddress
    rw [target50234]
    exact ⟨move50234, price17125⟩

end Levine.RankThreeLowCharts.Chart245
