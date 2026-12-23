import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101514 : moveTest 101514 = true := by kernel_check_true
private theorem target101514 : target (flat 101514) = 43794 := of_decide_eq_true (by kernel_check_true)

private theorem move101515 : moveTest 101515 = true := by kernel_check_true
private theorem target101515 : target (flat 101515) = 43802 := of_decide_eq_true (by kernel_check_true)

private theorem move101516 : moveTest 101516 = true := by kernel_check_true
private theorem target101516 : target (flat 101516) = 43795 := of_decide_eq_true (by kernel_check_true)

private theorem move101517 : moveTest 101517 = true := by kernel_check_true
private theorem target101517 : target (flat 101517) = 43802 := of_decide_eq_true (by kernel_check_true)

private theorem move101518 : moveTest 101518 = true := by kernel_check_true
private theorem target101518 : target (flat 101518) = 43795 := of_decide_eq_true (by kernel_check_true)

private theorem move101519 : moveTest 101519 = true := by kernel_check_true
private theorem target101519 : target (flat 101519) = 43800 := of_decide_eq_true (by kernel_check_true)

private theorem move101520 : moveTest 101520 = true := by kernel_check_true
private theorem target101520 : target (flat 101520) = 43816 := of_decide_eq_true (by kernel_check_true)

private theorem move101521 : moveTest 101521 = true := by kernel_check_true
private theorem target101521 : target (flat 101521) = 43818 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 101514 ≤ a) (hi : a < 101522) :
    CheckedAddress a := by
  have choice : a = 101514 ∨ a = 101515 ∨ a = 101516 ∨ a = 101517 ∨ a = 101518 ∨ a = 101519 ∨ a = 101520 ∨ a = 101521 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101514]
    exact ⟨move101514, price43794⟩
  · unfold CheckedAddress
    rw [target101515]
    exact ⟨move101515, price43802⟩
  · unfold CheckedAddress
    rw [target101516]
    exact ⟨move101516, price43795⟩
  · unfold CheckedAddress
    rw [target101517]
    exact ⟨move101517, price43802⟩
  · unfold CheckedAddress
    rw [target101518]
    exact ⟨move101518, price43795⟩
  · unfold CheckedAddress
    rw [target101519]
    exact ⟨move101519, price43800⟩
  · unfold CheckedAddress
    rw [target101520]
    exact ⟨move101520, price43816⟩
  · unfold CheckedAddress
    rw [target101521]
    exact ⟨move101521, price43818⟩

end Levine.RankThreeLowCharts.Chart918
