import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move69006 : moveTest 69006 = true := by kernel_check_true
private theorem target69006 : target (flat 69006) = 24313 := of_decide_eq_true (by kernel_check_true)

private theorem move69007 : moveTest 69007 = true := by kernel_check_true
private theorem target69007 : target (flat 69007) = 24312 := of_decide_eq_true (by kernel_check_true)

private theorem move69008 : moveTest 69008 = true := by kernel_check_true
private theorem target69008 : target (flat 69008) = 24327 := of_decide_eq_true (by kernel_check_true)

private theorem move69009 : moveTest 69009 = true := by kernel_check_true
private theorem target69009 : target (flat 69009) = 24303 := of_decide_eq_true (by kernel_check_true)

private theorem move69010 : moveTest 69010 = true := by kernel_check_true
private theorem target69010 : target (flat 69010) = 24308 := of_decide_eq_true (by kernel_check_true)

private theorem move69011 : moveTest 69011 = true := by kernel_check_true
private theorem target69011 : target (flat 69011) = 24309 := of_decide_eq_true (by kernel_check_true)

private theorem move69012 : moveTest 69012 = true := by kernel_check_true
private theorem target69012 : target (flat 69012) = 24305 := of_decide_eq_true (by kernel_check_true)

private theorem move69013 : moveTest 69013 = true := by kernel_check_true
private theorem target69013 : target (flat 69013) = 24305 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 69006 ≤ a) (hi : a < 69014) :
    CheckedAddress a := by
  have choice : a = 69006 ∨ a = 69007 ∨ a = 69008 ∨ a = 69009 ∨ a = 69010 ∨ a = 69011 ∨ a = 69012 ∨ a = 69013 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target69006]
    exact ⟨move69006, price24313⟩
  · unfold CheckedAddress
    rw [target69007]
    exact ⟨move69007, price24312⟩
  · unfold CheckedAddress
    rw [target69008]
    exact ⟨move69008, price24327⟩
  · unfold CheckedAddress
    rw [target69009]
    exact ⟨move69009, price24303⟩
  · unfold CheckedAddress
    rw [target69010]
    exact ⟨move69010, price24308⟩
  · unfold CheckedAddress
    rw [target69011]
    exact ⟨move69011, price24309⟩
  · unfold CheckedAddress
    rw [target69012]
    exact ⟨move69012, price24305⟩
  · unfold CheckedAddress
    rw [target69013]
    exact ⟨move69013, price24305⟩

end Levine.RankThreeLowCharts.Chart433
