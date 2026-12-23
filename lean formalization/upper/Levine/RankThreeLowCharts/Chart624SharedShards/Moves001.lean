import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86993 : moveTest 86993 = true := by kernel_check_true
private theorem target86993 : target (flat 86993) = 35344 := of_decide_eq_true (by kernel_check_true)

private theorem move86994 : moveTest 86994 = true := by kernel_check_true
private theorem target86994 : target (flat 86994) = 35380 := of_decide_eq_true (by kernel_check_true)

private theorem move86995 : moveTest 86995 = true := by kernel_check_true
private theorem target86995 : target (flat 86995) = 35364 := of_decide_eq_true (by kernel_check_true)

private theorem move86996 : moveTest 86996 = true := by kernel_check_true
private theorem target86996 : target (flat 86996) = 35366 := of_decide_eq_true (by kernel_check_true)

private theorem move86997 : moveTest 86997 = true := by kernel_check_true
private theorem target86997 : target (flat 86997) = 35377 := of_decide_eq_true (by kernel_check_true)

private theorem move86998 : moveTest 86998 = true := by kernel_check_true
private theorem target86998 : target (flat 86998) = 35367 := of_decide_eq_true (by kernel_check_true)

private theorem move86999 : moveTest 86999 = true := by kernel_check_true
private theorem target86999 : target (flat 86999) = 35379 := of_decide_eq_true (by kernel_check_true)

private theorem move87000 : moveTest 87000 = true := by kernel_check_true
private theorem target87000 : target (flat 87000) = 35346 := of_decide_eq_true (by kernel_check_true)

private theorem move87001 : moveTest 87001 = true := by kernel_check_true
private theorem target87001 : target (flat 87001) = 35356 := of_decide_eq_true (by kernel_check_true)

private theorem move87002 : moveTest 87002 = true := by kernel_check_true
private theorem target87002 : target (flat 87002) = 35354 := of_decide_eq_true (by kernel_check_true)

private theorem move87003 : moveTest 87003 = true := by kernel_check_true
private theorem target87003 : target (flat 87003) = 35371 := of_decide_eq_true (by kernel_check_true)

private theorem move87004 : moveTest 87004 = true := by kernel_check_true
private theorem target87004 : target (flat 87004) = 35360 := of_decide_eq_true (by kernel_check_true)

private theorem move87005 : moveTest 87005 = true := by kernel_check_true
private theorem target87005 : target (flat 87005) = 35385 := of_decide_eq_true (by kernel_check_true)

private theorem move87006 : moveTest 87006 = true := by kernel_check_true
private theorem target87006 : target (flat 87006) = 35375 := of_decide_eq_true (by kernel_check_true)

private theorem move87007 : moveTest 87007 = true := by kernel_check_true
private theorem target87007 : target (flat 87007) = 35386 := of_decide_eq_true (by kernel_check_true)

private theorem move87008 : moveTest 87008 = true := by kernel_check_true
private theorem target87008 : target (flat 87008) = 35374 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 86993 ≤ a) (hi : a < 87009) :
    CheckedAddress a := by
  have choice : a = 86993 ∨ a = 86994 ∨ a = 86995 ∨ a = 86996 ∨ a = 86997 ∨ a = 86998 ∨ a = 86999 ∨ a = 87000 ∨ a = 87001 ∨ a = 87002 ∨ a = 87003 ∨ a = 87004 ∨ a = 87005 ∨ a = 87006 ∨ a = 87007 ∨ a = 87008 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86993]
    exact ⟨move86993, price35344⟩
  · unfold CheckedAddress
    rw [target86994]
    exact ⟨move86994, price35380⟩
  · unfold CheckedAddress
    rw [target86995]
    exact ⟨move86995, price35364⟩
  · unfold CheckedAddress
    rw [target86996]
    exact ⟨move86996, price35366⟩
  · unfold CheckedAddress
    rw [target86997]
    exact ⟨move86997, price35377⟩
  · unfold CheckedAddress
    rw [target86998]
    exact ⟨move86998, price35367⟩
  · unfold CheckedAddress
    rw [target86999]
    exact ⟨move86999, price35379⟩
  · unfold CheckedAddress
    rw [target87000]
    exact ⟨move87000, price35346⟩
  · unfold CheckedAddress
    rw [target87001]
    exact ⟨move87001, price35356⟩
  · unfold CheckedAddress
    rw [target87002]
    exact ⟨move87002, price35354⟩
  · unfold CheckedAddress
    rw [target87003]
    exact ⟨move87003, price35371⟩
  · unfold CheckedAddress
    rw [target87004]
    exact ⟨move87004, price35360⟩
  · unfold CheckedAddress
    rw [target87005]
    exact ⟨move87005, price35385⟩
  · unfold CheckedAddress
    rw [target87006]
    exact ⟨move87006, price35375⟩
  · unfold CheckedAddress
    rw [target87007]
    exact ⟨move87007, price35386⟩
  · unfold CheckedAddress
    rw [target87008]
    exact ⟨move87008, price35374⟩

end Levine.RankThreeLowCharts.Chart624
