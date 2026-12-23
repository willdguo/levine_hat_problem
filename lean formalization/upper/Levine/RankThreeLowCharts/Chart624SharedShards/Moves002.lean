import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87009 : moveTest 87009 = true := by kernel_check_true
private theorem target87009 : target (flat 87009) = 35359 := of_decide_eq_true (by kernel_check_true)

private theorem move87010 : moveTest 87010 = true := by kernel_check_true
private theorem target87010 : target (flat 87010) = 35354 := of_decide_eq_true (by kernel_check_true)

private theorem move87011 : moveTest 87011 = true := by kernel_check_true
private theorem target87011 : target (flat 87011) = 35356 := of_decide_eq_true (by kernel_check_true)

private theorem move87012 : moveTest 87012 = true := by kernel_check_true
private theorem target87012 : target (flat 87012) = 35359 := of_decide_eq_true (by kernel_check_true)

private theorem move87013 : moveTest 87013 = true := by kernel_check_true
private theorem target87013 : target (flat 87013) = 35386 := of_decide_eq_true (by kernel_check_true)

private theorem move87014 : moveTest 87014 = true := by kernel_check_true
private theorem target87014 : target (flat 87014) = 35374 := of_decide_eq_true (by kernel_check_true)

private theorem move87015 : moveTest 87015 = true := by kernel_check_true
private theorem target87015 : target (flat 87015) = 35385 := of_decide_eq_true (by kernel_check_true)

private theorem move87016 : moveTest 87016 = true := by kernel_check_true
private theorem target87016 : target (flat 87016) = 35375 := of_decide_eq_true (by kernel_check_true)

private theorem move87017 : moveTest 87017 = true := by kernel_check_true
private theorem target87017 : target (flat 87017) = 35360 := of_decide_eq_true (by kernel_check_true)

private theorem move87018 : moveTest 87018 = true := by kernel_check_true
private theorem target87018 : target (flat 87018) = 35371 := of_decide_eq_true (by kernel_check_true)

private theorem move87019 : moveTest 87019 = true := by kernel_check_true
private theorem target87019 : target (flat 87019) = 35401 := of_decide_eq_true (by kernel_check_true)

private theorem move87020 : moveTest 87020 = true := by kernel_check_true
private theorem target87020 : target (flat 87020) = 35405 := of_decide_eq_true (by kernel_check_true)

private theorem move87021 : moveTest 87021 = true := by kernel_check_true
private theorem target87021 : target (flat 87021) = 35405 := of_decide_eq_true (by kernel_check_true)

private theorem move87022 : moveTest 87022 = true := by kernel_check_true
private theorem target87022 : target (flat 87022) = 35401 := of_decide_eq_true (by kernel_check_true)

private theorem move87023 : moveTest 87023 = true := by kernel_check_true
private theorem target87023 : target (flat 87023) = 35409 := of_decide_eq_true (by kernel_check_true)

private theorem move87024 : moveTest 87024 = true := by kernel_check_true
private theorem target87024 : target (flat 87024) = 35406 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 87009 ≤ a) (hi : a < 87025) :
    CheckedAddress a := by
  have choice : a = 87009 ∨ a = 87010 ∨ a = 87011 ∨ a = 87012 ∨ a = 87013 ∨ a = 87014 ∨ a = 87015 ∨ a = 87016 ∨ a = 87017 ∨ a = 87018 ∨ a = 87019 ∨ a = 87020 ∨ a = 87021 ∨ a = 87022 ∨ a = 87023 ∨ a = 87024 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87009]
    exact ⟨move87009, price35359⟩
  · unfold CheckedAddress
    rw [target87010]
    exact ⟨move87010, price35354⟩
  · unfold CheckedAddress
    rw [target87011]
    exact ⟨move87011, price35356⟩
  · unfold CheckedAddress
    rw [target87012]
    exact ⟨move87012, price35359⟩
  · unfold CheckedAddress
    rw [target87013]
    exact ⟨move87013, price35386⟩
  · unfold CheckedAddress
    rw [target87014]
    exact ⟨move87014, price35374⟩
  · unfold CheckedAddress
    rw [target87015]
    exact ⟨move87015, price35385⟩
  · unfold CheckedAddress
    rw [target87016]
    exact ⟨move87016, price35375⟩
  · unfold CheckedAddress
    rw [target87017]
    exact ⟨move87017, price35360⟩
  · unfold CheckedAddress
    rw [target87018]
    exact ⟨move87018, price35371⟩
  · unfold CheckedAddress
    rw [target87019]
    exact ⟨move87019, price35401⟩
  · unfold CheckedAddress
    rw [target87020]
    exact ⟨move87020, price35405⟩
  · unfold CheckedAddress
    rw [target87021]
    exact ⟨move87021, price35405⟩
  · unfold CheckedAddress
    rw [target87022]
    exact ⟨move87022, price35401⟩
  · unfold CheckedAddress
    rw [target87023]
    exact ⟨move87023, price35409⟩
  · unfold CheckedAddress
    rw [target87024]
    exact ⟨move87024, price35406⟩

end Levine.RankThreeLowCharts.Chart624
