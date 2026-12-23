import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62302 : moveTest 62302 = true := by kernel_check_true
private theorem target62302 : target (flat 62302) = 21091 := of_decide_eq_true (by kernel_check_true)

private theorem move62303 : moveTest 62303 = true := by kernel_check_true
private theorem target62303 : target (flat 62303) = 21089 := of_decide_eq_true (by kernel_check_true)

private theorem move62304 : moveTest 62304 = true := by kernel_check_true
private theorem target62304 : target (flat 62304) = 21084 := of_decide_eq_true (by kernel_check_true)

private theorem move62305 : moveTest 62305 = true := by kernel_check_true
private theorem target62305 : target (flat 62305) = 21107 := of_decide_eq_true (by kernel_check_true)

private theorem move62306 : moveTest 62306 = true := by kernel_check_true
private theorem target62306 : target (flat 62306) = 21099 := of_decide_eq_true (by kernel_check_true)

private theorem move62307 : moveTest 62307 = true := by kernel_check_true
private theorem target62307 : target (flat 62307) = 21088 := of_decide_eq_true (by kernel_check_true)

private theorem move62308 : moveTest 62308 = true := by kernel_check_true
private theorem target62308 : target (flat 62308) = 21089 := of_decide_eq_true (by kernel_check_true)

private theorem move62309 : moveTest 62309 = true := by kernel_check_true
private theorem target62309 : target (flat 62309) = 21084 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 62302 ≤ a) (hi : a < 62310) :
    CheckedAddress a := by
  have choice : a = 62302 ∨ a = 62303 ∨ a = 62304 ∨ a = 62305 ∨ a = 62306 ∨ a = 62307 ∨ a = 62308 ∨ a = 62309 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62302]
    exact ⟨move62302, price21091⟩
  · unfold CheckedAddress
    rw [target62303]
    exact ⟨move62303, price21089⟩
  · unfold CheckedAddress
    rw [target62304]
    exact ⟨move62304, price21084⟩
  · unfold CheckedAddress
    rw [target62305]
    exact ⟨move62305, price21107⟩
  · unfold CheckedAddress
    rw [target62306]
    exact ⟨move62306, price21099⟩
  · unfold CheckedAddress
    rw [target62307]
    exact ⟨move62307, price21088⟩
  · unfold CheckedAddress
    rw [target62308]
    exact ⟨move62308, price21089⟩
  · unfold CheckedAddress
    rw [target62309]
    exact ⟨move62309, price21084⟩

end Levine.RankThreeLowCharts.Chart349
