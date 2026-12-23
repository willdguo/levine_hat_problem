import Levine.RankThreeLowCharts.Chart889SharedShards.Input
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart889
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100078 : moveTest 100078 = true := by kernel_check_true
private theorem target100078 : target (flat 100078) = 42682 := of_decide_eq_true (by kernel_check_true)

private theorem move100079 : moveTest 100079 = true := by kernel_check_true
private theorem target100079 : target (flat 100079) = 42668 := of_decide_eq_true (by kernel_check_true)

private theorem move100080 : moveTest 100080 = true := by kernel_check_true
private theorem target100080 : target (flat 100080) = 42678 := of_decide_eq_true (by kernel_check_true)

private theorem move100081 : moveTest 100081 = true := by kernel_check_true
private theorem target100081 : target (flat 100081) = 42672 := of_decide_eq_true (by kernel_check_true)

private theorem move100082 : moveTest 100082 = true := by kernel_check_true
private theorem target100082 : target (flat 100082) = 42690 := of_decide_eq_true (by kernel_check_true)

private theorem move100083 : moveTest 100083 = true := by kernel_check_true
private theorem target100083 : target (flat 100083) = 42670 := of_decide_eq_true (by kernel_check_true)

private theorem move100084 : moveTest 100084 = true := by kernel_check_true
private theorem target100084 : target (flat 100084) = 42713 := of_decide_eq_true (by kernel_check_true)

private theorem move100085 : moveTest 100085 = true := by kernel_check_true
private theorem target100085 : target (flat 100085) = 42693 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 100078 ≤ a) (hi : a < 100086) :
    CheckedAddress a := by
  have choice : a = 100078 ∨ a = 100079 ∨ a = 100080 ∨ a = 100081 ∨ a = 100082 ∨ a = 100083 ∨ a = 100084 ∨ a = 100085 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100078]
    exact ⟨move100078, price42682⟩
  · unfold CheckedAddress
    rw [target100079]
    exact ⟨move100079, price42668⟩
  · unfold CheckedAddress
    rw [target100080]
    exact ⟨move100080, price42678⟩
  · unfold CheckedAddress
    rw [target100081]
    exact ⟨move100081, price42672⟩
  · unfold CheckedAddress
    rw [target100082]
    exact ⟨move100082, price42690⟩
  · unfold CheckedAddress
    rw [target100083]
    exact ⟨move100083, price42670⟩
  · unfold CheckedAddress
    rw [target100084]
    exact ⟨move100084, price42713⟩
  · unfold CheckedAddress
    rw [target100085]
    exact ⟨move100085, price42693⟩

end Levine.RankThreeLowCharts.Chart889
