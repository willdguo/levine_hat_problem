import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57327 : moveTest 57327 = true := by kernel_check_true
private theorem target57327 : target (flat 57327) = 18992 := of_decide_eq_true (by kernel_check_true)

private theorem move57328 : moveTest 57328 = true := by kernel_check_true
private theorem target57328 : target (flat 57328) = 18988 := of_decide_eq_true (by kernel_check_true)

private theorem move57329 : moveTest 57329 = true := by kernel_check_true
private theorem target57329 : target (flat 57329) = 19004 := of_decide_eq_true (by kernel_check_true)

private theorem move57330 : moveTest 57330 = true := by kernel_check_true
private theorem target57330 : target (flat 57330) = 18990 := of_decide_eq_true (by kernel_check_true)

private theorem move57331 : moveTest 57331 = true := by kernel_check_true
private theorem target57331 : target (flat 57331) = 19002 := of_decide_eq_true (by kernel_check_true)

private theorem move57332 : moveTest 57332 = true := by kernel_check_true
private theorem target57332 : target (flat 57332) = 19000 := of_decide_eq_true (by kernel_check_true)

private theorem move57333 : moveTest 57333 = true := by kernel_check_true
private theorem target57333 : target (flat 57333) = 18996 := of_decide_eq_true (by kernel_check_true)

private theorem move57334 : moveTest 57334 = true := by kernel_check_true
private theorem target57334 : target (flat 57334) = 18994 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 57327 ≤ a) (hi : a < 57335) :
    CheckedAddress a := by
  have choice : a = 57327 ∨ a = 57328 ∨ a = 57329 ∨ a = 57330 ∨ a = 57331 ∨ a = 57332 ∨ a = 57333 ∨ a = 57334 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57327]
    exact ⟨move57327, price18992⟩
  · unfold CheckedAddress
    rw [target57328]
    exact ⟨move57328, price18988⟩
  · unfold CheckedAddress
    rw [target57329]
    exact ⟨move57329, price19004⟩
  · unfold CheckedAddress
    rw [target57330]
    exact ⟨move57330, price18990⟩
  · unfold CheckedAddress
    rw [target57331]
    exact ⟨move57331, price19002⟩
  · unfold CheckedAddress
    rw [target57332]
    exact ⟨move57332, price19000⟩
  · unfold CheckedAddress
    rw [target57333]
    exact ⟨move57333, price18996⟩
  · unfold CheckedAddress
    rw [target57334]
    exact ⟨move57334, price18994⟩

end Levine.RankThreeLowCharts.Chart285
