import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107443 : moveTest 107443 = true := by kernel_check_true
private theorem target107443 : target (flat 107443) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107444 : moveTest 107444 = true := by kernel_check_true
private theorem target107444 : target (flat 107444) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107445 : moveTest 107445 = true := by kernel_check_true
private theorem target107445 : target (flat 107445) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107446 : moveTest 107446 = true := by kernel_check_true
private theorem target107446 : target (flat 107446) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107447 : moveTest 107447 = true := by kernel_check_true
private theorem target107447 : target (flat 107447) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107448 : moveTest 107448 = true := by kernel_check_true
private theorem target107448 : target (flat 107448) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107449 : moveTest 107449 = true := by kernel_check_true
private theorem target107449 : target (flat 107449) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107450 : moveTest 107450 = true := by kernel_check_true
private theorem target107450 : target (flat 107450) = 45385 := of_decide_eq_true (by kernel_check_true)


theorem moves24 (a : ℕ) (lo : 107443 ≤ a) (hi : a < 107451) :
    CheckedAddress a := by
  have choice : a = 107443 ∨ a = 107444 ∨ a = 107445 ∨ a = 107446 ∨ a = 107447 ∨ a = 107448 ∨ a = 107449 ∨ a = 107450 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107443]
    exact ⟨move107443, price45385⟩
  · unfold CheckedAddress
    rw [target107444]
    exact ⟨move107444, price45381⟩
  · unfold CheckedAddress
    rw [target107445]
    exact ⟨move107445, price45387⟩
  · unfold CheckedAddress
    rw [target107446]
    exact ⟨move107446, price45387⟩
  · unfold CheckedAddress
    rw [target107447]
    exact ⟨move107447, price45382⟩
  · unfold CheckedAddress
    rw [target107448]
    exact ⟨move107448, price45386⟩
  · unfold CheckedAddress
    rw [target107449]
    exact ⟨move107449, price45383⟩
  · unfold CheckedAddress
    rw [target107450]
    exact ⟨move107450, price45385⟩

end Levine.RankThreeLowCharts.Chart1044
