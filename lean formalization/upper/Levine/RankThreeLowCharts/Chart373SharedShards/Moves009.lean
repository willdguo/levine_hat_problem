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

private theorem move65507 : moveTest 65507 = true := by kernel_check_true
private theorem target65507 : target (flat 65507) = 22648 := of_decide_eq_true (by kernel_check_true)

private theorem move65508 : moveTest 65508 = true := by kernel_check_true
private theorem target65508 : target (flat 65508) = 22638 := of_decide_eq_true (by kernel_check_true)

private theorem move65509 : moveTest 65509 = true := by kernel_check_true
private theorem target65509 : target (flat 65509) = 22622 := of_decide_eq_true (by kernel_check_true)

private theorem move65510 : moveTest 65510 = true := by kernel_check_true
private theorem target65510 : target (flat 65510) = 22628 := of_decide_eq_true (by kernel_check_true)

private theorem move65511 : moveTest 65511 = true := by kernel_check_true
private theorem target65511 : target (flat 65511) = 22634 := of_decide_eq_true (by kernel_check_true)

private theorem move65512 : moveTest 65512 = true := by kernel_check_true
private theorem target65512 : target (flat 65512) = 22614 := of_decide_eq_true (by kernel_check_true)

private theorem move65513 : moveTest 65513 = true := by kernel_check_true
private theorem target65513 : target (flat 65513) = 22623 := of_decide_eq_true (by kernel_check_true)

private theorem move65514 : moveTest 65514 = true := by kernel_check_true
private theorem target65514 : target (flat 65514) = 22646 := of_decide_eq_true (by kernel_check_true)

private theorem move65515 : moveTest 65515 = true := by kernel_check_true
private theorem target65515 : target (flat 65515) = 22602 := of_decide_eq_true (by kernel_check_true)

private theorem move65516 : moveTest 65516 = true := by kernel_check_true
private theorem target65516 : target (flat 65516) = 22626 := of_decide_eq_true (by kernel_check_true)

private theorem move65517 : moveTest 65517 = true := by kernel_check_true
private theorem target65517 : target (flat 65517) = 22636 := of_decide_eq_true (by kernel_check_true)

private theorem move65518 : moveTest 65518 = true := by kernel_check_true
private theorem target65518 : target (flat 65518) = 22592 := of_decide_eq_true (by kernel_check_true)

private theorem move65519 : moveTest 65519 = true := by kernel_check_true
private theorem target65519 : target (flat 65519) = 22644 := of_decide_eq_true (by kernel_check_true)

private theorem move65520 : moveTest 65520 = true := by kernel_check_true
private theorem target65520 : target (flat 65520) = 22588 := of_decide_eq_true (by kernel_check_true)

private theorem move65521 : moveTest 65521 = true := by kernel_check_true
private theorem target65521 : target (flat 65521) = 22632 := of_decide_eq_true (by kernel_check_true)

private theorem move65522 : moveTest 65522 = true := by kernel_check_true
private theorem target65522 : target (flat 65522) = 22627 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 65507 ≤ a) (hi : a < 65523) :
    CheckedAddress a := by
  have choice : a = 65507 ∨ a = 65508 ∨ a = 65509 ∨ a = 65510 ∨ a = 65511 ∨ a = 65512 ∨ a = 65513 ∨ a = 65514 ∨ a = 65515 ∨ a = 65516 ∨ a = 65517 ∨ a = 65518 ∨ a = 65519 ∨ a = 65520 ∨ a = 65521 ∨ a = 65522 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65507]
    exact ⟨move65507, price22648⟩
  · unfold CheckedAddress
    rw [target65508]
    exact ⟨move65508, price22638⟩
  · unfold CheckedAddress
    rw [target65509]
    exact ⟨move65509, price22622⟩
  · unfold CheckedAddress
    rw [target65510]
    exact ⟨move65510, price22628⟩
  · unfold CheckedAddress
    rw [target65511]
    exact ⟨move65511, price22634⟩
  · unfold CheckedAddress
    rw [target65512]
    exact ⟨move65512, price22614⟩
  · unfold CheckedAddress
    rw [target65513]
    exact ⟨move65513, price22623⟩
  · unfold CheckedAddress
    rw [target65514]
    exact ⟨move65514, price22646⟩
  · unfold CheckedAddress
    rw [target65515]
    exact ⟨move65515, price22602⟩
  · unfold CheckedAddress
    rw [target65516]
    exact ⟨move65516, price22626⟩
  · unfold CheckedAddress
    rw [target65517]
    exact ⟨move65517, price22636⟩
  · unfold CheckedAddress
    rw [target65518]
    exact ⟨move65518, price22592⟩
  · unfold CheckedAddress
    rw [target65519]
    exact ⟨move65519, price22644⟩
  · unfold CheckedAddress
    rw [target65520]
    exact ⟨move65520, price22588⟩
  · unfold CheckedAddress
    rw [target65521]
    exact ⟨move65521, price22632⟩
  · unfold CheckedAddress
    rw [target65522]
    exact ⟨move65522, price22627⟩

end Levine.RankThreeLowCharts.Chart373
