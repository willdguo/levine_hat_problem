import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104224 : moveTest 104224 = true := by kernel_check_true
private theorem target104224 : target (flat 104224) = 44960 := of_decide_eq_true (by kernel_check_true)

private theorem move104225 : moveTest 104225 = true := by kernel_check_true
private theorem target104225 : target (flat 104225) = 44968 := of_decide_eq_true (by kernel_check_true)

private theorem move104226 : moveTest 104226 = true := by kernel_check_true
private theorem target104226 : target (flat 104226) = 44971 := of_decide_eq_true (by kernel_check_true)

private theorem move104227 : moveTest 104227 = true := by kernel_check_true
private theorem target104227 : target (flat 104227) = 44960 := of_decide_eq_true (by kernel_check_true)

private theorem move104228 : moveTest 104228 = true := by kernel_check_true
private theorem target104228 : target (flat 104228) = 44983 := of_decide_eq_true (by kernel_check_true)

private theorem move104229 : moveTest 104229 = true := by kernel_check_true
private theorem target104229 : target (flat 104229) = 45009 := of_decide_eq_true (by kernel_check_true)

private theorem move104230 : moveTest 104230 = true := by kernel_check_true
private theorem target104230 : target (flat 104230) = 45013 := of_decide_eq_true (by kernel_check_true)

private theorem move104231 : moveTest 104231 = true := by kernel_check_true
private theorem target104231 : target (flat 104231) = 44981 := of_decide_eq_true (by kernel_check_true)

private theorem move104232 : moveTest 104232 = true := by kernel_check_true
private theorem target104232 : target (flat 104232) = 44993 := of_decide_eq_true (by kernel_check_true)

private theorem move104233 : moveTest 104233 = true := by kernel_check_true
private theorem target104233 : target (flat 104233) = 44992 := of_decide_eq_true (by kernel_check_true)

private theorem move104234 : moveTest 104234 = true := by kernel_check_true
private theorem target104234 : target (flat 104234) = 44980 := of_decide_eq_true (by kernel_check_true)

private theorem move104235 : moveTest 104235 = true := by kernel_check_true
private theorem target104235 : target (flat 104235) = 45012 := of_decide_eq_true (by kernel_check_true)

private theorem move104236 : moveTest 104236 = true := by kernel_check_true
private theorem target104236 : target (flat 104236) = 44980 := of_decide_eq_true (by kernel_check_true)

private theorem move104237 : moveTest 104237 = true := by kernel_check_true
private theorem target104237 : target (flat 104237) = 44972 := of_decide_eq_true (by kernel_check_true)

private theorem move104238 : moveTest 104238 = true := by kernel_check_true
private theorem target104238 : target (flat 104238) = 44988 := of_decide_eq_true (by kernel_check_true)

private theorem move104239 : moveTest 104239 = true := by kernel_check_true
private theorem target104239 : target (flat 104239) = 44988 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 104224 ≤ a) (hi : a < 104240) :
    CheckedAddress a := by
  have choice : a = 104224 ∨ a = 104225 ∨ a = 104226 ∨ a = 104227 ∨ a = 104228 ∨ a = 104229 ∨ a = 104230 ∨ a = 104231 ∨ a = 104232 ∨ a = 104233 ∨ a = 104234 ∨ a = 104235 ∨ a = 104236 ∨ a = 104237 ∨ a = 104238 ∨ a = 104239 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104224]
    exact ⟨move104224, price44960⟩
  · unfold CheckedAddress
    rw [target104225]
    exact ⟨move104225, price44968⟩
  · unfold CheckedAddress
    rw [target104226]
    exact ⟨move104226, price44971⟩
  · unfold CheckedAddress
    rw [target104227]
    exact ⟨move104227, price44960⟩
  · unfold CheckedAddress
    rw [target104228]
    exact ⟨move104228, price44983⟩
  · unfold CheckedAddress
    rw [target104229]
    exact ⟨move104229, price45009⟩
  · unfold CheckedAddress
    rw [target104230]
    exact ⟨move104230, price45013⟩
  · unfold CheckedAddress
    rw [target104231]
    exact ⟨move104231, price44981⟩
  · unfold CheckedAddress
    rw [target104232]
    exact ⟨move104232, price44993⟩
  · unfold CheckedAddress
    rw [target104233]
    exact ⟨move104233, price44992⟩
  · unfold CheckedAddress
    rw [target104234]
    exact ⟨move104234, price44980⟩
  · unfold CheckedAddress
    rw [target104235]
    exact ⟨move104235, price45012⟩
  · unfold CheckedAddress
    rw [target104236]
    exact ⟨move104236, price44980⟩
  · unfold CheckedAddress
    rw [target104237]
    exact ⟨move104237, price44972⟩
  · unfold CheckedAddress
    rw [target104238]
    exact ⟨move104238, price44988⟩
  · unfold CheckedAddress
    rw [target104239]
    exact ⟨move104239, price44988⟩

end Levine.RankThreeLowCharts.Chart1018
