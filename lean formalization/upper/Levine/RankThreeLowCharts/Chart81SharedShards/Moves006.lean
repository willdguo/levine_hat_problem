import Levine.RankThreeLowCharts.Chart81SharedShards.Input
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29544 : moveTest 29544 = true := by kernel_check_true
private theorem target29544 : target (flat 29544) = 8437 := of_decide_eq_true (by kernel_check_true)

private theorem move29545 : moveTest 29545 = true := by kernel_check_true
private theorem target29545 : target (flat 29545) = 8435 := of_decide_eq_true (by kernel_check_true)

private theorem move29546 : moveTest 29546 = true := by kernel_check_true
private theorem target29546 : target (flat 29546) = 8449 := of_decide_eq_true (by kernel_check_true)

private theorem move29547 : moveTest 29547 = true := by kernel_check_true
private theorem target29547 : target (flat 29547) = 8459 := of_decide_eq_true (by kernel_check_true)

private theorem move29548 : moveTest 29548 = true := by kernel_check_true
private theorem target29548 : target (flat 29548) = 8447 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 29544 ≤ a) (hi : a < 29549) :
    CheckedAddress a := by
  have choice : a = 29544 ∨ a = 29545 ∨ a = 29546 ∨ a = 29547 ∨ a = 29548 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29544]
    exact ⟨move29544, price8437⟩
  · unfold CheckedAddress
    rw [target29545]
    exact ⟨move29545, price8435⟩
  · unfold CheckedAddress
    rw [target29546]
    exact ⟨move29546, price8449⟩
  · unfold CheckedAddress
    rw [target29547]
    exact ⟨move29547, price8459⟩
  · unfold CheckedAddress
    rw [target29548]
    exact ⟨move29548, price8447⟩

end Levine.RankThreeLowCharts.Chart81
