import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89013 : moveTest 89013 = true := by kernel_check_true
private theorem target89013 : target (flat 89013) = 36380 := of_decide_eq_true (by kernel_check_true)

private theorem move89014 : moveTest 89014 = true := by kernel_check_true
private theorem target89014 : target (flat 89014) = 36330 := of_decide_eq_true (by kernel_check_true)

private theorem move89015 : moveTest 89015 = true := by kernel_check_true
private theorem target89015 : target (flat 89015) = 36315 := of_decide_eq_true (by kernel_check_true)

private theorem move89016 : moveTest 89016 = true := by kernel_check_true
private theorem target89016 : target (flat 89016) = 36379 := of_decide_eq_true (by kernel_check_true)

private theorem move89017 : moveTest 89017 = true := by kernel_check_true
private theorem target89017 : target (flat 89017) = 36377 := of_decide_eq_true (by kernel_check_true)

private theorem move89018 : moveTest 89018 = true := by kernel_check_true
private theorem target89018 : target (flat 89018) = 36367 := of_decide_eq_true (by kernel_check_true)

private theorem move89019 : moveTest 89019 = true := by kernel_check_true
private theorem target89019 : target (flat 89019) = 36353 := of_decide_eq_true (by kernel_check_true)

private theorem move89020 : moveTest 89020 = true := by kernel_check_true
private theorem target89020 : target (flat 89020) = 36327 := of_decide_eq_true (by kernel_check_true)

private theorem move89021 : moveTest 89021 = true := by kernel_check_true
private theorem target89021 : target (flat 89021) = 36351 := of_decide_eq_true (by kernel_check_true)

private theorem move89022 : moveTest 89022 = true := by kernel_check_true
private theorem target89022 : target (flat 89022) = 36370 := of_decide_eq_true (by kernel_check_true)

private theorem move89023 : moveTest 89023 = true := by kernel_check_true
private theorem target89023 : target (flat 89023) = 36338 := of_decide_eq_true (by kernel_check_true)

private theorem move89024 : moveTest 89024 = true := by kernel_check_true
private theorem target89024 : target (flat 89024) = 36360 := of_decide_eq_true (by kernel_check_true)

private theorem move89025 : moveTest 89025 = true := by kernel_check_true
private theorem target89025 : target (flat 89025) = 36381 := of_decide_eq_true (by kernel_check_true)

private theorem move89026 : moveTest 89026 = true := by kernel_check_true
private theorem target89026 : target (flat 89026) = 36333 := of_decide_eq_true (by kernel_check_true)

private theorem move89027 : moveTest 89027 = true := by kernel_check_true
private theorem target89027 : target (flat 89027) = 36314 := of_decide_eq_true (by kernel_check_true)

private theorem move89028 : moveTest 89028 = true := by kernel_check_true
private theorem target89028 : target (flat 89028) = 36378 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 89013 ≤ a) (hi : a < 89029) :
    CheckedAddress a := by
  have choice : a = 89013 ∨ a = 89014 ∨ a = 89015 ∨ a = 89016 ∨ a = 89017 ∨ a = 89018 ∨ a = 89019 ∨ a = 89020 ∨ a = 89021 ∨ a = 89022 ∨ a = 89023 ∨ a = 89024 ∨ a = 89025 ∨ a = 89026 ∨ a = 89027 ∨ a = 89028 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89013]
    exact ⟨move89013, price36380⟩
  · unfold CheckedAddress
    rw [target89014]
    exact ⟨move89014, price36330⟩
  · unfold CheckedAddress
    rw [target89015]
    exact ⟨move89015, price36315⟩
  · unfold CheckedAddress
    rw [target89016]
    exact ⟨move89016, price36379⟩
  · unfold CheckedAddress
    rw [target89017]
    exact ⟨move89017, price36377⟩
  · unfold CheckedAddress
    rw [target89018]
    exact ⟨move89018, price36367⟩
  · unfold CheckedAddress
    rw [target89019]
    exact ⟨move89019, price36353⟩
  · unfold CheckedAddress
    rw [target89020]
    exact ⟨move89020, price36327⟩
  · unfold CheckedAddress
    rw [target89021]
    exact ⟨move89021, price36351⟩
  · unfold CheckedAddress
    rw [target89022]
    exact ⟨move89022, price36370⟩
  · unfold CheckedAddress
    rw [target89023]
    exact ⟨move89023, price36338⟩
  · unfold CheckedAddress
    rw [target89024]
    exact ⟨move89024, price36360⟩
  · unfold CheckedAddress
    rw [target89025]
    exact ⟨move89025, price36381⟩
  · unfold CheckedAddress
    rw [target89026]
    exact ⟨move89026, price36333⟩
  · unfold CheckedAddress
    rw [target89027]
    exact ⟨move89027, price36314⟩
  · unfold CheckedAddress
    rw [target89028]
    exact ⟨move89028, price36378⟩

end Levine.RankThreeLowCharts.Chart647
