import Levine.RankThreeLowCharts.Chart391SharedShards.Input
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart391
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66315 : moveTest 66315 = true := by kernel_check_true
private theorem target66315 : target (flat 66315) = 23261 := of_decide_eq_true (by kernel_check_true)

private theorem move66316 : moveTest 66316 = true := by kernel_check_true
private theorem target66316 : target (flat 66316) = 23283 := of_decide_eq_true (by kernel_check_true)

private theorem move66317 : moveTest 66317 = true := by kernel_check_true
private theorem target66317 : target (flat 66317) = 23280 := of_decide_eq_true (by kernel_check_true)

private theorem move66318 : moveTest 66318 = true := by kernel_check_true
private theorem target66318 : target (flat 66318) = 23259 := of_decide_eq_true (by kernel_check_true)

private theorem move66319 : moveTest 66319 = true := by kernel_check_true
private theorem target66319 : target (flat 66319) = 23287 := of_decide_eq_true (by kernel_check_true)

private theorem move66320 : moveTest 66320 = true := by kernel_check_true
private theorem target66320 : target (flat 66320) = 23301 := of_decide_eq_true (by kernel_check_true)

private theorem move66321 : moveTest 66321 = true := by kernel_check_true
private theorem target66321 : target (flat 66321) = 23297 := of_decide_eq_true (by kernel_check_true)

private theorem move66322 : moveTest 66322 = true := by kernel_check_true
private theorem target66322 : target (flat 66322) = 23299 := of_decide_eq_true (by kernel_check_true)

private theorem move66323 : moveTest 66323 = true := by kernel_check_true
private theorem target66323 : target (flat 66323) = 23292 := of_decide_eq_true (by kernel_check_true)

private theorem move66324 : moveTest 66324 = true := by kernel_check_true
private theorem target66324 : target (flat 66324) = 23271 := of_decide_eq_true (by kernel_check_true)

private theorem move66325 : moveTest 66325 = true := by kernel_check_true
private theorem target66325 : target (flat 66325) = 23268 := of_decide_eq_true (by kernel_check_true)

private theorem move66326 : moveTest 66326 = true := by kernel_check_true
private theorem target66326 : target (flat 66326) = 23275 := of_decide_eq_true (by kernel_check_true)

private theorem move66327 : moveTest 66327 = true := by kernel_check_true
private theorem target66327 : target (flat 66327) = 23257 := of_decide_eq_true (by kernel_check_true)

private theorem move66328 : moveTest 66328 = true := by kernel_check_true
private theorem target66328 : target (flat 66328) = 23291 := of_decide_eq_true (by kernel_check_true)

private theorem move66329 : moveTest 66329 = true := by kernel_check_true
private theorem target66329 : target (flat 66329) = 23295 := of_decide_eq_true (by kernel_check_true)

private theorem move66330 : moveTest 66330 = true := by kernel_check_true
private theorem target66330 : target (flat 66330) = 23255 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 66315 ≤ a) (hi : a < 66331) :
    CheckedAddress a := by
  have choice : a = 66315 ∨ a = 66316 ∨ a = 66317 ∨ a = 66318 ∨ a = 66319 ∨ a = 66320 ∨ a = 66321 ∨ a = 66322 ∨ a = 66323 ∨ a = 66324 ∨ a = 66325 ∨ a = 66326 ∨ a = 66327 ∨ a = 66328 ∨ a = 66329 ∨ a = 66330 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66315]
    exact ⟨move66315, price23261⟩
  · unfold CheckedAddress
    rw [target66316]
    exact ⟨move66316, price23283⟩
  · unfold CheckedAddress
    rw [target66317]
    exact ⟨move66317, price23280⟩
  · unfold CheckedAddress
    rw [target66318]
    exact ⟨move66318, price23259⟩
  · unfold CheckedAddress
    rw [target66319]
    exact ⟨move66319, price23287⟩
  · unfold CheckedAddress
    rw [target66320]
    exact ⟨move66320, price23301⟩
  · unfold CheckedAddress
    rw [target66321]
    exact ⟨move66321, price23297⟩
  · unfold CheckedAddress
    rw [target66322]
    exact ⟨move66322, price23299⟩
  · unfold CheckedAddress
    rw [target66323]
    exact ⟨move66323, price23292⟩
  · unfold CheckedAddress
    rw [target66324]
    exact ⟨move66324, price23271⟩
  · unfold CheckedAddress
    rw [target66325]
    exact ⟨move66325, price23268⟩
  · unfold CheckedAddress
    rw [target66326]
    exact ⟨move66326, price23275⟩
  · unfold CheckedAddress
    rw [target66327]
    exact ⟨move66327, price23257⟩
  · unfold CheckedAddress
    rw [target66328]
    exact ⟨move66328, price23291⟩
  · unfold CheckedAddress
    rw [target66329]
    exact ⟨move66329, price23295⟩
  · unfold CheckedAddress
    rw [target66330]
    exact ⟨move66330, price23255⟩

end Levine.RankThreeLowCharts.Chart391
