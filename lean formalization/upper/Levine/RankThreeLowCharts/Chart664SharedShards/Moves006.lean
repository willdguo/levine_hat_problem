import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89719 : moveTest 89719 = true := by kernel_check_true
private theorem target89719 : target (flat 89719) = 36713 := of_decide_eq_true (by kernel_check_true)

private theorem move89720 : moveTest 89720 = true := by kernel_check_true
private theorem target89720 : target (flat 89720) = 36744 := of_decide_eq_true (by kernel_check_true)

private theorem move89721 : moveTest 89721 = true := by kernel_check_true
private theorem target89721 : target (flat 89721) = 36718 := of_decide_eq_true (by kernel_check_true)

private theorem move89722 : moveTest 89722 = true := by kernel_check_true
private theorem target89722 : target (flat 89722) = 36747 := of_decide_eq_true (by kernel_check_true)

private theorem move89723 : moveTest 89723 = true := by kernel_check_true
private theorem target89723 : target (flat 89723) = 36737 := of_decide_eq_true (by kernel_check_true)

private theorem move89724 : moveTest 89724 = true := by kernel_check_true
private theorem target89724 : target (flat 89724) = 36729 := of_decide_eq_true (by kernel_check_true)

private theorem move89725 : moveTest 89725 = true := by kernel_check_true
private theorem target89725 : target (flat 89725) = 36724 := of_decide_eq_true (by kernel_check_true)

private theorem move89726 : moveTest 89726 = true := by kernel_check_true
private theorem target89726 : target (flat 89726) = 36712 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 89719 ≤ a) (hi : a < 89727) :
    CheckedAddress a := by
  have choice : a = 89719 ∨ a = 89720 ∨ a = 89721 ∨ a = 89722 ∨ a = 89723 ∨ a = 89724 ∨ a = 89725 ∨ a = 89726 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89719]
    exact ⟨move89719, price36713⟩
  · unfold CheckedAddress
    rw [target89720]
    exact ⟨move89720, price36744⟩
  · unfold CheckedAddress
    rw [target89721]
    exact ⟨move89721, price36718⟩
  · unfold CheckedAddress
    rw [target89722]
    exact ⟨move89722, price36747⟩
  · unfold CheckedAddress
    rw [target89723]
    exact ⟨move89723, price36737⟩
  · unfold CheckedAddress
    rw [target89724]
    exact ⟨move89724, price36729⟩
  · unfold CheckedAddress
    rw [target89725]
    exact ⟨move89725, price36724⟩
  · unfold CheckedAddress
    rw [target89726]
    exact ⟨move89726, price36712⟩

end Levine.RankThreeLowCharts.Chart664
