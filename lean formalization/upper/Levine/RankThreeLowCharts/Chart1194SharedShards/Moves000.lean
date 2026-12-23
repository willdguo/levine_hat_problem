import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110460 : moveTest 110460 = true := by kernel_check_true
private theorem target110460 : target (flat 110460) = 46772 := of_decide_eq_true (by kernel_check_true)

private theorem move110461 : moveTest 110461 = true := by kernel_check_true
private theorem target110461 : target (flat 110461) = 46742 := of_decide_eq_true (by kernel_check_true)

private theorem move110462 : moveTest 110462 = true := by kernel_check_true
private theorem target110462 : target (flat 110462) = 46758 := of_decide_eq_true (by kernel_check_true)

private theorem move110463 : moveTest 110463 = true := by kernel_check_true
private theorem target110463 : target (flat 110463) = 46770 := of_decide_eq_true (by kernel_check_true)

private theorem move110464 : moveTest 110464 = true := by kernel_check_true
private theorem target110464 : target (flat 110464) = 46731 := of_decide_eq_true (by kernel_check_true)

private theorem move110465 : moveTest 110465 = true := by kernel_check_true
private theorem target110465 : target (flat 110465) = 46738 := of_decide_eq_true (by kernel_check_true)

private theorem move110466 : moveTest 110466 = true := by kernel_check_true
private theorem target110466 : target (flat 110466) = 46727 := of_decide_eq_true (by kernel_check_true)

private theorem move110467 : moveTest 110467 = true := by kernel_check_true
private theorem target110467 : target (flat 110467) = 46767 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 110460 ≤ a) (hi : a < 110468) :
    CheckedAddress a := by
  have choice : a = 110460 ∨ a = 110461 ∨ a = 110462 ∨ a = 110463 ∨ a = 110464 ∨ a = 110465 ∨ a = 110466 ∨ a = 110467 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110460]
    exact ⟨move110460, price46772⟩
  · unfold CheckedAddress
    rw [target110461]
    exact ⟨move110461, price46742⟩
  · unfold CheckedAddress
    rw [target110462]
    exact ⟨move110462, price46758⟩
  · unfold CheckedAddress
    rw [target110463]
    exact ⟨move110463, price46770⟩
  · unfold CheckedAddress
    rw [target110464]
    exact ⟨move110464, price46731⟩
  · unfold CheckedAddress
    rw [target110465]
    exact ⟨move110465, price46738⟩
  · unfold CheckedAddress
    rw [target110466]
    exact ⟨move110466, price46727⟩
  · unfold CheckedAddress
    rw [target110467]
    exact ⟨move110467, price46767⟩

end Levine.RankThreeLowCharts.Chart1194
