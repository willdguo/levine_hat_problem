import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30871 : moveTest 30871 = true := by kernel_check_true
private theorem target30871 : target (flat 30871) = 9306 := of_decide_eq_true (by kernel_check_true)

private theorem move30872 : moveTest 30872 = true := by kernel_check_true
private theorem target30872 : target (flat 30872) = 9320 := of_decide_eq_true (by kernel_check_true)

private theorem move30873 : moveTest 30873 = true := by kernel_check_true
private theorem target30873 : target (flat 30873) = 9310 := of_decide_eq_true (by kernel_check_true)

private theorem move30874 : moveTest 30874 = true := by kernel_check_true
private theorem target30874 : target (flat 30874) = 9335 := of_decide_eq_true (by kernel_check_true)

private theorem move30875 : moveTest 30875 = true := by kernel_check_true
private theorem target30875 : target (flat 30875) = 9339 := of_decide_eq_true (by kernel_check_true)

private theorem move30876 : moveTest 30876 = true := by kernel_check_true
private theorem target30876 : target (flat 30876) = 9331 := of_decide_eq_true (by kernel_check_true)

private theorem move30877 : moveTest 30877 = true := by kernel_check_true
private theorem target30877 : target (flat 30877) = 9317 := of_decide_eq_true (by kernel_check_true)

private theorem move30878 : moveTest 30878 = true := by kernel_check_true
private theorem target30878 : target (flat 30878) = 9330 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 30871 ≤ a) (hi : a < 30879) :
    CheckedAddress a := by
  have choice : a = 30871 ∨ a = 30872 ∨ a = 30873 ∨ a = 30874 ∨ a = 30875 ∨ a = 30876 ∨ a = 30877 ∨ a = 30878 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30871]
    exact ⟨move30871, price9306⟩
  · unfold CheckedAddress
    rw [target30872]
    exact ⟨move30872, price9320⟩
  · unfold CheckedAddress
    rw [target30873]
    exact ⟨move30873, price9310⟩
  · unfold CheckedAddress
    rw [target30874]
    exact ⟨move30874, price9335⟩
  · unfold CheckedAddress
    rw [target30875]
    exact ⟨move30875, price9339⟩
  · unfold CheckedAddress
    rw [target30876]
    exact ⟨move30876, price9331⟩
  · unfold CheckedAddress
    rw [target30877]
    exact ⟨move30877, price9317⟩
  · unfold CheckedAddress
    rw [target30878]
    exact ⟨move30878, price9330⟩

end Levine.RankThreeLowCharts.Chart85
