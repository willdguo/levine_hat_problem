import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50083 : moveTest 50083 = true := by kernel_check_true
private theorem target50083 : target (flat 50083) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50084 : moveTest 50084 = true := by kernel_check_true
private theorem target50084 : target (flat 50084) = 17109 := of_decide_eq_true (by kernel_check_true)

private theorem move50085 : moveTest 50085 = true := by kernel_check_true
private theorem target50085 : target (flat 50085) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50086 : moveTest 50086 = true := by kernel_check_true
private theorem target50086 : target (flat 50086) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50087 : moveTest 50087 = true := by kernel_check_true
private theorem target50087 : target (flat 50087) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50088 : moveTest 50088 = true := by kernel_check_true
private theorem target50088 : target (flat 50088) = 17112 := of_decide_eq_true (by kernel_check_true)

private theorem move50089 : moveTest 50089 = true := by kernel_check_true
private theorem target50089 : target (flat 50089) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50090 : moveTest 50090 = true := by kernel_check_true
private theorem target50090 : target (flat 50090) = 17124 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 50083 ≤ a) (hi : a < 50091) :
    CheckedAddress a := by
  have choice : a = 50083 ∨ a = 50084 ∨ a = 50085 ∨ a = 50086 ∨ a = 50087 ∨ a = 50088 ∨ a = 50089 ∨ a = 50090 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50083]
    exact ⟨move50083, price17123⟩
  · unfold CheckedAddress
    rw [target50084]
    exact ⟨move50084, price17109⟩
  · unfold CheckedAddress
    rw [target50085]
    exact ⟨move50085, price17123⟩
  · unfold CheckedAddress
    rw [target50086]
    exact ⟨move50086, price17113⟩
  · unfold CheckedAddress
    rw [target50087]
    exact ⟨move50087, price17114⟩
  · unfold CheckedAddress
    rw [target50088]
    exact ⟨move50088, price17112⟩
  · unfold CheckedAddress
    rw [target50089]
    exact ⟨move50089, price17125⟩
  · unfold CheckedAddress
    rw [target50090]
    exact ⟨move50090, price17124⟩

end Levine.RankThreeLowCharts.Chart245
