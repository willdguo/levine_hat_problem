import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57825 : moveTest 57825 = true := by kernel_check_true
private theorem target57825 : target (flat 57825) = 19040 := of_decide_eq_true (by kernel_check_true)

private theorem move57826 : moveTest 57826 = true := by kernel_check_true
private theorem target57826 : target (flat 57826) = 19040 := of_decide_eq_true (by kernel_check_true)

private theorem move57827 : moveTest 57827 = true := by kernel_check_true
private theorem target57827 : target (flat 57827) = 19047 := of_decide_eq_true (by kernel_check_true)

private theorem move57828 : moveTest 57828 = true := by kernel_check_true
private theorem target57828 : target (flat 57828) = 19032 := of_decide_eq_true (by kernel_check_true)

private theorem move57829 : moveTest 57829 = true := by kernel_check_true
private theorem target57829 : target (flat 57829) = 19066 := of_decide_eq_true (by kernel_check_true)

private theorem move57830 : moveTest 57830 = true := by kernel_check_true
private theorem target57830 : target (flat 57830) = 19047 := of_decide_eq_true (by kernel_check_true)

private theorem move57831 : moveTest 57831 = true := by kernel_check_true
private theorem target57831 : target (flat 57831) = 19032 := of_decide_eq_true (by kernel_check_true)

private theorem move57832 : moveTest 57832 = true := by kernel_check_true
private theorem target57832 : target (flat 57832) = 19066 := of_decide_eq_true (by kernel_check_true)

private theorem move57833 : moveTest 57833 = true := by kernel_check_true
private theorem target57833 : target (flat 57833) = 19059 := of_decide_eq_true (by kernel_check_true)

private theorem move57834 : moveTest 57834 = true := by kernel_check_true
private theorem target57834 : target (flat 57834) = 19059 := of_decide_eq_true (by kernel_check_true)

private theorem move57835 : moveTest 57835 = true := by kernel_check_true
private theorem target57835 : target (flat 57835) = 19046 := of_decide_eq_true (by kernel_check_true)

private theorem move57836 : moveTest 57836 = true := by kernel_check_true
private theorem target57836 : target (flat 57836) = 19046 := of_decide_eq_true (by kernel_check_true)

private theorem move57837 : moveTest 57837 = true := by kernel_check_true
private theorem target57837 : target (flat 57837) = 19039 := of_decide_eq_true (by kernel_check_true)

private theorem move57838 : moveTest 57838 = true := by kernel_check_true
private theorem target57838 : target (flat 57838) = 19034 := of_decide_eq_true (by kernel_check_true)

private theorem move57839 : moveTest 57839 = true := by kernel_check_true
private theorem target57839 : target (flat 57839) = 19039 := of_decide_eq_true (by kernel_check_true)

private theorem move57840 : moveTest 57840 = true := by kernel_check_true
private theorem target57840 : target (flat 57840) = 19034 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 57825 ≤ a) (hi : a < 57841) :
    CheckedAddress a := by
  have choice : a = 57825 ∨ a = 57826 ∨ a = 57827 ∨ a = 57828 ∨ a = 57829 ∨ a = 57830 ∨ a = 57831 ∨ a = 57832 ∨ a = 57833 ∨ a = 57834 ∨ a = 57835 ∨ a = 57836 ∨ a = 57837 ∨ a = 57838 ∨ a = 57839 ∨ a = 57840 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57825]
    exact ⟨move57825, price19040⟩
  · unfold CheckedAddress
    rw [target57826]
    exact ⟨move57826, price19040⟩
  · unfold CheckedAddress
    rw [target57827]
    exact ⟨move57827, price19047⟩
  · unfold CheckedAddress
    rw [target57828]
    exact ⟨move57828, price19032⟩
  · unfold CheckedAddress
    rw [target57829]
    exact ⟨move57829, price19066⟩
  · unfold CheckedAddress
    rw [target57830]
    exact ⟨move57830, price19047⟩
  · unfold CheckedAddress
    rw [target57831]
    exact ⟨move57831, price19032⟩
  · unfold CheckedAddress
    rw [target57832]
    exact ⟨move57832, price19066⟩
  · unfold CheckedAddress
    rw [target57833]
    exact ⟨move57833, price19059⟩
  · unfold CheckedAddress
    rw [target57834]
    exact ⟨move57834, price19059⟩
  · unfold CheckedAddress
    rw [target57835]
    exact ⟨move57835, price19046⟩
  · unfold CheckedAddress
    rw [target57836]
    exact ⟨move57836, price19046⟩
  · unfold CheckedAddress
    rw [target57837]
    exact ⟨move57837, price19039⟩
  · unfold CheckedAddress
    rw [target57838]
    exact ⟨move57838, price19034⟩
  · unfold CheckedAddress
    rw [target57839]
    exact ⟨move57839, price19039⟩
  · unfold CheckedAddress
    rw [target57840]
    exact ⟨move57840, price19034⟩

end Levine.RankThreeLowCharts.Chart286
