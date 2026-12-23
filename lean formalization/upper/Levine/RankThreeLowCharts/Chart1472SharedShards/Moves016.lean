import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114995 : moveTest 114995 = true := by kernel_check_true
private theorem target114995 : target (flat 114995) = 50169 := of_decide_eq_true (by kernel_check_true)

private theorem move114996 : moveTest 114996 = true := by kernel_check_true
private theorem target114996 : target (flat 114996) = 50188 := of_decide_eq_true (by kernel_check_true)

private theorem move114997 : moveTest 114997 = true := by kernel_check_true
private theorem target114997 : target (flat 114997) = 50146 := of_decide_eq_true (by kernel_check_true)

private theorem move114998 : moveTest 114998 = true := by kernel_check_true
private theorem target114998 : target (flat 114998) = 50136 := of_decide_eq_true (by kernel_check_true)

private theorem move114999 : moveTest 114999 = true := by kernel_check_true
private theorem target114999 : target (flat 114999) = 50176 := of_decide_eq_true (by kernel_check_true)

private theorem move115000 : moveTest 115000 = true := by kernel_check_true
private theorem target115000 : target (flat 115000) = 50145 := of_decide_eq_true (by kernel_check_true)

private theorem move115001 : moveTest 115001 = true := by kernel_check_true
private theorem target115001 : target (flat 115001) = 50137 := of_decide_eq_true (by kernel_check_true)

private theorem move115002 : moveTest 115002 = true := by kernel_check_true
private theorem target115002 : target (flat 115002) = 50177 := of_decide_eq_true (by kernel_check_true)

private theorem move115003 : moveTest 115003 = true := by kernel_check_true
private theorem target115003 : target (flat 115003) = 50144 := of_decide_eq_true (by kernel_check_true)

private theorem move115004 : moveTest 115004 = true := by kernel_check_true
private theorem target115004 : target (flat 115004) = 50135 := of_decide_eq_true (by kernel_check_true)

private theorem move115005 : moveTest 115005 = true := by kernel_check_true
private theorem target115005 : target (flat 115005) = 50191 := of_decide_eq_true (by kernel_check_true)

private theorem move115006 : moveTest 115006 = true := by kernel_check_true
private theorem target115006 : target (flat 115006) = 50189 := of_decide_eq_true (by kernel_check_true)

private theorem move115007 : moveTest 115007 = true := by kernel_check_true
private theorem target115007 : target (flat 115007) = 50193 := of_decide_eq_true (by kernel_check_true)

private theorem move115008 : moveTest 115008 = true := by kernel_check_true
private theorem target115008 : target (flat 115008) = 50190 := of_decide_eq_true (by kernel_check_true)

private theorem move115009 : moveTest 115009 = true := by kernel_check_true
private theorem target115009 : target (flat 115009) = 50175 := of_decide_eq_true (by kernel_check_true)

private theorem move115010 : moveTest 115010 = true := by kernel_check_true
private theorem target115010 : target (flat 115010) = 50192 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 114995 ≤ a) (hi : a < 115011) :
    CheckedAddress a := by
  have choice : a = 114995 ∨ a = 114996 ∨ a = 114997 ∨ a = 114998 ∨ a = 114999 ∨ a = 115000 ∨ a = 115001 ∨ a = 115002 ∨ a = 115003 ∨ a = 115004 ∨ a = 115005 ∨ a = 115006 ∨ a = 115007 ∨ a = 115008 ∨ a = 115009 ∨ a = 115010 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114995]
    exact ⟨move114995, price50169⟩
  · unfold CheckedAddress
    rw [target114996]
    exact ⟨move114996, price50188⟩
  · unfold CheckedAddress
    rw [target114997]
    exact ⟨move114997, price50146⟩
  · unfold CheckedAddress
    rw [target114998]
    exact ⟨move114998, price50136⟩
  · unfold CheckedAddress
    rw [target114999]
    exact ⟨move114999, price50176⟩
  · unfold CheckedAddress
    rw [target115000]
    exact ⟨move115000, price50145⟩
  · unfold CheckedAddress
    rw [target115001]
    exact ⟨move115001, price50137⟩
  · unfold CheckedAddress
    rw [target115002]
    exact ⟨move115002, price50177⟩
  · unfold CheckedAddress
    rw [target115003]
    exact ⟨move115003, price50144⟩
  · unfold CheckedAddress
    rw [target115004]
    exact ⟨move115004, price50135⟩
  · unfold CheckedAddress
    rw [target115005]
    exact ⟨move115005, price50191⟩
  · unfold CheckedAddress
    rw [target115006]
    exact ⟨move115006, price50189⟩
  · unfold CheckedAddress
    rw [target115007]
    exact ⟨move115007, price50193⟩
  · unfold CheckedAddress
    rw [target115008]
    exact ⟨move115008, price50190⟩
  · unfold CheckedAddress
    rw [target115009]
    exact ⟨move115009, price50175⟩
  · unfold CheckedAddress
    rw [target115010]
    exact ⟨move115010, price50192⟩

end Levine.RankThreeLowCharts.Chart1472
