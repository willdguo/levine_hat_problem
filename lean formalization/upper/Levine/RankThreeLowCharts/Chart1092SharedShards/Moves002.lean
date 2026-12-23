import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109013 : moveTest 109013 = true := by kernel_check_true
private theorem target109013 : target (flat 109013) = 45819 := of_decide_eq_true (by kernel_check_true)

private theorem move109014 : moveTest 109014 = true := by kernel_check_true
private theorem target109014 : target (flat 109014) = 45816 := of_decide_eq_true (by kernel_check_true)

private theorem move109015 : moveTest 109015 = true := by kernel_check_true
private theorem target109015 : target (flat 109015) = 45796 := of_decide_eq_true (by kernel_check_true)

private theorem move109016 : moveTest 109016 = true := by kernel_check_true
private theorem target109016 : target (flat 109016) = 45798 := of_decide_eq_true (by kernel_check_true)

private theorem move109017 : moveTest 109017 = true := by kernel_check_true
private theorem target109017 : target (flat 109017) = 45812 := of_decide_eq_true (by kernel_check_true)

private theorem move109018 : moveTest 109018 = true := by kernel_check_true
private theorem target109018 : target (flat 109018) = 45810 := of_decide_eq_true (by kernel_check_true)

private theorem move109019 : moveTest 109019 = true := by kernel_check_true
private theorem target109019 : target (flat 109019) = 45832 := of_decide_eq_true (by kernel_check_true)

private theorem move109020 : moveTest 109020 = true := by kernel_check_true
private theorem target109020 : target (flat 109020) = 45811 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 109013 ≤ a) (hi : a < 109021) :
    CheckedAddress a := by
  have choice : a = 109013 ∨ a = 109014 ∨ a = 109015 ∨ a = 109016 ∨ a = 109017 ∨ a = 109018 ∨ a = 109019 ∨ a = 109020 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109013]
    exact ⟨move109013, price45819⟩
  · unfold CheckedAddress
    rw [target109014]
    exact ⟨move109014, price45816⟩
  · unfold CheckedAddress
    rw [target109015]
    exact ⟨move109015, price45796⟩
  · unfold CheckedAddress
    rw [target109016]
    exact ⟨move109016, price45798⟩
  · unfold CheckedAddress
    rw [target109017]
    exact ⟨move109017, price45812⟩
  · unfold CheckedAddress
    rw [target109018]
    exact ⟨move109018, price45810⟩
  · unfold CheckedAddress
    rw [target109019]
    exact ⟨move109019, price45832⟩
  · unfold CheckedAddress
    rw [target109020]
    exact ⟨move109020, price45811⟩

end Levine.RankThreeLowCharts.Chart1092
