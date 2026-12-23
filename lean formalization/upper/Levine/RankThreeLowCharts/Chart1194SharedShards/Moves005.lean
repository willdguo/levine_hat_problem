import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110500 : moveTest 110500 = true := by kernel_check_true
private theorem target110500 : target (flat 110500) = 46737 := of_decide_eq_true (by kernel_check_true)

private theorem move110501 : moveTest 110501 = true := by kernel_check_true
private theorem target110501 : target (flat 110501) = 46736 := of_decide_eq_true (by kernel_check_true)

private theorem move110502 : moveTest 110502 = true := by kernel_check_true
private theorem target110502 : target (flat 110502) = 46723 := of_decide_eq_true (by kernel_check_true)

private theorem move110503 : moveTest 110503 = true := by kernel_check_true
private theorem target110503 : target (flat 110503) = 46739 := of_decide_eq_true (by kernel_check_true)

private theorem move110504 : moveTest 110504 = true := by kernel_check_true
private theorem target110504 : target (flat 110504) = 46770 := of_decide_eq_true (by kernel_check_true)

private theorem move110505 : moveTest 110505 = true := by kernel_check_true
private theorem target110505 : target (flat 110505) = 46731 := of_decide_eq_true (by kernel_check_true)

private theorem move110506 : moveTest 110506 = true := by kernel_check_true
private theorem target110506 : target (flat 110506) = 46724 := of_decide_eq_true (by kernel_check_true)

private theorem move110507 : moveTest 110507 = true := by kernel_check_true
private theorem target110507 : target (flat 110507) = 46774 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 110500 ≤ a) (hi : a < 110508) :
    CheckedAddress a := by
  have choice : a = 110500 ∨ a = 110501 ∨ a = 110502 ∨ a = 110503 ∨ a = 110504 ∨ a = 110505 ∨ a = 110506 ∨ a = 110507 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110500]
    exact ⟨move110500, price46737⟩
  · unfold CheckedAddress
    rw [target110501]
    exact ⟨move110501, price46736⟩
  · unfold CheckedAddress
    rw [target110502]
    exact ⟨move110502, price46723⟩
  · unfold CheckedAddress
    rw [target110503]
    exact ⟨move110503, price46739⟩
  · unfold CheckedAddress
    rw [target110504]
    exact ⟨move110504, price46770⟩
  · unfold CheckedAddress
    rw [target110505]
    exact ⟨move110505, price46731⟩
  · unfold CheckedAddress
    rw [target110506]
    exact ⟨move110506, price46724⟩
  · unfold CheckedAddress
    rw [target110507]
    exact ⟨move110507, price46774⟩

end Levine.RankThreeLowCharts.Chart1194
