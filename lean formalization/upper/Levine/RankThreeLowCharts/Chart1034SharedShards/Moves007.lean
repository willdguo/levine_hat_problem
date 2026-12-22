import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105503 : moveTest 105503 = true := by kernel_check_true
private theorem target105503 : target (flat 105503) = 45252 := of_decide_eq_true (by kernel_check_true)

private theorem move105504 : moveTest 105504 = true := by kernel_check_true
private theorem target105504 : target (flat 105504) = 45266 := of_decide_eq_true (by kernel_check_true)

private theorem move105505 : moveTest 105505 = true := by kernel_check_true
private theorem target105505 : target (flat 105505) = 45268 := of_decide_eq_true (by kernel_check_true)

private theorem move105506 : moveTest 105506 = true := by kernel_check_true
private theorem target105506 : target (flat 105506) = 45252 := of_decide_eq_true (by kernel_check_true)

private theorem move105507 : moveTest 105507 = true := by kernel_check_true
private theorem target105507 : target (flat 105507) = 45266 := of_decide_eq_true (by kernel_check_true)

private theorem move105508 : moveTest 105508 = true := by kernel_check_true
private theorem target105508 : target (flat 105508) = 45268 := of_decide_eq_true (by kernel_check_true)

private theorem move105509 : moveTest 105509 = true := by kernel_check_true
private theorem target105509 : target (flat 105509) = 45256 := of_decide_eq_true (by kernel_check_true)

private theorem move105510 : moveTest 105510 = true := by kernel_check_true
private theorem target105510 : target (flat 105510) = 45279 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 105503 ≤ a) (hi : a < 105511) :
    CheckedAddress a := by
  have choice : a = 105503 ∨ a = 105504 ∨ a = 105505 ∨ a = 105506 ∨ a = 105507 ∨ a = 105508 ∨ a = 105509 ∨ a = 105510 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105503]
    exact ⟨move105503, price45252⟩
  · unfold CheckedAddress
    rw [target105504]
    exact ⟨move105504, price45266⟩
  · unfold CheckedAddress
    rw [target105505]
    exact ⟨move105505, price45268⟩
  · unfold CheckedAddress
    rw [target105506]
    exact ⟨move105506, price45252⟩
  · unfold CheckedAddress
    rw [target105507]
    exact ⟨move105507, price45266⟩
  · unfold CheckedAddress
    rw [target105508]
    exact ⟨move105508, price45268⟩
  · unfold CheckedAddress
    rw [target105509]
    exact ⟨move105509, price45256⟩
  · unfold CheckedAddress
    rw [target105510]
    exact ⟨move105510, price45279⟩

end Levine.RankThreeLowCharts.Chart1034
