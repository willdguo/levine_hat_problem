import Levine.RankThreeLowCharts.Chart918SharedShards.Input
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart918SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101506 : moveTest 101506 = true := by kernel_check_true
private theorem target101506 : target (flat 101506) = 43797 := of_decide_eq_true (by kernel_check_true)

private theorem move101507 : moveTest 101507 = true := by kernel_check_true
private theorem target101507 : target (flat 101507) = 43797 := of_decide_eq_true (by kernel_check_true)

private theorem move101508 : moveTest 101508 = true := by kernel_check_true
private theorem target101508 : target (flat 101508) = 43799 := of_decide_eq_true (by kernel_check_true)

private theorem move101509 : moveTest 101509 = true := by kernel_check_true
private theorem target101509 : target (flat 101509) = 43799 := of_decide_eq_true (by kernel_check_true)

private theorem move101510 : moveTest 101510 = true := by kernel_check_true
private theorem target101510 : target (flat 101510) = 43796 := of_decide_eq_true (by kernel_check_true)

private theorem move101511 : moveTest 101511 = true := by kernel_check_true
private theorem target101511 : target (flat 101511) = 43798 := of_decide_eq_true (by kernel_check_true)

private theorem move101512 : moveTest 101512 = true := by kernel_check_true
private theorem target101512 : target (flat 101512) = 43798 := of_decide_eq_true (by kernel_check_true)

private theorem move101513 : moveTest 101513 = true := by kernel_check_true
private theorem target101513 : target (flat 101513) = 43801 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 101506 ≤ a) (hi : a < 101514) :
    CheckedAddress a := by
  have choice : a = 101506 ∨ a = 101507 ∨ a = 101508 ∨ a = 101509 ∨ a = 101510 ∨ a = 101511 ∨ a = 101512 ∨ a = 101513 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101506]
    exact ⟨move101506, price43797⟩
  · unfold CheckedAddress
    rw [target101507]
    exact ⟨move101507, price43797⟩
  · unfold CheckedAddress
    rw [target101508]
    exact ⟨move101508, price43799⟩
  · unfold CheckedAddress
    rw [target101509]
    exact ⟨move101509, price43799⟩
  · unfold CheckedAddress
    rw [target101510]
    exact ⟨move101510, price43796⟩
  · unfold CheckedAddress
    rw [target101511]
    exact ⟨move101511, price43798⟩
  · unfold CheckedAddress
    rw [target101512]
    exact ⟨move101512, price43798⟩
  · unfold CheckedAddress
    rw [target101513]
    exact ⟨move101513, price43801⟩

end Levine.RankThreeLowCharts.Chart918
