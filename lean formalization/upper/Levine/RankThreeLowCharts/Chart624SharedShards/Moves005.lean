import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87057 : moveTest 87057 = true := by kernel_check_true
private theorem target87057 : target (flat 87057) = 35359 := of_decide_eq_true (by kernel_check_true)

private theorem move87058 : moveTest 87058 = true := by kernel_check_true
private theorem target87058 : target (flat 87058) = 35386 := of_decide_eq_true (by kernel_check_true)

private theorem move87059 : moveTest 87059 = true := by kernel_check_true
private theorem target87059 : target (flat 87059) = 35374 := of_decide_eq_true (by kernel_check_true)

private theorem move87060 : moveTest 87060 = true := by kernel_check_true
private theorem target87060 : target (flat 87060) = 35409 := of_decide_eq_true (by kernel_check_true)

private theorem move87061 : moveTest 87061 = true := by kernel_check_true
private theorem target87061 : target (flat 87061) = 35406 := of_decide_eq_true (by kernel_check_true)

private theorem move87062 : moveTest 87062 = true := by kernel_check_true
private theorem target87062 : target (flat 87062) = 35352 := of_decide_eq_true (by kernel_check_true)

private theorem move87063 : moveTest 87063 = true := by kernel_check_true
private theorem target87063 : target (flat 87063) = 35350 := of_decide_eq_true (by kernel_check_true)

private theorem move87064 : moveTest 87064 = true := by kernel_check_true
private theorem target87064 : target (flat 87064) = 35381 := of_decide_eq_true (by kernel_check_true)

private theorem move87065 : moveTest 87065 = true := by kernel_check_true
private theorem target87065 : target (flat 87065) = 35370 := of_decide_eq_true (by kernel_check_true)

private theorem move87066 : moveTest 87066 = true := by kernel_check_true
private theorem target87066 : target (flat 87066) = 35407 := of_decide_eq_true (by kernel_check_true)

private theorem move87067 : moveTest 87067 = true := by kernel_check_true
private theorem target87067 : target (flat 87067) = 35416 := of_decide_eq_true (by kernel_check_true)

private theorem move87068 : moveTest 87068 = true := by kernel_check_true
private theorem target87068 : target (flat 87068) = 35414 := of_decide_eq_true (by kernel_check_true)

private theorem move87069 : moveTest 87069 = true := by kernel_check_true
private theorem target87069 : target (flat 87069) = 35371 := of_decide_eq_true (by kernel_check_true)

private theorem move87070 : moveTest 87070 = true := by kernel_check_true
private theorem target87070 : target (flat 87070) = 35385 := of_decide_eq_true (by kernel_check_true)

private theorem move87071 : moveTest 87071 = true := by kernel_check_true
private theorem target87071 : target (flat 87071) = 35408 := of_decide_eq_true (by kernel_check_true)

private theorem move87072 : moveTest 87072 = true := by kernel_check_true
private theorem target87072 : target (flat 87072) = 35351 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 87057 ≤ a) (hi : a < 87073) :
    CheckedAddress a := by
  have choice : a = 87057 ∨ a = 87058 ∨ a = 87059 ∨ a = 87060 ∨ a = 87061 ∨ a = 87062 ∨ a = 87063 ∨ a = 87064 ∨ a = 87065 ∨ a = 87066 ∨ a = 87067 ∨ a = 87068 ∨ a = 87069 ∨ a = 87070 ∨ a = 87071 ∨ a = 87072 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87057]
    exact ⟨move87057, price35359⟩
  · unfold CheckedAddress
    rw [target87058]
    exact ⟨move87058, price35386⟩
  · unfold CheckedAddress
    rw [target87059]
    exact ⟨move87059, price35374⟩
  · unfold CheckedAddress
    rw [target87060]
    exact ⟨move87060, price35409⟩
  · unfold CheckedAddress
    rw [target87061]
    exact ⟨move87061, price35406⟩
  · unfold CheckedAddress
    rw [target87062]
    exact ⟨move87062, price35352⟩
  · unfold CheckedAddress
    rw [target87063]
    exact ⟨move87063, price35350⟩
  · unfold CheckedAddress
    rw [target87064]
    exact ⟨move87064, price35381⟩
  · unfold CheckedAddress
    rw [target87065]
    exact ⟨move87065, price35370⟩
  · unfold CheckedAddress
    rw [target87066]
    exact ⟨move87066, price35407⟩
  · unfold CheckedAddress
    rw [target87067]
    exact ⟨move87067, price35416⟩
  · unfold CheckedAddress
    rw [target87068]
    exact ⟨move87068, price35414⟩
  · unfold CheckedAddress
    rw [target87069]
    exact ⟨move87069, price35371⟩
  · unfold CheckedAddress
    rw [target87070]
    exact ⟨move87070, price35385⟩
  · unfold CheckedAddress
    rw [target87071]
    exact ⟨move87071, price35408⟩
  · unfold CheckedAddress
    rw [target87072]
    exact ⟨move87072, price35351⟩

end Levine.RankThreeLowCharts.Chart624
