import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110448 : moveTest 110448 = true := by kernel_check_true
private theorem target110448 : target (flat 110448) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110449 : moveTest 110449 = true := by kernel_check_true
private theorem target110449 : target (flat 110449) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110450 : moveTest 110450 = true := by kernel_check_true
private theorem target110450 : target (flat 110450) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110451 : moveTest 110451 = true := by kernel_check_true
private theorem target110451 : target (flat 110451) = 46720 := of_decide_eq_true (by kernel_check_true)

private theorem move110452 : moveTest 110452 = true := by kernel_check_true
private theorem target110452 : target (flat 110452) = 46718 := of_decide_eq_true (by kernel_check_true)

private theorem move110453 : moveTest 110453 = true := by kernel_check_true
private theorem target110453 : target (flat 110453) = 46707 := of_decide_eq_true (by kernel_check_true)

private theorem move110454 : moveTest 110454 = true := by kernel_check_true
private theorem target110454 : target (flat 110454) = 46706 := of_decide_eq_true (by kernel_check_true)

private theorem move110455 : moveTest 110455 = true := by kernel_check_true
private theorem target110455 : target (flat 110455) = 46719 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 110448 ≤ a) (hi : a < 110456) :
    CheckedAddress a := by
  have choice : a = 110448 ∨ a = 110449 ∨ a = 110450 ∨ a = 110451 ∨ a = 110452 ∨ a = 110453 ∨ a = 110454 ∨ a = 110455 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110448]
    exact ⟨move110448, price46709⟩
  · unfold CheckedAddress
    rw [target110449]
    exact ⟨move110449, price46710⟩
  · unfold CheckedAddress
    rw [target110450]
    exact ⟨move110450, price46710⟩
  · unfold CheckedAddress
    rw [target110451]
    exact ⟨move110451, price46720⟩
  · unfold CheckedAddress
    rw [target110452]
    exact ⟨move110452, price46718⟩
  · unfold CheckedAddress
    rw [target110453]
    exact ⟨move110453, price46707⟩
  · unfold CheckedAddress
    rw [target110454]
    exact ⟨move110454, price46706⟩
  · unfold CheckedAddress
    rw [target110455]
    exact ⟨move110455, price46719⟩

end Levine.RankThreeLowCharts.Chart1183
