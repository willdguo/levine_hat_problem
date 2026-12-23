import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88997 : moveTest 88997 = true := by kernel_check_true
private theorem target88997 : target (flat 88997) = 36372 := of_decide_eq_true (by kernel_check_true)

private theorem move88998 : moveTest 88998 = true := by kernel_check_true
private theorem target88998 : target (flat 88998) = 36374 := of_decide_eq_true (by kernel_check_true)

private theorem move88999 : moveTest 88999 = true := by kernel_check_true
private theorem target88999 : target (flat 88999) = 36380 := of_decide_eq_true (by kernel_check_true)

private theorem move89000 : moveTest 89000 = true := by kernel_check_true
private theorem target89000 : target (flat 89000) = 36375 := of_decide_eq_true (by kernel_check_true)

private theorem move89001 : moveTest 89001 = true := by kernel_check_true
private theorem target89001 : target (flat 89001) = 36381 := of_decide_eq_true (by kernel_check_true)

private theorem move89002 : moveTest 89002 = true := by kernel_check_true
private theorem target89002 : target (flat 89002) = 36371 := of_decide_eq_true (by kernel_check_true)

private theorem move89003 : moveTest 89003 = true := by kernel_check_true
private theorem target89003 : target (flat 89003) = 36373 := of_decide_eq_true (by kernel_check_true)

private theorem move89004 : moveTest 89004 = true := by kernel_check_true
private theorem target89004 : target (flat 89004) = 36308 := of_decide_eq_true (by kernel_check_true)

private theorem move89005 : moveTest 89005 = true := by kernel_check_true
private theorem target89005 : target (flat 89005) = 36311 := of_decide_eq_true (by kernel_check_true)

private theorem move89006 : moveTest 89006 = true := by kernel_check_true
private theorem target89006 : target (flat 89006) = 36324 := of_decide_eq_true (by kernel_check_true)

private theorem move89007 : moveTest 89007 = true := by kernel_check_true
private theorem target89007 : target (flat 89007) = 36346 := of_decide_eq_true (by kernel_check_true)

private theorem move89008 : moveTest 89008 = true := by kernel_check_true
private theorem target89008 : target (flat 89008) = 36364 := of_decide_eq_true (by kernel_check_true)

private theorem move89009 : moveTest 89009 = true := by kernel_check_true
private theorem target89009 : target (flat 89009) = 36335 := of_decide_eq_true (by kernel_check_true)

private theorem move89010 : moveTest 89010 = true := by kernel_check_true
private theorem target89010 : target (flat 89010) = 36354 := of_decide_eq_true (by kernel_check_true)

private theorem move89011 : moveTest 89011 = true := by kernel_check_true
private theorem target89011 : target (flat 89011) = 36349 := of_decide_eq_true (by kernel_check_true)

private theorem move89012 : moveTest 89012 = true := by kernel_check_true
private theorem target89012 : target (flat 89012) = 36339 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 88997 ≤ a) (hi : a < 89013) :
    CheckedAddress a := by
  have choice : a = 88997 ∨ a = 88998 ∨ a = 88999 ∨ a = 89000 ∨ a = 89001 ∨ a = 89002 ∨ a = 89003 ∨ a = 89004 ∨ a = 89005 ∨ a = 89006 ∨ a = 89007 ∨ a = 89008 ∨ a = 89009 ∨ a = 89010 ∨ a = 89011 ∨ a = 89012 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88997]
    exact ⟨move88997, price36372⟩
  · unfold CheckedAddress
    rw [target88998]
    exact ⟨move88998, price36374⟩
  · unfold CheckedAddress
    rw [target88999]
    exact ⟨move88999, price36380⟩
  · unfold CheckedAddress
    rw [target89000]
    exact ⟨move89000, price36375⟩
  · unfold CheckedAddress
    rw [target89001]
    exact ⟨move89001, price36381⟩
  · unfold CheckedAddress
    rw [target89002]
    exact ⟨move89002, price36371⟩
  · unfold CheckedAddress
    rw [target89003]
    exact ⟨move89003, price36373⟩
  · unfold CheckedAddress
    rw [target89004]
    exact ⟨move89004, price36308⟩
  · unfold CheckedAddress
    rw [target89005]
    exact ⟨move89005, price36311⟩
  · unfold CheckedAddress
    rw [target89006]
    exact ⟨move89006, price36324⟩
  · unfold CheckedAddress
    rw [target89007]
    exact ⟨move89007, price36346⟩
  · unfold CheckedAddress
    rw [target89008]
    exact ⟨move89008, price36364⟩
  · unfold CheckedAddress
    rw [target89009]
    exact ⟨move89009, price36335⟩
  · unfold CheckedAddress
    rw [target89010]
    exact ⟨move89010, price36354⟩
  · unfold CheckedAddress
    rw [target89011]
    exact ⟨move89011, price36349⟩
  · unfold CheckedAddress
    rw [target89012]
    exact ⟨move89012, price36339⟩

end Levine.RankThreeLowCharts.Chart647
