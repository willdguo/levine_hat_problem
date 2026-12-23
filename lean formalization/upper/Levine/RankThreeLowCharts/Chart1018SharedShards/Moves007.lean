import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104208 : moveTest 104208 = true := by kernel_check_true
private theorem target104208 : target (flat 104208) = 45023 := of_decide_eq_true (by kernel_check_true)

private theorem move104209 : moveTest 104209 = true := by kernel_check_true
private theorem target104209 : target (flat 104209) = 44993 := of_decide_eq_true (by kernel_check_true)

private theorem move104210 : moveTest 104210 = true := by kernel_check_true
private theorem target104210 : target (flat 104210) = 44983 := of_decide_eq_true (by kernel_check_true)

private theorem move104211 : moveTest 104211 = true := by kernel_check_true
private theorem target104211 : target (flat 104211) = 44981 := of_decide_eq_true (by kernel_check_true)

private theorem move104212 : moveTest 104212 = true := by kernel_check_true
private theorem target104212 : target (flat 104212) = 45009 := of_decide_eq_true (by kernel_check_true)

private theorem move104213 : moveTest 104213 = true := by kernel_check_true
private theorem target104213 : target (flat 104213) = 45013 := of_decide_eq_true (by kernel_check_true)

private theorem move104214 : moveTest 104214 = true := by kernel_check_true
private theorem target104214 : target (flat 104214) = 44992 := of_decide_eq_true (by kernel_check_true)

private theorem move104215 : moveTest 104215 = true := by kernel_check_true
private theorem target104215 : target (flat 104215) = 44964 := of_decide_eq_true (by kernel_check_true)

private theorem move104216 : moveTest 104216 = true := by kernel_check_true
private theorem target104216 : target (flat 104216) = 44991 := of_decide_eq_true (by kernel_check_true)

private theorem move104217 : moveTest 104217 = true := by kernel_check_true
private theorem target104217 : target (flat 104217) = 44990 := of_decide_eq_true (by kernel_check_true)

private theorem move104218 : moveTest 104218 = true := by kernel_check_true
private theorem target104218 : target (flat 104218) = 44964 := of_decide_eq_true (by kernel_check_true)

private theorem move104219 : moveTest 104219 = true := by kernel_check_true
private theorem target104219 : target (flat 104219) = 44990 := of_decide_eq_true (by kernel_check_true)

private theorem move104220 : moveTest 104220 = true := by kernel_check_true
private theorem target104220 : target (flat 104220) = 44959 := of_decide_eq_true (by kernel_check_true)

private theorem move104221 : moveTest 104221 = true := by kernel_check_true
private theorem target104221 : target (flat 104221) = 44969 := of_decide_eq_true (by kernel_check_true)

private theorem move104222 : moveTest 104222 = true := by kernel_check_true
private theorem target104222 : target (flat 104222) = 44961 := of_decide_eq_true (by kernel_check_true)

private theorem move104223 : moveTest 104223 = true := by kernel_check_true
private theorem target104223 : target (flat 104223) = 44961 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 104208 ≤ a) (hi : a < 104224) :
    CheckedAddress a := by
  have choice : a = 104208 ∨ a = 104209 ∨ a = 104210 ∨ a = 104211 ∨ a = 104212 ∨ a = 104213 ∨ a = 104214 ∨ a = 104215 ∨ a = 104216 ∨ a = 104217 ∨ a = 104218 ∨ a = 104219 ∨ a = 104220 ∨ a = 104221 ∨ a = 104222 ∨ a = 104223 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104208]
    exact ⟨move104208, price45023⟩
  · unfold CheckedAddress
    rw [target104209]
    exact ⟨move104209, price44993⟩
  · unfold CheckedAddress
    rw [target104210]
    exact ⟨move104210, price44983⟩
  · unfold CheckedAddress
    rw [target104211]
    exact ⟨move104211, price44981⟩
  · unfold CheckedAddress
    rw [target104212]
    exact ⟨move104212, price45009⟩
  · unfold CheckedAddress
    rw [target104213]
    exact ⟨move104213, price45013⟩
  · unfold CheckedAddress
    rw [target104214]
    exact ⟨move104214, price44992⟩
  · unfold CheckedAddress
    rw [target104215]
    exact ⟨move104215, price44964⟩
  · unfold CheckedAddress
    rw [target104216]
    exact ⟨move104216, price44991⟩
  · unfold CheckedAddress
    rw [target104217]
    exact ⟨move104217, price44990⟩
  · unfold CheckedAddress
    rw [target104218]
    exact ⟨move104218, price44964⟩
  · unfold CheckedAddress
    rw [target104219]
    exact ⟨move104219, price44990⟩
  · unfold CheckedAddress
    rw [target104220]
    exact ⟨move104220, price44959⟩
  · unfold CheckedAddress
    rw [target104221]
    exact ⟨move104221, price44969⟩
  · unfold CheckedAddress
    rw [target104222]
    exact ⟨move104222, price44961⟩
  · unfold CheckedAddress
    rw [target104223]
    exact ⟨move104223, price44961⟩

end Levine.RankThreeLowCharts.Chart1018
