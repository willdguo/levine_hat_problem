import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59874 : moveTest 59874 = true := by kernel_check_true
private theorem target59874 : target (flat 59874) = 19838 := of_decide_eq_true (by kernel_check_true)

private theorem move59875 : moveTest 59875 = true := by kernel_check_true
private theorem target59875 : target (flat 59875) = 19887 := of_decide_eq_true (by kernel_check_true)

private theorem move59876 : moveTest 59876 = true := by kernel_check_true
private theorem target59876 : target (flat 59876) = 19860 := of_decide_eq_true (by kernel_check_true)

private theorem move59877 : moveTest 59877 = true := by kernel_check_true
private theorem target59877 : target (flat 59877) = 19838 := of_decide_eq_true (by kernel_check_true)

private theorem move59878 : moveTest 59878 = true := by kernel_check_true
private theorem target59878 : target (flat 59878) = 19887 := of_decide_eq_true (by kernel_check_true)

private theorem move59879 : moveTest 59879 = true := by kernel_check_true
private theorem target59879 : target (flat 59879) = 19860 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 59874 ≤ a) (hi : a < 59880) :
    CheckedAddress a := by
  have choice : a = 59874 ∨ a = 59875 ∨ a = 59876 ∨ a = 59877 ∨ a = 59878 ∨ a = 59879 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59874]
    exact ⟨move59874, price19838⟩
  · unfold CheckedAddress
    rw [target59875]
    exact ⟨move59875, price19887⟩
  · unfold CheckedAddress
    rw [target59876]
    exact ⟨move59876, price19860⟩
  · unfold CheckedAddress
    rw [target59877]
    exact ⟨move59877, price19838⟩
  · unfold CheckedAddress
    rw [target59878]
    exact ⟨move59878, price19887⟩
  · unfold CheckedAddress
    rw [target59879]
    exact ⟨move59879, price19860⟩

end Levine.RankThreeLowCharts.Chart306
