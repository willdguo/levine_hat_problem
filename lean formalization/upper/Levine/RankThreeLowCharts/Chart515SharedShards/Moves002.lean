import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80834 : moveTest 80834 = true := by kernel_check_true
private theorem target80834 : target (flat 80834) = 30895 := of_decide_eq_true (by kernel_check_true)

private theorem move80835 : moveTest 80835 = true := by kernel_check_true
private theorem target80835 : target (flat 80835) = 30908 := of_decide_eq_true (by kernel_check_true)

private theorem move80836 : moveTest 80836 = true := by kernel_check_true
private theorem target80836 : target (flat 80836) = 30894 := of_decide_eq_true (by kernel_check_true)

private theorem move80837 : moveTest 80837 = true := by kernel_check_true
private theorem target80837 : target (flat 80837) = 30922 := of_decide_eq_true (by kernel_check_true)

private theorem move80838 : moveTest 80838 = true := by kernel_check_true
private theorem target80838 : target (flat 80838) = 30893 := of_decide_eq_true (by kernel_check_true)

private theorem move80839 : moveTest 80839 = true := by kernel_check_true
private theorem target80839 : target (flat 80839) = 30903 := of_decide_eq_true (by kernel_check_true)

private theorem move80840 : moveTest 80840 = true := by kernel_check_true
private theorem target80840 : target (flat 80840) = 30927 := of_decide_eq_true (by kernel_check_true)

private theorem move80841 : moveTest 80841 = true := by kernel_check_true
private theorem target80841 : target (flat 80841) = 30903 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 80834 ≤ a) (hi : a < 80842) :
    CheckedAddress a := by
  have choice : a = 80834 ∨ a = 80835 ∨ a = 80836 ∨ a = 80837 ∨ a = 80838 ∨ a = 80839 ∨ a = 80840 ∨ a = 80841 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80834]
    exact ⟨move80834, price30895⟩
  · unfold CheckedAddress
    rw [target80835]
    exact ⟨move80835, price30908⟩
  · unfold CheckedAddress
    rw [target80836]
    exact ⟨move80836, price30894⟩
  · unfold CheckedAddress
    rw [target80837]
    exact ⟨move80837, price30922⟩
  · unfold CheckedAddress
    rw [target80838]
    exact ⟨move80838, price30893⟩
  · unfold CheckedAddress
    rw [target80839]
    exact ⟨move80839, price30903⟩
  · unfold CheckedAddress
    rw [target80840]
    exact ⟨move80840, price30927⟩
  · unfold CheckedAddress
    rw [target80841]
    exact ⟨move80841, price30903⟩

end Levine.RankThreeLowCharts.Chart515
