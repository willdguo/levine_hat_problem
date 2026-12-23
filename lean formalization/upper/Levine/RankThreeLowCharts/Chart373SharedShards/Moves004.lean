import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65427 : moveTest 65427 = true := by kernel_check_true
private theorem target65427 : target (flat 65427) = 22648 := of_decide_eq_true (by kernel_check_true)

private theorem move65428 : moveTest 65428 = true := by kernel_check_true
private theorem target65428 : target (flat 65428) = 22638 := of_decide_eq_true (by kernel_check_true)

private theorem move65429 : moveTest 65429 = true := by kernel_check_true
private theorem target65429 : target (flat 65429) = 22622 := of_decide_eq_true (by kernel_check_true)

private theorem move65430 : moveTest 65430 = true := by kernel_check_true
private theorem target65430 : target (flat 65430) = 22628 := of_decide_eq_true (by kernel_check_true)

private theorem move65431 : moveTest 65431 = true := by kernel_check_true
private theorem target65431 : target (flat 65431) = 22634 := of_decide_eq_true (by kernel_check_true)

private theorem move65432 : moveTest 65432 = true := by kernel_check_true
private theorem target65432 : target (flat 65432) = 22614 := of_decide_eq_true (by kernel_check_true)

private theorem move65433 : moveTest 65433 = true := by kernel_check_true
private theorem target65433 : target (flat 65433) = 22623 := of_decide_eq_true (by kernel_check_true)

private theorem move65434 : moveTest 65434 = true := by kernel_check_true
private theorem target65434 : target (flat 65434) = 22646 := of_decide_eq_true (by kernel_check_true)

private theorem move65435 : moveTest 65435 = true := by kernel_check_true
private theorem target65435 : target (flat 65435) = 22602 := of_decide_eq_true (by kernel_check_true)

private theorem move65436 : moveTest 65436 = true := by kernel_check_true
private theorem target65436 : target (flat 65436) = 22626 := of_decide_eq_true (by kernel_check_true)

private theorem move65437 : moveTest 65437 = true := by kernel_check_true
private theorem target65437 : target (flat 65437) = 22636 := of_decide_eq_true (by kernel_check_true)

private theorem move65438 : moveTest 65438 = true := by kernel_check_true
private theorem target65438 : target (flat 65438) = 22592 := of_decide_eq_true (by kernel_check_true)

private theorem move65439 : moveTest 65439 = true := by kernel_check_true
private theorem target65439 : target (flat 65439) = 22644 := of_decide_eq_true (by kernel_check_true)

private theorem move65440 : moveTest 65440 = true := by kernel_check_true
private theorem target65440 : target (flat 65440) = 22588 := of_decide_eq_true (by kernel_check_true)

private theorem move65441 : moveTest 65441 = true := by kernel_check_true
private theorem target65441 : target (flat 65441) = 22632 := of_decide_eq_true (by kernel_check_true)

private theorem move65442 : moveTest 65442 = true := by kernel_check_true
private theorem target65442 : target (flat 65442) = 22627 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 65427 ≤ a) (hi : a < 65443) :
    CheckedAddress a := by
  have choice : a = 65427 ∨ a = 65428 ∨ a = 65429 ∨ a = 65430 ∨ a = 65431 ∨ a = 65432 ∨ a = 65433 ∨ a = 65434 ∨ a = 65435 ∨ a = 65436 ∨ a = 65437 ∨ a = 65438 ∨ a = 65439 ∨ a = 65440 ∨ a = 65441 ∨ a = 65442 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65427]
    exact ⟨move65427, price22648⟩
  · unfold CheckedAddress
    rw [target65428]
    exact ⟨move65428, price22638⟩
  · unfold CheckedAddress
    rw [target65429]
    exact ⟨move65429, price22622⟩
  · unfold CheckedAddress
    rw [target65430]
    exact ⟨move65430, price22628⟩
  · unfold CheckedAddress
    rw [target65431]
    exact ⟨move65431, price22634⟩
  · unfold CheckedAddress
    rw [target65432]
    exact ⟨move65432, price22614⟩
  · unfold CheckedAddress
    rw [target65433]
    exact ⟨move65433, price22623⟩
  · unfold CheckedAddress
    rw [target65434]
    exact ⟨move65434, price22646⟩
  · unfold CheckedAddress
    rw [target65435]
    exact ⟨move65435, price22602⟩
  · unfold CheckedAddress
    rw [target65436]
    exact ⟨move65436, price22626⟩
  · unfold CheckedAddress
    rw [target65437]
    exact ⟨move65437, price22636⟩
  · unfold CheckedAddress
    rw [target65438]
    exact ⟨move65438, price22592⟩
  · unfold CheckedAddress
    rw [target65439]
    exact ⟨move65439, price22644⟩
  · unfold CheckedAddress
    rw [target65440]
    exact ⟨move65440, price22588⟩
  · unfold CheckedAddress
    rw [target65441]
    exact ⟨move65441, price22632⟩
  · unfold CheckedAddress
    rw [target65442]
    exact ⟨move65442, price22627⟩

end Levine.RankThreeLowCharts.Chart373
