import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105511 : moveTest 105511 = true := by kernel_check_true
private theorem target105511 : target (flat 105511) = 45255 := of_decide_eq_true (by kernel_check_true)

private theorem move105512 : moveTest 105512 = true := by kernel_check_true
private theorem target105512 : target (flat 105512) = 45280 := of_decide_eq_true (by kernel_check_true)

private theorem move105513 : moveTest 105513 = true := by kernel_check_true
private theorem target105513 : target (flat 105513) = 45278 := of_decide_eq_true (by kernel_check_true)

private theorem move105514 : moveTest 105514 = true := by kernel_check_true
private theorem target105514 : target (flat 105514) = 45251 := of_decide_eq_true (by kernel_check_true)

private theorem move105515 : moveTest 105515 = true := by kernel_check_true
private theorem target105515 : target (flat 105515) = 45267 := of_decide_eq_true (by kernel_check_true)

private theorem move105516 : moveTest 105516 = true := by kernel_check_true
private theorem target105516 : target (flat 105516) = 45272 := of_decide_eq_true (by kernel_check_true)

private theorem move105517 : moveTest 105517 = true := by kernel_check_true
private theorem target105517 : target (flat 105517) = 45256 := of_decide_eq_true (by kernel_check_true)

private theorem move105518 : moveTest 105518 = true := by kernel_check_true
private theorem target105518 : target (flat 105518) = 45279 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 105511 ≤ a) (hi : a < 105519) :
    CheckedAddress a := by
  have choice : a = 105511 ∨ a = 105512 ∨ a = 105513 ∨ a = 105514 ∨ a = 105515 ∨ a = 105516 ∨ a = 105517 ∨ a = 105518 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105511]
    exact ⟨move105511, price45255⟩
  · unfold CheckedAddress
    rw [target105512]
    exact ⟨move105512, price45280⟩
  · unfold CheckedAddress
    rw [target105513]
    exact ⟨move105513, price45278⟩
  · unfold CheckedAddress
    rw [target105514]
    exact ⟨move105514, price45251⟩
  · unfold CheckedAddress
    rw [target105515]
    exact ⟨move105515, price45267⟩
  · unfold CheckedAddress
    rw [target105516]
    exact ⟨move105516, price45272⟩
  · unfold CheckedAddress
    rw [target105517]
    exact ⟨move105517, price45256⟩
  · unfold CheckedAddress
    rw [target105518]
    exact ⟨move105518, price45279⟩

end Levine.RankThreeLowCharts.Chart1034
