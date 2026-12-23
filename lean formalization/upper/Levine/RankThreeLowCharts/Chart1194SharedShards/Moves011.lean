import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110548 : moveTest 110548 = true := by kernel_check_true
private theorem target110548 : target (flat 110548) = 46748 := of_decide_eq_true (by kernel_check_true)

private theorem move110549 : moveTest 110549 = true := by kernel_check_true
private theorem target110549 : target (flat 110549) = 46732 := of_decide_eq_true (by kernel_check_true)

private theorem move110550 : moveTest 110550 = true := by kernel_check_true
private theorem target110550 : target (flat 110550) = 46725 := of_decide_eq_true (by kernel_check_true)

private theorem move110551 : moveTest 110551 = true := by kernel_check_true
private theorem target110551 : target (flat 110551) = 46754 := of_decide_eq_true (by kernel_check_true)

private theorem move110552 : moveTest 110552 = true := by kernel_check_true
private theorem target110552 : target (flat 110552) = 46752 := of_decide_eq_true (by kernel_check_true)

private theorem move110553 : moveTest 110553 = true := by kernel_check_true
private theorem target110553 : target (flat 110553) = 46749 := of_decide_eq_true (by kernel_check_true)

private theorem move110554 : moveTest 110554 = true := by kernel_check_true
private theorem target110554 : target (flat 110554) = 46763 := of_decide_eq_true (by kernel_check_true)

private theorem move110555 : moveTest 110555 = true := by kernel_check_true
private theorem target110555 : target (flat 110555) = 46753 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 110548 ≤ a) (hi : a < 110556) :
    CheckedAddress a := by
  have choice : a = 110548 ∨ a = 110549 ∨ a = 110550 ∨ a = 110551 ∨ a = 110552 ∨ a = 110553 ∨ a = 110554 ∨ a = 110555 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110548]
    exact ⟨move110548, price46748⟩
  · unfold CheckedAddress
    rw [target110549]
    exact ⟨move110549, price46732⟩
  · unfold CheckedAddress
    rw [target110550]
    exact ⟨move110550, price46725⟩
  · unfold CheckedAddress
    rw [target110551]
    exact ⟨move110551, price46754⟩
  · unfold CheckedAddress
    rw [target110552]
    exact ⟨move110552, price46752⟩
  · unfold CheckedAddress
    rw [target110553]
    exact ⟨move110553, price46749⟩
  · unfold CheckedAddress
    rw [target110554]
    exact ⟨move110554, price46763⟩
  · unfold CheckedAddress
    rw [target110555]
    exact ⟨move110555, price46753⟩

end Levine.RankThreeLowCharts.Chart1194
