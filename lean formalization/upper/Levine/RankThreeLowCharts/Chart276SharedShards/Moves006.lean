import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56635 : moveTest 56635 = true := by kernel_check_true
private theorem target56635 : target (flat 56635) = 18760 := of_decide_eq_true (by kernel_check_true)

private theorem move56636 : moveTest 56636 = true := by kernel_check_true
private theorem target56636 : target (flat 56636) = 18778 := of_decide_eq_true (by kernel_check_true)

private theorem move56637 : moveTest 56637 = true := by kernel_check_true
private theorem target56637 : target (flat 56637) = 18767 := of_decide_eq_true (by kernel_check_true)

private theorem move56638 : moveTest 56638 = true := by kernel_check_true
private theorem target56638 : target (flat 56638) = 18791 := of_decide_eq_true (by kernel_check_true)

private theorem move56639 : moveTest 56639 = true := by kernel_check_true
private theorem target56639 : target (flat 56639) = 18718 := of_decide_eq_true (by kernel_check_true)

private theorem move56640 : moveTest 56640 = true := by kernel_check_true
private theorem target56640 : target (flat 56640) = 18791 := of_decide_eq_true (by kernel_check_true)

private theorem move56641 : moveTest 56641 = true := by kernel_check_true
private theorem target56641 : target (flat 56641) = 18718 := of_decide_eq_true (by kernel_check_true)

private theorem move56642 : moveTest 56642 = true := by kernel_check_true
private theorem target56642 : target (flat 56642) = 18772 := of_decide_eq_true (by kernel_check_true)

private theorem move56643 : moveTest 56643 = true := by kernel_check_true
private theorem target56643 : target (flat 56643) = 18760 := of_decide_eq_true (by kernel_check_true)

private theorem move56644 : moveTest 56644 = true := by kernel_check_true
private theorem target56644 : target (flat 56644) = 18788 := of_decide_eq_true (by kernel_check_true)

private theorem move56645 : moveTest 56645 = true := by kernel_check_true
private theorem target56645 : target (flat 56645) = 18778 := of_decide_eq_true (by kernel_check_true)

private theorem move56646 : moveTest 56646 = true := by kernel_check_true
private theorem target56646 : target (flat 56646) = 18767 := of_decide_eq_true (by kernel_check_true)

private theorem move56647 : moveTest 56647 = true := by kernel_check_true
private theorem target56647 : target (flat 56647) = 18721 := of_decide_eq_true (by kernel_check_true)

private theorem move56648 : moveTest 56648 = true := by kernel_check_true
private theorem target56648 : target (flat 56648) = 18724 := of_decide_eq_true (by kernel_check_true)

private theorem move56649 : moveTest 56649 = true := by kernel_check_true
private theorem target56649 : target (flat 56649) = 18747 := of_decide_eq_true (by kernel_check_true)

private theorem move56650 : moveTest 56650 = true := by kernel_check_true
private theorem target56650 : target (flat 56650) = 18710 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 56635 ≤ a) (hi : a < 56651) :
    CheckedAddress a := by
  have choice : a = 56635 ∨ a = 56636 ∨ a = 56637 ∨ a = 56638 ∨ a = 56639 ∨ a = 56640 ∨ a = 56641 ∨ a = 56642 ∨ a = 56643 ∨ a = 56644 ∨ a = 56645 ∨ a = 56646 ∨ a = 56647 ∨ a = 56648 ∨ a = 56649 ∨ a = 56650 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56635]
    exact ⟨move56635, price18760⟩
  · unfold CheckedAddress
    rw [target56636]
    exact ⟨move56636, price18778⟩
  · unfold CheckedAddress
    rw [target56637]
    exact ⟨move56637, price18767⟩
  · unfold CheckedAddress
    rw [target56638]
    exact ⟨move56638, price18791⟩
  · unfold CheckedAddress
    rw [target56639]
    exact ⟨move56639, price18718⟩
  · unfold CheckedAddress
    rw [target56640]
    exact ⟨move56640, price18791⟩
  · unfold CheckedAddress
    rw [target56641]
    exact ⟨move56641, price18718⟩
  · unfold CheckedAddress
    rw [target56642]
    exact ⟨move56642, price18772⟩
  · unfold CheckedAddress
    rw [target56643]
    exact ⟨move56643, price18760⟩
  · unfold CheckedAddress
    rw [target56644]
    exact ⟨move56644, price18788⟩
  · unfold CheckedAddress
    rw [target56645]
    exact ⟨move56645, price18778⟩
  · unfold CheckedAddress
    rw [target56646]
    exact ⟨move56646, price18767⟩
  · unfold CheckedAddress
    rw [target56647]
    exact ⟨move56647, price18721⟩
  · unfold CheckedAddress
    rw [target56648]
    exact ⟨move56648, price18724⟩
  · unfold CheckedAddress
    rw [target56649]
    exact ⟨move56649, price18747⟩
  · unfold CheckedAddress
    rw [target56650]
    exact ⟨move56650, price18710⟩

end Levine.RankThreeLowCharts.Chart276
