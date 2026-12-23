import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104112 : moveTest 104112 = true := by kernel_check_true
private theorem target104112 : target (flat 104112) = 45003 := of_decide_eq_true (by kernel_check_true)

private theorem move104113 : moveTest 104113 = true := by kernel_check_true
private theorem target104113 : target (flat 104113) = 44966 := of_decide_eq_true (by kernel_check_true)

private theorem move104114 : moveTest 104114 = true := by kernel_check_true
private theorem target104114 : target (flat 104114) = 45003 := of_decide_eq_true (by kernel_check_true)

private theorem move104115 : moveTest 104115 = true := by kernel_check_true
private theorem target104115 : target (flat 104115) = 44978 := of_decide_eq_true (by kernel_check_true)

private theorem move104116 : moveTest 104116 = true := by kernel_check_true
private theorem target104116 : target (flat 104116) = 45006 := of_decide_eq_true (by kernel_check_true)

private theorem move104117 : moveTest 104117 = true := by kernel_check_true
private theorem target104117 : target (flat 104117) = 45004 := of_decide_eq_true (by kernel_check_true)

private theorem move104118 : moveTest 104118 = true := by kernel_check_true
private theorem target104118 : target (flat 104118) = 45022 := of_decide_eq_true (by kernel_check_true)

private theorem move104119 : moveTest 104119 = true := by kernel_check_true
private theorem target104119 : target (flat 104119) = 45021 := of_decide_eq_true (by kernel_check_true)

private theorem move104120 : moveTest 104120 = true := by kernel_check_true
private theorem target104120 : target (flat 104120) = 45020 := of_decide_eq_true (by kernel_check_true)

private theorem move104121 : moveTest 104121 = true := by kernel_check_true
private theorem target104121 : target (flat 104121) = 44973 := of_decide_eq_true (by kernel_check_true)

private theorem move104122 : moveTest 104122 = true := by kernel_check_true
private theorem target104122 : target (flat 104122) = 45021 := of_decide_eq_true (by kernel_check_true)

private theorem move104123 : moveTest 104123 = true := by kernel_check_true
private theorem target104123 : target (flat 104123) = 44975 := of_decide_eq_true (by kernel_check_true)

private theorem move104124 : moveTest 104124 = true := by kernel_check_true
private theorem target104124 : target (flat 104124) = 45020 := of_decide_eq_true (by kernel_check_true)

private theorem move104125 : moveTest 104125 = true := by kernel_check_true
private theorem target104125 : target (flat 104125) = 44973 := of_decide_eq_true (by kernel_check_true)

private theorem move104126 : moveTest 104126 = true := by kernel_check_true
private theorem target104126 : target (flat 104126) = 45022 := of_decide_eq_true (by kernel_check_true)

private theorem move104127 : moveTest 104127 = true := by kernel_check_true
private theorem target104127 : target (flat 104127) = 44975 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 104112 ≤ a) (hi : a < 104128) :
    CheckedAddress a := by
  have choice : a = 104112 ∨ a = 104113 ∨ a = 104114 ∨ a = 104115 ∨ a = 104116 ∨ a = 104117 ∨ a = 104118 ∨ a = 104119 ∨ a = 104120 ∨ a = 104121 ∨ a = 104122 ∨ a = 104123 ∨ a = 104124 ∨ a = 104125 ∨ a = 104126 ∨ a = 104127 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104112]
    exact ⟨move104112, price45003⟩
  · unfold CheckedAddress
    rw [target104113]
    exact ⟨move104113, price44966⟩
  · unfold CheckedAddress
    rw [target104114]
    exact ⟨move104114, price45003⟩
  · unfold CheckedAddress
    rw [target104115]
    exact ⟨move104115, price44978⟩
  · unfold CheckedAddress
    rw [target104116]
    exact ⟨move104116, price45006⟩
  · unfold CheckedAddress
    rw [target104117]
    exact ⟨move104117, price45004⟩
  · unfold CheckedAddress
    rw [target104118]
    exact ⟨move104118, price45022⟩
  · unfold CheckedAddress
    rw [target104119]
    exact ⟨move104119, price45021⟩
  · unfold CheckedAddress
    rw [target104120]
    exact ⟨move104120, price45020⟩
  · unfold CheckedAddress
    rw [target104121]
    exact ⟨move104121, price44973⟩
  · unfold CheckedAddress
    rw [target104122]
    exact ⟨move104122, price45021⟩
  · unfold CheckedAddress
    rw [target104123]
    exact ⟨move104123, price44975⟩
  · unfold CheckedAddress
    rw [target104124]
    exact ⟨move104124, price45020⟩
  · unfold CheckedAddress
    rw [target104125]
    exact ⟨move104125, price44973⟩
  · unfold CheckedAddress
    rw [target104126]
    exact ⟨move104126, price45022⟩
  · unfold CheckedAddress
    rw [target104127]
    exact ⟨move104127, price44975⟩

end Levine.RankThreeLowCharts.Chart1018
