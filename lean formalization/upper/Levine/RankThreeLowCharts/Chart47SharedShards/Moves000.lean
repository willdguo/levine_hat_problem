import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20016 : moveTest 20016 = true := by kernel_check_true
private theorem target20016 : target (flat 20016) = 3883 := of_decide_eq_true (by kernel_check_true)

private theorem move20017 : moveTest 20017 = true := by kernel_check_true
private theorem target20017 : target (flat 20017) = 3919 := of_decide_eq_true (by kernel_check_true)

private theorem move20018 : moveTest 20018 = true := by kernel_check_true
private theorem target20018 : target (flat 20018) = 3883 := of_decide_eq_true (by kernel_check_true)

private theorem move20019 : moveTest 20019 = true := by kernel_check_true
private theorem target20019 : target (flat 20019) = 3919 := of_decide_eq_true (by kernel_check_true)

private theorem move20020 : moveTest 20020 = true := by kernel_check_true
private theorem target20020 : target (flat 20020) = 3886 := of_decide_eq_true (by kernel_check_true)

private theorem move20021 : moveTest 20021 = true := by kernel_check_true
private theorem target20021 : target (flat 20021) = 3886 := of_decide_eq_true (by kernel_check_true)

private theorem move20022 : moveTest 20022 = true := by kernel_check_true
private theorem target20022 : target (flat 20022) = 3861 := of_decide_eq_true (by kernel_check_true)

private theorem move20023 : moveTest 20023 = true := by kernel_check_true
private theorem target20023 : target (flat 20023) = 3873 := of_decide_eq_true (by kernel_check_true)

private theorem move20024 : moveTest 20024 = true := by kernel_check_true
private theorem target20024 : target (flat 20024) = 3910 := of_decide_eq_true (by kernel_check_true)

private theorem move20025 : moveTest 20025 = true := by kernel_check_true
private theorem target20025 : target (flat 20025) = 3873 := of_decide_eq_true (by kernel_check_true)

private theorem move20026 : moveTest 20026 = true := by kernel_check_true
private theorem target20026 : target (flat 20026) = 3910 := of_decide_eq_true (by kernel_check_true)

private theorem move20027 : moveTest 20027 = true := by kernel_check_true
private theorem target20027 : target (flat 20027) = 3861 := of_decide_eq_true (by kernel_check_true)

private theorem move20028 : moveTest 20028 = true := by kernel_check_true
private theorem target20028 : target (flat 20028) = 3883 := of_decide_eq_true (by kernel_check_true)

private theorem move20029 : moveTest 20029 = true := by kernel_check_true
private theorem target20029 : target (flat 20029) = 3919 := of_decide_eq_true (by kernel_check_true)

private theorem move20030 : moveTest 20030 = true := by kernel_check_true
private theorem target20030 : target (flat 20030) = 3883 := of_decide_eq_true (by kernel_check_true)

private theorem move20031 : moveTest 20031 = true := by kernel_check_true
private theorem target20031 : target (flat 20031) = 3919 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 20016 ≤ a) (hi : a < 20032) :
    CheckedAddress a := by
  have choice : a = 20016 ∨ a = 20017 ∨ a = 20018 ∨ a = 20019 ∨ a = 20020 ∨ a = 20021 ∨ a = 20022 ∨ a = 20023 ∨ a = 20024 ∨ a = 20025 ∨ a = 20026 ∨ a = 20027 ∨ a = 20028 ∨ a = 20029 ∨ a = 20030 ∨ a = 20031 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20016]
    exact ⟨move20016, price3883⟩
  · unfold CheckedAddress
    rw [target20017]
    exact ⟨move20017, price3919⟩
  · unfold CheckedAddress
    rw [target20018]
    exact ⟨move20018, price3883⟩
  · unfold CheckedAddress
    rw [target20019]
    exact ⟨move20019, price3919⟩
  · unfold CheckedAddress
    rw [target20020]
    exact ⟨move20020, price3886⟩
  · unfold CheckedAddress
    rw [target20021]
    exact ⟨move20021, price3886⟩
  · unfold CheckedAddress
    rw [target20022]
    exact ⟨move20022, price3861⟩
  · unfold CheckedAddress
    rw [target20023]
    exact ⟨move20023, price3873⟩
  · unfold CheckedAddress
    rw [target20024]
    exact ⟨move20024, price3910⟩
  · unfold CheckedAddress
    rw [target20025]
    exact ⟨move20025, price3873⟩
  · unfold CheckedAddress
    rw [target20026]
    exact ⟨move20026, price3910⟩
  · unfold CheckedAddress
    rw [target20027]
    exact ⟨move20027, price3861⟩
  · unfold CheckedAddress
    rw [target20028]
    exact ⟨move20028, price3883⟩
  · unfold CheckedAddress
    rw [target20029]
    exact ⟨move20029, price3919⟩
  · unfold CheckedAddress
    rw [target20030]
    exact ⟨move20030, price3883⟩
  · unfold CheckedAddress
    rw [target20031]
    exact ⟨move20031, price3919⟩

end Levine.RankThreeLowCharts.Chart47
